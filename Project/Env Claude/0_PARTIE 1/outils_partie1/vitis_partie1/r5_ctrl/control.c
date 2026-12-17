/**
 * @file    control.c
 * @brief   Régulateurs PI discrets (Euler avant, forme parallèle, comme les blocs
 *          « Discrete PID Controller » du modèle Simulink) avec anti-emballement.
 *
 *   u[k]      = Kp e[k] + I[k]
 *   I[k+1]    = sat( I[k] + Ki Ts e[k] )
 *
 * Saturations :
 *  - PI de courant : intégrateur borné à [0 ; Vs] (borne basse imposée par l'énoncé),
 *    sortie bornée à [0 ; Vs] puis convertie en rapport cyclique.
 *  - PI de vitesse : consigne de courant bornée à +/- i_max, intégrateur borné à
 *    +/- kt*i_max (anti-emballement, sinon l'intégrateur grandit pendant les phases
 *    où le buck ne peut pas freiner).
 * Calculs en double : le R5F du Zynq US+ dispose d'une FPU double précision ; en
 * simple précision, l'incrément Ki*Ts*e (~1e-6 V) serait perdu devant I (~30 V).
 */
#include <stddef.h>
#include "control.h"

static float64_t borne(float64_t v, float64_t lo, float64_t hi)
{
    float64_t r = v;

    if (r < lo) {
        r = lo;
    } else if (r > hi) {
        r = hi;
    } else {
        /* dans les bornes */
    }
    return r;
}

void ctrl_default_params(ctrl_params_t *p)
{
    if (p != NULL) {
        p->kp_w      = 0.5;     /* modèle Simulink fourni (PI vitesse)  */
        p->ki_w      = 0.3;
        p->kp_i      = 0.1;     /* modèle Simulink fourni (PI courant)  */
        p->ki_i      = 1.35;
        p->kt        = 0.3;
        p->vs        = 100.0;
        p->i_max     = 200.0;   /* au-dessus du pic de 176 A du démarrage */
        p->ts        = SIM_TICK_S;
        p->speed_div = 10U;     /* boucle de vitesse à 100 us           */
    }
}

void ctrl_init(ctrl_state_t *s)
{
    if (s != NULL) {
        s->int_w    = 0.0;
        s->int_i    = 0.0;
        s->iref     = 0.0;
        s->v_ref    = 0.0;
        s->cnt      = 0U;
        s->duty_cnt = 0U;
    }
}

uint32_t ctrl_step(ctrl_state_t *s, const ctrl_params_t *p,
                   float64_t w_ref, float64_t w_l, float64_t ia)
{
    float64_t ew;
    float64_t ei;
    float64_t tref;
    float64_t t_max;
    float64_t duty;
    uint32_t  n = 0U;

    if ((s != NULL) && (p != NULL)) {
        /* ---- Boucle de vitesse (externe), une fois tous les speed_div appels ---- */
        if (s->cnt == 0U) {
            t_max = p->kt * p->i_max;
            ew    = w_ref - w_l;
            tref  = (p->kp_w * ew) + s->int_w;
            s->int_w = borne(s->int_w + (p->ki_w * p->ts * (float64_t)p->speed_div * ew),
                             -t_max, t_max);
            s->iref  = borne(tref / p->kt, -p->i_max, p->i_max);
        }
        s->cnt = s->cnt + 1U;
        if (s->cnt >= p->speed_div) {
            s->cnt = 0U;
        }

        /* ---- Boucle de courant (interne), à chaque appel ---- */
        ei       = s->iref - ia;
        s->v_ref = borne((p->kp_i * ei) + s->int_i, 0.0, p->vs);
        s->int_i = borne(s->int_i + (p->ki_i * p->ts * ei), 0.0, p->vs);

        /* ---- Rapport cyclique en pas de 200 ns (arrondi au plus proche) ---- */
        duty = (s->v_ref / p->vs) * (float64_t)SIM_PWM_PERIOD_STEPS;
        n    = (uint32_t)(duty + 0.5);
        if (n > SIM_PWM_PERIOD_STEPS) {
            n = SIM_PWM_PERIOD_STEPS;
        }
        s->duty_cnt = n;
    }
    return n;
}
