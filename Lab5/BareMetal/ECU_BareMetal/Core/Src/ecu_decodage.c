/**
 * @file    ecu_decodage.c
 * @brief   Décodage des 9 messages reçus par l'ECU (tableau A.1).
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 *
 * Module PUR (ni HAL, ni FreeRTOS, ni variable globale).
 * Les octets sont lus avec can_get_u16()/can_get_i16()/can_get_u32() de
 * can_ids.h (little-endian), jamais par conversion de pointeur (règle 11.3).
 */
#include "ecu_decodage.h"
#include "can_ids.h"

/* Positions des octets dans les trames (tableau A.1). */
#define OCTET_0              0u
#define OCTET_2              2u
#define OCTET_4              4u
#define OCTET_5              5u
#define OCTET_6              6u
#define OCTET_7              7u

/* Conversion d'un octet signé (complément à deux) sans comportement défini
 * par l'implémentation. */
#define OCTET_SIGNE_MAX      127u
#define OCTET_MODULO         256

/* Indice de message invalide (identifiant inconnu). */
#define MSG_INCONNU          0xFFu

/* ---------------------------------------------------------------------------
 * Fonctions internes
 * ------------------------------------------------------------------------- */

/* Convertit un octet en entier signé de 8 bits (complément à deux). */
static int8_t octet_signe(uint8_t octet)
{
    int16_t v = (int16_t)octet;

    if (octet > OCTET_SIGNE_MAX)
    {
        v = (int16_t)(v - OCTET_MODULO);
    }
    return (int8_t)v;
}

/* Associe un identifiant à son index MSG_*, ou MSG_INCONNU. */
static uint8_t index_message(uint16_t id)
{
    uint8_t msg;

    switch (id)
    {
        case CAN_ID_OND_TEMP1:
            msg = MSG_OND_TEMP1;
            break;
        case CAN_ID_OND_TEMP3:
            msg = MSG_OND_TEMP3;
            break;
        case CAN_ID_OND_VITESSE:
            msg = MSG_OND_VITESSE;
            break;
        case CAN_ID_OND_COURANTS:
            msg = MSG_OND_COURANTS;
            break;
        case CAN_ID_OND_TENSIONS:
            msg = MSG_OND_TENSIONS;
            break;
        case CAN_ID_OND_ETATS:
            msg = MSG_OND_ETATS;
            break;
        case CAN_ID_OND_FAUTES:
            msg = MSG_OND_FAUTES;
            break;
        case CAN_ID_BMS_PACK:
            msg = MSG_BMS_PACK;
            break;
        case CAN_ID_BMS_CELLULES:
            msg = MSG_BMS_CELLULES;
            break;
        default:
            msg = MSG_INCONNU;
            break;
    }
    return msg;
}

/* Copie les signaux d'un message connu dans l'image du bus. */
static void extraire_signaux(ImageBus *bus, uint8_t msg, const uint8_t d[8])
{
    SignauxDrive *drv = &bus->drive;
    SignauxBms   *bms = &bus->bms;

    switch (msg)
    {
        case MSG_OND_TEMP1:
            drv->temp_module_a_dC = can_get_i16(&d[OCTET_0]);
            drv->temp_module_b_dC = can_get_i16(&d[OCTET_2]);
            drv->temp_module_c_dC = can_get_i16(&d[OCTET_4]);
            drv->temp_carte_dC    = can_get_i16(&d[OCTET_6]);
            break;
        case MSG_OND_TEMP3:
            drv->temp_liquide_dC  = can_get_i16(&d[OCTET_0]);
            drv->temp_moteur_dC   = can_get_i16(&d[OCTET_4]);
            break;
        case MSG_OND_VITESSE:
            drv->angle_ddeg       = can_get_i16(&d[OCTET_0]);
            drv->vitesse_rpm      = can_get_i16(&d[OCTET_2]);
            drv->frequence_dHz    = can_get_i16(&d[OCTET_4]);
            break;
        case MSG_OND_COURANTS:
            drv->courant_a_dA     = can_get_i16(&d[OCTET_0]);
            drv->courant_b_dA     = can_get_i16(&d[OCTET_2]);
            drv->courant_c_dA     = can_get_i16(&d[OCTET_4]);
            drv->courant_cc_dA    = can_get_i16(&d[OCTET_6]);
            break;
        case MSG_OND_TENSIONS:
            drv->tension_cc_dV     = can_get_i16(&d[OCTET_0]);
            drv->tension_sortie_dV = can_get_i16(&d[OCTET_2]);
            drv->vd_dV             = can_get_i16(&d[OCTET_4]);
            drv->vq_dV             = can_get_i16(&d[OCTET_6]);
            break;
        case MSG_OND_ETATS:
            drv->etat_vsm         = can_get_u16(&d[OCTET_0]);
            drv->drapeaux_etat    = d[OCTET_6];
            break;
        case MSG_OND_FAUTES:
            drv->fautes_post      = can_get_u32(&d[OCTET_0]);
            drv->fautes_run       = can_get_u32(&d[OCTET_4]);
            break;
        case MSG_BMS_PACK:
            bms->courant_dA       = can_get_i16(&d[OCTET_0]);
            bms->tension_dV       = can_get_u16(&d[OCTET_2]);
            bms->soc_demi_pct     = d[OCTET_4];
            bms->dcl_A            = can_get_u16(&d[OCTET_5]);
            bms->drapeaux         = d[OCTET_7];
            break;
        case MSG_BMS_CELLULES:
            bms->ccl_A            = can_get_u16(&d[OCTET_0]);
            bms->cellule_min_mV   = can_get_u16(&d[OCTET_2]);
            bms->cellule_max_mV   = can_get_u16(&d[OCTET_4]);
            bms->temp_max_C       = octet_signe(d[OCTET_6]);
            bms->temp_moy_C       = octet_signe(d[OCTET_7]);
            break;
        default:
            /* index_message() ne retourne jamais d'autre valeur ici */
            break;
    }
}

/* ---------------------------------------------------------------------------
 * Interface
 * ------------------------------------------------------------------------- */

void decodage_init(ImageBus *bus)
{
    static const ImageBus vide = {0};
    *bus = vide;
}

uint8_t decodage_trame(ImageBus *bus, uint16_t id, const uint8_t donnees[8],
                       uint8_t dlc, uint32_t t_ms)
{
    uint8_t resultat;
    const uint8_t msg = index_message(id);

    if (msg == MSG_INCONNU)
    {
        bus->nb_rejets_id++;
        resultat = DECODAGE_REJET_ID;
    }
    else if (dlc != DECODAGE_DLC_ATTENDU)
    {
        /* On ne lit rien : les octets au-delà de dlc ne sont pas valides (18.1). */
        bus->nb_rejets_dlc++;
        resultat = DECODAGE_REJET_DLC;
    }
    else
    {
        extraire_signaux(bus, msg, donnees);
        bus->t_recu_ms[msg] = t_ms;
        bus->recu_masque = (uint16_t)(bus->recu_masque | (uint16_t)(1u << msg));
        bus->nb_decodees++;
        resultat = DECODAGE_OK;
    }
    return resultat;
}

uint8_t decodage_present(const ImageBus *bus, uint8_t msg, uint32_t t_ms, uint32_t delai_ms)
{
    uint8_t present = 0u;

    if (msg < MSG_NB)
    {
        if ((bus->recu_masque & (uint16_t)(1u << msg)) != 0u)
        {
            /* Soustraction non signée : correcte au débordement de t_ms. */
            if ((t_ms - bus->t_recu_ms[msg]) < delai_ms)
            {
                present = 1u;
            }
        }
    }
    return present;
}
