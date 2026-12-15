#ifndef XIL_EXCEPTION_H
#define XIL_EXCEPTION_H
#define XIL_EXCEPTION_ID_INT 5U
typedef void (*Xil_ExceptionHandler)(void *);
void Xil_ExceptionInit(void);
void Xil_ExceptionRegisterHandler(unsigned id, Xil_ExceptionHandler h, void *d);
void Xil_ExceptionEnable(void);
#endif
