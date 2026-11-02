/*
 * main.c - Lab 2: sequential, recursive and parallel algorithms on the
 *          Cortex-A53 (ZUBoard 1CG, Vitis standalone application)
 *
 * Vitis project: platform created from the lab .xsa, standalone domain on
 * psu_cortexa53_0, "Empty Application (C)" template. Source files:
 * timing_a53.c/.h, algos.c/.h, mv_data.h, main.c.
 *
 * What the program does:
 *   1. initializes and checks the two counters (see timing_a53.h);
 *   2. for each algorithm, checks the results first, then measures it;
 *   3. each measurement is repeated in three cache conditions:
 *        [chaud] warm caches   (after warm-up runs)
 *        [froid] cold caches   (caches flushed before EACH run)
 *        [sans$] caches disabled
 *
 * Output: PS UART0 through the micro-USB cable, 115200 baud, 8N1. Connect
 * the serial terminal BEFORE starting the program: everything is printed
 * once, at start-up. Messages are in French, ASCII only.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <inttypes.h>
#include "timing_a53.h"
#include "algos.h"
#include "mv_data.h"

/* Cache control comes from the Xilinx BSP (xil_cache.h). For the off-board
 * test build (HOST_TEST, Linux + qemu) these calls are replaced by stubs. */
#if defined(HOST_TEST)
static void Xil_DCacheFlush(void) {}
static void Xil_ICacheInvalidate(void) {}
static void Xil_DCacheDisable(void) {}
static void Xil_ICacheDisable(void) {}
static void Xil_DCacheEnable(void) {}
static void Xil_ICacheEnable(void) {}
#else
#include "xil_cache.h"
#endif

/* ------------------------------------------------------------------ */
/* Measurement campaign parameters                                    */
/* ------------------------------------------------------------------ */
#define N_WARMUP        10      /* warm-up runs, not measured                 */
#define N_RUNS_WARM   1000      /* runs with warm caches                      */
#define N_RUNS_COLD     50      /* runs with caches flushed before EACH run   */
#define N_RUNS_NOCACHE  50      /* runs with L1/L2 caches disabled            */
#define DIV_NVEC      4096      /* random (A,B) pairs for the division tests  */
#define DIV_BATCH     1024      /* back-to-back divisions for the throughput  */

/* "volatile" inputs and outputs: the compiler must really read the inputs
 * and write the results, so at -O2 it can neither compute the answer at
 * compile time nor delete the code being measured. */
static volatile uint32_t g_fib_n_list[] = { 10, 20, 40, 69 };
static volatile uint32_t g_nr_iters = 2;
static volatile uint64_t g_sink64;
static volatile uint32_t g_sink32;
static volatile float    g_sinkf;

static uint32_t div_a[DIV_NVEC], div_b[DIV_NVEC];
static uint64_t fib_buf[96];
static mv_acc_t mv_y[MV_N] __attribute__((aligned(64)));
static mv_in_t  mv_x[MV_N] __attribute__((aligned(64)));

/* ------------------------------------------------------------------ */
/* BENCH(name, CODE): measures CODE in the three cache conditions and   */
/* prints one result line for each.                                   */
/* ------------------------------------------------------------------ */
#define BENCH(TAG, CODE)                                                    \
    do {                                                                    \
        tim_stats_t sc, sn;                                                 \
        char _t[40];                                                        \
        /* (a) warm caches: warm up first, then measure                 */  \
        for (int _w = 0; _w < N_WARMUP; _w++) { CODE; }                     \
        stats_reset(&sc); stats_reset(&sn);                                 \
        for (int _r = 0; _r < N_RUNS_WARM; _r++) TIM_MEASURE(&sc, &sn, CODE);\
        snprintf(_t, sizeof _t, "%s [chaud]", TAG); tim_report(_t, &sc, &sn);\
        /* (b) cold caches: flush data, invalidate instructions each run */ \
        stats_reset(&sc); stats_reset(&sn);                                 \
        for (int _r = 0; _r < N_RUNS_COLD; _r++) {                          \
            Xil_DCacheFlush(); Xil_ICacheInvalidate();                      \
            TIM_MEASURE(&sc, &sn, CODE);                                    \
        }                                                                   \
        snprintf(_t, sizeof _t, "%s [froid]", TAG); tim_report(_t, &sc, &sn);\
        /* (c) caches disabled, re-enabled at the end                   */  \
        Xil_DCacheDisable(); Xil_ICacheDisable();                           \
        stats_reset(&sc); stats_reset(&sn);                                 \
        for (int _r = 0; _r < N_RUNS_NOCACHE; _r++) TIM_MEASURE(&sc, &sn, CODE);\
        Xil_ICacheEnable(); Xil_DCacheEnable();                             \
        snprintf(_t, sizeof _t, "%s [sans$]", TAG); tim_report(_t, &sc, &sn);\
    } while (0)

