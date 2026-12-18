/* ============================================================================
 * sync_shared.h  -  GEI-1093 Projet de session - Partie 2
 * Interface commune A53 / R5 (controle) / R5 (lwIP, Partie 3)
 *
 *  1) Acces aux registres du bloc FPGA sync_core (AXI-Lite)
 *  2) Memoire partagee en OCM (non cachee) :
 *       - consignes w_ref / T_load (R5 lwIP -> R5 controle et A53)
 *       - statistiques de latence de chaque coeur (budget temporel)
 *       - file d'echantillons {pas, ia, wm, wL} (R5 controle -> R5 lwIP)
 *
 * A copier tel quel dans chaque application Vitis :
 *   A53 (psu_cortexa53_0), R5 controle (psu_cortexr5_1), R5 lwIP (psu_cortexr5_0).
 * ========================================================================== */
#ifndef SYNC_SHARED_H
#define SYNC_SHARED_H

#include <stdint.h>
#include <stddef.h>
#include "xil_io.h"

/* ---------------------------------------------------------------------------
 * Parametres a verifier
 * ------------------------------------------------------------------------- */
#ifndef SYNC_BASE
#define SYNC_BASE      0xA0010000UL  /* Vivado > Address Editor (M_AXI_HPM0_FPD, apres le DMA a 0xA0000000) */
#endif
#ifndef SYNC_IRQ_ID
#define SYNC_IRQ_ID    121U          /* pl_ps_irq0[0] = SPI 121 (XPS_FPGA0_INT_ID) */
#endif
#define PL_CLK_HZ      100000000UL   /* frequence de pl_clk0 */
#define CYC_PER_US     (PL_CLK_HZ / 1000000UL)
#define STEP_US        10U           /* pas commun : 10 us */
#define STEP_CYCLES    (STEP_US * CYC_PER_US)
#define PWM_PERIOD_US  50U           /* MLI 20 kHz */
#define PWM_PERIOD_CYC (PWM_PERIOD_US * CYC_PER_US)  /* pleine echelle de DUTY */
#define CTRL_DIV       (PWM_PERIOD_US / STEP_US)     /* 5 : boucle de courant / MLI */

#ifndef SYNC_TEST_MODE
#define SYNC_TEST_MODE 0   /* 1 = test sans modeles (echos), 0 = vrais modeles */
#endif

/* ---------------------------------------------------------------------------
 * Registres du bloc sync_core
 * ------------------------------------------------------------------------- */
#define SYNC_CTRL      0x00U
#define SYNC_PERIOD    0x04U
#define SYNC_STEP_CNT  0x08U
#define SYNC_TIME_LO   0x0CU
#define SYNC_TIME_HI   0x10U
#define SYNC_TICK_TIME 0x14U
#define SYNC_VERSION   0x18U
#define SYNC_IA        0x20U
#define SYNC_IL        0x24U
#define SYNC_VC        0x28U
#define SYNC_WM        0x30U
#define SYNC_WL        0x34U
#define SYNC_DUTY      0x38U

#define CTRL_EN        (1U << 0)
#define CTRL_TEST      (1U << 1)
#define SYNC_VERSION_VALUE 0x53594E43U

static inline uint32_t sync_rd(uint32_t off)             { return Xil_In32(SYNC_BASE + off); }
static inline void     sync_wr(uint32_t off, uint32_t v) { Xil_Out32(SYNC_BASE + off, v); }

static inline float    u32_to_f(uint32_t u) { union { uint32_t u; float f; } c; c.u = u; return c.f; }
static inline uint32_t f_to_u32(float f)    { union { uint32_t u; float f; } c; c.f = f; return c.u; }
static inline float    sync_rd_f(uint32_t off)          { return u32_to_f(sync_rd(off)); }
static inline void     sync_wr_f(uint32_t off, float f) { sync_wr(off, f_to_u32(f)); }

/* Conversion cycles PL -> nanosecondes (pour l'affichage) */
static inline uint32_t cyc_to_ns(uint32_t cyc) { return (uint32_t)((uint64_t)cyc * 1000ULL / CYC_PER_US); }

static inline void mem_barrier(void) { __asm__ volatile ("dmb sy" ::: "memory"); }

/* ---------------------------------------------------------------------------
 * Memoire partagee (OCM, 64 Ko, non cachee sur tous les coeurs)
 * ------------------------------------------------------------------------- */
#define SHARED_BASE    0xFFFC0000UL
#define SHARED_SIZE    0x10000UL
#define SHARED_MAGIC   0x50415254U   /* "PART" : ecrit par le R5 controle */
/* L'OCM n'est utilisee par aucun linker script du projet d'exemple. */
#define RING_LEN       2048U         /* puissance de 2 ; 2048 pas = 20,48 ms */

