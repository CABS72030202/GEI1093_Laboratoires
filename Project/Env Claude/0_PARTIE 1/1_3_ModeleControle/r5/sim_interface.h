/**
 * @file    sim_interface.h
 * @brief   Types et constantes partagés par le code de la partie 1 (A53 et R5).
 *
 * Ce fichier est identique dans a53/ et r5/ (copier les deux s'il change).
 * Le transport des données (registres AXI, mémoire partagée) relève de la
 * partie 2 (communication et synchronisation).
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

#endif /* SIM_INTERFACE_H */
