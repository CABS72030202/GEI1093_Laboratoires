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
 *   - pousse {pas, ia, wm, wL} dans la file pour le R5 lwIP (Partie 3)
 *   - mesure latence et temps d'execution
 * ========================================================================== */
#include "xparameters.h"
#include "xil_printf.h"
#include "xscugic.h"
#include "xil_exception.h"
#include "xil_mpu.h"
#include "sync_shared.h"

static XScuGic  gic;
static uint32_t last_step;
static int      first_step = 1;

/* ===================== CONTROLE EN CASCADE ===============================
 * PROVISOIRE : PI vitesse + PI courant avec gains fictifs.
 * A REMPLACER par le code de la Partie 1 (gains du bouton Tune... de Simulink).
 * Retour : rapport cyclique entre 0 et 1.
 * ======================================================================== */
static float ctrl_step(float w_ref, float wl, float ia)
{
    static float int_w = 0.0f, int_i = 0.0f;
    const float Ts = CTRL_DIV * STEP_US * 1e-6f;
    const float KP_W = 0.5f, KI_W = 5.0f, IA_MAX = 20.0f;
    const float KP_I = 0.05f, KI_I = 1.35f;

    float ew = w_ref - wl;
    int_w += KI_W * Ts * ew;
    if (int_w < 0.0f) int_w = 0.0f;
    if (int_w > IA_MAX) int_w = IA_MAX;
    float ia_ref = KP_W * ew + int_w;
    if (ia_ref < 0.0f) ia_ref = 0.0f;
    if (ia_ref > IA_MAX) ia_ref = IA_MAX;

    float ei = ia_ref - ia;
    int_i += KI_I * Ts * ei;
    if (int_i < 0.0f) int_i = 0.0f;   /* l'abaisseur ne fait pas de tension negative */
    if (int_i > 1.0f) int_i = 1.0f;
    float d = KP_I * ei + int_i;
    if (d < 0.0f) d = 0.0f;
    if (d > 1.0f) d = 1.0f;
    return d;
}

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
    float w_ref, T_load;
    cmd_read(&w_ref, &T_load);
    float ia = sync_rd_f(SYNC_IA);
    float wm = sync_rd_f(SYNC_WM);
    float wl = sync_rd_f(SYNC_WL);

    /* Boucle synchronisee sur la MLI : 1 calcul par periode de 50 us */
    if ((step % CTRL_DIV) == 0U) {
        float d = ctrl_step(w_ref, wl, ia);
        sync_wr(SYNC_DUTY, (uint32_t)(d * (float)PWM_PERIOD_CYC + 0.5f));
    }
    ring_push(step, ia, wm, wl);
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
