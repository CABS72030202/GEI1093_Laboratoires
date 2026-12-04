/**
 * @file    app_ecu.c
 * @brief   ECU bare-metal, étape 1 : mise en service du bus CAN.
 *
 * CE QUE FAIT CETTE VERSION (étape 1.4 et 1.5 du laboratoire)
 *   - Configure les filtres pour les 9 messages destinés à l'ECU (tableau A.1)
 *     et démarre CAN1 avec can_bus_init().
 *   - Démarre TIM7 (100 Hz) : son interruption incrémente un compteur de tics.
 *     La boucle principale exécute un cycle quand ce compteur change (aucune
 *     attente active) et compte un retard si plus d'une période s'est écoulée.
 *   - Toutes les 10 ms : envoie une commande SÛRE 0x0C0 (couple nul,
 *     activation à 0). Sans émission, TEC ne pourrait pas monter au test de
 *     l'ECU seule.
 *   - Toutes les 500 ms : affiche TEC, REC, LEC et les statistiques du pilote,
 *     et inverse LD2 (témoin que la boucle tourne).
 *
 * RÉGLAGES DE TEST (constantes ci-dessous)
 *   - ECU_FILTRE_ESPION = 1u : accepte toutes les trames. À utiliser avec le
 *     mode « Loopback combined with Silent » (CubeMX, CAN1 > Operating Mode) :
 *     l'ECU doit recevoir sa propre trame 0x0C0, qui n'est pas dans la liste.
 *   - ECU_ENVOI_COMMANDE = 0u : n'envoie rien. Utile pour observer le drive
 *     rester en ATTENTE (question 1.5).
 *
 * Lignes directrices MISRA-C:2012 appliquées (annexe B) : types à taille
 * explicite, suffixe u, conditions booléennes, un seul return, accolades,
 * else final, static pour la portée fichier, (void) sur les retours ignorés,
 * codes de retour HAL testés, pas de stdio.h, donnée partagée avec une
 * interruption déclarée volatile et d'un seul mot.
 */
#include "main.h"
#include "tim.h"
#include "app.h"
#include "can_bus.h"
#include "can_ids.h"
#include "console.h"

/* ===========================================================================
 * Paramètres
 * ======================================================================== */

/** 1u : filtre « tout accepter » (test en Silent Loopback). 0u : 9 identifiants. */
#define ECU_FILTRE_ESPION          0u

/** 1u : envoie la commande sûre 0x0C0 toutes les 10 ms. 0u : aucune émission. */
#define ECU_ENVOI_COMMANDE         1u

/** Période de la boucle, imposée par TIM7 (PSC = 79, ARR = 9999 -> 100 Hz). */
#define ECU_PERIODE_MS             10u

/** Période d'affichage de l'état du bus (étape 1.4). */
#define ECU_PERIODE_AFFICHAGE_MS   500u
#define ECU_CYCLES_AFFICHAGE       (ECU_PERIODE_AFFICHAGE_MS / ECU_PERIODE_MS)

/** Nombre d'identifiants filtrés (tableau A.1 : messages reçus par l'ECU). */
#define ECU_NB_IDS                 9u

/** Taille d'une trame CAN de données du banc. */
#define ECU_DLC_TRAME              8u

/** Délai maximal d'attente de la console à l'initialisation seulement. */
#define ECU_DELAI_CONSOLE_INIT_MS  50u

/* Positions des signaux dans la trame 0x0C0 (tableau A.1). */
#define CMD_OCTET_COUPLE           0u   /* octets 0-1 : couple (0,1 N·m)        */
#define CMD_OCTET_VITESSE          2u   /* octets 2-3 : vitesse (0)             */
#define CMD_OCTET_DIRECTION        4u   /* octet 4    : direction (1 = avant)   */
#define CMD_OCTET_ACTIVATION       5u   /* octet 5    : bit 0 = activation      */
#define CMD_OCTET_LIMITE           6u   /* octets 6-7 : limite de couple        */

/* ===========================================================================
 * Données
 * ======================================================================== */

/** Identifiants acceptés par les filtres matériels (tableau A.1). */
static const uint16_t s_ids_ecu[ECU_NB_IDS] =
{
    CAN_ID_OND_TEMP1,     /* 0x0A0 */
    CAN_ID_OND_TEMP3,     /* 0x0A2 */
    CAN_ID_OND_VITESSE,   /* 0x0A5 */
    CAN_ID_OND_COURANTS,  /* 0x0A6 */
    CAN_ID_OND_TENSIONS,  /* 0x0A7 */
    CAN_ID_OND_ETATS,     /* 0x0AA */
    CAN_ID_OND_FAUTES,    /* 0x0AB */
    CAN_ID_BMS_PACK,      /* 0x6B0 */
    CAN_ID_BMS_CELLULES   /* 0x6B1 */
};

/* Écrites sous interruption, lues par la boucle : volatile et d'un seul mot
 * (lecture atomique sur Cortex-M4, pas besoin de section critique). */
static volatile uint32_t s_tics = 0u;          /* incrémenté par TIM7 à 100 Hz */
static volatile uint32_t s_nb_trames_app = 0u; /* trames remises par le pilote */

