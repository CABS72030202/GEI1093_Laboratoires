/* ============================================================================
 * R5 #1 = psu_cortexr5_1 (bare-metal) - Controle en cascade - Partie 2
 *
 * Le R5 #0 garde l'exemple FreeRTOS + lwIP du cours (Partie 3).
 * IMPORTANT : ce programme doit tourner dans les TCM du R5 #1 (voir README,
 * section 5), car le R5 #0 utilise deja la DDR a partir de 0x100000.
 *
 * Ce coeur est le "maitre" du demarrage :
 *   1. initialise la memoire partagee (OCM)
 *   2. configure son interruption
 *   3. demarre la base de temps du FPGA (CTRL.EN)
 *
 * A chaque debut de pas (10 us) :
 *   - lit ia (fige) et wL (ecrit par l'A53), et la consigne w_ref
 *   - tous les CTRL_DIV pas (5 x 10 us = 50 us = 1 periode MLI) :
 *       calcule le rapport cyclique -> registre DUTY  <- code de la Partie 1
 *       (control.c ; DUTY en pas de 200 ns, 0..250, lu par pwm_gen)
 *   - pousse {pas, ia, wm, wL} dans la file pour le R5 lwIP (Partie 3)
 *   - mesure latence et temps d'execution
 * ========================================================================== */
#include "xparameters.h"
#include "xil_printf.h"
#include "xscugic.h"
#include "xil_exception.h"
#include "xil_mpu.h"
#include "sync_shared.h"
#include "control.h"      /* Partie 1 : controle en cascade (+ sim_interface.h) */

static XScuGic  gic;
static uint32_t last_step;
static int      first_step = 1;

/* ===================== CONTROLE EN CASCADE ===============================
 * Partie 1 : control.c (PI vitesse + PI courant, Euler avant, anti-emballement).
 * La fonction provisoire ctrl_step() de la Partie 2 a ete retiree.
 * Appel tous les CTRL_DIV pas (50 us, synchronise sur la MLI) : ts = 50 us ;
 * boucle de vitesse 1 appel sur 2 = 100 us (comme dans la co-simulation).
 * Retour : rapport cyclique en pas de 200 ns (0..250), ecrit tel quel dans DUTY.
 * ======================================================================== */
#define CTRL_TS_S        ((float64_t)CTRL_DIV * SIM_TICK_S)   /* 50 us */
#define CTRL_SPEED_DIV   (2U)                                 /* 2 x 50 us = 100 us */

static ctrl_state_t  ctrl_etat;
static ctrl_params_t ctrl_par;

/* ===================== ROUTINE D'INTERRUPTION ============================ */
static void step_isr(void *ref)
{
    (void)ref;
    shared_t *s = SHARED;

    uint32_t t_in   = sync_rd(SYNC_TIME_LO);
    uint32_t t_tick = sync_rd(SYNC_TICK_TIME);
    uint32_t step   = sync_rd(SYNC_STEP_CNT);

    if (!first_step && step != last_step + 1U)
        s->r5.missed += step - last_step - 1U;
    first_step = 0;
    last_step  = step;

#if SYNC_TEST_MODE
    /* ia = numero du pas ; iL renvoie le DUTY ecrit au pas precedent */
    if (sync_rd(SYNC_IA) != step)                    s->r5.test_err++;
    if (step > 2U && sync_rd(SYNC_IL) != step - 1U)  s->r5.test_err++;
    sync_wr(SYNC_DUTY, step);
    ring_push(step, (float)step, 0.0f, 0.0f);
#else
    float     w_ref;
    float     T_load;
    float64_t ia;
    float64_t wm;
    float     wl;
    uint32_t  n_duty;

    cmd_read(&w_ref, &T_load);
    ia = sim_reg_vers_reel(sync_rd(SYNC_IA));   /* Q16.16 fige par le FPGA      */
    wm = sim_reg_vers_reel(sync_rd(SYNC_WM));   /* Q16.16 ecrit par l'A53       */
    wl = sync_rd_f(SYNC_WL);                    /* float32 ecrit par l'A53      */

    /* Boucle synchronisee sur la MLI : 1 calcul par periode de 50 us */
    if ((step % CTRL_DIV) == 0U) {
        n_duty = ctrl_step(&ctrl_etat, &ctrl_par, (float64_t)w_ref, (float64_t)wl, ia);
        sync_wr(SYNC_DUTY, n_duty);             /* 0..250 pas de 200 ns (pwm_gen) */
    }
    ring_push(step, (float)ia, (float)wm, wl);
#endif

    uint32_t t_out = sync_rd(SYNC_TIME_LO);
    if (sync_rd(SYNC_STEP_CNT) != step) s->r5.overruns++;
    stats_update(&s->r5, t_in - t_tick, t_out - t_in);
}

