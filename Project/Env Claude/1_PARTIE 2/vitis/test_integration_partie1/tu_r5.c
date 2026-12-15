#define main r5_main
#include "main.c"
void r5_init(void){
    ctrl_default_params(&ctrl_par); ctrl_par.ts = CTRL_TS_S; ctrl_par.speed_div = CTRL_SPEED_DIV;
    ctrl_init(&ctrl_etat); first_step = 1;
}
void r5_isr(void){ step_isr(NULL); }
