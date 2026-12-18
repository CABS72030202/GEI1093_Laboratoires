/**
 * @file    mech_model.h
 * @brief   Modèle mécanique à deux masses (rotor, arbre en torsion, charge) — ARM Cortex-A53.
 *
 * États    : wm (rad/s), wL (rad/s), theta_s = theta_m - theta_L (rad)
 * Entrées  : Te = kt * ia (N.m), couple résistif TL appliqué à la charge (N.m)
 * Pas      : 10 us (énoncé), discrétisation de Tustin (c2d), coefficients dans mech_coeffs.h
 */
#ifndef MECH_MODEL_H
#define MECH_MODEL_H

#include "sim_interface.h"

/** État interne du modèle (variables d'état discrètes de Tustin). */
typedef struct {
    float64_t x[3];
} mech_state_t;

/** Sorties physiques au pas courant. */
typedef struct {
    float64_t omega_m;   /* vitesse du rotor (rad/s)            */
    float64_t omega_l;   /* vitesse de la charge (rad/s)        */
    float64_t theta_s;   /* angle de torsion de l'arbre (rad)   */
    float64_t te;        /* couple électromagnétique (N.m)      */
} mech_out_t;

/** Met le modèle au repos (vitesses et torsion nulles). */
void mech_init(mech_state_t *s);

/**
 * Exécute un pas de 10 us.
 * @param s    état (mis à jour)
 * @param ia   courant d'induit reçu du FPGA (A)
 * @param tl   couple résistif (N.m), 5 N.m par défaut
 * @param out  sorties au pas courant (calculées avant la mise à jour de l'état)
 */
void mech_step(mech_state_t *s, float64_t ia, float64_t tl, mech_out_t *out);

#endif /* MECH_MODEL_H */
