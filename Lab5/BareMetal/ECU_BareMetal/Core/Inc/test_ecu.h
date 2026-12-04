/**
 * @file    test_ecu.h
 * @brief   Tests unitaires de l'ECU exécutés sur la carte au démarrage (étape 5.2).
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 */
#ifndef TEST_ECU_H
#define TEST_ECU_H

#include <stdint.h>

/**
 * Exécute la suite de tests et affiche le résultat de chaque test.
 *
 * @param attendre_console  fonction appelée après chaque ligne pour laisser
 *                          l'UART la transmettre (console non bloquante) :
 *                          console_attendre() en bare-metal, vTaskDelay()
 *                          sous FreeRTOS. Peut être NULL.
 * @return nombre de tests échoués (0 = tout réussi)
 */
uint32_t test_ecu_executer(void (*attendre_console)(void));

#endif /* TEST_ECU_H */
