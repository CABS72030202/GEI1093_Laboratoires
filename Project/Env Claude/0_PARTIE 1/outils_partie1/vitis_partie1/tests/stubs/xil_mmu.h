#ifndef XIL_MMU_H
#define XIL_MMU_H
#include "xil_io.h"
#define NORM_NONCACHE (0x401UL)
void Xil_SetTlbAttributes(UINTPTR a, uint64_t attr);
#endif
