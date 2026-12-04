/**
 * @file    ecu_commande.c
 * @brief   Machine à états ATTENTE / PRÊT / ROULE / FAUTE et commande 0x0C0.
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 *
 * Module PUR (ni HAL, ni FreeRTOS, ni variable globale).
 *
 *   ATTENTE --(drive et BMS présents, aucune faute)--> PRÊT
 *   ATTENTE --(drive et BMS présents, une faute)-----> FAUTE
 *   PRÊT    --(appui court, drive déverrouillé)------> ROULE
 *   ROULE   --(appui long >= 1 s)--------------------> PRÊT
 *   ROULE   --(appui court)--------------------------> ROULE (demande 0 <-> 10 N·m)
 *   PRÊT, ROULE --(toute cause de faute)-------------> FAUTE
 *   FAUTE   --(plus aucune cause ET B1 relâché)------> PRÊT  (jamais ROULE : F6)
 *
 * Seul l'état ROULE envoie l'activation à 1 et un couple non nul (F8).
 *
 * GESTION DU BOUTON
 *   Un appui court est reconnu au RELÂCHEMENT (avant, on ne sait pas encore
 *   s'il sera long). Un appui long est reconnu dès qu'il atteint 1 s.
 *   Tout changement d'état pendant un appui « consomme » cet appui : son
 *   relâchement ne déclenche rien. C'est ce qui empêche, après une faute
 *   survenue B1 enfoncé, de repartir en ROULE en relâchant B1.
 */
#include "ecu_commande.h"
#include "ecu_decodage.h"
#include "can_ids.h"

/* Événements du bouton. */
#define EVT_AUCUN               0u
#define EVT_COURT               1u
#define EVT_LONG                2u

/* Causes qui ne sont pas des pertes de communication. */
#define CAUSES_PERTE            (CAUSE_PERTE_DRIVE | CAUSE_PERTE_BMS)

/* Positions dans la trame 0x0C0 (tableau A.1). */
#define CMD_OCTET_COUPLE        0u
#define CMD_OCTET_VITESSE       2u
#define CMD_OCTET_DIRECTION     4u
#define CMD_OCTET_ACTIVATION    5u
#define CMD_OCTET_LIMITE        6u
#define CMD_TAILLE_TRAME        8u

/* Limite de puissance (F9). */
#define LIM_RENDEMENT           0.9f        /* eta                         */
#define LIM_OMEGA_MIN_RAD_S     50.0f       /* omega minimale              */
#define LIM_RPM_VERS_RAD_S      0.10471976f /* 2 pi / 60                   */
#define LIM_DIXIEMES            10.0f       /* 0,1 V -> V et N·m -> 0,1 N·m */
#define LIM_ARRONDI             0.5f

/* ---------------------------------------------------------------------------
 * Fonctions internes
 * ------------------------------------------------------------------------- */

/* Détecte un appui court ou long sur B1. */
static uint8_t evenement_bouton(EtatCommande *cmd, uint8_t bouton, uint32_t t_ms)
{
    uint8_t evt = EVT_AUCUN;
    const uint8_t appuye = (bouton != 0u) ? 1u : 0u;

    if ((appuye != 0u) && (cmd->bouton_prec == 0u))
    {
        /* front d'appui : nouvel appui */
        cmd->t_appui_ms = t_ms;
        cmd->appui_consomme = 0u;
    }
    else if ((appuye != 0u) && (cmd->bouton_prec != 0u))
    {
        /* maintenu : appui long dès 1 s, une seule fois */
        if ((cmd->appui_consomme == 0u) &&
            ((t_ms - cmd->t_appui_ms) >= CMD_DUREE_APPUI_LONG_MS))
        {
            evt = EVT_LONG;
            cmd->appui_consomme = 1u;
        }
    }
    else if ((appuye == 0u) && (cmd->bouton_prec != 0u))
    {
        /* front de relâchement : appui court s'il n'a rien déclenché */
        if ((cmd->appui_consomme == 0u) &&
            ((t_ms - cmd->t_appui_ms) < CMD_DUREE_APPUI_LONG_MS))
        {
            evt = EVT_COURT;
        }
        cmd->appui_consomme = 1u;
    }
    else
    {
        /* relâché et déjà relâché : rien */
    }
    cmd->bouton_prec = appuye;
    return evt;
}

