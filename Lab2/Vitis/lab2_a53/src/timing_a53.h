/*
 * timing_a53.h - Execution-time measurement on the Cortex-A53
 *
 * GEI-1093, Lab 2 : Cortex-A53 versus UltraScale+ FPGA (ZUBoard 1CG, Zynq UltraScale+)
 *
 * WHY NOT SYSTICK?
 *   SysTick is a peripheral of the Cortex-M family (microcontrollers). The
 *   Cortex-A53 is an ARMv8-A application processor and has no SysTick.
 *   Instead, it provides two 64-bit counters that are read with the "mrs"
 *   instruction (move from system register):
 *
 *   1) Generic timer, physical count (CNTPCT_EL0)
 *      - Driven by a fixed clock (TIMESTAMP_REF, 100 MHz on the ZUBoard),
 *        independent of the CPU frequency. Resolution: 10 ns.
 *      - Its frequency is published in CNTFRQ_EL0 (written by the boot code).
 *      - It only counts once the system counter (IOU_SCNTRS) is enabled,
 *        which psu_init / the FSBL normally do.
 *      - Readable at EL3 and EL1. At EL0 (Linux user space) only if the
 *        kernel sets CNTKCTL_EL1.EL0PCTEN.
 *
 *   2) PMU cycle counter (PMCCNTR_EL0)
 *      - Counts real CPU clock cycles (about 1.2 GHz): resolution < 1 ns.
 *      - DISABLED after reset. Software must set PMCR_EL0.E = 1 and
 *        PMCNTENSET_EL0 bit 31 = 1 (see pmu_enable() in timing_a53.c).
 *      - In the Secure state (EL3, the default for a Vitis standalone
 *        application) MDCR_EL3.SPME must also be set.
 *      - Readable at EL3 and EL1. At EL0 only if PMUSERENR_EL0.EN = 1,
 *        which is why this lab uses a standalone (bare-metal) application
 *        rather than Linux.
 *
 * MEASUREMENT RULES APPLIED HERE
 *   - Every counter read is preceded by an ISB (instruction synchronization
 *     barrier) so the CPU cannot execute the read before or after the code
 *     being measured (the A53 can reorder instructions).
 *   - IRQ and FIQ are masked during each measurement.
 *   - The cost of an empty measurement is calibrated once and subtracted.
 *   - Results are accumulated as statistics (min, mean, max, std) because
 *     the execution time on a cached processor varies from run to run.
 */
#ifndef TIMING_A53_H
#define TIMING_A53_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* ------------------------------------------------------------------ */
/* Raw counter reads                                                  */
/* ------------------------------------------------------------------ */
#if defined(HOST_TEST)
/* Off-board test build (Linux + qemu-aarch64). A Linux program runs at
 * EL0 and may not read CNTPCT_EL0 or the PMU, so both functions use the
 * virtual count CNTVCT_EL0, which Linux allows. Timings are meaningless
 * in this mode; it is only used to check that the algorithms are right. */
static inline uint64_t tim_cnt(void)
{
    uint64_t v;
    __asm__ volatile("isb\n\tmrs %0, cntvct_el0" : "=r"(v) :: "memory");
    return v;
}
static inline uint64_t tim_cyc(void) { return tim_cnt(); }
#else
/* Generic timer: ticks of the fixed 100 MHz timestamp clock. */
static inline uint64_t tim_cnt(void)
{
    uint64_t v;
    __asm__ volatile("isb\n\tmrs %0, cntpct_el0" : "=r"(v) :: "memory");
    return v;
}
/* PMU cycle counter: CPU clock cycles. */
static inline uint64_t tim_cyc(void)
{
    uint64_t v;
    __asm__ volatile("isb\n\tmrs %0, pmccntr_el0" : "=r"(v) :: "memory");
    return v;
}
#endif

