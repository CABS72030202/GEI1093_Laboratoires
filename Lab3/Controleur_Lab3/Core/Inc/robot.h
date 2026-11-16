/**
 * @file    robot.h
 * @brief   GEI1093 - Laboratoire 3 : contrôle du bras mécanique en SUPERLOOP.
 *
 * Interface publique du module. main.c n'appelle que :
 *   - Robot_Init()          une fois, après les MX_xxx_Init()
 *   - Robot_SuperloopStep() à chaque tour du while(1)
 *   - Robot_FailSafe()      depuis HAL_GPIO_EXTI_Callback() (main.c), quand
 *                           l'interruption vient du bouton fail-safe
 */
#ifndef ROBOT_H
#define ROBOT_H

#include <stdint.h>

/** Compteurs observables en débogage (Live Expressions : g_robot_stats). */
typedef struct
{
    uint32_t cycles_termines;      /**< pièces traitées (saisies + manquées)      */
    uint32_t pieces_saisies;       /**< capteur de force au-dessus du seuil       */
    uint32_t pieces_manquees;      /**< MODE ERREUR : capteur de force ~ 0        */
    uint32_t corrections_base;     /**< MODE FAIL OPÉRATIONNEL : recalculs base   */
    uint32_t arrets_failsafe;      /**< MODE FAIL-SAFE : nombre de gels           */
    uint32_t timeouts_spi;         /**< demandes d'angles restées sans réponse    */
    uint32_t depassements_boucle;  /**< itérations plus longues que la période    */
    uint16_t derniere_force_adc;   /**< dernière lecture ADC du capteur de force  */
    uint8_t  derniers_angles[3];   /**< base, a1, a2 reçus par SPI (0..180°)      */
} Robot_Stats_t;

typedef enum
{
    ETAT_CALCUL = 0,
    ETAT_MOUVEMENT,
    ETAT_STABILISATION,
    ETAT_DEMANDE_ANGLES,
    ETAT_RECEPTION_ANGLES,
    ETAT_VERIFICATION,
    ETAT_CORRECTION_BASE,
    ETAT_PREHENSION,
    ETAT_LECTURE_FORCE,
    ETAT_RETOUR,
    ETAT_RELACHE,
    ETAT_ERREUR_FATALE
} Etat_t;

extern volatile Etat_t s_etat;

extern volatile Robot_Stats_t g_robot_stats;

void Robot_Init(void);
void Robot_SuperloopStep(void);
void Robot_FailSafe(void);

#endif /* ROBOT_H */
