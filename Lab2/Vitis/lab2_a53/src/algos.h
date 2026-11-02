/*
 * algos.h - The three algorithms of Lab 2, Cortex-A53 version
 *
 *   1) Sequential : Fibonacci sequence
 *   2) Recursive  : Q16.16 division by Newton-Raphson, seeded by an 11-bit ROM
 *   3) Parallel   : 16x16 matrix times 16x1 vector
 *
 * The same algorithms are implemented on the FPGA (Model Composer) so that
 * results and latencies can be compared one to one.
 */
#ifndef ALGOS_H
#define ALGOS_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* ---------- 1) Fibonacci ------------------------------------------- */
/* F(0) = 0, F(1) = 1, F(n) = F(n-1) + F(n-2).
 * The DSP48E2 slice of the UltraScale+ has a 48-bit accumulator (P port).
 * To compare bit for bit with the FPGA, mask the C result with
 * FIB_P48_MASK. F(69) is the largest term that fits in 48 bits signed. */
#define FIB_P48_MASK  ((uint64_t)((1ULL << 48) - 1ULL))

uint64_t fib_iter(uint32_t n);                       /* returns F(n)              */
void     fib_series(uint64_t *out, uint32_t n);      /* writes F(0) .. F(n-1)     */
uint64_t fib_rec(uint32_t n);                        /* naive recursion, O(phi^n) */

/* ---------- 2) Newton-Raphson division, Q16.16 ---------------------- */
/* Number format: unsigned 32 bits with 16 fractional bits (Q16.16).
 * The reciprocal X ~ 1/b_normalized is kept in Q2.30 during the iterations.
 * The seed X0 comes from a ROM indexed by 11 bits of the normalized divisor,
 * exactly like the ROM of the FPGA model. */
#define NR_LUT_BITS   11u                    /* ROM address width        */
#define NR_LUT_SIZE   (1u << NR_LUT_BITS)    /* 2048 entries of 32 bits  */

void     nr_lut_init(void);                          /* fills the ROM (not timed)       */
extern uint32_t nr_lut[NR_LUT_SIZE];                 /* ROM content: 1/m in Q2.30       */
uint32_t div_nr_q16(uint32_t a, uint32_t b, uint32_t iters);  /* a/b by Newton-Raphson  */
uint32_t div_hw_q16(uint32_t a, uint32_t b);         /* reference: A53 UDIV instruction */
uint32_t div_ref_q16_round(uint32_t a, uint32_t b);  /* exact, rounded (error checks)   */
float    div_fp32(float a, float b);                 /* single-precision FPU (FDIV)     */

/* ---------- 3) Matrix-vector product 16x16 -------------------------- */
#define MV_N 16
typedef int32_t mv_in_t;    /* element type: adapt to the data of the .mat file */
typedef int64_t mv_acc_t;   /* wide accumulator: 16 products cannot overflow    */

/* The matrix is stored BY COLUMNS, as in the lab data file and in the ROMs
 * of the FPGA model: A_col[j][i] = element at row i, column j. */
void mv_rowwise(const mv_in_t A_col[MV_N][MV_N], const mv_in_t x[MV_N], mv_acc_t y[MV_N]);
void mv_colwise(const mv_in_t A_col[MV_N][MV_N], const mv_in_t x[MV_N], mv_acc_t y[MV_N]);
#if defined(__ARM_NEON)
void mv_neon   (const mv_in_t A_col[MV_N][MV_N], const mv_in_t x[MV_N], mv_acc_t y[MV_N]);
#endif

#ifdef __cplusplus
}
#endif
#endif /* ALGOS_H */
