/**
 * @file    test_ecu.c
 * @brief   Tests unitaires de decodage_trame() et de la machine à états.
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 *
 * POURQUOI CES TESTS SONT POSSIBLES SANS LE BUS (question 5.2)
 *   decodage_trame() et commande_pas() sont des fonctions PURES : elles ne
 *   lisent ni le CAN, ni B1, ni l'horloge. Le bus est remplacé par des trames
 *   fabriquées ici, B1 par un paramètre 0/1 et l'heure par un compteur que le
 *   test fait avancer lui-même. On peut ainsi rejouer en quelques
 *   millisecondes des scénarios difficiles à produire sur le banc (perte du
 *   BMS, faute pendant un appui, limite de puissance précise).
 *
 * Couverture (GUIDE_ECU_MISRA, section 5) :
 *   1. décodage de chaque message, dont une valeur négative
 *   2. rejet d'un identifiant inconnu et d'un DLC incorrect
 *   3. ATTENTE -> PRÊT -> ROULE
 *   4. faute du drive avec B1 maintenu, puis retour en PRÊT (pas en ROULE)
 *   5. perte du BMS en ROULE
 *   6. limite de puissance : 300 V, DCL 10 A, 4775 tr/min -> 5,4 N·m
 *   7. appui long en ROULE -> PRÊT
 *   + drive verrouillé, drive inactif, couple limité en ROULE.
 */
#include <stddef.h>
#include "test_ecu.h"
#include "ecu_decodage.h"
#include "ecu_commande.h"
#include "can_ids.h"
#include "console.h"

#define T_PAS_MS            10u      /* pas de simulation = période de commande */
#define T_DEBUT_MS          1000u
#define DLC_OK              8u
#define DLC_INCORRECT       6u
#define ID_INCONNU          0x123u

/* Valeurs de référence du pack pendant les scénarios. */
#define REF_TENSION_DV      3800u    /* 380,0 V */
#define REF_SOC             200u     /* 100 %   */
#define REF_DCL_A           200u

/* Valeurs du test de limite de puissance (énoncé, étape 5.2). */
#define LIM_TENSION_DV      3000u    /* 300 V          */
#define LIM_DCL_A           10u
#define LIM_VITESSE_RPM     4775
#define LIM_ATTENDU_DNM     54       /* 5,4 N·m        */

/* Valeurs du test de décodage. */
#define DEC_VITESSE_RPM     (-1234)
#define DEC_COURANT_DA      (-55)
#define DEC_TEMP_MOT_DC     553
#define DEC_TEMP_BMS_C      (-5)
#define DEC_CELL_MIN_MV     3950u
#define DEC_FAUTES_RUN      0x00000100u
#define DEC_TENSION_DV      3795u
#define DEC_SOC             171u
#define DEC_DCL_A           150u

/* Durées des scénarios. */
#define DUREE_APPUI_COURT   100u
#define DUREE_STABLE        50u
#define DUREE_PERTE_BMS     600u
#define DUREE_APPUI_LONG    1100u
#define DUREE_INACTIF       400u

static uint32_t s_nb_tests;
static uint32_t s_nb_echecs;

/* ---------------------------------------------------------------------------
 * Fabrication des trames
 * ------------------------------------------------------------------------- */

static void trame_vide(uint8_t d[8])
{
    uint8_t i;
    for (i = 0u; i < DLC_OK; i++)
    {
        d[i] = 0u;
    }
}

/* 0x0AA : état VSM et octet 6 (actif / verrouillé). */
static void envoyer_etats(ImageBus *bus, uint8_t drapeaux, uint32_t t_ms)
{
    uint8_t d[8];
    trame_vide(d);
    can_put_u16(&d[0], (uint16_t)ETAT_VSM_PRET);
    d[6] = drapeaux;
    (void)decodage_trame(bus, CAN_ID_OND_ETATS, d, DLC_OK, t_ms);
}

