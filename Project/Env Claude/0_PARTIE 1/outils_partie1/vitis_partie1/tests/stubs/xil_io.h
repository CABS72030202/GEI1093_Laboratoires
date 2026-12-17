/* Bouchon minimal pour compiler sur PC (tests et cppcheck), pas pour la carte. */
#ifndef XIL_IO_H
#define XIL_IO_H
#include <stdint.h>
typedef uintptr_t UINTPTR;
uint32_t Xil_In32(UINTPTR a);
void Xil_Out32(UINTPTR a, uint32_t v);
#endif