/* ------------------------------------------------------------------ */
/* Initialization and platform information                            */
/* ------------------------------------------------------------------ */
typedef struct {
    uint32_t current_el;     /* current exception level (0..3)                */
    uint64_t cnt_freq_hz;    /* generic timer frequency, from CNTFRQ_EL0      */
    double   cpu_freq_hz;    /* CPU frequency MEASURED as PMU cycles / time   */
    uint64_t ovh_cyc;        /* cost of an empty measurement, in CPU cycles   */
    uint64_t ovh_cnt;        /* cost of an empty measurement, in timer ticks  */
    int      cnt_running;    /* 1 if the generic timer is counting            */
    int      pmu_running;    /* 1 if the cycle counter is counting            */
} tim_info_t;

extern tim_info_t g_tim;

/* Enables the PMU cycle counter, checks that the generic timer runs,
 * measures the CPU frequency and calibrates the measurement overhead.
 * Returns 0 on success, a negative value if a counter is not usable. */
int  tim_init(void);

/* Prints the information gathered by tim_init() on the UART. */
void tim_print_info(void);

/* Masks IRQ and FIQ (DAIF.I and DAIF.F) and returns the previous state,
 * so that no interrupt handler runs inside a measurement. */
static inline uint64_t tim_irq_save(void)
{
    uint64_t daif = 0;
#if !defined(HOST_TEST)   /* DAIF cannot be accessed at EL0 under Linux */
    __asm__ volatile("mrs %0, daif" : "=r"(daif));
    __asm__ volatile("msr daifset, #3" ::: "memory");
#endif
    return daif;
}

/* Restores the interrupt mask saved by tim_irq_save(). */
static inline void tim_irq_restore(uint64_t daif)
{
#if !defined(HOST_TEST)
    __asm__ volatile("msr daif, %0" :: "r"(daif) : "memory");
#else
    (void)daif;
#endif
}

/* ------------------------------------------------------------------ */
/* Running statistics (Welford's algorithm: one pass, no sample array) */
/* ------------------------------------------------------------------ */
typedef struct {
    uint32_t n;              /* number of samples                          */
    uint64_t min, max;       /* extreme values (max = observed worst case) */
    double   mean, m2;       /* running mean and sum of squared deviations */
} tim_stats_t;

void   stats_reset(tim_stats_t *s);
void   stats_add(tim_stats_t *s, uint64_t x);
double stats_std(const tim_stats_t *s);   /* sample standard deviation */

/* Prints the column header, then one result line per measurement:
 * N, min / mean / max / std in CPU cycles, then the mean time in ns
 * computed two ways (from the cycle counter and from the generic timer).
 * The two ns values should agree; if they do not, one counter is wrong. */
void tim_report_header(void);
void tim_report(const char *tag, const tim_stats_t *cyc, const tim_stats_t *cnt);

/* ------------------------------------------------------------------ */
/* TIM_MEASURE(stats_cycles, stats_ticks, CODE)                       */
/*   Runs CODE once and adds its duration to the two statistics:      */
/*   1. mask interrupts                                               */
/*   2. read the generic timer, then the cycle counter                */
/*   3. run CODE                                                      */
/*   4. read the cycle counter, then the generic timer                */
/*   5. restore interrupts and subtract the calibrated overhead       */
/* ------------------------------------------------------------------ */
#define TIM_MEASURE(SC_CYC, SC_CNT, CODE)                                   \
    do {                                                                    \
        uint64_t _d = tim_irq_save();                                       \
        uint64_t _n0 = tim_cnt();                                           \
        uint64_t _c0 = tim_cyc();                                           \
        CODE;                                                               \
        uint64_t _c1 = tim_cyc();                                           \
        uint64_t _n1 = tim_cnt();                                           \
        tim_irq_restore(_d);                                                \
        uint64_t _dc = _c1 - _c0, _dn = _n1 - _n0;                          \
        _dc = (_dc > g_tim.ovh_cyc) ? _dc - g_tim.ovh_cyc : 0;              \
        _dn = (_dn > g_tim.ovh_cnt) ? _dn - g_tim.ovh_cnt : 0;              \
        stats_add((SC_CYC), _dc);                                           \
        stats_add((SC_CNT), _dn);                                           \
    } while (0)

#ifdef __cplusplus
}
#endif
#endif /* TIMING_A53_H */
