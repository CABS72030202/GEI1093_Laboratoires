#define main a53_main
#include "main.c"
void a53_init(void){ mech_init(&meca); first_step = 1; }
void a53_isr(void){ step_isr(NULL); }
