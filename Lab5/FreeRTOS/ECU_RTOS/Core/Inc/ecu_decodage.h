/**
 * @file    ecu_decodage.h
 * @brief   Décodage des trames CAN reçues par l'ECU vers l'image du bus.
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 *
 * Module PUR : n'appelle ni le HAL ni FreeRTOS et n'utilise aucune variable
 * globale. Tout passe par les paramètres, ce qui permet de le tester sans le
 * bus (test_ecu.c) et de le réutiliser sans modification dans la version B.
 */
#ifndef ECU_DECODAGE_H
#define ECU_DECODAGE_H

#include <stdint.h>
#include "ecu_donnees.h"

/* Résultat de decodage_trame(). */
#define DECODAGE_OK          0u
#define DECODAGE_REJET_DLC   1u
#define DECODAGE_REJET_ID    2u

/** Longueur de toutes les trames du banc (tableau A.1). */
#define DECODAGE_DLC_ATTENDU 8u

/** Met l'image du bus à zéro (aucun message reçu). */
void decodage_init(ImageBus *bus);

/**
 * Décode une trame et met à jour l'image du bus.
 *
 * @param bus      image du bus à mettre à jour
 * @param id       identifiant 11 bits
 * @param donnees  8 octets reçus (seuls les dlc premiers sont lus)
 * @param dlc      nombre d'octets reçus ; toute valeur autre que 8 est rejetée
 * @param t_ms     instant de réception (ms)
 * @return DECODAGE_OK, DECODAGE_REJET_DLC ou DECODAGE_REJET_ID (trame comptée)
 */
uint8_t decodage_trame(ImageBus *bus, uint16_t id, const uint8_t donnees[8],
                       uint8_t dlc, uint32_t t_ms);

/**
 * Indique si un message a été reçu il y a moins de delai_ms.
 *
 * @param msg  index MSG_* (ecu_donnees.h)
 * @return 1 si présent, 0 si jamais reçu ou trop ancien
 */
uint8_t decodage_present(const ImageBus *bus, uint8_t msg, uint32_t t_ms, uint32_t delai_ms);

#endif /* ECU_DECODAGE_H */
