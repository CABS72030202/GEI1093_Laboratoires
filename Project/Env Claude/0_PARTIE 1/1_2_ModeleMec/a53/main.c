/* ============================================================================
 * A53 (bare-metal) - Modele mecanique cadence par le FPGA - Partie 2
 *
 * A chaque debut de pas (interruption du FPGA, toutes les 10 us) :
 *   1. lit ia (fige par le FPGA au debut du pas) et le couple resistif
 *   2. appelle mech_step()  <- code de la Partie 1 (mech_model.c)
 *   3. ecrit wm (Q16.16, lu par le modele electrique) et wL (float32, lu par le R5)
 *   4. mesure latence et temps d'execution (compteur 10 ns du FPGA)
 * Toutes les secondes : affiche le budget temporel de l'A53 et du R5.
 *
 * Integration Partie 1 (voir MODIFICATIONS_PARTIE1.md) : modele mecanique a
 * 3 etats de mech_model.c, IA lu en Q16.16, WM ecrit en Q16.16.
 * ========================================================================== */
#include <stdio.h>
#include "xparameters.h"
#include "xil_printf.h"
#include "xscugic.h"
#include "xil_exception.h"
#include "xil_mmu.h"
#include "sync_shared.h"
#include "mech_model.h"   /* Partie 1 : modele mecanique (+ mech_coeffs.h, sim_interface.h) */

static XScuGic  gic;
static uint32_t last_step;
static int      first_step = 1;

/* ===================== MODELE MECANIQUE ==================================
 * Partie 1 : mech_model.c (3 etats wm, wL, theta_s ; Tustin a 10 us).
 * La fonction provisoire mech_step() de la Partie 2 a ete retiree : le vrai
 * mech_step() garde son etat dans une structure explicite (meca).
 * ======================================================================== */
static mech_state_t meca;

/* ===================== ROUTINE D'INTERRUPTION ============================ */
static void step_isr(void *ref)
{
    (void)ref;
    shared_t *s = SHARED;

    uint32_t t_in   = sync_rd(SYNC_TIME_LO);    /* entree dans l'ISR */
    uint32_t t_tick = sync_rd(SYNC_TICK_TIME);  /* debut du pas      */
    uint32_t step   = sync_rd(SYNC_STEP_CNT);

    if (!first_step && step != last_step + 1U)
        s->a53.missed += step - last_step - 1U;
    first_step = 0;
    last_step  = step;

#if SYNC_TEST_MODE
    /* ia doit valoir le numero du pas ; vC renvoie le wm ecrit au pas precedent */
    if (sync_rd(SYNC_IA) != step)                     s->a53.test_err++;
    if (step > 2U && sync_rd(SYNC_VC) != step - 1U)   s->a53.test_err++;
    sync_wr(SYNC_WM, step);
#else
    float      w_ref;
    float      T_load;
    float64_t  ia;
    mech_out_t sortie;

    cmd_read(&w_ref, &T_load);
    ia = sim_reg_vers_reel(sync_rd(SYNC_IA));              /* ia fige, Q16.16 */
    mech_step(&meca, ia, (float64_t)T_load, &sortie);       /* T_load sur la charge */
    sync_wr(SYNC_WM, sim_reel_vers_reg(sortie.omega_m));    /* Q16.16 -> sim_core (e = ke*wm) */
    sync_wr_f(SYNC_WL, (float)sortie.omega_l);              /* float32, lu par le R5 seulement */
#endif

    uint32_t t_out = sync_rd(SYNC_TIME_LO);
    if (sync_rd(SYNC_STEP_CNT) != step) s->a53.overruns++;
    stats_update(&s->a53, t_in - t_tick, t_out - t_in);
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

static void print_core(const char *name, volatile core_stats_t *st)
{
    uint32_t n = st->steps ? st->steps : 1U;
    /* (unsigned long) : %lu attend 64 bits sur l'A53 (AArch64) */
    xil_printf("%s | pas %8lu | lat min/moy/max %5lu/%5lu/%5lu ns | exec moy/max %5lu/%5lu ns"
               " | AXI rd %4lu ns | manques %lu | depass. %lu | err test %lu\r\n",
               name, (unsigned long)st->steps,
               (unsigned long)cyc_to_ns(st->lat_min),
               (unsigned long)cyc_to_ns((uint32_t)(st->lat_sum / n)),
               (unsigned long)cyc_to_ns(st->lat_max),
               (unsigned long)cyc_to_ns((uint32_t)(st->exec_sum / n)),
               (unsigned long)cyc_to_ns(st->exec_max),
               (unsigned long)cyc_to_ns(st->axi_rd), (unsigned long)st->missed,
               (unsigned long)st->overruns, (unsigned long)st->test_err);
}

int main(void)
{
    shared_t *s = SHARED;

    xil_printf("\r\n=== A53 : modele mecanique (Partie 2 - synchronisation) ===\r\n");
    Xil_SetTlbAttributes(SHARED_BASE, NORM_NONCACHE);  /* OCM partagee non cachee */

    if (sync_rd(SYNC_VERSION) != SYNC_VERSION_VALUE) {
        xil_printf("ERREUR : sync_core introuvable a 0x%08lx\r\n", (unsigned long)SYNC_BASE);
        return -1;
    }

    xil_printf("Attente du R5 controle (initialisation de la memoire partagee)...\r\n");
    while (s->magic != SHARED_MAGIC) { }

    stats_reset(&s->a53);
    s->a53.axi_rd = measure_axi_read();
    mech_init(&meca);                   /* Partie 1 : etats mecaniques a zero */

    if (gic_setup() != XST_SUCCESS) {
        xil_printf("ERREUR : configuration du GIC\r\n");
        return -1;
    }
    xil_printf("Pret. Mode %s\r\n", SYNC_TEST_MODE ? "TEST (echos)" : "NORMAL (modeles)");

    uint32_t next_print = sync_rd(SYNC_STEP_CNT) + 100000U;   /* 1 s = 100 000 pas */
    while (1) {
        if ((int32_t)(sync_rd(SYNC_STEP_CNT) - next_print) >= 0) {
            next_print += 100000U;
            print_core("A53", &s->a53);
            print_core("R5 ", &s->r5);
            xil_printf("File echantillons : debordements %lu\r\n\r\n", (unsigned long)s->ring_overflow);
        }
    }
    return 0;
}
