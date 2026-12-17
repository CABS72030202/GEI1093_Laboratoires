/**
 * @file    test_mech_a53.c
 * @brief   Test du modèle mécanique seul sur l'A53 (sans FPGA ni R5).
 *
 * Fichier reconstruit le 14 décembre 2026 (l'original a été perdu).
 *
 * Essai : ia = 10 A constant, TL = 0, pendant 2 s (200 000 pas de 10 us).
 * Le pas est cadencé par le minuteur global de l'A53 (XTime) :
 *   - pire temps d'exécution d'un appel de mech_step() ;
 *   - nombre de pas en retard (pas dont l'échéance était déjà dépassée).
 * Valeurs finales attendues (vérifiées sur PC avec le même code) :
 *   wL = 93 568, wm = 94 399, torsion = 7 159 (milli-unités : mrad/s, mrad).
 * Théorie : Te = kt*ia = 3 N.m, Jm + JL = 0,064 kg.m^2 -> accélération 46,9 rad/s^2.
 */
#include "xil_printf.h"
#include "xtime_l.h"
#include "sim_interface.h"
#include "mech_model.h"
#include "mech_coeffs.h"

#define TEST_IA_A        (10.0)
#define TEST_TL_NM       (0.0)
#define TEST_NB_PAS      (200000U)                         /* 2 s */
#define TEST_PAS_COMPTES ((XTime)COUNTS_PER_SECOND / 100000U) /* 10 us */

static int32_t vers_milli(float64_t v)
{
    float64_t m = v * 1000.0;
    int32_t   r;

    if (m >= 0.0) {
        r = (int32_t)(m + 0.5);
    } else {
        r = (int32_t)(m - 0.5);
    }
    return r;
}

static uint32_t comptes_vers_ns(XTime c)
{
    return (uint32_t)((c * 1000000000ULL) / (XTime)COUNTS_PER_SECOND);
}

int main(void)
{
    mech_state_t etat;
    mech_out_t   sortie = {0.0, 0.0, 0.0, 0.0};
    XTime        echeance;
    XTime        t0;
    XTime        t1;
    XTime        pire = 0U;
    uint32_t     en_retard = 0U;
    uint32_t     k;

    xil_printf("\r\n=== Test du modele mecanique (A53) : ia = 10 A, TL = 0, 2 s ===\r\n");
    mech_init(&etat);

    XTime_GetTime(&echeance);
    for (k = 0U; k < TEST_NB_PAS; k++) {
        echeance += TEST_PAS_COMPTES;

        XTime_GetTime(&t0);
        mech_step(&etat, TEST_IA_A, TEST_TL_NM, &sortie);
        XTime_GetTime(&t1);

        if ((t1 - t0) > pire) {
            pire = t1 - t0;
        }
        if (t1 > echeance) {
            en_retard++;            /* le calcul a dépassé l'échéance de ce pas */
        } else {
            while (t1 < echeance) { /* attente active jusqu'au pas suivant */
                XTime_GetTime(&t1);
            }
        }
    }

    xil_printf("wL = %d mrad/s (attendu 93568)\r\n", (int)vers_milli(sortie.omega_l));
    xil_printf("wm = %d mrad/s (attendu 94399)\r\n", (int)vers_milli(sortie.omega_m));
    xil_printf("torsion = %d mrad (attendu 7159)\r\n", (int)vers_milli(sortie.theta_s));
    xil_printf("pire temps d'execution de mech_step : %d ns\r\n", (int)comptes_vers_ns(pire));
    xil_printf("pas en retard : %d sur %d\r\n", (int)en_retard, (int)TEST_NB_PAS);
    return 0;
}