/* 0x0AB : fautes de fonctionnement. */
static void envoyer_fautes(ImageBus *bus, uint32_t fautes_run, uint32_t t_ms)
{
    uint8_t d[8];
    trame_vide(d);
    can_put_u32(&d[4], fautes_run);
    (void)decodage_trame(bus, CAN_ID_OND_FAUTES, d, DLC_OK, t_ms);
}

/* 0x6B0 : pack. */
static void envoyer_pack(ImageBus *bus, uint16_t tension_dV, uint16_t dcl_A, uint32_t t_ms)
{
    uint8_t d[8];
    trame_vide(d);
    can_put_u16(&d[2], tension_dV);
    d[4] = (uint8_t)REF_SOC;
    can_put_u16(&d[5], dcl_A);
    (void)decodage_trame(bus, CAN_ID_BMS_PACK, d, DLC_OK, t_ms);
}

/* 0x0A5 : vitesse. */
static void envoyer_vitesse(ImageBus *bus, int16_t vitesse_rpm, uint32_t t_ms)
{
    uint8_t d[8];
    trame_vide(d);
    can_put_i16(&d[2], vitesse_rpm);
    (void)decodage_trame(bus, CAN_ID_OND_VITESSE, d, DLC_OK, t_ms);
}

/*
 * Fait tourner la commande de t_debut à t_debut + duree, par pas de 10 ms.
 * À chaque pas, le drive (drapeaux donnés) et, si bms_vivant, le BMS
 * envoient leurs trames de présence. Retourne l'heure atteinte.
 */
static uint32_t simuler(EtatCommande *cmd, ImageBus *bus, uint8_t bouton,
                        uint8_t drapeaux_drive, uint8_t bms_vivant,
                        uint32_t t_debut, uint32_t duree)
{
    uint32_t t = t_debut;

    while ((t - t_debut) < duree)
    {
        envoyer_etats(bus, drapeaux_drive, t);
        if (bms_vivant != 0u)
        {
            envoyer_pack(bus, (uint16_t)REF_TENSION_DV, (uint16_t)REF_DCL_A, t);
        }
        commande_pas(cmd, bus, bouton, t);
        t += T_PAS_MS;
    }
    return t;
}

/* Amène un système neuf en ROULE ; retourne l'heure atteinte. */
static uint32_t amener_en_roule(EtatCommande *cmd, ImageBus *bus)
{
    uint32_t t;

    decodage_init(bus);
    commande_init(cmd, 0u);
    envoyer_fautes(bus, 0u, T_DEBUT_MS);
    t = simuler(cmd, bus, 0u, ETAT_BIT_ACTIF, 1u, T_DEBUT_MS, DUREE_STABLE);      /* -> PRÊT  */
    t = simuler(cmd, bus, 1u, ETAT_BIT_ACTIF, 1u, t, DUREE_APPUI_COURT);           /* appui    */
    t = simuler(cmd, bus, 0u, ETAT_BIT_ACTIF, 1u, t, DUREE_STABLE);                /* -> ROULE */
    return t;
}

/* ---------------------------------------------------------------------------
 * Affichage des résultats
 * ------------------------------------------------------------------------- */

static void resultat(const char nom[], uint8_t reussi, void (*attendre)(void))
{
    s_nb_tests++;
    console_texte("TEST ");
    console_naturel(s_nb_tests);
    console_texte(" ");
    console_texte(nom);
    if (reussi != 0u)
    {
        console_texte(" : OK");
    }
    else
    {
        console_texte(" : ECHEC");
        s_nb_echecs++;
    }
    (void)console_envoyer();
    if (attendre != NULL)
    {
        attendre();
    }
}

/* ---------------------------------------------------------------------------
 * Tests
 * ------------------------------------------------------------------------- */

