/**
 * @file    can_ids.h
 * @brief   Dictionnaire des messages CAN du banc d'essai (ECU, onduleur, BMS).
 *
 * POURQUOI UN DICTIONNAIRE COMMUN ?
 *   Sur un bus CAN, une trame ne contient ni nom ni unité : seulement un
 *   identifiant (11 bits) et 0 à 8 octets. L'émetteur et le récepteur doivent
 *   donc s'entendre AVANT sur la signification de chaque octet. Ce fichier est
 *   ce contrat : il est copié tel quel dans les trois projets. Si vous changez
 *   un format ici, recompilez les trois cartes.
 *
 * ORDRE DES OCTETS
 *   Toutes les valeurs de 16 ou 32 bits sont en little-endian (octet de poids
 *   faible en premier), comme dans le protocole du drive réel.
 *   Exemple : 400,0 V = 4000 dV = 0x0FA0 -> d[2] = 0xA0, d[3] = 0x0F.
 *
 * UNITÉS
 *   Les valeurs circulent en ENTIERS avec un facteur d'échelle fixe, jamais en
 *   float. Le suffixe des noms rappelle l'unité :
 *     _dNm = 0,1 N·m    _dA = 0,1 A    _dV = 0,1 V    _dC = 0,1 °C
 *     _dHz = 0,1 Hz     _mV = mV       _A  = A        _demi_pct = 0,5 %
 *
 * SOURCES
 *   - Onduleur : identifiants par défaut et formats du document « CAN Protocol »
 *     du drive réel (à vérifier dans sa documentation, selon la version du firmware).
 *     Seuls les champs utiles au banc sont décrits.
 *   - BMS : format PROVISOIRE choisi pour le banc. Avec le vrai BMS,
 *     les messages se définissent dans son logiciel de configuration ; il faudra alors
 *     adapter ce fichier et la fonction de décodage de l'ECU.
 */
#ifndef CAN_IDS_H
#define CAN_IDS_H

#include <stdint.h>

/* ===========================================================================
 * 1. IDENTIFIANTS (11 bits, trames standard)
 *
 *    Rappel : le plus petit identifiant gagne l'arbitrage. Les messages
 *    rapides de l'onduleur (0x0A_) passent donc avant la commande (0x0C0),
 *    elle-même avant le BMS (0x6B_).
 * ======================================================================== */

/* --- Onduleur -> ECU ---------------------------------------------------- */
#define CAN_ID_OND_TEMP1         0x0A0u  /* températures des modules IGBT    100 ms */
#define CAN_ID_OND_TEMP3         0x0A2u  /* liquide, moteur                  100 ms */
#define CAN_ID_OND_VITESSE       0x0A5u  /* position, vitesse, fréquence      10 ms */
#define CAN_ID_OND_COURANTS      0x0A6u  /* courants de phase et courant CC   10 ms */
#define CAN_ID_OND_TENSIONS      0x0A7u  /* tension CC et tension de sortie   10 ms */
#define CAN_ID_OND_ETATS         0x0AAu  /* états internes                    10 ms */
#define CAN_ID_OND_FAUTES        0x0ABu  /* codes de faute                    10 ms */

/* --- ECU -> onduleur ---------------------------------------------------- */
#define CAN_ID_OND_COMMANDE      0x0C0u  /* commande de couple                10 ms */

/* --- BMS -> ECU (et BMS -> onduleur pour la tension) -------------------- */
#define CAN_ID_BMS_PACK          0x6B0u  /* courant, tension, SOC, DCL       100 ms */
#define CAN_ID_BMS_CELLULES      0x6B1u  /* CCL, cellules min/max, temp.     100 ms */

/* ===========================================================================
 * 2. PÉRIODES ET DÉLAIS (ms)
 * ======================================================================== */
#define PERIODE_RAPIDE_MS        10u     /* 0x0A5, 0x0A6, 0x0A7, 0x0AA, 0x0AB, 0x0C0 */
#define PERIODE_LENTE_MS         100u    /* 0x0A0, 0x0A2, 0x6B0, 0x6B1 */

/* Délai au-delà duquel un message est déclaré perdu. Règle pratique :
 * environ 10 périodes pour un message rapide, 5 pour un message lent. */
#define DELAI_PERTE_RAPIDE_MS    100u
#define DELAI_PERTE_LENTE_MS     500u

/* Délai de l'onduleur : sans commande 0x0C0 pendant ce temps, il se désactive
 * et se reverrouille (paramètre EEPROM de l'onduleur réel, à vérifier). */
#define DELAI_COMMANDE_OND_MS    300u

