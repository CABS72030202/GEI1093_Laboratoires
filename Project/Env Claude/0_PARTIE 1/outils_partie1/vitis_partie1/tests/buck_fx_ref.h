/* buck_fx_ref.h : modèle C bit-exact du cœur FPGA (sim_core.vhd).
 * Outil de test sur PC uniquement (utilise __int128 de gcc) : il sert à produire les
 * vecteurs de référence du banc d'essai VHDL et à co-simuler la boucle complète. */
#ifndef BUCK_FX_REF_H
#define BUCK_FX_REF_H
#include <stdint.h>

typedef struct {
    int64_t  x[3];        /* état [-iL ; vC ; ia], Q.24 sur 36 bits */
    int      d;           /* état de la diode                         */
    int64_t  e;           /* f.c.é.m. utilisée, Q.24                   */
    uint32_t pwm_cnt;     /* compteur MLI 0..249                       */
    uint32_t duty_active; /* rapport cyclique appliqué (pas)           */
    uint32_t duty_reg;    /* rapport cyclique écrit par le R5          */
    int32_t  omega_reg;   /* wm écrit par l'A53, Q16.16                */
    uint64_t k;           /* numéro du pas                             */
    uint32_t tick_cnt;
    int32_t  ia_out, il_out, vc_out;  /* instantané au dernier top, Q16.16 */
    int      s_out, d_out;
    int64_t  y3_last;     /* accumulateur de ia du dernier pas         */
    int64_t  x_used[3];   /* état utilisé au dernier pas               */
    int      s_last;
} bfx_t;

void bfx_reset(bfx_t *m);
/* Un pas de 200 ns. Retourne 1 si un top de 10 us a eu lieu au début de ce pas. */
int  bfx_step(bfx_t *m);
#endif
