/**
 * @file    mech_model.c
 * @brief   Modèle mécanique à deux masses, forme d'état discrète (Tustin, 10 us).
 *
 *   y[k]   = Cd x[k] + Dd u[k]      (sorties physiques au pas k)
 *   x[k+1] = Ad x[k] + Bd u[k]
 *   u      = [ Te ; TL ],  Te = kt * ia
 *
 * Avec Tustin, les variables d'état discrètes ne sont pas exactement les grandeurs
 * physiques : on publie donc y (et non x), comme MATLAB le fait avec c2d.
 * Temps d'exécution : 9 + 6 + 9 + 6 = 30 multiplications-additions en double.
 */
#include <stddef.h>
#include "mech_model.h"
#include "mech_coeffs.h"

void mech_init(mech_state_t *s)
{
    uint32_t i;

    if (s != NULL) {
        for (i = 0U; i < 3U; i++) {
            s->x[i] = 0.0;
        }
    }
}

void mech_step(mech_state_t *s, float64_t ia, float64_t tl, mech_out_t *out)
{
    float64_t u[2];
    float64_t y[3];
    float64_t xn[3];
    uint32_t  i;
    uint32_t  j;

    if ((s != NULL) && (out != NULL)) {
        u[0] = MECH_KT * ia;
        u[1] = tl;

        for (i = 0U; i < 3U; i++) {
            y[i]  = (MECH_DD[i][0] * u[0]) + (MECH_DD[i][1] * u[1]);
            xn[i] = (MECH_BD[i][0] * u[0]) + (MECH_BD[i][1] * u[1]);
            for (j = 0U; j < 3U; j++) {
                y[i]  = y[i]  + (MECH_CD[i][j] * s->x[j]);
                xn[i] = xn[i] + (MECH_AD[i][j] * s->x[j]);
            }
        }
        for (i = 0U; i < 3U; i++) {
            s->x[i] = xn[i];
        }

        out->omega_m = y[0];
        out->omega_l = y[1];
        out->theta_s = y[2];
        out->te      = u[0];
    }
}