static uint8_t test_decodage_messages(void)
{
    static const uint16_t ids[MSG_NB] =
    {
        CAN_ID_OND_TEMP1, CAN_ID_OND_TEMP3, CAN_ID_OND_VITESSE, CAN_ID_OND_COURANTS,
        CAN_ID_OND_TENSIONS, CAN_ID_OND_ETATS, CAN_ID_OND_FAUTES, CAN_ID_BMS_PACK,
        CAN_ID_BMS_CELLULES
    };
    ImageBus bus;
    uint8_t d[8];
    uint8_t i;
    uint8_t ok = 1u;

    decodage_init(&bus);
    for (i = 0u; i < MSG_NB; i++)
    {
        trame_vide(d);
        switch (ids[i])
        {
            case CAN_ID_OND_TEMP3:
                can_put_i16(&d[4], (int16_t)DEC_TEMP_MOT_DC);
                break;
            case CAN_ID_OND_VITESSE:
                can_put_i16(&d[2], (int16_t)DEC_VITESSE_RPM);
                break;
            case CAN_ID_OND_COURANTS:
                can_put_i16(&d[6], (int16_t)DEC_COURANT_DA);
                break;
            case CAN_ID_OND_ETATS:
                can_put_u16(&d[0], (uint16_t)ETAT_VSM_MOTEUR);
                d[6] = ETAT_BIT_ACTIF;
                break;
            case CAN_ID_OND_FAUTES:
                can_put_u32(&d[4], DEC_FAUTES_RUN);
                break;
            case CAN_ID_BMS_PACK:
                can_put_u16(&d[2], (uint16_t)DEC_TENSION_DV);
                d[4] = (uint8_t)DEC_SOC;
                can_put_u16(&d[5], (uint16_t)DEC_DCL_A);
                d[7] = BMS_BIT_FAUTE;
                break;
            case CAN_ID_BMS_CELLULES:
                can_put_u16(&d[2], (uint16_t)DEC_CELL_MIN_MV);
                d[6] = (uint8_t)0xFBu;           /* -5 °C en complément à deux */
                break;
            default:
                /* 0x0A0, 0x0A7 : trame nulle */
                break;
        }
        if (decodage_trame(&bus, ids[i], d, DLC_OK, T_DEBUT_MS) != DECODAGE_OK)
        {
            ok = 0u;
        }
    }

    if ((bus.nb_decodees != (uint32_t)MSG_NB) ||
        (bus.drive.temp_moteur_dC != (int16_t)DEC_TEMP_MOT_DC) ||
        (bus.drive.etat_vsm != (uint16_t)ETAT_VSM_MOTEUR) ||
        (bus.drive.drapeaux_etat != ETAT_BIT_ACTIF) ||
        (bus.drive.fautes_run != DEC_FAUTES_RUN) ||
        (bus.bms.tension_dV != (uint16_t)DEC_TENSION_DV) ||
        (bus.bms.soc_demi_pct != (uint8_t)DEC_SOC) ||
        (bus.bms.dcl_A != (uint16_t)DEC_DCL_A) ||
        (bus.bms.drapeaux != BMS_BIT_FAUTE) ||
        (bus.bms.cellule_min_mV != (uint16_t)DEC_CELL_MIN_MV))
    {
        ok = 0u;
    }
    return ok;
}

static uint8_t test_valeurs_negatives(void)
{
    ImageBus bus;
    uint8_t d[8];
    uint8_t ok = 1u;

    decodage_init(&bus);
    trame_vide(d);
    can_put_i16(&d[2], (int16_t)DEC_VITESSE_RPM);
    (void)decodage_trame(&bus, CAN_ID_OND_VITESSE, d, DLC_OK, T_DEBUT_MS);
    trame_vide(d);
    can_put_i16(&d[6], (int16_t)DEC_COURANT_DA);
    (void)decodage_trame(&bus, CAN_ID_OND_COURANTS, d, DLC_OK, T_DEBUT_MS);
    trame_vide(d);
    d[6] = (uint8_t)0xFBu;
    (void)decodage_trame(&bus, CAN_ID_BMS_CELLULES, d, DLC_OK, T_DEBUT_MS);

    if ((bus.drive.vitesse_rpm != (int16_t)DEC_VITESSE_RPM) ||
        (bus.drive.courant_cc_dA != (int16_t)DEC_COURANT_DA) ||
        (bus.bms.temp_max_C != (int8_t)DEC_TEMP_BMS_C))
    {
        ok = 0u;
    }
    return ok;
}

