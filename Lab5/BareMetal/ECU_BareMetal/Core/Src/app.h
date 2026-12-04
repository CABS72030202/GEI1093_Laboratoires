/**
 * @file    app.h
 * @brief   Interface entre main.c (généré par CubeMX) et l'application de chaque carte.
 *
 * Chaque projet compile UN SEUL fichier d'application (app_onduleur.c,
 * app_bms.c ou app_ecu.c) qui définit ces trois fonctions. Ainsi, main.c ne
 * contient que trois lignes ajoutées dans les zones USER CODE, et CubeMX peut
 * régénérer le code sans rien effacer.
 *
 *     USER CODE BEGIN Includes   ->  #include "app.h"
 *     USER CODE BEGIN 2          ->  app_init();
 *     USER CODE BEGIN 3          ->  app_boucle();       (dans le while(1))
 */
#ifndef APP_H
#define APP_H

#include <stdint.h>

/** Appelée une fois, après l'initialisation des périphériques par CubeMX. */
void app_init(void);

/** Appelée sans fin dans while(1). Ne doit jamais bloquer. */
void app_boucle(void);

/**
 * Appelée SOUS INTERRUPTION par le pilote CAN pour chaque trame acceptée par
 * les filtres. Doit seulement copier ce dont elle a besoin, puis retourner.
 *
 * @param id       identifiant 11 bits
 * @param donnees  octets reçus (valides de 0 à dlc - 1)
 * @param dlc      nombre d'octets (0 à 8)
 */
void app_can_reception(uint16_t id, const uint8_t donnees[], uint8_t dlc);

#endif /* APP_H */
