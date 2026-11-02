/*
 * timing_a53.c - Execution-time measurement on the Cortex-A53
 *
 * See timing_a53.h for the background (why there is no SysTick, which
 * counters are used and the measurement rules).
 */
#include <stdio.h>
#include <inttypes.h>
#include "timing_a53.h"

tim_info_t g_tim;

#if !defined(HOST_TEST)
/* ZynqMP system counter (IOU_SCNTRS block, see UG1087). It feeds the
 * generic timer of every core. psu_init / the FSBL normally start it;
 * tim_init() only starts it itself if it finds it stopped. */
#define IOU_SCNTRS_BASE        0xFF260000UL
#define IOU_SCNTRS_CNTCR       (IOU_SCNTRS_BASE + 0x00UL)  /* bit 0 = enable     */
#define IOU_SCNTRS_BASE_FREQ   (IOU_SCNTRS_BASE + 0x20UL)  /* frequency, in Hz   */

static inline void wr32(uintptr_t a, uint32_t v) { *(volatile uint32_t *)a = v; }
static inline uint32_t rd32(uintptr_t a) { return *(volatile uint32_t *)a; }
#endif

/* Current exception level: bits [3:2] of the CurrentEL register.
 * A Vitis standalone application normally runs at EL3. */
static uint32_t read_current_el(void)
{
#if defined(HOST_TEST)
    return 0;
#else
    uint64_t el;
    __asm__ volatile("mrs %0, CurrentEL" : "=r"(el));
    return (uint32_t)((el >> 2) & 3u);
#endif
}

/* Generic timer frequency, written into CNTFRQ_EL0 by the boot code. */
static uint64_t read_cntfrq(void)
{
    uint64_t f;
    __asm__ volatile("mrs %0, cntfrq_el0" : "=r"(f));
    return f;
}

/* Enables the PMU cycle counter (PMCCNTR_EL0), which is off after reset. */
static void pmu_enable(uint32_t el)
{
#if defined(HOST_TEST)
    (void)el;
#else
    uint64_t v;
    if (el == 3) {
        /* MDCR_EL3.SPME (bit 17): allow the PMU to count in the Secure
         * state. Without it the counter stays at 0 at EL3. */
        __asm__ volatile("mrs %0, mdcr_el3" : "=r"(v));
        v |= (1ULL << 17);
        __asm__ volatile("msr mdcr_el3, %0" :: "r"(v));
    }
    /* PMCCFILTR_EL0 = 0: count cycles at every exception level. */
    __asm__ volatile("msr pmccfiltr_el0, %0" :: "r"(0ULL));
    /* PMCR_EL0 (PMU control register):
     *   E  (bit 0) = 1  enable the PMU counters
     *   C  (bit 2) = 1  reset the cycle counter to 0
     *   D  (bit 3) = 0  count every cycle (1 would count every 64 cycles)
     *   LC (bit 6) = 1  use the full 64 bits (overflow after ~490 years) */
    __asm__ volatile("mrs %0, pmcr_el0" : "=r"(v));
    v |= (1ULL << 0) | (1ULL << 2) | (1ULL << 6);
    v &= ~(1ULL << 3);
    __asm__ volatile("msr pmcr_el0, %0" :: "r"(v));
    /* PMCNTENSET_EL0 bit 31: switch the cycle counter itself on. */
    __asm__ volatile("msr pmcntenset_el0, %0" :: "r"(1ULL << 31));
    __asm__ volatile("isb" ::: "memory");
#endif
}

/* Busy loop of roughly n iterations, used only to let the counters move. */
static void spin(volatile uint32_t n) { while (n--) { __asm__ volatile("" ::: "memory"); } }

/* Measures the CPU frequency: number of PMU cycles during a 10 ms window
 * timed with the generic timer. It should match the APU clock set in the
 * Zynq block of Vivado (about 1200 MHz on the ZUBoard). */
static double measure_cpu_freq(void)
{
    uint64_t window = g_tim.cnt_freq_hz / 100u;   /* 10 ms in timer ticks */
    uint64_t n0 = tim_cnt(), c0 = tim_cyc();
    while ((tim_cnt() - n0) < window) { }
    uint64_t c1 = tim_cyc(), n1 = tim_cnt();
    return (double)(c1 - c0) * (double)g_tim.cnt_freq_hz / (double)(n1 - n0);
}

/* Overhead of an empty measurement (same sequence as TIM_MEASURE with no
 * code inside). The minimum over 1000 tries is kept: that is the cost of
 * the barriers and counter reads themselves, without any disturbance. */
static void calibrate_overhead(void)
{
    uint64_t best_c = UINT64_MAX, best_n = UINT64_MAX;
    for (int i = 0; i < 1000; i++) {
        uint64_t d = tim_irq_save();
        uint64_t n0 = tim_cnt();
        uint64_t c0 = tim_cyc();
        uint64_t c1 = tim_cyc();
        uint64_t n1 = tim_cnt();
        tim_irq_restore(d);
        if (c1 - c0 < best_c) best_c = c1 - c0;
        if (n1 - n0 < best_n) best_n = n1 - n0;
    }
    g_tim.ovh_cyc = best_c;
    g_tim.ovh_cnt = best_n;
}