static int gic_setup(void)
{
    XScuGic_Config *cfg = XScuGic_LookupConfig(XPAR_SCUGIC_SINGLE_DEVICE_ID);
    if (cfg == NULL) return XST_FAILURE;
    if (XScuGic_CfgInitialize(&gic, cfg, cfg->CpuBaseAddress) != XST_SUCCESS) return XST_FAILURE;

    Xil_ExceptionInit();
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
                                 (Xil_ExceptionHandler)XScuGic_InterruptHandler, &gic);

    XScuGic_SetPriorityTriggerType(&gic, SYNC_IRQ_ID, 0x08, 0x3); /* front montant */
    if (XScuGic_Connect(&gic, SYNC_IRQ_ID, (Xil_InterruptHandler)step_isr, NULL) != XST_SUCCESS)
        return XST_FAILURE;
    XScuGic_Enable(&gic, SYNC_IRQ_ID);
    Xil_ExceptionEnable();
    return XST_SUCCESS;
}

int main(void)
{
    shared_t *s = SHARED;

    xil_printf("\r\n=== R5 #1 : controle (Partie 2 - synchronisation) ===\r\n");
    Xil_SetMPURegion(SHARED_BASE, SHARED_SIZE, NORM_SHARED_NCACHE | PRIV_RW_USER_RW);

    if (sync_rd(SYNC_VERSION) != SYNC_VERSION_VALUE) {
        xil_printf("ERREUR : sync_core introuvable a 0x%08lx\r\n", (unsigned long)SYNC_BASE);
        return -1;
    }

    sync_wr(SYNC_CTRL, 0);              /* base de temps arretee */
    sync_wr(SYNC_DUTY, 0);

    /* --- Initialisation de la memoire partagee --- */
    s->magic = 0;
    s->cmd_seq = 0;
    s->w_ref = 0.0f;
    s->T_load = 5.0f;                   /* couple resistif de base : 5 N.m */
    s->ring_head = 0;
    s->ring_tail = 0;
    s->ring_overflow = 0;
    stats_reset(&s->r5);
    s->r5.axi_rd = measure_axi_read();

    /* --- Partie 1 : parametres et etat du controle --- */
    ctrl_default_params(&ctrl_par);
    ctrl_par.ts        = CTRL_TS_S;
    ctrl_par.speed_div = CTRL_SPEED_DIV;
    ctrl_init(&ctrl_etat);
    mem_barrier();
    s->magic = SHARED_MAGIC;            /* l'A53 et le R5 lwIP peuvent demarrer */

    if (gic_setup() != XST_SUCCESS) {
        xil_printf("ERREUR : configuration du GIC\r\n");
        return -1;
    }

    /* Laisser ~100 ms a l'A53 pour configurer son interruption */
    uint32_t t0 = sync_rd(SYNC_TIME_LO);
    while (sync_rd(SYNC_TIME_LO) - t0 < 100U * 1000U * CYC_PER_US) { }

    sync_wr(SYNC_PERIOD, STEP_CYCLES);
    sync_wr(SYNC_CTRL, CTRL_EN | (SYNC_TEST_MODE ? CTRL_TEST : 0U));
    xil_printf("Base de temps demarree : pas = %lu us, mode %s\r\n",
               (unsigned long)STEP_US, SYNC_TEST_MODE ? "TEST" : "NORMAL");

    while (1) {
        __asm__ volatile ("wfi");       /* tout se passe dans l'interruption */
    }
    return 0;
}
