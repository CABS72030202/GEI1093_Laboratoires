/**
 * @file    ecu_commande.h
 * @brief   Machine à états de l'ECU (figure 2) et construction de la commande 0x0C0.
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 *
 * Module PUR : la fonction reçoit l'image du bus, l'état de B1 et l'heure, et
 * ne touche à aucun matériel. Il est repris sans modification dans la version
 * FreeRTOS et testé sans le bus par test_ecu.c.
 */
#ifndef ECU_COMMANDE_H
#define ECU_COMMANDE_H

#include <stdint.h>
#include "ecu_donnees.h"

/* Paramètres de la demande du pilote (F5). */
#define CMD_DUREE_APPUI_LONG_MS     1000u   /* appui long : >= 1 s            */
#define CMD_DEMANDE_ROULE_DNM       100     /* 10 N·m en 0,1 N·m              */

/* Limite de couple envoyée au drive en ROULE (octets 6-7 de 0x0C0) : le drive
 * ne dépassera jamais 10 N·m, même si le couple demandé était erroné. */
#define CMD_LIMITE_DRIVE_DNM        100

/* Délai accordé au drive pour s'activer après l'entrée en ROULE (F7). */
#define CMD_DELAI_ACTIVATION_MS     300u

/* Période de clignotement de LD2 en FAUTE (demi-période). */
#define CMD_DEMI_PERIODE_DEL_MS     250u

/** Initialise la commande dans l'état ATTENTE, sorties nulles. */
void commande_init(EtatCommande *cmd, uint32_t t_ms);

/**
 * Un pas de la machine à états (appelé toutes les 10 ms).
 *
 * @param cmd     état de la commande (mis à jour)
 * @param bus     image du bus (lecture seule)
 * @param bouton  1 si B1 est appuyé, 0 sinon
 * @param t_ms    heure courante (ms)
 */
void commande_pas(EtatCommande *cmd, const ImageBus *bus, uint8_t bouton, uint32_t t_ms);

/** Remplit la trame 0x0C0 à partir de l'état de la commande. */
void commande_encoder(const EtatCommande *cmd, uint8_t trame[8]);

/** Remplit une trame 0x0C0 sûre : couple nul, activation à 0. */
void commande_encoder_sure(uint8_t trame[8]);

/**
 * Limite de puissance (F9) : T <= 0,9 · V · DCL / max(|w|, 50 rad/s).
 *
 * @return limite en 0,1 N·m, arrondie, jamais négative (0 si DCL = 0)
 */
int16_t commande_limite_puissance(uint16_t tension_dV, uint16_t dcl_A, int16_t vitesse_rpm);

/** État de LD2 (F12) : 1 en ROULE, clignotante en FAUTE, 0 sinon. */
uint8_t commande_del(const EtatCommande *cmd, uint32_t t_ms);

/** Nom court d'un état, pour l'affichage. */
const char *commande_nom_etat(uint8_t etat);

#endif /* ECU_COMMANDE_H */
