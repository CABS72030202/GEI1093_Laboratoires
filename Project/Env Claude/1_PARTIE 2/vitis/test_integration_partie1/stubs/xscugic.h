#ifndef XSCUGIC_H
#define XSCUGIC_H
#include <stdint.h>
#define XST_SUCCESS 0
#define XST_FAILURE 1
typedef void (*Xil_InterruptHandler)(void *);
typedef struct { uint32_t CpuBaseAddress; } XScuGic_Config;
typedef struct { int x; } XScuGic;
XScuGic_Config *XScuGic_LookupConfig(uint32_t id);
int XScuGic_CfgInitialize(XScuGic *g, XScuGic_Config *c, uint32_t b);
void XScuGic_SetPriorityTriggerType(XScuGic *g, uint32_t id, uint8_t p, uint8_t t);
int XScuGic_Connect(XScuGic *g, uint32_t id, Xil_InterruptHandler h, void *r);
void XScuGic_Enable(XScuGic *g, uint32_t id);
void XScuGic_InterruptHandler(void *g);
#endif
