/**
 * @file    control.h
 * @brief   Contrôle en cascade (vitesse -> courant) du moteur CC alimenté par un buck — ARM Cortex-R5.
 *
 *  wref ─(-)─► PI vitesse ─► Tref ─► /kt ─► iref ─(-)─► PI courant ─► v ─► /Vs ─► rapport cyclique
 *          wL ┘                                   ia ┘
 *
 * Boucle de courant : appelée à chaque top de 10 us (énoncé : ~10 us, synchronisée au FPGA).
 * Boucle de vitesse : exécutée une fois tous les speed_div appels (multiple entier, énoncé).
 * Intégrateur du PI de courant saturé à 0 (énoncé : le buck ne produit pas de tension négative).
 */
#ifndef CONTROL_H
#define CONTROL_H

#include "sim_interface.h"

typedef struct {
    float64_t kp_w;      /* gain proportionnel vitesse (N.m par rad/s)   */
    float64_t ki_w;      /* gain intégral vitesse (N.m par rad)          */
    float64_t kp_i;      /* gain proportionnel courant (V/A)             */
    float64_t ki_i;      /* gain intégral courant (V/(A.s))              */
    float64_t kt;        /* constante de couple (N.m/A)                  */
    float64_t vs;        /* tension du bus (V)                           */
    float64_t i_max;     /* limite de la consigne de courant (A)         */
    float64_t ts;        /* période d'appel de ctrl_step (s)             */
    uint32_t  speed_div; /* boucle de vitesse tous les speed_div appels  */
} ctrl_params_t;

typedef struct {
    float64_t int_w;     /* intégrateur du PI de vitesse (N.m)           */
    float64_t int_i;     /* intégrateur du PI de courant (V)             */
    float64_t iref;      /* consigne de courant courante (A)             */
    float64_t v_ref;     /* tension demandée (V)                         */
    uint32_t  cnt;       /* compteur pour la boucle de vitesse           */
    uint32_t  duty_cnt;  /* dernier rapport cyclique (pas de 200 ns)     */
} ctrl_state_t;

/** Paramètres par défaut : gains du modèle Simulink fourni, pas de 10 us. */
void ctrl_default_params(ctrl_params_t *p);

/** Remise à zéro des intégrateurs. */
void ctrl_init(ctrl_state_t *s);

/**
 * Un appel de la boucle de courant (et de vitesse si c'est son tour).
 * @param w_ref  consigne de vitesse de la charge (rad/s)
 * @param w_l    vitesse mesurée de la charge (rad/s), venant de l'A53
 * @param ia     courant d'induit mesuré (A), venant du FPGA
 * @return       rapport cyclique en nombre de pas de 200 ns fermés (0..250)
 */
uint32_t ctrl_step(ctrl_state_t *s, const ctrl_params_t *p,
                   float64_t w_ref, float64_t w_l, float64_t ia);

#endif /* CONTROL_H */
