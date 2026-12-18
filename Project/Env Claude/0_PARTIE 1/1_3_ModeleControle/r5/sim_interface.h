/**
 * @file    sim_interface.h
 * @brief   Types et formats partagés par le code de la partie 1 (A53 et R5),
 *          version intégrée avec la partie 2 (sync_core, sync_shared.h).
 *
 * Fichier identique dans a53_meca/src et r5_ctrl/src (copier les deux s'il change).
 *
 * Le transport (registres AXI de sync_core, mémoire partagée en OCM) est défini
 * par sync_shared.h (partie 2). Ce fichier ne garde que :
 *   - les types flottants explicites (directive MISRA 4.6) ;
 *   - les bases de temps du modèle FPGA (partie 1) ;
 *   - le format Q16.16 des grandeurs échangées avec le FPGA (ia, iL, vC, wm)
 *     et les conversions entre ce format et les 32 bits bruts d'un registre.
 *
 * Code conforme MISRA-C:2012.
 */
#ifndef SIM_INTERFACE_H
#define SIM_INTERFACE_H

#include <stdint.h>

/* Types flottants explicites (directive MISRA 4.6) */
typedef float  float32_t;
typedef double float64_t;

/* ---------------------------------------------------------------------------
 * Bases de temps (énoncé : FPGA 200 ns, A53 10 us, MLI 20 kHz)
 * ------------------------------------------------------------------------- */
#define SIM_STEP_NS           (200U)    /* pas du modèle du buck sur le FPGA        */
#define SIM_TICK_STEPS        (50U)     /* 50 x 200 ns = 10 us : top commun         */
#define SIM_PWM_PERIOD_STEPS  (250U)    /* 250 x 200 ns = 50 us : MLI à 20 kHz       */
#define SIM_TICK_S            (10.0e-6) /* période du top commun (s)                */

/* ---------------------------------------------------------------------------
 * Format des grandeurs échangées avec le FPGA : virgule fixe signée Q16.16
 *   courant (A), tension (V), vitesse (rad/s) ; résolution 1/65536 ; plage +/-32768
 * Rapport cyclique : nombre de pas de 200 ns à l'état fermé, 0..250 (registre DUTY)
 * ------------------------------------------------------------------------- */
#define SIM_Q16_ONE           (65536.0)
#define SIM_Q16_MAX_F         (32767.99998)
#define SIM_DEUX_PUISS_32     (4294967296.0)

/** Convertit un réel en Q16.16 avec saturation et arrondi au plus proche. */
static inline int32_t sim_to_q16(float64_t v)
{
    float64_t s = v;
    int32_t   r;

    if (s > SIM_Q16_MAX_F) {
        s = SIM_Q16_MAX_F;
    } else if (s < -SIM_Q16_MAX_F) {
        s = -SIM_Q16_MAX_F;
    } else {
        /* dans la plage */
    }
    s = s * SIM_Q16_ONE;
    if (s >= 0.0) {
        r = (int32_t)(s + 0.5);
    } else {
        r = (int32_t)(s - 0.5);
    }
    return r;
}

/** Convertit un Q16.16 en réel. */
static inline float64_t sim_from_q16(int32_t q)
{
    return ((float64_t)q) / SIM_Q16_ONE;
}

/**
 * Lit la valeur réelle d'un registre Q16.16 (32 bits bruts lus avec Xil_In32).
 * Le complément à deux est fait en arithmétique flottante : la conversion
 * uint32_t -> int32_t d'une valeur > 0x7FFFFFFF dépend du compilateur.
 */
static inline float64_t sim_reg_vers_reel(uint32_t brut)
{
    float64_t v = (float64_t)brut;

    if (brut >= 0x80000000U) {
        v = v - SIM_DEUX_PUISS_32;
    }
    return v / SIM_Q16_ONE;
}

/**
 * Donne les 32 bits bruts à écrire (Xil_Out32) dans un registre Q16.16.
 * int32_t -> uint32_t est défini par la norme (modulo 2^32).
 */
static inline uint32_t sim_reel_vers_reg(float64_t v)
{
    const int32_t q = sim_to_q16(v);
    return (uint32_t)q;
}

#endif /* SIM_INTERFACE_H */
