/* vecteurs.c : produit les vecteurs de test du banc d'essai VHDL (tb_sim_core.vhd).
 * Chaque ligne = un top de 10 us : sorties attendues du FPGA à ce top, puis les
 * valeurs que le processeur écrit juste après (rapport cyclique, wm en Q16.16).
 *   format : ia_q16 il_q16 vc_q16 s d duty omega_q16
 * Usage : vecteurs ferme <fichier> <nb_tops>      (boucle fermée, démarrage)
 *         vecteurs ouvert <fichier> <nb_tops> <duty> <wm_rad_s>  (boucle ouverte)
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "buck_fx_ref.h"
#include "mech_model.h"
#include "control.h"

int main(int argc, char **argv)
{
    if (argc < 4) { fprintf(stderr, "usage\n"); return 1; }
    int ferme = strcmp(argv[1], "ferme") == 0;
    FILE *o = fopen(argv[2], "w");
    long ntops = atol(argv[3]);
    unsigned duty_fixe = argc > 4 ? (unsigned)atoi(argv[4]) : 0U;
    double wm_fixe = argc > 5 ? atof(argv[5]) : 0.0;
    bfx_t f; bfx_reset(&f);
    mech_state_t ms; mech_init(&ms); mech_out_t mo = {0};
    ctrl_params_t cp; ctrl_default_params(&cp); ctrl_state_t cs; ctrl_init(&cs);
    double wl_pub = 0.0;
    long n = 0; int modes[4] = {0, 0, 0, 0};
    while (n < ntops) {
        int tick = bfx_step(&f);
        modes[2 * f.s_last + f.d]++;
        if (!tick) continue;
        fprintf(o, "%d %d %d %d %d ", f.ia_out, f.il_out, f.vc_out, f.s_out, f.d_out);
        if (ferme) {
            double ia = sim_from_q16(f.ia_out);
            f.duty_reg = ctrl_step(&cs, &cp, 100.0, wl_pub, ia);
            mech_step(&ms, ia, 5.0, &mo);
            f.omega_reg = sim_to_q16(mo.omega_m);
            wl_pub = mo.omega_l;
        } else {
            f.duty_reg = duty_fixe;
            f.omega_reg = sim_to_q16(wm_fixe);
        }
        fprintf(o, "%u %d\n", f.duty_reg, f.omega_reg);
        n++;
    }
    fclose(o);
    printf("%s : %ld tops, pas par mode (S,D)=(0,0):%d (0,1):%d (1,0):%d (1,1):%d\n",
           argv[2], ntops, modes[0], modes[1], modes[2], modes[3]);
    return 0;
}
