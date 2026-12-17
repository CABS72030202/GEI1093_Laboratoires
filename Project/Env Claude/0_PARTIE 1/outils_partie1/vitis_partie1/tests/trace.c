/* trace.c : formes d'onde du modèle FPGA (bit-exact) à la résolution de 200 ns,
 * en boucle fermée, sur une fenêtre de quelques périodes MLI.
 * Usage : trace <fichier.csv> <t_debut_s> <nb_periodes> */
#include <stdio.h>
#include <stdlib.h>
#include "buck_fx_ref.h"
#include "mech_model.h"
#include "control.h"
int main(int argc, char **argv)
{
    FILE *o = fopen(argc > 1 ? argv[1] : "trace.csv", "w");
    double t0 = argc > 2 ? atof(argv[2]) : 2.5;
    int np = argc > 3 ? atoi(argv[3]) : 4;
    bfx_t f; bfx_reset(&f);
    mech_state_t ms; mech_init(&ms); mech_out_t mo = {0};
    ctrl_params_t cp; ctrl_default_params(&cp); ctrl_state_t cs; ctrl_init(&cs);
    double wl_pub = 0.0;
    long k0 = (long)(t0 / 200e-9); k0 -= k0 % 250; long k1 = k0 + 250L * np;
    fprintf(o, "t_us,S,D,iL,vC,ia\n");
    for (long k = 0; k < k1; k++) {
        int tick = bfx_step(&f);
        if (tick) {
            double ia = sim_from_q16(f.ia_out);
            f.duty_reg = ctrl_step(&cs, &cp, 100.0, wl_pub, ia);
            mech_step(&ms, ia, 5.0, &mo);
            f.omega_reg = sim_to_q16(mo.omega_m); wl_pub = mo.omega_l;
        }
        if (k >= k0)
            fprintf(o, "%.3f,%d,%d,%.6f,%.6f,%.6f\n", (k - k0) * 0.2, f.s_last, f.d,
                    -(double)f.x[0] / 16777216.0, (double)f.x[1] / 16777216.0, (double)f.x[2] / 16777216.0);
    }
    fclose(o); return 0;
}
