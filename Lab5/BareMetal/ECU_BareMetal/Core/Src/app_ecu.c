/**
 * @file    app_ecu.c
 * @brief   ECU version A (bare-metal) : interruptions, file de réception, boucle à 100 Hz.
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 * Remplace la version « étape 1 » de app_ecu.c.
 *
 * RÔLE DE CE FICHIER : seulement la couche matérielle. Toute la logique est
 * dans les modules purs (ecu_decodage, ecu_commande, ecu_affichage), repris
 * sans modification dans la version FreeRTOS (app_ecu_rtos.c).
 *
 *   IT CAN1 RX0 --> app_can_reception() --> file circulaire (32 trames)
 *   IT TIM7 (100 Hz) --> s_tics++
 *   app_boucle() : vide la file -> decodage_trame()
 *                  si s_tics a changé : un cycle de commande (10 ms)
 *                      lecture de B1, commande_pas(), envoi 0x0C0, LD2,
 *                      une ligne de console toutes les 100 ms
 *
 * FILE CIRCULAIRE SANS VERROU (question 3.2)
 *   Un seul producteur (l'interruption, qui n'écrit que s_ecriture) et un seul
 *   consommateur (la boucle, qui n'écrit que s_lecture). Chaque indice n'a
 *   qu'un seul écrivain et tient sur un octet (écriture atomique) : aucune
 *   section critique n'est nécessaire.
 *   __DMB() (Data Memory Barrier) garantit que la copie de la trame est
 *   terminée en mémoire AVANT la publication du nouvel indice (côté
 *   producteur), et que l'indice est lu AVANT les données (côté
 *   consommateur). Sans barrière, le compilateur ou le processeur pourrait
 *   réordonner ces accès et le consommateur lirait une trame incomplète.
 *
 * POURQUOI NE PAS DÉCODER DANS L'INTERRUPTION (question 3.2)
 *   L'ISR doit vider la FIFO matérielle de 3 trames avant la suivante ; plus
 *   elle est longue, plus elle retarde les autres interruptions (TIM7, UART)
 *   et risque un débordement. Décoder dans la boucle permet aussi de tester
 *   decodage_trame() sans matériel et d'éviter de partager l'image du bus
 *   entre une ISR et la boucle (sinon : section critique à chaque lecture).
 */
#include "main.h"
#include "tim.h"
#include "app.h"
#include "can_bus.h"
#include "can_ids.h"
#include "console.h"
#include "ecu_donnees.h"
#include "ecu_decodage.h"
#include "ecu_commande.h"
#include "ecu_affichage.h"
#include "test_ecu.h"

/* ===========================================================================
 * Paramètres
 * ======================================================================== */
#define ECU_NB_IDS                 9u    /* tableau A.1 : messages reçus      */
#define ECU_DLC_TRAME              8u
#define FILE_RX_TAILLE             32u   /* puissance de 2 (masque)           */
#define FILE_RX_MASQUE             (FILE_RX_TAILLE - 1u)
#define CYCLES_PAR_AFFICHAGE       10u   /* 10 x 10 ms = une ligne / 100 ms   */
#define DELAI_CONSOLE_INIT_MS      20u   /* une ligne de 160 car. = 14 ms     */

/* ===========================================================================
 * Données
 * ======================================================================== */
typedef struct
{
    uint16_t id;
    uint8_t  dlc;
    uint8_t  donnees[ECU_DLC_TRAME];
} TrameRx;

static const uint16_t s_ids_ecu[ECU_NB_IDS] =
{
    CAN_ID_OND_TEMP1, CAN_ID_OND_TEMP3, CAN_ID_OND_VITESSE, CAN_ID_OND_COURANTS,
    CAN_ID_OND_TENSIONS, CAN_ID_OND_ETATS, CAN_ID_OND_FAUTES, CAN_ID_BMS_PACK,
    CAN_ID_BMS_CELLULES
};

/* Partagées avec les interruptions : volatile, un seul écrivain chacune. */
static TrameRx           s_file[FILE_RX_TAILLE];
static volatile uint8_t  s_ecriture = 0u;       /* écrit par l'IT CAN seulement   */
static volatile uint8_t  s_lecture = 0u;        /* écrit par la boucle seulement  */
static volatile uint32_t s_debordements = 0u;   /* écrit par l'IT CAN seulement   */
static volatile uint32_t s_tics = 0u;           /* écrit par l'IT TIM7 seulement  */

/* Utilisées seulement par la boucle. */
static ImageBus     s_bus;
static EtatCommande s_cmd;
static uint32_t     s_dernier_tic = 0u;
static uint32_t     s_cycles = 0u;
static uint32_t     s_cycles_manques = 0u;
static uint8_t      s_page = AFFICHAGE_PAGE_ECU;
static uint8_t      s_init_ok = 0u;

/* ===========================================================================
 * Fonctions internes
 * ======================================================================== */

static void attendre_console(void)
{
    console_attendre(DELAI_CONSOLE_INIT_MS);    /* initialisation seulement */
}