/* xorshift32 pseudo-random generator: same sequence on every run, so the
 * division test vectors are reproducible. */
static uint32_t rng_state = 0x12345678u;
static uint32_t rng32(void)
{
    uint32_t x = rng_state;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    return rng_state = x;
}

/* ================================================================== */
/* 1) Fibonacci: check F(20) and the recurrence up to F(69), then time */
/*    n = 10, 20, 40, 69 (69 = largest term that fits in 48 bits).      */
/* ================================================================== */
static int test_fibonacci(void)
{
    int err = 0;
    printf("\r\n--- 1) Algorithme sequentiel : Fibonacci ---\r\n");

    /* Functional check before timing anything */
    if (fib_iter(20) != 6765u || fib_rec(20) != 6765u) err++;
    fib_series(fib_buf, 70);
    for (uint32_t i = 2; i < 70; i++)
        if (fib_buf[i] != fib_buf[i - 1] + fib_buf[i - 2]) err++;
    printf("Verification : %s  (F(20)=%" PRIu64 ", F(69)=%" PRIu64
           ", F(69) sur 48 bits=%" PRIu64 ")\r\n",
           err ? "ECHEC" : "OK", fib_iter(20), fib_iter(69), fib_iter(69) & FIB_P48_MASK);

    tim_report_header();
    for (unsigned k = 0; k < sizeof g_fib_n_list / sizeof g_fib_n_list[0]; k++) {
        uint32_t n = g_fib_n_list[k];
        char tag[24];
        snprintf(tag, sizeof tag, "fib_iter n=%" PRIu32, n);
        BENCH(tag, g_sink64 = fib_iter(n));
        snprintf(tag, sizeof tag, "fib_series n=%" PRIu32, n);
        BENCH(tag, fib_series(fib_buf, n));
    }
    /* Bonus, complexity: naive recursive version, cost O(phi^n) */
    {
        volatile uint32_t n = 20;
        BENCH("fib_rec n=20", g_sink64 = fib_rec(n));
    }
    return err;
}

/* ================================================================== */
/* 2) Division: accuracy for 0 to 3 iterations, then latency of each   */
/*    variant (Newton-Raphson, UDIV, FDIV) and throughput.              */
/* ================================================================== */
static int test_division(void)
{
    int err = 0;
    printf("\r\n--- 2) Algorithme recursif : division Q16.16 Newton-Raphson ---\r\n");
    nr_lut_init();   /* seed ROM, filled before any timing */

    /* Test vectors spread over the whole Q16.16 range (random shifts) */
    for (int i = 0; i < DIV_NVEC; i++) {
        div_a[i] = rng32() >> (rng32() % 31u);
        div_b[i] = (rng32() >> (rng32() % 31u)) | 1u;
    }

    /* Accuracy versus number of iterations, against the exact result */
    printf("iter | err_max (LSB) | err_rel_max (Q>=1) | saturees\r\n");
    for (uint32_t it = 0; it <= 3; it++) {
        uint64_t emax = 0; double rmax = 0.0; int nsat = 0;
        for (int i = 0; i < DIV_NVEC; i++) {
            uint32_t ref = div_ref_q16_round(div_a[i], div_b[i]);
            if (ref == UINT32_MAX) { nsat++; continue; }
            uint32_t q = div_nr_q16(div_a[i], div_b[i], it);
            uint64_t e = (q > ref) ? (uint64_t)(q - ref) : (uint64_t)(ref - q);
            /* relative error only for Q >= 1.0; below that it is dominated
             * by the 1-LSB quantization of the Q16.16 format */
            double r = (ref >= 65536u) ? (double)e / (double)ref : 0.0;
            if (e > emax) emax = e;
            if (r > rmax) rmax = r;
        }
        printf("  %" PRIu32 "  | %13" PRIu64 " | %17.3e | %d\r\n", it, emax, rmax, nsat);
        if (it == 2 && emax > 4u) err++;   /* pass criterion: <= 4 LSB after 2 iterations */
    }
    printf("Verification (2 iterations, <= 4 LSB) : %s\r\n", err ? "ECHEC" : "OK");

    tim_report_header();
    /* Latency: one division per measurement, a different (A,B) pair each time */
    {
        int idx = 0;
        for (uint32_t it = 0; it <= 3; it++) {
            char tag[24];
            snprintf(tag, sizeof tag, "div_nr it=%" PRIu32, it);
            g_nr_iters = it;
            BENCH(tag, (g_sink32 = div_nr_q16(div_a[idx], div_b[idx], g_nr_iters),
                        idx = (idx + 1) & (DIV_NVEC - 1)));
        }
        BENCH("div_hw (UDIV)", (g_sink32 = div_hw_q16(div_a[idx], div_b[idx]),
                                idx = (idx + 1) & (DIV_NVEC - 1)));
        BENCH("div_fp32 (FDIV)", (g_sinkf = div_fp32((float)div_a[idx], (float)div_b[idx]),
                                  idx = (idx + 1) & (DIV_NVEC - 1)));
    }
    /* Throughput: DIV_BATCH divisions back to back, total time / DIV_BATCH.
     * Compare with an FPGA pipeline that accepts one division per cycle. */
    {
        tim_stats_t sc, sn;
        stats_reset(&sc); stats_reset(&sn);
        g_nr_iters = 2;
        for (int r = 0; r < 20; r++) {
            TIM_MEASURE(&sc, &sn, {
                uint32_t acc = 0;
                for (int i = 0; i < DIV_BATCH; i++)
                    acc += div_nr_q16(div_a[i], div_b[i], g_nr_iters);
                g_sink32 = acc;
            });
        }
        printf("Debit div_nr it=2 : %.2f cycles/division (moyenne sur %d divisions)\r\n",
               sc.mean / DIV_BATCH, DIV_BATCH);
    }
    return err;
}