/* Calcule les causes de faute actives (F7). */
static uint8_t calculer_causes(const EtatCommande *cmd, const ImageBus *bus, uint32_t t_ms)
{
    uint8_t causes = 0u;

    if (decodage_present(bus, MSG_OND_ETATS, t_ms, DELAI_PERTE_RAPIDE_MS) == 0u)
    {
        causes |= CAUSE_PERTE_DRIVE;
    }
    if (decodage_present(bus, MSG_BMS_PACK, t_ms, DELAI_PERTE_LENTE_MS) == 0u)
    {
        causes |= CAUSE_PERTE_BMS;
    }
    if ((bus->drive.fautes_post != 0u) || (bus->drive.fautes_run != 0u))
    {
        causes |= CAUSE_FAUTE_DRIVE;
    }
    if ((bus->bms.drapeaux & BMS_BIT_FAUTE) != 0u)
    {
        causes |= CAUSE_FAUTE_BMS;
    }
    if ((cmd->etat == ECU_ETAT_ROULE) &&
        ((t_ms - cmd->t_entree_etat_ms) >= CMD_DELAI_ACTIVATION_MS) &&
        ((bus->drive.drapeaux_etat & ETAT_BIT_ACTIF) == 0u))
    {
        causes |= CAUSE_DRIVE_INACTIF;
    }
    return causes;
}

/* Change d'état et consomme l'appui en cours éventuel. */
static void changer_etat(EtatCommande *cmd, uint8_t nouvel_etat, uint32_t t_ms)
{
    cmd->etat = nouvel_etat;
    cmd->t_entree_etat_ms = t_ms;
    cmd->demande_dNm = 0;               /* on entre toujours en ROULE à 0 N·m */
    if (cmd->bouton_prec != 0u)
    {
        cmd->appui_consomme = 1u;
    }
    if (nouvel_etat == ECU_ETAT_FAUTE)
    {
        cmd->causes_memo = cmd->causes;
    }
}

/* Plus petit de deux entiers signés. */
static int16_t minimum_i16(int16_t a, int16_t b)
{
    int16_t m = a;

    if (b < a)
    {
        m = b;
    }
    return m;
}

/* ---------------------------------------------------------------------------
 * Interface
 * ------------------------------------------------------------------------- */

void commande_init(EtatCommande *cmd, uint32_t t_ms)
{
    cmd->etat = ECU_ETAT_ATTENTE;
    cmd->causes = 0u;
    cmd->causes_memo = 0u;
    cmd->t_entree_etat_ms = t_ms;
    cmd->bouton_prec = 0u;
    cmd->appui_consomme = 1u;
    cmd->t_appui_ms = t_ms;
    cmd->demande_dNm = 0;
    cmd->limite_dNm = 0;
    cmd->couple_dNm = 0;
    cmd->activation = 0u;
}

void commande_pas(EtatCommande *cmd, const ImageBus *bus, uint8_t bouton, uint32_t t_ms)
{
    const uint8_t evt = evenement_bouton(cmd, bouton, t_ms);
    const uint8_t drive_ok = decodage_present(bus, MSG_OND_ETATS, t_ms, DELAI_PERTE_RAPIDE_MS);
    const uint8_t bms_ok   = decodage_present(bus, MSG_BMS_PACK, t_ms, DELAI_PERTE_LENTE_MS);
    const uint8_t drive_deverrouille =
        ((bus->drive.drapeaux_etat & ETAT_BIT_VERROU) == 0u) ? 1u : 0u;

    cmd->causes = calculer_causes(cmd, bus, t_ms);

    switch (cmd->etat)
    {
        case ECU_ETAT_ATTENTE:
            /* Les pertes ne sont pas des fautes ici : on attend les modules. */
            if ((drive_ok != 0u) && (bms_ok != 0u))
            {
                if ((cmd->causes & (uint8_t)(~CAUSES_PERTE)) != 0u)
                {
                    changer_etat(cmd, ECU_ETAT_FAUTE, t_ms);
                }
                else
                {
                    changer_etat(cmd, ECU_ETAT_PRET, t_ms);
                }
            }
            break;

        case ECU_ETAT_PRET:
            if (cmd->causes != 0u)
            {
                changer_etat(cmd, ECU_ETAT_FAUTE, t_ms);
            }
            else if ((evt == EVT_COURT) && (drive_deverrouille != 0u))
            {
                changer_etat(cmd, ECU_ETAT_ROULE, t_ms);
            }
            else
            {
                /* on reste en PRÊT */
            }
            break;

        case ECU_ETAT_ROULE:
            if (cmd->causes != 0u)
            {
                changer_etat(cmd, ECU_ETAT_FAUTE, t_ms);
            }
            else if (evt == EVT_LONG)
            {
                changer_etat(cmd, ECU_ETAT_PRET, t_ms);
            }
            else if (evt == EVT_COURT)
            {
                cmd->demande_dNm = (cmd->demande_dNm == 0) ? (int16_t)CMD_DEMANDE_ROULE_DNM : 0;
            }
            else
            {
                /* on reste en ROULE */
            }
            break;

        case ECU_ETAT_FAUTE:
            /* F6 : sortie vers PRÊT seulement, causes disparues ET B1 relâché. */
            if ((cmd->causes == 0u) && (bouton == 0u))
            {
                changer_etat(cmd, ECU_ETAT_PRET, t_ms);
            }
            break;

        default:
            /* état corrompu : position sûre */
            changer_etat(cmd, ECU_ETAT_FAUTE, t_ms);
            break;
    }

    /* Sorties (F8, F9) */
    cmd->limite_dNm = commande_limite_puissance(bus->bms.tension_dV, bus->bms.dcl_A,
                                                bus->drive.vitesse_rpm);
    if (cmd->etat == ECU_ETAT_ROULE)
    {
        cmd->couple_dNm = minimum_i16(cmd->demande_dNm, cmd->limite_dNm);
        cmd->activation = 1u;
    }
    else
    {
        cmd->couple_dNm = 0;
        cmd->activation = 0u;
    }
}

