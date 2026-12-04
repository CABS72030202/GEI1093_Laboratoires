/**
 * @file    ecu_donnees.h
 * @brief   Structures de données partagées par les modules de l'ECU.
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 *
 * Ce fichier ne contient que des types et des constantes : aucune fonction,
 * aucune dépendance au HAL ni à FreeRTOS. Il est inclus tel quel dans la
 * version bare-metal (A) et dans la version FreeRTOS (B).
 *
 *   ImageBus      : dernière valeur de chaque signal du tableau A.1, plus
 *                   l'instant de réception de chaque message.
 *   EtatCommande  : état de la machine à états de l'ECU (figure 2).
 *   SanteEcu      : compteurs de santé fournis par la couche matérielle
 *                   (A ou B) au module d'affichage.
 *
 * Unités : les signaux restent en entiers à l'échelle du message, avec le
 * suffixe de can_ids.h (_dC = 0,1 °C, _dA = 0,1 A, _dV = 0,1 V, ...).
 */
#ifndef ECU_DONNEES_H
#define ECU_DONNEES_H

#include <stdint.h>

/* ===========================================================================
 * Index des messages reçus (un horodatage par message)
 * ======================================================================== */
#define MSG_OND_TEMP1        0u   /* 0x0A0 */
#define MSG_OND_TEMP3        1u   /* 0x0A2 */
#define MSG_OND_VITESSE      2u   /* 0x0A5 */
#define MSG_OND_COURANTS     3u   /* 0x0A6 */
#define MSG_OND_TENSIONS     4u   /* 0x0A7 */
#define MSG_OND_ETATS        5u   /* 0x0AA : sert à détecter la perte du drive */
#define MSG_OND_FAUTES       6u   /* 0x0AB */
#define MSG_BMS_PACK         7u   /* 0x6B0 : sert à détecter la perte du BMS   */
#define MSG_BMS_CELLULES     8u   /* 0x6B1 */
#define MSG_NB               9u

/* ===========================================================================
 * Image du bus
 * ======================================================================== */

/** Signaux du drive (onduleur). */
typedef struct
{
    /* 0x0A0 */
    int16_t  temp_module_a_dC;
    int16_t  temp_module_b_dC;
    int16_t  temp_module_c_dC;
    int16_t  temp_carte_dC;
    /* 0x0A2 */
    int16_t  temp_liquide_dC;
    int16_t  temp_moteur_dC;
    /* 0x0A5 */
    int16_t  angle_ddeg;          /* 0,1 degré électrique */
    int16_t  vitesse_rpm;         /* tr/min, signée       */
    int16_t  frequence_dHz;
    /* 0x0A6 */
    int16_t  courant_a_dA;
    int16_t  courant_b_dA;
    int16_t  courant_c_dA;
    int16_t  courant_cc_dA;       /* positif en décharge  */
    /* 0x0A7 */
    int16_t  tension_cc_dV;
    int16_t  tension_sortie_dV;
    int16_t  vd_dV;
    int16_t  vq_dV;
    /* 0x0AA */
    uint16_t etat_vsm;            /* ETAT_VSM_*           */
    uint8_t  drapeaux_etat;       /* octet 6 : ETAT_BIT_ACTIF, ETAT_BIT_VERROU */
    /* 0x0AB */
    uint32_t fautes_post;
    uint32_t fautes_run;
} SignauxDrive;

/** Signaux du BMS. */
typedef struct
{
    /* 0x6B0 */
    int16_t  courant_dA;          /* positif en décharge  */
    uint16_t tension_dV;
    uint8_t  soc_demi_pct;        /* 0,5 % (200 = 100 %)  */
    uint16_t dcl_A;
    uint8_t  drapeaux;            /* BMS_BIT_*            */
    /* 0x6B1 */
    uint16_t ccl_A;
    uint16_t cellule_min_mV;
    uint16_t cellule_max_mV;
    int8_t   temp_max_C;
    int8_t   temp_moy_C;
} SignauxBms;