int tim_init(void)
{
    int rc = 0;
    g_tim.current_el  = read_current_el();
    g_tim.cnt_freq_hz = read_cntfrq();

    /* 1) Generic timer: check that it is counting. */
    uint64_t a = tim_cnt(); spin(10000); uint64_t b = tim_cnt();
#if !defined(HOST_TEST)
    if (a == b && g_tim.current_el == 3) {
        /* System counter stopped: start it (these registers are EL3 only). */
        wr32(IOU_SCNTRS_BASE_FREQ, (uint32_t)g_tim.cnt_freq_hz);
        wr32(IOU_SCNTRS_CNTCR, rd32(IOU_SCNTRS_CNTCR) | 1u);
        a = tim_cnt(); spin(10000); b = tim_cnt();
    }
#endif
    g_tim.cnt_running = (b != a);
    if (!g_tim.cnt_running || g_tim.cnt_freq_hz == 0) rc = -1;

    /* 2) PMU cycle counter: enable it, then check that it is counting. */
    pmu_enable(g_tim.current_el);
    a = tim_cyc(); spin(1000); b = tim_cyc();
    g_tim.pmu_running = (b != a);
    if (!g_tim.pmu_running) rc = -2;

    /* 3) Measured CPU frequency and measurement overhead. */
    g_tim.cpu_freq_hz = (rc == 0) ? measure_cpu_freq() : 0.0;
    calibrate_overhead();
    return rc;
}

/* Console messages are in French (ASCII only, no accents) for the students. */
void tim_print_info(void)
{
    printf("\r\n=== Chronometrage Cortex-A53 ===\r\n");
    printf("Niveau d'exception courant : EL%" PRIu32 "\r\n", g_tim.current_el);
    printf("Compteur generique (CNTPCT) : %s, CNTFRQ = %" PRIu64 " Hz (resolution %.2f ns)\r\n",
           g_tim.cnt_running ? "actif" : "ARRETE", g_tim.cnt_freq_hz,
           g_tim.cnt_freq_hz ? 1e9 / (double)g_tim.cnt_freq_hz : 0.0);
    printf("Compteur de cycles (PMCCNTR) : %s\r\n", g_tim.pmu_running ? "actif" : "INACTIF");
    printf("Frequence CPU mesuree : %.2f MHz (%.2f cycles CPU par tick generique)\r\n",
           g_tim.cpu_freq_hz / 1e6,
           g_tim.cnt_freq_hz ? g_tim.cpu_freq_hz / (double)g_tim.cnt_freq_hz : 0.0);
    printf("Surcout d'une mesure vide : %" PRIu64 " cycles, %" PRIu64 " ticks (soustrait)\r\n",
           g_tim.ovh_cyc, g_tim.ovh_cnt);
}

/* ------------------------------------------------------------------ */
/* Statistics                                                         */
/* ------------------------------------------------------------------ */
void stats_reset(tim_stats_t *s)
{
    s->n = 0; s->min = UINT64_MAX; s->max = 0; s->mean = 0.0; s->m2 = 0.0;
}

/* Welford update: keeps the mean and the sum of squared deviations
 * numerically stable without storing the samples. */
void stats_add(tim_stats_t *s, uint64_t x)
{
    double d;
    s->n++;
    if (x < s->min) s->min = x;
    if (x > s->max) s->max = x;
    d = (double)x - s->mean;
    s->mean += d / (double)s->n;
    s->m2   += d * ((double)x - s->mean);
}

/* Square root with the A53 hardware instruction FSQRT, so the project does
 * not need to link the math library (-lm). */
static double hw_sqrt(double x)
{
    double r;
    __asm__("fsqrt %d0, %d1" : "=w"(r) : "w"(x));
    return r;
}

double stats_std(const tim_stats_t *s)
{
    return (s->n > 1) ? hw_sqrt(s->m2 / (double)(s->n - 1)) : 0.0;
}

/* Column header. The names stay in French to match the lab handout:
 * mesure = measurement, cyc_moy = mean cycles. */
void tim_report_header(void)
{
    printf("%-26s %6s %9s %9s %9s %8s | %10s %10s\r\n",
           "mesure", "N", "cyc_min", "cyc_moy", "cyc_max", "cyc_std",
           "ns(cyc)", "ns(cnt)");
}

/* One result line. ns(cyc) = mean cycles / measured CPU frequency,
 * ns(cnt) = mean timer ticks x timer period. */
void tim_report(const char *tag, const tim_stats_t *cyc, const tim_stats_t *cnt)
{
    double ns_cyc = (g_tim.cpu_freq_hz > 0.0) ? cyc->mean * 1e9 / g_tim.cpu_freq_hz : 0.0;
    double ns_cnt = (g_tim.cnt_freq_hz > 0)   ? cnt->mean * 1e9 / (double)g_tim.cnt_freq_hz : 0.0;
    printf("%-26s %6" PRIu32 " %9" PRIu64 " %9.1f %9" PRIu64 " %8.1f | %10.1f %10.1f\r\n",
           tag, cyc->n, cyc->min, cyc->mean, cyc->max, stats_std(cyc), ns_cyc, ns_cnt);
}