static uint8_t test_rejet_dlc(void)
{
    ImageBus bus;
    uint8_t d[8];
    uint8_t r;

    decodage_init(&bus);
    trame_vide(d);
    can_put_i16(&d[2], (int16_t)DEC_VITESSE_RPM);
    r = decodage_trame(&bus, CAN_ID_OND_VITESSE, d, DLC_INCORRECT, T_DEBUT_MS);

    return ((r == DECODAGE_REJET_DLC) && (bus.nb_rejets_dlc == 1u) &&
            (bus.nb_decodees == 0u) && (bus.drive.vitesse_rpm == 0) &&
            (bus.recu_masque == 0u)) ? 1u : 0u;
}

static uint8_t test_rejet_id(void)
{
    ImageBus bus;
    uint8_t d[8];
    uint8_t r;

    decodage_init(&bus);
    trame_vide(d);
    r = decodage_trame(&bus, (uint16_t)ID_INCONNU, d, DLC_OK, T_DEBUT_MS);

    return ((r == DECODAGE_REJET_ID) && (bus.nb_rejets_id == 1u) &&
            (bus.nb_decodees == 0u)) ? 1u : 0u;
}

static uint8_t test_attente_pret_roule(void)
{
    ImageBus bus;
    EtatCommande cmd;
    uint8_t ok = 1u;
    uint8_t trame[8];
    uint32_t t;

    decodage_init(&bus);
    commande_init(&cmd, 0u);

    /* Rien reçu : on reste en ATTENTE, commande nulle. */
    commande_pas(&cmd, &bus, 0u, T_DEBUT_MS);
    if ((cmd.etat != ECU_ETAT_ATTENTE) || (cmd.activation != 0u))
    {
        ok = 0u;
    }

    envoyer_fautes(&bus, 0u, T_DEBUT_MS);
    t = simuler(&cmd, &bus, 0u, ETAT_BIT_ACTIF, 1u, T_DEBUT_MS, DUREE_STABLE);
    if (cmd.etat != ECU_ETAT_PRET)
    {
        ok = 0u;
    }
    t = simuler(&cmd, &bus, 1u, ETAT_BIT_ACTIF, 1u, t, DUREE_APPUI_COURT);
    (void)simuler(&cmd, &bus, 0u, ETAT_BIT_ACTIF, 1u, t, DUREE_STABLE);
    commande_encoder(&cmd, trame);
    if ((cmd.etat != ECU_ETAT_ROULE) || (cmd.activation != 1u) ||
        ((trame[5] & CMD_BIT_ACTIVATION) == 0u))
    {
        ok = 0u;
    }
    return ok;
}

static uint8_t test_drive_verrouille(void)
{
    ImageBus bus;
    EtatCommande cmd;
    uint32_t t;
    const uint8_t verrou = ETAT_BIT_VERROU;

    decodage_init(&bus);
    commande_init(&cmd, 0u);
    envoyer_fautes(&bus, 0u, T_DEBUT_MS);
    t = simuler(&cmd, &bus, 0u, verrou, 1u, T_DEBUT_MS, DUREE_STABLE);
    t = simuler(&cmd, &bus, 1u, verrou, 1u, t, DUREE_APPUI_COURT);
    (void)simuler(&cmd, &bus, 0u, verrou, 1u, t, DUREE_STABLE);

    return (cmd.etat == ECU_ETAT_PRET) ? 1u : 0u;
}