/** Image complète du bus vue par l'ECU. */
typedef struct
{
    SignauxDrive drive;
    SignauxBms   bms;
    uint32_t     t_recu_ms[MSG_NB];   /* instant de la dernière réception     */
    uint16_t     recu_masque;         /* bit i = message i reçu au moins une fois */
    uint32_t     nb_decodees;         /* trames acceptées                     */
    uint32_t     nb_rejets_dlc;       /* trames de longueur différente de 8   */
    uint32_t     nb_rejets_id;        /* identifiants inconnus                */
} ImageBus;

/* ===========================================================================
 * Machine à états de l'ECU (figure 2)
 * ======================================================================== */
#define ECU_ETAT_ATTENTE     0u
#define ECU_ETAT_PRET        1u
#define ECU_ETAT_ROULE       2u
#define ECU_ETAT_FAUTE       3u

/* Causes de faute (masque de bits, exigence F7). */
#define CAUSE_PERTE_DRIVE    0x01u   /* aucun 0x0AA depuis 100 ms          */
#define CAUSE_PERTE_BMS      0x02u   /* aucun 0x6B0 depuis 500 ms          */
#define CAUSE_FAUTE_DRIVE    0x04u   /* code de faute du drive non nul     */
#define CAUSE_FAUTE_BMS      0x08u   /* drapeau de faute du BMS            */
#define CAUSE_DRIVE_INACTIF  0x10u   /* drive inactif 300 ms après ROULE   */

/** État complet de la commande. */
typedef struct
{
    uint8_t  etat;                /* ECU_ETAT_*                              */
    uint8_t  causes;              /* CAUSE_* actives au dernier pas          */
    uint8_t  causes_memo;         /* causes qui ont provoqué la dernière faute */
    uint32_t t_entree_etat_ms;    /* instant d'entrée dans l'état courant    */

    /* Demande du pilote (bouton B1) */
    uint8_t  bouton_prec;         /* 1 = appuyé au pas précédent             */
    uint8_t  appui_consomme;      /* 1 = l'appui en cours ne doit plus rien déclencher */
    uint32_t t_appui_ms;          /* début de l'appui en cours               */

    /* Sorties (trame 0x0C0) */
    int16_t  demande_dNm;         /* demande du pilote : 0 ou 10 N·m          */
    int16_t  limite_dNm;          /* limite de puissance calculée (F9)        */
    int16_t  couple_dNm;          /* couple envoyé = min(demande, limite)     */
    uint8_t  activation;          /* 1 seulement en ROULE                     */
} EtatCommande;

/* ===========================================================================
 * Santé du système (fournie par la couche matérielle, affichée par ecu_affichage)
 * ======================================================================== */
typedef struct
{
    uint32_t t_ms;                /* heure courante                          */
    uint32_t cycles;              /* cycles de commande exécutés             */
    uint32_t cycles_manques;      /* périodes de 10 ms sautées (F11)         */
    uint32_t debordements_rx;     /* trames perdues : file de réception pleine (F11) */
    uint32_t echecs_mutex;        /* B seulement : mutex non obtenu à temps  */
    uint32_t lignes_perdues;      /* console occupée                         */
    uint32_t can_rx;              /* trames remises par le pilote            */
    uint32_t can_tx;
    uint32_t can_rejets_tx;
    uint8_t  can_file_max;
    uint8_t  can_tec;
    uint8_t  can_rec;
    uint8_t  can_lec;
    uint8_t  can_passif;
    uint8_t  can_bus_off;
    /* B seulement (avec_rtos = 1) : marges de pile en mots et tas minimal */
    uint8_t  avec_rtos;
    uint32_t pile_reception;
    uint32_t pile_commande;
    uint32_t pile_affichage;
    uint32_t tas_min_octets;
} SanteEcu;

#endif /* ECU_DONNEES_H */