void commande_encoder(const EtatCommande *cmd, uint8_t trame[8])
{
    uint8_t i;

    for (i = 0u; i < CMD_TAILLE_TRAME; i++)
    {
        trame[i] = 0u;
    }
    can_put_i16(&trame[CMD_OCTET_COUPLE], cmd->couple_dNm);
    can_put_i16(&trame[CMD_OCTET_VITESSE], 0);
    trame[CMD_OCTET_DIRECTION] = CMD_DIRECTION_AVANT;
    if (cmd->activation != 0u)
    {
        trame[CMD_OCTET_ACTIVATION] = CMD_BIT_ACTIVATION;
        can_put_i16(&trame[CMD_OCTET_LIMITE], (int16_t)CMD_LIMITE_DRIVE_DNM);
    }
}

void commande_encoder_sure(uint8_t trame[8])
{
    uint8_t i;

    for (i = 0u; i < CMD_TAILLE_TRAME; i++)
    {
        trame[i] = 0u;
    }
    trame[CMD_OCTET_DIRECTION] = CMD_DIRECTION_AVANT;
}

int16_t commande_limite_puissance(uint16_t tension_dV, uint16_t dcl_A, int16_t vitesse_rpm)
{
    int16_t limite = 0;

    if (dcl_A != 0u)
    {
        const float tension_V = (float)tension_dV / LIM_DIXIEMES;
        float omega = (float)vitesse_rpm * LIM_RPM_VERS_RAD_S;
        float couple_Nm;

        if (omega < 0.0f)
        {
            omega = -omega;
        }
        if (omega < LIM_OMEGA_MIN_RAD_S)
        {
            omega = LIM_OMEGA_MIN_RAD_S;      /* aussi : jamais de division par 0 */
        }
        couple_Nm = (LIM_RENDEMENT * tension_V * (float)dcl_A) / omega;
        /* Saturation avant conversion (Dir 4.1) ; valeurs positives seulement. */
        limite = can_sat_i16((couple_Nm * LIM_DIXIEMES) + LIM_ARRONDI);
    }
    return limite;
}

uint8_t commande_del(const EtatCommande *cmd, uint32_t t_ms)
{
    uint8_t allumee;

    if (cmd->etat == ECU_ETAT_ROULE)
    {
        allumee = 1u;
    }
    else if (cmd->etat == ECU_ETAT_FAUTE)
    {
        allumee = (uint8_t)((t_ms / CMD_DEMI_PERIODE_DEL_MS) & 1u);
    }
    else
    {
        allumee = 0u;
    }
    return allumee;
}

const char *commande_nom_etat(uint8_t etat)
{
    static const char *const noms[4] = { "ATTENTE", "PRET", "ROULE", "FAUTE" };
    const char *nom = "?";

    if (etat <= ECU_ETAT_FAUTE)
    {
        nom = noms[etat];
    }
    return nom;
}