static uint8_t test_faute_b1_maintenu(void)
{
    ImageBus bus;
    EtatCommande cmd;
    uint8_t ok = 1u;
    uint32_t t = amener_en_roule(&cmd, &bus);

    /* B1 enfoncé, puis faute du drive (D3 à GND : 0x00000100). */
    t = simuler(&cmd, &bus, 1u, ETAT_BIT_ACTIF, 1u, t, DUREE_STABLE);
    envoyer_fautes(&bus, FAUTE_RUN_MATERIELLE, t);
    t = simuler(&cmd, &bus, 1u, ETAT_BIT_ACTIF, 1u, t, DUREE_STABLE);
    if ((cmd.etat != ECU_ETAT_FAUTE) || (cmd.couple_dNm != 0) || (cmd.activation != 0u))
    {
        ok = 0u;
    }

    /* La faute disparaît, B1 toujours enfoncé : on reste en FAUTE. */
    envoyer_fautes(&bus, 0u, t);
    t = simuler(&cmd, &bus, 1u, ETAT_BIT_ACTIF, 1u, t, DUREE_STABLE);
    if (cmd.etat != ECU_ETAT_FAUTE)
    {
        ok = 0u;
    }

    /* B1 relâché : PRÊT, et surtout PAS ROULE (F6). */
    (void)simuler(&cmd, &bus, 0u, ETAT_BIT_ACTIF, 1u, t, DUREE_STABLE);
    if ((cmd.etat != ECU_ETAT_PRET) || (cmd.activation != 0u))
    {
        ok = 0u;
    }
    return ok;
}

static uint8_t test_perte_bms(void)
{
    ImageBus bus;
    EtatCommande cmd;
    uint32_t t = amener_en_roule(&cmd, &bus);

    (void)simuler(&cmd, &bus, 0u, ETAT_BIT_ACTIF, 0u, t, DUREE_PERTE_BMS);

    return ((cmd.etat == ECU_ETAT_FAUTE) &&
            ((cmd.causes_memo & CAUSE_PERTE_BMS) != 0u) &&
            (cmd.activation == 0u)) ? 1u : 0u;
}

static uint8_t test_appui_long(void)
{
    ImageBus bus;
    EtatCommande cmd;
    uint32_t t = amener_en_roule(&cmd, &bus);
    uint8_t ok = 1u;

    t = simuler(&cmd, &bus, 1u, ETAT_BIT_ACTIF, 1u, t, DUREE_APPUI_LONG);
    if (cmd.etat != ECU_ETAT_PRET)
    {
        ok = 0u;
    }
    /* Le relâchement de cet appui long ne doit pas renvoyer en ROULE. */
    (void)simuler(&cmd, &bus, 0u, ETAT_BIT_ACTIF, 1u, t, DUREE_STABLE);
    if (cmd.etat != ECU_ETAT_PRET)
    {
        ok = 0u;
    }
    return ok;
}

static uint8_t test_drive_inactif(void)
{
    ImageBus bus;
    EtatCommande cmd;
    uint32_t t = amener_en_roule(&cmd, &bus);

    /* Le drive ne s'active pas : faute après 300 ms. Cette cause n'existe
     * qu'en ROULE ; une fois en FAUTE elle disparaît et, B1 étant relâché,
     * l'ECU revient en PRÊT (jamais en ROULE : F6). On vérifie donc que la
     * faute a eu lieu (causes_memo) et que le drive n'est plus activé. */
    (void)simuler(&cmd, &bus, 0u, 0u, 1u, t, DUREE_INACTIF);

    return ((cmd.etat != ECU_ETAT_ROULE) && (cmd.activation == 0u) &&
            ((cmd.causes_memo & CAUSE_DRIVE_INACTIF) != 0u)) ? 1u : 0u;
}

