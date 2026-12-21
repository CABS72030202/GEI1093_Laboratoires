/**
 * @file    ecu_affichage.h
 * @brief   Affichage de l'état de l'ECU sur la console, une ligne par appel.
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 *
 * Les lignes tournent : ECU, drive, BMS, bus (+ RTOS en version B). Avec un
 * appel toutes les 100 ms, chaque ligne est rafraîchie toutes les 400 ms
 * (500 ms en version B), ce qui respecte F10 (au moins toutes les 500 ms). Le module n'utilise que console.h et des copies des
 * données passées en paramètre : il ne lit aucune variable partagée, ce qui
 * permet de l'appeler hors mutex dans la version FreeRTOS.
 */
#ifndef ECU_AFFICHAGE_H
#define ECU_AFFICHAGE_H

#include <stdint.h>
#include "ecu_donnees.h"

#define AFFICHAGE_PAGE_ECU    0u
#define AFFICHAGE_PAGE_DRIVE  1u
#define AFFICHAGE_PAGE_BMS    2u
#define AFFICHAGE_PAGE_BUS    3u
#define AFFICHAGE_PAGE_RTOS   4u   /* version B seulement : piles et tas */
#define AFFICHAGE_NB_PAGES    5u

/**
 * Compose et envoie la ligne « page ».
 *
 * @return la page suivante (rotation)
 */
uint8_t affichage_ligne(uint8_t page, const ImageBus *bus, const EtatCommande *cmd,
                        const SanteEcu *sante);

#endif /* ECU_AFFICHAGE_H */