/* ===========================================================================
 * 3. FORMAT DES MESSAGES
 * ======================================================================== */

/* --- 0x0A0 : températures n° 1 (onduleur) -------------------------------
 *   [0..1] module A           int16  0,1 °C
 *   [2..3] module B           int16  0,1 °C
 *   [4..5] module C           int16  0,1 °C
 *   [6..7] carte de commande  int16  0,1 °C  (gate driver board)            */

/* --- 0x0A2 : températures n° 3 (onduleur) -------------------------------
 *   [0..1] liquide de refroidissement  int16  0,1 °C
 *   [2..3] point chaud                 int16  0,1 °C  (non émulé : 0)
 *   [4..5] moteur                      int16  0,1 °C
 *   [6..7] torque shudder              int16          (non émulé : 0)       */

/* --- 0x0A5 : position et vitesse du moteur ------------------------------
 *   [0..1] angle électrique        int16  0,1 degré
 *   [2..3] vitesse                 int16  tr/min (signée)
 *   [4..5] fréquence électrique    int16  0,1 Hz
 *   [6..7] delta du résolveur      int16  0,1 degré (non émulé : 0)         */

/* --- 0x0A6 : courants -----------------------------------------------------
 *   [0..1] phase A    int16  0,1 A  (valeur instantanée)
 *   [2..3] phase B    int16  0,1 A
 *   [4..5] phase C    int16  0,1 A
 *   [6..7] bus CC     int16  0,1 A  (positif = la batterie fournit)         */

/* --- 0x0A7 : tensions -----------------------------------------------------
 *   [0..1] bus CC                int16  0,1 V
 *   [2..3] tension de sortie     int16  0,1 V (crête, phase-neutre)
 *   [4..5] Vd                    int16  0,1 V
 *   [6..7] Vq                    int16  0,1 V                               */

/* --- 0x0AA : états internes -----------------------------------------------
 *   [0..1] état de la machine VSM   uint16 (voir ETAT_VSM_*)
 *   [2]    fréquence MLI            kHz
 *   [3]    état de l'onduleur       (non émulé : 0)
 *   [4]    état des relais          (non émulé : 0)
 *   [5]    bit 0 : mode (0 = couple, 1 = vitesse)
 *   [6]    bit 0 : onduleur activé
 *          bit 7 : verrouillage d'activation (lockout) actif
 *   [7]    bit 0 : direction commandée                                      */
#define ETAT_VSM_ATTENTE         0u      /* VSM start state */
#define ETAT_VSM_PRET            4u      /* ready state, onduleur désactivé */
#define ETAT_VSM_MOTEUR          6u      /* motor running state */
#define ETAT_VSM_FAUTE           7u      /* blink fault code state */
#define ETAT_BIT_ACTIF           0x01u
#define ETAT_BIT_VERROU          0x80u

/* --- 0x0AB : codes de faute -----------------------------------------------
 *   [0..3] fautes POST (auto-test au démarrage)   uint32, 0 = aucune
 *   [4..7] fautes de fonctionnement (run faults)  uint32, 0 = aucune
 *
 *   Bits des fautes de fonctionnement utilisés par l'émulateur (numérotation
 *   du document du drive réel, à vérifier) :                                       */
#define FAUTE_RUN_SURVITESSE     0x00000001u  /* bit 0  : motor over-speed      */
#define FAUTE_RUN_SURTENSION     0x00000004u  /* bit 2  : over-voltage          */
#define FAUTE_RUN_SURCHAUFFE_OND 0x00000008u  /* bit 3  : inverter over-temp.   */
#define FAUTE_RUN_MATERIELLE     0x00000100u  /* bit 8  : gate / désaturation   */
#define FAUTE_RUN_SOUS_TENSION   0x00000400u  /* bit 10 : under-voltage         */
#define FAUTE_RUN_PERTE_CMD      0x00000800u  /* bit 11 : CAN command lost      */
#define FAUTE_RUN_SURCHAUFFE_MOT 0x00001000u  /* bit 12 : motor over-temp.      */

/* --- 0x0C0 : commande de l'onduleur (ECU -> onduleur) ----------------------
 *   [0..1] couple demandé       int16  0,1 N·m
 *   [2..3] vitesse demandée     int16  tr/min (0 en mode couple)
 *   [4]    direction            0 = arrière, 1 = avant
 *   [5]    bit 0 : activation de l'onduleur
 *          bit 1 : décharge du bus CC
 *          bit 2 : mode vitesse
 *   [6..7] limite de couple     int16  0,1 N·m (0 = valeur EEPROM)
 *
 *   VERROUILLAGE (lockout) : l'onduleur refuse de s'activer tant qu'il n'a pas
 *   reçu au moins une commande avec le bit d'activation à 0. Après une faute
 *   ou une perte de commande, il se reverrouille.                             */