static uint8_t test_limite_puissance(void)
{
    const int16_t lim = commande_limite_puissance((uint16_t)LIM_TENSION_DV,
                                                  (uint16_t)LIM_DCL_A,
                                                  (int16_t)LIM_VITESSE_RPM);
    const int16_t lim_dcl0 = commande_limite_puissance((uint16_t)LIM_TENSION_DV, 0u,
                                                       (int16_t)LIM_VITESSE_RPM);
    const int16_t lim_neg = commande_limite_puissance((uint16_t)LIM_TENSION_DV,
                                                      (uint16_t)LIM_DCL_A,
                                                      (int16_t)(-LIM_VITESSE_RPM));

    return ((lim == (int16_t)LIM_ATTENDU_DNM) && (lim_dcl0 == 0) &&
            (lim_neg == (int16_t)LIM_ATTENDU_DNM)) ? 1u : 0u;
}

static uint8_t test_couple_limite_en_roule(void)
{
    ImageBus bus;
    EtatCommande cmd;
    uint32_t t = amener_en_roule(&cmd, &bus);

    /* Appui court : demande 10 N·m. */
    t = simuler(&cmd, &bus, 1u, ETAT_BIT_ACTIF, 1u, t, DUREE_APPUI_COURT);
    t = simuler(&cmd, &bus, 0u, ETAT_BIT_ACTIF, 1u, t, T_PAS_MS);
    /* Pack à 300 V, DCL 10 A, 4775 tr/min : le couple doit tomber à 5,4 N·m. */
    envoyer_vitesse(&bus, (int16_t)LIM_VITESSE_RPM, t);
    envoyer_pack(&bus, (uint16_t)LIM_TENSION_DV, (uint16_t)LIM_DCL_A, t);
    commande_pas(&cmd, &bus, 0u, t);

    return ((cmd.etat == ECU_ETAT_ROULE) &&
            (cmd.demande_dNm == (int16_t)CMD_DEMANDE_ROULE_DNM) &&
            (cmd.couple_dNm == (int16_t)LIM_ATTENDU_DNM)) ? 1u : 0u;
}

/* ---------------------------------------------------------------------------
 * Interface
 * ------------------------------------------------------------------------- */

uint32_t test_ecu_executer(void (*attendre_console)(void))
{
    s_nb_tests = 0u;
    s_nb_echecs = 0u;

    console_texte("=== Tests unitaires de l'ECU ===");
    (void)console_envoyer();
    if (attendre_console != NULL)
    {
        attendre_console();
    }

    resultat("decodage des 9 messages", test_decodage_messages(), attendre_console);
    resultat("valeurs negatives (rpm, Idc, temp. BMS)", test_valeurs_negatives(), attendre_console);
    resultat("rejet d'un DLC incorrect", test_rejet_dlc(), attendre_console);
    resultat("rejet d'un identifiant inconnu", test_rejet_id(), attendre_console);
    resultat("ATTENTE -> PRET -> ROULE", test_attente_pret_roule(), attendre_console);
    resultat("PRET, drive verrouille : pas de ROULE", test_drive_verrouille(), attendre_console);
    resultat("faute avec B1 maintenu puis PRET (pas ROULE)", test_faute_b1_maintenu(), attendre_console);
    resultat("perte du BMS en ROULE -> FAUTE", test_perte_bms(), attendre_console);
    resultat("appui long en ROULE -> PRET", test_appui_long(), attendre_console);
    resultat("drive inactif 300 ms apres ROULE -> FAUTE", test_drive_inactif(), attendre_console);
    resultat("limite 300 V, 10 A, 4775 rpm = 5.4 Nm", test_limite_puissance(), attendre_console);
    resultat("couple limite en ROULE", test_couple_limite_en_roule(), attendre_console);

    console_texte("=== ");
    console_naturel(s_nb_tests - s_nb_echecs);
    console_texte("/");
    console_naturel(s_nb_tests);
    console_texte(" tests reussis ===");
    (void)console_envoyer();
    if (attendre_console != NULL)
    {
        attendre_console();
    }
    return s_nb_echecs;
}