/* Vide la file de réception (consommateur unique). */
static void vider_file_rx(void)
{
    uint8_t lecture = s_lecture;

    while (lecture != s_ecriture)
    {
        TrameRx trame;

        __DMB();                                  /* indice lu avant les données */
        trame = s_file[lecture];
        lecture = (uint8_t)((uint8_t)(lecture + 1u) & FILE_RX_MASQUE);
        __DMB();                                  /* copie finie avant de libérer */
        s_lecture = lecture;

        (void)decodage_trame(&s_bus, trame.id, trame.donnees, trame.dlc, HAL_GetTick());
    }
}

static uint8_t lire_b1(void)
{
    /* B1 est actif bas (rappel au 3,3 V sur la carte). */
    return (HAL_GPIO_ReadPin(Btn1_GPIO_Port, Btn1_Pin) == GPIO_PIN_RESET) ? 1u : 0u;
}

static void afficher(void)
{
    SanteEcu sante = {0};
    const CanEtat  etat  = can_bus_etat();
    const CanStats stats = can_bus_stats();

    sante.t_ms            = HAL_GetTick();
    sante.cycles          = s_cycles;
    sante.cycles_manques  = s_cycles_manques;
    sante.debordements_rx = s_debordements;
    sante.lignes_perdues  = console_nb_perdues();
    sante.can_rx          = stats.nb_rx;
    sante.can_tx          = stats.nb_tx;
    sante.can_rejets_tx   = stats.nb_rejets_tx;
    sante.can_file_max    = stats.max_file_tx;
    sante.can_tec         = etat.tec;
    sante.can_rec         = etat.rec;
    sante.can_lec         = etat.lec;
    sante.can_passif      = etat.passif;
    sante.can_bus_off     = etat.bus_off;
    sante.avec_rtos       = 0u;

    s_page = affichage_ligne(s_page, &s_bus, &s_cmd, &sante);
}

/* Un cycle de commande de 10 ms. */
static void cycle_commande(void)
{
    uint8_t trame[ECU_DLC_TRAME];
    const uint32_t t_ms = HAL_GetTick();

    s_cycles++;
    commande_pas(&s_cmd, &s_bus, lire_b1(), t_ms);
    commande_encoder(&s_cmd, trame);
    (void)can_bus_envoyer(CAN_ID_OND_COMMANDE, trame, ECU_DLC_TRAME);  /* rejet compté par le pilote */

    HAL_GPIO_WritePin(LD2_GPIO_Port, LD2_Pin,
                      (commande_del(&s_cmd, t_ms) != 0u) ? GPIO_PIN_SET : GPIO_PIN_RESET);

    if ((s_cycles % CYCLES_PAR_AFFICHAGE) == 0u)
    {
        afficher();
    }
}

/* ===========================================================================
 * Interface app.h
 * ======================================================================== */

void app_init(void)
{
    HAL_StatusTypeDef st_can;
    HAL_StatusTypeDef st_tim;

    console_texte("ECU bare-metal (version A)");
    (void)console_envoyer();
    attendre_console();

    /* Étape 5.2 : tests unitaires avant la boucle principale. */
    (void)test_ecu_executer(&attendre_console);

    decodage_init(&s_bus);
    commande_init(&s_cmd, HAL_GetTick());

    st_can = can_bus_init(s_ids_ecu, (uint8_t)ECU_NB_IDS);
    st_tim = HAL_TIM_Base_Start_IT(&htim7);

    if ((st_can == HAL_OK) && (st_tim == HAL_OK))
    {
        s_init_ok = 1u;
        console_texte("Init OK : CAN 500 kbit/s, 9 filtres, TIM7 100 Hz");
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
    attendre_console();

    s_dernier_tic = s_tics;
}

void app_boucle(void)
{
    if (s_init_ok != 0u)
    {
        const uint32_t tic = s_tics;               /* une seule lecture (atomique) */
        const uint32_t ecart = tic - s_dernier_tic; /* correct au débordement      */

        vider_file_rx();

        if (ecart != 0u)
        {
            if (ecart > 1u)
            {
                s_cycles_manques += (ecart - 1u);  /* F11 : périodes sautées */
            }
            s_dernier_tic = tic;
            cycle_commande();
        }
    }
}

/* Sous interruption CAN1 RX0 : copier la trame et sortir (producteur unique). */
void app_can_reception(uint16_t id, const uint8_t donnees[], uint8_t dlc)
{
    const uint8_t ecriture = s_ecriture;
    const uint8_t suivant = (uint8_t)((uint8_t)(ecriture + 1u) & FILE_RX_MASQUE);

    if (suivant == s_lecture)
    {
        s_debordements++;                         /* file pleine : trame perdue */
    }
    else
    {
        uint8_t i;
        const uint8_t n = (dlc > ECU_DLC_TRAME) ? ECU_DLC_TRAME : dlc;

        s_file[ecriture].id = id;
        s_file[ecriture].dlc = dlc;               /* le décodage rejettera dlc != 8 */
        for (i = 0u; i < ECU_DLC_TRAME; i++)
        {
            s_file[ecriture].donnees[i] = (i < n) ? donnees[i] : 0u;
        }
        __DMB();                                  /* données écrites avant l'indice */
        s_ecriture = suivant;
    }
}

/* Rappel du HAL, sous interruption TIM7 (100 Hz). */
void HAL_TIM_PeriodElapsedCallback(TIM_HandleTypeDef *htim)
{
    if (htim->Instance == TIM7)
    {
        s_tics++;
    }
}
