/* Banc d'integration Partie 1 + Partie 2 : vrais step_isr() de a53_meca et r5_ctrl,
 * registres sync_core simules, FPGA = buck_fx_ref (bit-exact du VHDL). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <sys/mman.h>
#include "xil_io.h"
#include "buck_fx_ref.h"
#define SYNC_BASE 0xA0010000UL
static uint32_t reg[64];
uint32_t Xil_In32(UINTPTR a){ return reg[(a-SYNC_BASE)/4U]; }
void Xil_Out32(UINTPTR a, uint32_t v){ reg[(a-SYNC_BASE)/4U]=v; }
void xil_printf(const char *f, ...){ (void)f; }
void a53_init(void); void a53_isr(void); void r5_init(void); void r5_isr(void);
/* sync_shared.h est inclus dans les TU ; on recree ici le minimum */
typedef struct { volatile uint32_t magic, cmd_seq; volatile float w_ref, T_load; } hdr_t;
static double q(uint32_t b){ return (double)(int32_t)b/65536.0; }
static float f32(uint32_t u){ float f; memcpy(&f,&u,4); return f; }
int main(int argc,char**argv){
    double tf = argc>1?atof(argv[1]):5.0;
    void *p = mmap((void*)0xFFFC0000UL, 0x10000, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED, -1, 0);
    if (p != (void*)0xFFFC0000UL){ puts("mmap"); return 1; }
    hdr_t *h = (hdr_t*)p; h->w_ref = 100.0f; h->T_load = 5.0f; h->cmd_seq = 0;
    a53_init(); r5_init();
    bfx_t f; bfx_reset(&f);
    FILE *o = fopen("integ.csv","w"); fprintf(o,"t,wref,tl,wL,wm,ia,iL,vC,duty\n");
    long nsteps=(long)(tf/200e-9+0.5), tickn=0; uint32_t maxduty=0;
    for(long k=0;k<nsteps;k++){
        if(!bfx_step(&f)) continue;
        double t = tickn*10e-6;
        if (t >= 3.0) h->T_load = 10.0f;
        /* sync_core : fige les sorties de sim_core au debut du pas */
        reg[0x08/4]=(uint32_t)tickn; reg[0x0C/4]=(uint32_t)(tickn*1000U+50U); reg[0x14/4]=(uint32_t)(tickn*1000U);
        reg[0x20/4]=(uint32_t)f.ia_out; reg[0x24/4]=(uint32_t)f.il_out; reg[0x28/4]=(uint32_t)f.vc_out;
        /* le R5 lit WL avant que l'A53 l'ecrive : il voit le pas precedent */
        r5_isr(); a53_isr();
        uint32_t d = reg[0x38/4]; if(d>maxduty) maxduty=d;
        f.duty_reg  = d;                       /* duty_out[15:0] -> duty_in */
        f.omega_reg = (int32_t)reg[0x30/4];    /* wm_out -> omega_in (Q16.16) */
        if((tickn%10)==0) fprintf(o,"%.6f,%.3f,%.3f,%.6f,%.6f,%.6f,%.6f,%.6f,%u\n",t,(double)h->w_ref,(double)h->T_load,
              (double)f32(reg[0x34/4]), q(reg[0x30/4]), q(reg[0x20/4]), q(f.il_out), q(f.vc_out), d);
        tickn++;
    }
    fclose(o); printf("ticks %ld  duty max %u\n", tickn, maxduty); return 0;
}
