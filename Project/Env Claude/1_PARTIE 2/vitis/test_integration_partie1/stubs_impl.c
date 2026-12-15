#include <stddef.h>
#include "xscugic.h"
#include "xil_exception.h"
static XScuGic_Config c;
XScuGic_Config *XScuGic_LookupConfig(uint32_t id){(void)id;return &c;}
int XScuGic_CfgInitialize(XScuGic *g, XScuGic_Config *k, uint32_t b){(void)g;(void)k;(void)b;return 0;}
void XScuGic_SetPriorityTriggerType(XScuGic *g, uint32_t id, uint8_t p, uint8_t t){(void)g;(void)id;(void)p;(void)t;}
int XScuGic_Connect(XScuGic *g, uint32_t id, Xil_InterruptHandler h, void *r){(void)g;(void)id;(void)h;(void)r;return 0;}
void XScuGic_Enable(XScuGic *g, uint32_t id){(void)g;(void)id;}
void XScuGic_InterruptHandler(void *g){(void)g;}
void Xil_ExceptionInit(void){}
void Xil_ExceptionRegisterHandler(unsigned id, Xil_ExceptionHandler h, void *d){(void)id;(void)h;(void)d;}
void Xil_ExceptionEnable(void){}
void Xil_SetTlbAttributes(unsigned long a, unsigned long attr){(void)a;(void)attr;}
unsigned Xil_SetMPURegion(unsigned long a, unsigned long s, unsigned attr){(void)a;(void)s;(void)attr;return 0;}