typedef struct {
    uint32_t step;   /* t = step * 10 us */
    float    ia;     /* A     */
    float    wm;     /* rad/s */
    float    wl;     /* rad/s */
} sample_t;          /* 16 octets */

typedef struct {
    uint32_t steps;      /* pas traites                              */
    uint32_t missed;     /* pas sautes (interruption manquee)        */
    uint32_t overruns;   /* ISR encore en cours au pas suivant       */
    uint32_t test_err;   /* erreurs de verification en mode TEST     */
    uint32_t lat_min;    /* cycles : debut de pas -> entree ISR      */
    uint32_t lat_max;
    uint32_t exec_max;   /* cycles : duree de l'ISR (pire cas)       */
    uint32_t axi_rd;     /* cycles : cout d'une lecture AXI          */
    uint64_t lat_sum;
    uint64_t exec_sum;
} core_stats_t;

typedef struct {
    volatile uint32_t magic;
    volatile uint32_t cmd_seq;    /* seqlock : impair = ecriture en cours */
    volatile float    w_ref;      /* consigne de vitesse de la charge [rad/s] */
    volatile float    T_load;     /* couple resistif [N.m] (5 par defaut)    */
    volatile core_stats_t a53;
    volatile core_stats_t r5;
    volatile uint32_t ring_head;  /* ecrit uniquement par le R5 controle */
    volatile uint32_t ring_tail;  /* ecrit uniquement par le R5 lwIP     */
    volatile uint32_t ring_overflow;
    sample_t ring[RING_LEN];
} shared_t;

#define SHARED ((shared_t *)SHARED_BASE)

/* --- Consignes (ecriture : R5 lwIP ; lecture : R5 controle, A53) --- */
static inline void cmd_write(float w_ref, float T_load)
{
    shared_t *s = SHARED;
    s->cmd_seq++;            /* devient impair */
    mem_barrier();
    s->w_ref  = w_ref;
    s->T_load = T_load;
    mem_barrier();
    s->cmd_seq++;            /* redevient pair */
}

static inline void cmd_read(float *w_ref, float *T_load)
{
    shared_t *s = SHARED;
    uint32_t a, b;
    int tries = 0;
    do {
        a = s->cmd_seq;
        mem_barrier();
        *w_ref  = s->w_ref;
        *T_load = s->T_load;
        mem_barrier();
        b = s->cmd_seq;
    } while (((a != b) || (a & 1U)) && (++tries < 8));
}

/* --- File d'echantillons : un seul producteur, un seul consommateur --- */
static inline void ring_push(uint32_t step, float ia, float wm, float wl)
{
    shared_t *s = SHARED;
    uint32_t h    = s->ring_head;
    uint32_t next = (h + 1U) & (RING_LEN - 1U);
    if (next == s->ring_tail) { s->ring_overflow++; return; }  /* pleine : on jette */
    s->ring[h].step = step;
    s->ring[h].ia   = ia;
    s->ring[h].wm   = wm;
    s->ring[h].wl   = wl;
    mem_barrier();
    s->ring_head = next;
}

static inline int ring_pop(sample_t *out)
{
    shared_t *s = SHARED;
    uint32_t t = s->ring_tail;
    if (t == s->ring_head) return 0;   /* vide */
    mem_barrier();
    *out = s->ring[t];
    mem_barrier();
    s->ring_tail = (t + 1U) & (RING_LEN - 1U);
    return 1;
}

/* --- Statistiques --- */
static inline void stats_reset(volatile core_stats_t *st)
{
    st->steps = st->missed = st->overruns = st->test_err = 0;
    st->lat_min = 0xFFFFFFFFU; st->lat_max = 0; st->exec_max = 0;
    st->lat_sum = 0; st->exec_sum = 0;
}

static inline void stats_update(volatile core_stats_t *st, uint32_t lat, uint32_t exec)
{
    st->steps++;
    if (lat  < st->lat_min)  st->lat_min  = lat;
    if (lat  > st->lat_max)  st->lat_max  = lat;
    if (exec > st->exec_max) st->exec_max = exec;
    st->lat_sum  += lat;
    st->exec_sum += exec;
}

/* Cout d'une lecture AXI vers le FPGA, mesure avec le compteur du FPGA :
 * deux lectures consecutives de TIME_LO -> l'ecart = duree d'une lecture. */
static inline uint32_t measure_axi_read(void)
{
    uint32_t best = 0xFFFFFFFFU;
    for (int i = 0; i < 1000; i++) {
        uint32_t a = sync_rd(SYNC_TIME_LO);
        uint32_t b = sync_rd(SYNC_TIME_LO);
        if (b - a < best) best = b - a;
    }
    return best;
}

#endif /* SYNC_SHARED_H */
