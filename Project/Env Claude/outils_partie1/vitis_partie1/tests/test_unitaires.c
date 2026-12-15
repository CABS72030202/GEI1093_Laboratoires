/* test_unitaires.c : tests sur PC du code embarqué (mech_model.c, control.c). */
#include <stdio.h>
#include <math.h>
#include "mech_model.h"
#include "control.h"

static int echecs = 0;
static void verifie(int ok, const char *nom, double obtenu, double attendu)
{
    printf("[%s] %-60s obtenu=%.6g attendu=%.6g\n", ok ? " OK " : "ECHEC", nom, obtenu, attendu);
    if (!ok) { echecs++; }
}

int main(void)
{
    /* --- Modèle mécanique --- */
    mech_state_t ms; mech_out_t mo; uint32_t k;
    mech_init(&ms);
    /* Valeurs attendues : solution exacte du modèle CONTINU (scipy.signal.lsim,
       outils_partie1/modeles.py). L'écart mesure l'erreur de discrétisation de Tustin. */
    /* 1) Te = TL = 5 N.m pendant 1 s : l'arbre se tord (transitoire du mode de torsion) */
    for (k = 0U; k < 100000U; k++) { mech_step(&ms, 5.0 / 0.3, 5.0, &mo); }
    verifie(fabs(mo.omega_m - 4.93374537) < 1e-4, "Te = TL, t = 1 s : wm = solution continue", mo.omega_m, 4.93374537);
    verifie(fabs(mo.omega_l + 1.3814487) < 1e-4, "Te = TL, t = 1 s : wL = solution continue", mo.omega_l, -1.3814487);
    verifie(fabs(mo.theta_s - 11.69655777) < 1e-4, "Te = TL, t = 1 s : torsion = solution continue", mo.theta_s, 11.69655777);
    /* régime établi (20 s) : vitesses nulles, torsion = TL/Ks = 16,67 rad */
    for (k = 100000U; k < 2000000U; k++) { mech_step(&ms, 5.0 / 0.3, 5.0, &mo); }
    verifie(fabs(mo.omega_l) < 1e-6 && fabs(mo.theta_s - 5.0 / 0.3) < 1e-6, "Te = TL, t = 20 s : wL = 0 et torsion = TL/Ks", mo.theta_s, 5.0 / 0.3);
    /* 2) Accélération : Te = 3 N.m, TL = 0 pendant 2 s */
    mech_init(&ms);
    for (k = 0U; k < 200000U; k++) { mech_step(&ms, 10.0, 0.0, &mo); }
    verifie(fabs(mo.omega_m - 94.39906511) < 1e-3, "Te = 3 N.m, t = 2 s : wm = solution continue", mo.omega_m, 94.39906511);
    verifie(fabs(mo.omega_l - 93.56826177) < 1e-3, "Te = 3 N.m, t = 2 s : wL = solution continue", mo.omega_l, 93.56826177);
    verifie(fabs(mo.theta_s - 7.15865104) < 1e-4, "Te = 3 N.m, t = 2 s : torsion = solution continue", mo.theta_s, 7.15865104);
    /* 3) Mode de torsion : pulsation sqrt(Ks(1/Jm+1/JL)) -> période 1,2 s environ ; énergie bornée */
    mech_init(&ms);
    mech_step(&ms, 1000.0, 0.0, &mo);         /* impulsion de couple sur le rotor */
    double wmax = 0.0;
    for (k = 0U; k < 500000U; k++) { mech_step(&ms, 0.0, 0.0, &mo); if (fabs(mo.omega_m) > wmax) wmax = fabs(mo.omega_m); }
    verifie(isfinite(mo.omega_m) && wmax < 1.0, "Stabilité numérique après une impulsion (5 s)", wmax, 0.0);

    /* --- Contrôle --- */
    ctrl_params_t p; ctrl_state_t c; uint32_t n;
    ctrl_default_params(&p); ctrl_init(&c);
    n = ctrl_step(&c, &p, 100.0, 0.0, 0.0);
    /* erreur 100 rad/s -> Tref = 50 N.m -> iref = 166,7 A -> v = 16,67 V -> 41,7 pas -> 42 */
    verifie(fabs(c.iref - 166.6667) < 1e-3, "Démarrage : iref = Kp_w*100/kt = 166,67 A", c.iref, 166.6667);
    verifie(n == 42U, "Démarrage : rapport cyclique = 42 pas sur 250", (double)n, 42.0);
    /* intégrateur de courant saturé à 0 quand le courant dépasse la consigne */
    ctrl_init(&c);
    for (k = 0U; k < 1000U; k++) { n = ctrl_step(&c, &p, 0.0, 0.0, 50.0); }
    verifie(c.int_i == 0.0 && n == 0U, "Intégrateur de courant borné à 0 (pas de tension négative)", c.int_i, 0.0);
    /* boucle de vitesse exécutée une fois sur speed_div */
    ctrl_init(&c);
    (void)ctrl_step(&c, &p, 100.0, 0.0, 0.0); double iw1 = c.int_w;
    for (k = 1U; k < 10U; k++) { (void)ctrl_step(&c, &p, 100.0, 0.0, 0.0); }
    verifie(c.int_w == iw1, "Vitesse : intégrateur inchangé entre deux exécutions", c.int_w, iw1);
    (void)ctrl_step(&c, &p, 100.0, 0.0, 0.0);
    verifie(fabs(c.int_w - 2.0 * 0.3 * 100e-6 * 100.0) < 1e-12, "Vitesse : incrément Ki*(10*Ts)*e à chaque exécution", c.int_w, 2.0 * 0.3 * 100e-6 * 100.0);
    /* saturation du rapport cyclique à 250 */
    ctrl_init(&c);
    for (k = 0U; k < 200000U; k++) { n = ctrl_step(&c, &p, 1000.0, 0.0, 0.0); }
    verifie(n == 250U && c.iref <= p.i_max, "Saturation : rapport cyclique 250, iref <= i_max", (double)n, 250.0);

    printf("\n%s (%d échec(s))\n", echecs == 0 ? "TOUS LES TESTS PASSENT" : "DES TESTS ÉCHOUENT", echecs);
    return echecs == 0 ? 0 : 1;
}
