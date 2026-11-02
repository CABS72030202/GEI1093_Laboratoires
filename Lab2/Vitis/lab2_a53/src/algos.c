/*
 * algos.c - The three algorithms of Lab 2, Cortex-A53 version
 *
 * Every function that is timed is marked noinline. Otherwise, at -O2, the
 * compiler could merge it into the measuring code, compute part of it at
 * compile time, or move it outside the two counter reads.
 */
#include "algos.h"
#if defined(__ARM_NEON)
#include <arm_neon.h>
#endif

#define NOINLINE __attribute__((noinline))

/* ================================================================== */
/* 1) Fibonacci - sequential algorithm                                */
/* ================================================================== */

/* Each iteration depends on the previous one: one addition per term,
 * which cannot be parallelized. This is the C equivalent of the DSP48
 * used as an accumulator (P <= P + C) on the FPGA. */
NOINLINE uint64_t fib_iter(uint32_t n)
{
    uint64_t a = 0, b = 1;               /* F(0), F(1) */
    for (uint32_t i = 0; i < n; i++) {
        uint64_t t = a + b;
        a = b;
        b = t;
    }
    return a;                            /* F(n) */
}

/* Same loop, but every term is stored: adds one memory write per term. */
NOINLINE void fib_series(uint64_t *out, uint32_t n)
{
    uint64_t a = 0, b = 1;
    for (uint32_t i = 0; i < n; i++) {
        out[i] = a;
        uint64_t t = a + b;
        a = b;
        b = t;
    }
}

/* Bonus, to discuss algorithmic complexity: the textbook recursive version
 * recomputes the same terms again and again, so its cost grows like phi^n
 * (about 1.618^n) instead of n. */
NOINLINE uint64_t fib_rec(uint32_t n)
{
    return (n < 2u) ? n : fib_rec(n - 1u) + fib_rec(n - 2u);
}

/* ================================================================== */
/* 2) Q16.16 division by Newton-Raphson - recursive (iterative)       */
/*                                                                    */
/*   Q = A / B = A * (1/B), so only 1/B is needed.                    */
/*                                                                    */
/*   Step 1, normalize: lz = number of leading zeros of B,            */
/*           Bn = B << lz, so bn = Bn / 2^32 lies in [0.5, 1)          */
/*           and 1/B = (1/bn) * 2^(lz - 16) for a Q16.16 input.        */
/*   Step 2, seed: X0 = ROM[11 bits that follow the leading 1 of Bn]   */
/*   Step 3, iterate: X(k+1) = X(k) * (2 - bn * X(k))                  */
/*           Each iteration doubles the number of correct bits.        */
/*   Step 4, result: Q = (A * X) >> (46 - lz), rounded and saturated   */
/* ================================================================== */
uint32_t nr_lut[NR_LUT_SIZE];

/* Fills the seed ROM. Entry i covers the interval of bn values
 * [0.5 + i/4096, 0.5 + (i+1)/4096); it stores 1/m, where m is the middle
 * of that interval, in Q2.30. The MATLAB script tools/export_nr_rom.m
 * produces the same table for the FPGA ROM. */
void nr_lut_init(void)
{
    for (uint32_t i = 0; i < NR_LUT_SIZE; i++) {
        double m  = 0.5 + ((double)i + 0.5) / (double)(2u * NR_LUT_SIZE);
        double x0 = (1.0 / m) * (double)(1u << 30);           /* Q2.30 */
        nr_lut[i] = (uint32_t)(x0 + 0.5);
    }
}

NOINLINE uint32_t div_nr_q16(uint32_t a, uint32_t b, uint32_t iters)
{
    if (b == 0u) return UINT32_MAX;                        /* divide by zero: saturate */

    uint32_t lz = (uint32_t)__builtin_clz(b);              /* CLZ instruction           */
    uint32_t bn = b << lz;                                 /* Q0.32, bit 31 is set      */
    uint32_t idx = (bn >> (31u - NR_LUT_BITS)) & (NR_LUT_SIZE - 1u);
    uint32_t x = nr_lut[idx];                              /* seed X0, Q2.30            */

    for (uint32_t k = 0; k < iters; k++) {
        /* 2 multiplications + 1 subtraction, as on the FPGA */
        uint32_t t = (uint32_t)(((uint64_t)bn * x) >> 32);     /* bn * X      (Q2.30) */
        uint32_t e = (2u << 30) - t;                           /* 2 - bn * X  (Q2.30) */
        x = (uint32_t)(((uint64_t)x * e) >> 30);               /* X * (2 - bn * X)    */
    }

    uint32_t s = 46u - lz;                                  /* final shift, 15..46     */
    uint64_t p = (uint64_t)a * x;                           /* fits in 63 bits         */
    uint64_t q = (p + (1ULL << (s - 1u))) >> s;             /* round to nearest        */
    return (q > UINT32_MAX) ? UINT32_MAX : (uint32_t)q;     /* saturate to 32 bits     */
}

