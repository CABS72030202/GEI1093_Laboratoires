/**
 * @file    section_critique.h
 * @brief   Masquage temporaire des interruptions (PRIMASK) pour protéger des données partagées.
 *
 * QUAND EN A-T-ON BESOIN ?
 *   Dès qu'une donnée de plus d'un mot est écrite par une interruption et lue
 *   par la boucle principale (ou l'inverse). Exemple : la commande reçue par
 *   CAN contient un couple ET un bit d'activation. Si l'interruption arrive
 *   entre la lecture du couple et celle du bit, on combine deux commandes
 *   différentes. On copie donc l'ensemble en section critique.
 *
 * RÈGLES
 *   - Garder la section la plus courte possible (une copie de structure).
 *   - Jamais d'attente, d'appel au HAL lent ou d'affichage à l'intérieur.
 *   - Sous FreeRTOS, préférer taskENTER_CRITICAL() / taskEXIT_CRITICAL()
 *     dans les tâches ; ce masquage global reste correct mais plus brutal.
 */
#ifndef SECTION_CRITIQUE_H
#define SECTION_CRITIQUE_H

#include "main.h"     /* fournit __get_PRIMASK, __disable_irq, __set_PRIMASK (CMSIS) */
#include <stdint.h>

/** Masque les interruptions et retourne l'état précédent de PRIMASK. */
static inline uint32_t section_critique_entrer(void)
{
    uint32_t primask = __get_PRIMASK();
    __disable_irq();
    return primask;
}

/** Restitue l'état précédent (permet d'imbriquer les sections sans erreur). */
static inline void section_critique_sortir(uint32_t primask)
{
    __set_PRIMASK(primask);
}

#endif /* SECTION_CRITIQUE_H */