#define CMD_BIT_ACTIVATION       0x01u
#define CMD_BIT_DECHARGE         0x02u
#define CMD_BIT_MODE_VITESSE     0x04u
#define CMD_DIRECTION_AVANT      1u

/* --- 0x6B0 : état du pack (BMS, format PROVISOIRE) -------------------------
 *   [0..1] courant du pack     int16   0,1 A  (positif = décharge)
 *   [2..3] tension du pack     uint16  0,1 V
 *   [4]    état de charge SOC  uint8   0,5 %  (200 = 100 %)
 *   [5..6] DCL                 uint16  A      (limite de courant de décharge)
 *   [7]    drapeaux            voir BMS_BIT_*                                */
#define BMS_BIT_FAUTE            0x01u   /* au moins une faute ci-dessous      */
#define BMS_BIT_SOUS_TENSION     0x02u   /* cellule minimale sous le seuil     */
#define BMS_BIT_SURCHAUFFE       0x04u   /* température du pack trop élevée    */
#define BMS_BIT_FAUTE_EXTERNE    0x08u   /* entrée FAUTE de l'émulateur        */

/* --- 0x6B1 : cellules (BMS, format PROVISOIRE) -----------------------------
 *   [0..1] CCL                     uint16  A   (limite de courant de charge)
 *   [2..3] tension cellule min.    uint16  mV
 *   [4..5] tension cellule max.    uint16  mV
 *   [6]    température max.        int8    °C
 *   [7]    température moyenne     int8    °C                               */

/* ===========================================================================
 * 4. ENCODAGE ET DÉCODAGE LITTLE-ENDIAN
 *
 *    Ces fonctions évitent les conversions de pointeurs du type
 *    *(int16_t *)&d[2], qui dépendent de l'alignement et de l'ordre des octets
 *    du processeur (et que MISRA-C interdit, règle 11.3).
 * ======================================================================== */

/** Écrit v dans d[0] (poids faible) et d[1] (poids fort). */
static inline void can_put_u16(uint8_t d[], uint16_t v)
{
    d[0] = (uint8_t)(v & 0xFFu);
    d[1] = (uint8_t)((v >> 8u) & 0xFFu);
}

/** Version signée : le complément à deux est conservé bit pour bit. */
static inline void can_put_i16(uint8_t d[], int16_t v)
{
    can_put_u16(d, (uint16_t)v);
}

/** Écrit v sur 4 octets, poids faible en premier. */
static inline void can_put_u32(uint8_t d[], uint32_t v)
{
    d[0] = (uint8_t)(v & 0xFFu);
    d[1] = (uint8_t)((v >> 8u) & 0xFFu);
    d[2] = (uint8_t)((v >> 16u) & 0xFFu);
    d[3] = (uint8_t)((v >> 24u) & 0xFFu);
}

/** Lit un entier non signé de 16 bits à partir de d[0] et d[1]. */
static inline uint16_t can_get_u16(const uint8_t d[])
{
    return (uint16_t)((uint16_t)d[0] | (uint16_t)((uint16_t)d[1] << 8u));
}

/** Lit un entier signé de 16 bits (complément à deux). */
static inline int16_t can_get_i16(const uint8_t d[])
{
    return (int16_t)can_get_u16(d);
}

/** Lit un entier non signé de 32 bits à partir de d[0] à d[3]. */
static inline uint32_t can_get_u32(const uint8_t d[])
{
    return (uint32_t)d[0]
         | ((uint32_t)d[1] << 8u)
         | ((uint32_t)d[2] << 16u)
         | ((uint32_t)d[3] << 24u);
}

/* ===========================================================================
 * 5. SATURATION
 *    Un float converti en int16_t hors plage donne un résultat indéfini en C.
 *    On sature donc toujours avant de convertir.
 * ======================================================================== */
static inline int16_t can_sat_i16(float v)
{
    int16_t r;
    if (v > 32767.0f)
    {
        r = (int16_t)32767;
    }
    else if (v < -32768.0f)
    {
        r = (int16_t)(-32768);
    }
    else
    {
        r = (int16_t)v;
    }
    return r;
}

static inline uint16_t can_sat_u16(float v)
{
    uint16_t r;
    if (v > 65535.0f)
    {
        r = (uint16_t)65535u;
    }
    else if (v < 0.0f)
    {
        r = 0u;
    }
    else
    {
        r = (uint16_t)v;
    }
    return r;
}

#endif /* CAN_IDS_H */