/* ================================================================== */
/* 3) Matrix-vector: the three variants must give identical results    */
/*    for every multiplexer value, then each variant is timed.          */
/* ================================================================== */
static int test_matvec(void)
{
    int err = 0;
    mv_acc_t yr[MV_N], yc[MV_N];
    printf("\r\n--- 3) Algorithme parallele : produit matrice 16x16 x vecteur ---\r\n");
#if MV_DATA_IS_PLACEHOLDER
    printf("(donnees de test : remplacer mv_data.h par les donnees du fichier .mat)\r\n");
#endif
    for (int v = 0; v < MV_X_NVALUES; v++) {
        for (int j = 0; j < MV_N; j++) mv_x[j] = MV_X_VALUES[v];
        mv_rowwise(MV_A_COL, mv_x, yr);
        mv_colwise(MV_A_COL, mv_x, yc);
        if (memcmp(yr, yc, sizeof yr)) err++;
#if defined(__ARM_NEON)
        mv_neon(MV_A_COL, mv_x, mv_y);
        if (memcmp(yr, mv_y, sizeof yr)) err++;
#endif
        printf("x = %" PRId32 " : y = [", (int32_t)MV_X_VALUES[v]);
        for (int i = 0; i < MV_N; i++) printf("%" PRId64 "%s", (int64_t)yr[i], i < MV_N - 1 ? " " : "]\r\n");
    }
    printf("Verification (3 variantes identiques) : %s\r\n", err ? "ECHEC" : "OK");

    for (int j = 0; j < MV_N; j++) mv_x[j] = MV_X_VALUES[0];
    tim_report_header();
    BENCH("mv ligne (pas de 16)", mv_rowwise(MV_A_COL, mv_x, mv_y));
    BENCH("mv colonne (contigu)", mv_colwise(MV_A_COL, mv_x, mv_y));
#if defined(__ARM_NEON)
    BENCH("mv NEON (SIMD)", mv_neon(MV_A_COL, mv_x, mv_y));
#endif
    return err;
}

/* ================================================================== */
int main(void)
{
    int err = 0;
    printf("\r\n\r\n#### GEI - Laboratoire 2 : Cortex-A53 (ZUBoard 1CG) ####\r\n");
#if defined(__OPTIMIZE__)
    printf("Compilation optimisee (-O1 ou plus)\r\n");
#else
    printf("Compilation sans optimisation (-O0)\r\n");
#endif

    /* The timing results are meaningless if a counter does not run. */
    if (tim_init() != 0) {
        tim_print_info();
        printf("ERREUR : compteurs inaccessibles, mesures invalides.\r\n");
        return -1;
    }
    tim_print_info();
    printf("Colonnes : cycles CPU (PMCCNTR, surcout soustrait) ; ns(cyc) = cycles/f_CPU ;"
           " ns(cnt) = ticks CNTPCT x periode.\r\n");
    printf("[chaud] = caches chauds, [froid] = caches vides avant chaque mesure, [sans$] = caches desactives\r\n");

    err += test_fibonacci();
    err += test_division();
    err += test_matvec();

    printf("\r\n#### Fin : %s ####\r\n", err ? "ERREURS DETECTEES" : "toutes les verifications OK");
    return err;
}
