/*
 * mv_data.h - Data for the 16x16 matrix-vector product
 *
 * >>> REPLACE these placeholder values with the data of the lab .mat file.
 *     tools/export_mv_header.m generates this file from MATLAB.
 *
 * Storage convention: the matrix is stored BY COLUMNS, as in the lab data
 * file and in the ROMs of the FPGA model:
 *     MV_A_COL[j][i] = A(i+1, j+1)   (C indices: row i, column j)
 * so each line of the initializer below is one MATLAB column.
 *
 * Placeholder: deterministic test matrix
 *     A(i,j) = (i+1) - 2(j+1) + 3*((i*j) mod 5)
 */
#ifndef MV_DATA_H
#define MV_DATA_H

#include "algos.h"

/* 1 = placeholder data (main.c prints a reminder), 0 = real lab data */
#define MV_DATA_IS_PLACEHOLDER 1

static const mv_in_t MV_A_COL[MV_N][MV_N] __attribute__((aligned(64))) = {
#define E(i, j) ((mv_in_t)(((i) + 1) - 2 * ((j) + 1) + 3 * (((i) * (j)) % 5)))
#define COL(j) { E(0,j),E(1,j),E(2,j),E(3,j),E(4,j),E(5,j),E(6,j),E(7,j), \
                 E(8,j),E(9,j),E(10,j),E(11,j),E(12,j),E(13,j),E(14,j),E(15,j) }
    COL(0), COL(1), COL(2),  COL(3),  COL(4),  COL(5),  COL(6),  COL(7),
    COL(8), COL(9), COL(10), COL(11), COL(12), COL(13), COL(14), COL(15)
#undef COL
#undef E
};

/* Values selected by the multiplexer of the FPGA model. As in the model,
 * all 16 components of x take the same value. */
static const mv_in_t MV_X_VALUES[] = { 1, 2, -3, 100 };
#define MV_X_NVALUES ((int)(sizeof(MV_X_VALUES) / sizeof(MV_X_VALUES[0])))

#endif /* MV_DATA_H */
