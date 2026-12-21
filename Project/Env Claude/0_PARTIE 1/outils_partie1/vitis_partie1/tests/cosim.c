/* cosim.c : co-simulation sur PC de la boucle complète avec le code embarqué réel.
 *   FPGA  : buck_fx_ref (bit-exact du VHDL), pas de 200 ns, MLI 20 kHz
 *   A53   : mech_model.c (code embarqué), pas de 10 us
 *   R5    : control.c (code embarqué), boucle de courant 10 us, vitesse 100 us
 * Échanges au top de 10 us, avec un retard d'un top (hypothèse de la partie 2 :
 * chaque unité lit au top n ce que les autres ont publié pendant l'intervalle n-1).
 *
 * Usage : cosim <fichier.csv> [tf_s] [speed_div] [cur_div] [t_tl] [tl2] [stim.txt nb_ticks] [t_v]
 *   cur_div = 1 : boucle de courant à chaque top (10 us) ; 5 : une fois par période MLI.
 *   t_v > 0 : consigne nulle jusqu'à t_v, puis 100 rad/s (départ en équilibre, comme la carte).
 *   Sans stimulus, passer "" 0 pour les arguments 7 et 8.
 */
#include <stdio.h>
#include <stdlib.h>
#include "buck_fx_ref.h"
#include "mech_model.h"
#include "control.h"

int main(int argc, char **argv)
{
    const char *fn = argc > 1 ? argv[1] : "cosim.csv";
    double tf = argc > 2 ? atof(argv[2]) : 5.0;
    unsigned sdiv = argc > 3 ? (unsigned)atoi(argv[3]) : 10U;
    unsigned cdiv = argc > 4 ? (unsigned)atoi(argv[4]) : 1U;
    double t_tl = argc > 5 ? atof(argv[5]) : 3.0;
    double tl2 = argc > 6 ? atof(argv[6]) : 10.0;
    const char *stim = argc > 7 ? argv[7] : NULL;
    long nstim = argc > 8 ? atol(argv[8]) : 0;
    double t_v = argc > 9 ? atof(argv[9]) : 0.0;   /* échelon de vitesse 0 -> 100 rad/s à t_v (0 : dès le départ) */

    bfx_t f; bfx_reset(&f);
    mech_state_t ms; mech_init(&ms); mech_out_t mo = {0};
    ctrl_params_t cp; ctrl_default_params(&cp); cp.speed_div = sdiv; cp.ts = SIM_TICK_S * cdiv;
    ctrl_state_t cs; ctrl_init(&cs);
    double w_ref = (t_v > 0.0) ? 0.0 : 100.0, tl = 5.0;
    double wl_pub = 0.0;            /* wL publié par l'A53 au top précédent */
    FILE *o = fopen(fn, "w");
    FILE *st = stim ? fopen(stim, "w") : NULL;
    fprintf(o, "t,wref,tl,wL,wm,ia,iL,vC,duty\n");
    long nsteps = (long)(tf / 200e-9 + 0.5);
    long tickn = 0;
    for (long k = 0; k < nsteps; k++) {
        int tick = bfx_step(&f);
        if (!tick) continue;
        double t = tickn * SIM_TICK_S;
        if (t >= t_tl) tl = tl2;
        if (t >= t_v) w_ref = 100.0;
        double ia = sim_from_q16(f.ia_out);
        /* R5 : utilise ia du top courant et wL publié au top précédent */
        if ((tickn % cdiv) == 0) {
            f.duty_reg = ctrl_step(&cs, &cp, w_ref, wl_pub, ia);
        }
        /* A53 : un pas mécanique avec ia du top courant */
        mech_step(&ms, ia, tl, &mo);
        f.omega_reg = sim_to_q16(mo.omega_m);   /* pris en compte au prochain top */
        wl_pub = mo.omega_l;
        if (st && tickn < nstim) fprintf(st, "%u %d\n", f.duty_reg, f.omega_reg);
        if ((tickn % 10) == 0)
            fprintf(o, "%.6f,%.3f,%.3f,%.6f,%.6f,%.6f,%.6f,%.6f,%u\n", t, w_ref, tl, mo.omega_l,
                    mo.omega_m, ia, sim_from_q16(f.il_out), sim_from_q16(f.vc_out), f.duty_reg);
        tickn++;
    }
    fclose(o); if (st) fclose(st);
    return 0;
}