/* Utilisées seulement par la boucle principale. */
static uint32_t s_dernier_tic = 0u;
static uint32_t s_nb_cycles = 0u;
static uint32_t s_nb_retards = 0u;
static uint8_t  s_init_ok = 0u;

/* ===========================================================================
 * Fonctions internes
 * ======================================================================== */

/* Envoie la commande sûre : couple nul, activation à 0, direction avant.
 * Une commande avec activation à 0 lève aussi le verrouillage du drive. */
static void envoyer_commande_sure(void)
{
    uint8_t trame[ECU_DLC_TRAME] = {0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u};

    can_put_i16(&trame[CMD_OCTET_COUPLE], 0);
    can_put_i16(&trame[CMD_OCTET_VITESSE], 0);
    trame[CMD_OCTET_DIRECTION]  = CMD_DIRECTION_AVANT;
    trame[CMD_OCTET_ACTIVATION] = 0u;
    can_put_u16(&trame[CMD_OCTET_LIMITE], 0u);

    /* HAL_BUSY (file pleine) est déjà compté par le pilote (nb_rejets_tx). */
    (void)can_bus_envoyer(CAN_ID_OND_COMMANDE, trame, ECU_DLC_TRAME);
}

/* Une ligne d'état du bus, sans printf. */
static void afficher_etat_bus(void)
{
    const CanEtat  etat  = can_bus_etat();
    const CanStats stats = can_bus_stats();
    const uint32_t trames_app = s_nb_trames_app;

    console_texte("ECU t=");
    console_naturel((s_nb_cycles * ECU_PERIODE_MS) / 1000u);
    console_texte("s TEC ");
    console_naturel((uint32_t)etat.tec);
    console_texte(" REC ");
    console_naturel((uint32_t)etat.rec);
    console_texte(" LEC ");
    console_naturel((uint32_t)etat.lec);
    console_texte(" (");
    console_texte(can_bus_texte_lec(etat.lec));
    console_texte(")");
    if (etat.bus_off != 0u)
    {
        console_texte(" BUS-OFF");
    }
    else if (etat.passif != 0u)
    {
        console_texte(" PASSIF");
    }
    else
    {
        console_texte(" actif");
    }
    console_texte(" | rx ");
    console_naturel(trames_app);
    console_texte(" tx ");
    console_naturel(stats.nb_tx);
    console_texte(" rejets ");
    console_naturel(stats.nb_rejets_tx);
    console_texte(" fileMax ");
    console_naturel((uint32_t)stats.max_file_tx);
    console_texte(" retards ");
    console_naturel(s_nb_retards);
    (void)console_envoyer();
}

/* Un cycle de 10 ms. */
static void cycle_commande(void)
{
    s_nb_cycles++;

#if (ECU_ENVOI_COMMANDE == 1u)
    envoyer_commande_sure();
#endif

    if ((s_nb_cycles % ECU_CYCLES_AFFICHAGE) == 0u)
    {
        afficher_etat_bus();
        HAL_GPIO_TogglePin(LD2_GPIO_Port, LD2_Pin);
    }
}

/* ===========================================================================
 * Interface app.h
 * ======================================================================== */

void app_init(void)
{
    HAL_StatusTypeDef st_can;
    HAL_StatusTypeDef st_tim;

    console_texte("ECU bare-metal : etape 1, mise en service du bus CAN");
    (void)console_envoyer();
    console_attendre(ECU_DELAI_CONSOLE_INIT_MS);

#if (ECU_FILTRE_ESPION == 1u)
    st_can = can_bus_init(NULL, 0u);
#else
    st_can = can_bus_init(s_ids_ecu, (uint8_t)ECU_NB_IDS);
#endif

    st_tim = HAL_TIM_Base_Start_IT(&htim7);

    if ((st_can == HAL_OK) && (st_tim == HAL_OK))
    {
        s_init_ok = 1u;
        console_texte("Init OK");
    }
    else
    {
        s_init_ok = 0u;
        console_texte("ERREUR init : CAN ");
        console_naturel((uint32_t)st_can);
        console_texte(" TIM7 ");
        console_naturel((uint32_t)st_tim);
    }
    (void)console_envoyer();
    console_attendre(ECU_DELAI_CONSOLE_INIT_MS);

    s_dernier_tic = s_tics;
}

void app_boucle(void)
{
    const uint32_t tic = s_tics;               /* une seule lecture */
    const uint32_t ecart = tic - s_dernier_tic; /* correct au débordement */

    if ((s_init_ok != 0u) && (ecart != 0u))
    {
        if (ecart > 1u)
        {
            s_nb_retards += (ecart - 1u);      /* périodes sautées */
        }
        s_dernier_tic = tic;
        cycle_commande();
    }
}

/* Sous interruption CAN1 RX0 : rester très court. À l'étape 3, cette
 * fonction copiera la trame dans une file circulaire de 32 trames. */
void app_can_reception(uint16_t id, const uint8_t donnees[], uint8_t dlc)
{
    (void)id;
    (void)donnees;
    (void)dlc;
    s_nb_trames_app++;
}

/* Rappel du HAL, sous interruption TIM7 (100 Hz). */
void HAL_TIM_PeriodElapsedCallback(TIM_HandleTypeDef *htim)
{
    if (htim->Instance == TIM7)
    {
        s_tics++;
    }
}