/* Reference: unlike most microcontrollers and the FPGA, the A53 has a
 * hardware integer divider (UDIV, 64 bits). Truncated result. */
NOINLINE uint32_t div_hw_q16(uint32_t a, uint32_t b)
{
    if (b == 0u) return UINT32_MAX;
    uint64_t q = ((uint64_t)a << 16) / b;
    return (q > UINT32_MAX) ? UINT32_MAX : (uint32_t)q;
}

/* Exact result rounded to nearest: used only to measure the error of
 * div_nr_q16, never timed. */
uint32_t div_ref_q16_round(uint32_t a, uint32_t b)
{
    if (b == 0u) return UINT32_MAX;
    uint64_t q = (((uint64_t)a << 16) + (b >> 1)) / b;
    return (q > UINT32_MAX) ? UINT32_MAX : (uint32_t)q;
}

/* Floating-point reference: one FDIV instruction on the A53 FPU. */
NOINLINE float div_fp32(float a, float b)
{
    return a / b;
}

/* ================================================================== */
/* 3) 16x16 matrix-vector product - parallel algorithm                */
/*    The matrix is stored by columns: A_col[j][i] = A(row i, col j). */
/* ================================================================== */

/* Row by row: y(i) = sum over j of A(i,j) * x(j).
 * With column storage, consecutive j are 16 elements apart in memory
 * (stride of 64 bytes), which is less cache friendly. */
NOINLINE void mv_rowwise(const mv_in_t A_col[MV_N][MV_N], const mv_in_t x[MV_N], mv_acc_t y[MV_N])
{
    for (int i = 0; i < MV_N; i++) {
        mv_acc_t acc = 0;
        for (int j = 0; j < MV_N; j++)
            acc += (mv_acc_t)A_col[j][i] * x[j];
        y[i] = acc;
    }
}

/* Column by column: y += A(:,j) * x(j) for j = 0..15.
 * Memory is read contiguously. This is the same order as the FPGA
 * design, which reads one column of the ROM per clock cycle. */
NOINLINE void mv_colwise(const mv_in_t A_col[MV_N][MV_N], const mv_in_t x[MV_N], mv_acc_t y[MV_N])
{
    for (int i = 0; i < MV_N; i++) y[i] = 0;
    for (int j = 0; j < MV_N; j++) {
        mv_acc_t xj = x[j];
        for (int i = 0; i < MV_N; i++)
            y[i] += (mv_acc_t)A_col[j][i] * xj;
    }
}

#if defined(__ARM_NEON)
/* NEON SIMD version: the 16 rows are processed in parallel, 2 per 128-bit
 * register (64-bit accumulators), in 8 registers a0..a7.
 * vmlal_n_s32 / vmlal_high_n_s32: multiply the low / high two 32-bit lanes
 * by the scalar x(j) and accumulate into 64-bit lanes.
 * This is the processor's own form of data parallelism; compare it with
 * the spatial parallelism of the FPGA. */
NOINLINE void mv_neon(const mv_in_t A_col[MV_N][MV_N], const mv_in_t x[MV_N], mv_acc_t y[MV_N])
{
    int64x2_t a0 = vdupq_n_s64(0), a1 = a0, a2 = a0, a3 = a0,
              a4 = a0, a5 = a0, a6 = a0, a7 = a0;
    for (int j = 0; j < MV_N; j++) {
        const int32_t *c = A_col[j];                        /* column j        */
        int32_t xj = x[j];
        int32x4_t v0 = vld1q_s32(c + 0),  v1 = vld1q_s32(c + 4),   /* rows 0-7   */
                  v2 = vld1q_s32(c + 8),  v3 = vld1q_s32(c + 12);  /* rows 8-15  */
        a0 = vmlal_n_s32(a0, vget_low_s32(v0), xj);  a1 = vmlal_high_n_s32(a1, v0, xj);
        a2 = vmlal_n_s32(a2, vget_low_s32(v1), xj);  a3 = vmlal_high_n_s32(a3, v1, xj);
        a4 = vmlal_n_s32(a4, vget_low_s32(v2), xj);  a5 = vmlal_high_n_s32(a5, v2, xj);
        a6 = vmlal_n_s32(a6, vget_low_s32(v3), xj);  a7 = vmlal_high_n_s32(a7, v3, xj);
    }
    vst1q_s64(y + 0,  a0); vst1q_s64(y + 2,  a1);
    vst1q_s64(y + 4,  a2); vst1q_s64(y + 6,  a3);
    vst1q_s64(y + 8,  a4); vst1q_s64(y + 10, a5);
    vst1q_s64(y + 12, a6); vst1q_s64(y + 14, a7);
}
#endif
