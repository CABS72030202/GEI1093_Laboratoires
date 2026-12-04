/**
 * @file    app_ecu_rtos.c
 * @brief   ECU version B (FreeRTOS, API native) : tâches, file, mutex.
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 *
 * Reprend SANS MODIFICATION les modules purs de la version A :
 * ecu_decodage, ecu_commande, ecu_affichage, test_ecu. Seule la couche
 * d'exécution change : la super-boucle et TIM7 sont remplacés par trois
 * tâches.
 *
 *   IT CAN1 RX0 --xQueueSendFromISR--> [file 32 trames] --> tâche RÉCEPTION
 *                                                            decodage_trame() sous mutex
 *   tâche COMMANDE  (10 ms, vTaskDelayUntil) : B1, commande_pas() sous mutex, 0x0C0, LD2
 *   tâche AFFICHAGE (100 ms, vTaskDelayUntil) : copie sous mutex, console HORS mutex
 *
 * PRIORITÉS (question 6.2)
 *   réception (4) > commande (3) > affichage (1)
 *   - Réception la plus haute : chaque trame doit être retirée de la file
 *     avant qu'elle ne déborde, et le décodage est très court (quelques µs).
 *     L'image du bus est ainsi à jour quand la commande s'exécute.
 *   - Commande ensuite : c'est la seule tâche avec une échéance stricte
 *     (0x0C0 toutes les 10 ms ; le drive se coupe après 300 ms sans commande).
 *     Elle n'est préemptée que par la réception, dont la charge est bornée
 *     (environ 540 trames/s).
 *   - Affichage la plus basse : aucune échéance ; une ligne en retard est
 *     sans conséquence.
 *   La priorité 2 est laissée à la tâche « Tmr Svc » créée par FreeRTOS
 *   (configTIMER_TASK_PRIORITY = 2), qui reste bloquée faute de timers.
 *
 * MUTEX ET INVERSION DE PRIORITÉ (question 6.4)
 *   Inversion : l'affichage (basse) tient le mutex, la commande (haute)
 *   l'attend, et une tâche de priorité intermédiaire préempte l'affichage :
 *   la commande attend alors une tâche moins prioritaire qu'elle, sans borne.
 *   Un MUTEX FreeRTOS (contrairement à un sémaphore binaire) applique
 *   l'HÉRITAGE DE PRIORITÉ : le détenteur prend temporairement la priorité de
 *   la tâche la plus haute qui l'attend, finit sa section et rend le mutex.
 *   En plus, le mutex n'est tenu que le temps d'une copie ou d'un décodage
 *   (jamais pendant la console) et l'attente est bornée : en cas d'échec, la
 *   commande envoie une trame sûre (couple 0, activation 0).
 *
 * PRIORITÉ DES INTERRUPTIONS (question 6.3)
 *   CAN1 RX0 appelle xQueueSendFromISR() : sa priorité numérique doit être
 *   >= configLIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY (5). Une IT plus urgente
 *   (0 à 4) n'est pas masquée par les sections critiques du noyau (BASEPRI)
 *   et pourrait modifier la file pendant que le noyau la manipule.
 *   Le CAN est démarré APRÈS la création de la file : sinon la première
 *   trame appellerait xQueueSendFromISR() avec une file inexistante.
 */
#include "main.h"
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "semphr.h"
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
#define ECU_NB_IDS               9u
#define ECU_DLC_TRAME            8u
#define FILE_RX_TAILLE           32u

#define PERIODE_COMMANDE_MS      10u
#define PERIODE_AFFICHAGE_MS     100u
#define ATTENTE_MUTEX_MS         2u     /* attente bornée : commande et réception */
#define ATTENTE_MUTEX_AFF_MS     5u
#define DELAI_LIGNE_CONSOLE_MS   20u    /* une ligne de 160 car. = 14 ms */

/* Priorités natives (tskIDLE_PRIORITY = 0). */
#define PRIO_AFFICHAGE           (tskIDLE_PRIORITY + 1u)
#define PRIO_COMMANDE            (tskIDLE_PRIORITY + 3u)
#define PRIO_RECEPTION           (tskIDLE_PRIORITY + 4u)

/* Piles en MOTS de 32 bits (unité de xTaskCreate et de
 * uxTaskGetStackHighWaterMark). Valeurs de départ à ajuster avec les marges
 * affichées (étape 6.4) : garder environ 25 % de marge. */
#define PILE_RECEPTION_MOTS      256u
#define PILE_COMMANDE_MOTS       384u
#define PILE_AFFICHAGE_MOTS      512u

/* Codes d'état de l'initialisation. */
#define INIT_OK                  0u
#define INIT_ERR_OBJETS          1u
#define INIT_ERR_TACHES          2u
#define INIT_ERR_CAN             3u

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

/* Objets du noyau. */
static QueueHandle_t     s_file_rx = NULL;
static SemaphoreHandle_t s_mutex_bus = NULL;
static TaskHandle_t      s_h_reception = NULL;
static TaskHandle_t      s_h_commande = NULL;
static TaskHandle_t      s_h_affichage = NULL;

/* Protégées par s_mutex_bus. */
static ImageBus     s_bus;          /* écrite par réception, lue par commande, copiée par affichage */
static EtatCommande s_cmd_partage;  /* copie de l'état de la commande pour l'affichage */

/* Compteurs : un seul écrivain chacun, un mot (lecture atomique). */
static volatile uint32_t s_debordements = 0u;   /* IT CAN                 */
static volatile uint32_t s_echecs_rx = 0u;      /* tâche réception        */
static volatile uint32_t s_echecs_cmd = 0u;     /* tâche commande         */
static volatile uint32_t s_cycles = 0u;         /* tâche commande         */
static volatile uint32_t s_cycles_manques = 0u; /* tâche commande         */
static uint8_t           s_init_etat = INIT_OK; /* écrit avant l'ordonnanceur */

/* ===========================================================================
 * Fonctions internes
 * ======================================================================== */

static uint32_t heure_ms(void)
{
    return (uint32_t)(xTaskGetTickCount() * portTICK_PERIOD_MS);
}

static uint8_t lire_b1(void)
{
    return (HAL_GPIO_ReadPin(Btn1_GPIO_Port, Btn1_Pin) == GPIO_PIN_RESET) ? 1u : 0u;
}

/* Laisse l'UART transmettre une ligne, sans attente active (bloque la tâche). */
static void attendre_ligne(void)
{
    vTaskDelay(pdMS_TO_TICKS(DELAI_LIGNE_CONSOLE_MS));
}

/* ---------------------------------------------------------------------------
 * Tâche RÉCEPTION : bloquée sur la file, décode sous mutex.
 * ------------------------------------------------------------------------- */
static void tache_reception(void *argument)
{
    TrameRx trame;

    (void)argument;
    for (;;)
    {
        if (xQueueReceive(s_file_rx, &trame, portMAX_DELAY) == pdPASS)
        {
            if (xSemaphoreTake(s_mutex_bus, pdMS_TO_TICKS(ATTENTE_MUTEX_MS)) == pdTRUE)
            {
                (void)decodage_trame(&s_bus, trame.id, trame.donnees, trame.dlc, heure_ms());
                (void)xSemaphoreGive(s_mutex_bus);
            }
            else
            {
                s_echecs_rx++;                  /* trame perdue, comptée */
            }
        }
    }
}

/* ---------------------------------------------------------------------------
 * Tâche COMMANDE : périodique 10 ms, sans dérive (vTaskDelayUntil).
 * ------------------------------------------------------------------------- */
static void tache_commande(void *argument)
{
    static EtatCommande cmd;
    const TickType_t periode = pdMS_TO_TICKS(PERIODE_COMMANDE_MS);
    TickType_t reveil;
    uint8_t trame[ECU_DLC_TRAME];

    (void)argument;
    commande_init(&cmd, heure_ms());
    reveil = xTaskGetTickCount();

    for (;;)
    {
        TickType_t retard;
        uint32_t t_ms;

        /* Réveil à reveil + periode : l'instant de référence avance d'une
         * période exacte, indépendamment de la durée du cycle (pas de dérive). */
        vTaskDelayUntil(&reveil, periode);

        /* Cycle manqué : on se réveille avec au moins une période de retard.
         * On les compte et on se resynchronise au lieu d'enchaîner des cycles
         * de rattrapage. */
        retard = xTaskGetTickCount() - reveil;
        if (retard >= periode)
        {
            s_cycles_manques += (uint32_t)(retard / periode);
            reveil = xTaskGetTickCount();
        }

        t_ms = heure_ms();
        if (xSemaphoreTake(s_mutex_bus, pdMS_TO_TICKS(ATTENTE_MUTEX_MS)) == pdTRUE)
        {
            commande_pas(&cmd, &s_bus, lire_b1(), t_ms);
            s_cmd_partage = cmd;
            (void)xSemaphoreGive(s_mutex_bus);
            commande_encoder(&cmd, trame);
        }
        else
        {
            s_echecs_cmd++;
            commande_encoder_sure(trame);       /* couple 0, activation 0 */
        }
        (void)can_bus_envoyer(CAN_ID_OND_COMMANDE, trame, ECU_DLC_TRAME);

        HAL_GPIO_WritePin(LD2_GPIO_Port, LD2_Pin,
                          (commande_del(&cmd, t_ms) != 0u) ? GPIO_PIN_SET : GPIO_PIN_RESET);
        s_cycles++;
    }
}

/* ---------------------------------------------------------------------------
 * Tâche AFFICHAGE : tests au démarrage, puis une ligne toutes les 100 ms.
 * ------------------------------------------------------------------------- */
static void remplir_sante(SanteEcu *sante)
{
    const CanEtat  etat  = can_bus_etat();
    const CanStats stats = can_bus_stats();

    sante->t_ms            = heure_ms();
    sante->cycles          = s_cycles;
    sante->cycles_manques  = s_cycles_manques;
    sante->debordements_rx = s_debordements;
    sante->echecs_mutex    = s_echecs_rx + s_echecs_cmd;
    sante->lignes_perdues  = console_nb_perdues();
    sante->can_rx          = stats.nb_rx;
    sante->can_tx          = stats.nb_tx;
    sante->can_rejets_tx   = stats.nb_rejets_tx;
    sante->can_file_max    = stats.max_file_tx;
    sante->can_tec         = etat.tec;
    sante->can_rec         = etat.rec;
    sante->can_lec         = etat.lec;
    sante->can_passif      = etat.passif;
    sante->can_bus_off     = etat.bus_off;
    sante->avec_rtos       = 1u;
    sante->pile_reception  = (uint32_t)uxTaskGetStackHighWaterMark(s_h_reception);
    sante->pile_commande   = (uint32_t)uxTaskGetStackHighWaterMark(s_h_commande);
    sante->pile_affichage  = (uint32_t)uxTaskGetStackHighWaterMark(NULL);
    sante->tas_min_octets  = (uint32_t)xPortGetMinimumEverFreeHeapSize();
}

static void tache_affichage(void *argument)
{
    static ImageBus     bus_copie;
    static EtatCommande cmd_copie;
    static SanteEcu     sante;
    const TickType_t periode = pdMS_TO_TICKS(PERIODE_AFFICHAGE_MS);
    TickType_t reveil;
    uint8_t page = AFFICHAGE_PAGE_ECU;

    (void)argument;

    console_texte("ECU FreeRTOS (version B) : init ");
    console_texte((s_init_etat == INIT_OK) ? "OK" : "ERREUR");
    console_texte(" (code ");
    console_naturel((uint32_t)s_init_etat);
    console_texte(")");
    (void)console_envoyer();
    attendre_ligne();

    /* Étape 5.2 : mêmes tests qu'en bare-metal (modules purs). La commande
     * tourne déjà : les tests n'utilisent que des données locales. */
    (void)test_ecu_executer(&attendre_ligne);

    reveil = xTaskGetTickCount();
    for (;;)
    {
        vTaskDelayUntil(&reveil, periode);

        /* Copie sous mutex (courte), affichage HORS mutex (question : la
         * console prend jusqu'à 14 ms ; tenir le mutex bloquerait la commande). */
        if (xSemaphoreTake(s_mutex_bus, pdMS_TO_TICKS(ATTENTE_MUTEX_AFF_MS)) == pdTRUE)
        {
            bus_copie = s_bus;
            cmd_copie = s_cmd_partage;
            (void)xSemaphoreGive(s_mutex_bus);
        }
        remplir_sante(&sante);
        page = affichage_ligne(page, &bus_copie, &cmd_copie, &sante);
    }
}

/* ===========================================================================
 * Interface app.h
 * ======================================================================== */

/* Appelée dans freertos.c (USER CODE RTOS_THREADS), après osKernelInitialize()
 * et avant le démarrage de l'ordonnanceur. Aucun affichage ici : l'IT USART2
 * reste masquée (BASEPRI) jusqu'au démarrage de l'ordonnanceur. */
void app_init(void)
{
    BaseType_t r_rx;
    BaseType_t r_cmd;
    BaseType_t r_aff;

    decodage_init(&s_bus);
    commande_init(&s_cmd_partage, 0u);

    /* 1. Objets de synchronisation AVANT le CAN. */
    s_file_rx = xQueueCreate(FILE_RX_TAILLE, (UBaseType_t)sizeof(TrameRx));
    s_mutex_bus = xSemaphoreCreateMutex();

    if ((s_file_rx == NULL) || (s_mutex_bus == NULL))
    {
        s_init_etat = INIT_ERR_OBJETS;
    }
    else
    {
        /* 2. Tâches, chaque création vérifiée (Dir 4.7). */
        r_rx  = xTaskCreate(tache_reception, "reception", PILE_RECEPTION_MOTS, NULL,
                            PRIO_RECEPTION, &s_h_reception);
        r_cmd = xTaskCreate(tache_commande, "commande", PILE_COMMANDE_MOTS, NULL,
                            PRIO_COMMANDE, &s_h_commande);
        r_aff = xTaskCreate(tache_affichage, "affichage", PILE_AFFICHAGE_MOTS, NULL,
                            PRIO_AFFICHAGE, &s_h_affichage);

        if ((r_rx != pdPASS) || (r_cmd != pdPASS) || (r_aff != pdPASS))
        {
            s_init_etat = INIT_ERR_TACHES;
        }
        else if (can_bus_init(s_ids_ecu, (uint8_t)ECU_NB_IDS) != HAL_OK)
        {
            /* 3. Le CAN démarre en dernier : la file existe déjà. */
            s_init_etat = INIT_ERR_CAN;
        }
        else
        {
            s_init_etat = INIT_OK;
        }
    }
}

/* Non utilisée sous FreeRTOS (osKernelStart() ne revient jamais) ; présente
 * pour respecter l'interface de app.h. */
void app_boucle(void)
{
}

/* Sous interruption CAN1 RX0 (priorité 5) : copier et confier à la file. */
void app_can_reception(uint16_t id, const uint8_t donnees[], uint8_t dlc)
{
    BaseType_t tache_reveillee = pdFALSE;
    TrameRx trame;
    uint8_t i;
    const uint8_t n = (dlc > ECU_DLC_TRAME) ? ECU_DLC_TRAME : dlc;

    trame.id = id;
    trame.dlc = dlc;
    for (i = 0u; i < ECU_DLC_TRAME; i++)
    {
        trame.donnees[i] = (i < n) ? donnees[i] : 0u;
    }

    if (s_file_rx == NULL)
    {
        s_debordements++;
    }
    else if (xQueueSendFromISR(s_file_rx, &trame, &tache_reveillee) != pdPASS)
    {
        s_debordements++;                       /* file pleine : trame perdue */
    }
    else
    {
        /* trame confiée à la tâche de réception */
    }
    /* Si la tâche de réception (plus prioritaire que la tâche interrompue) a
     * été débloquée, on bascule vers elle dès la sortie de l'IT. */
    portYIELD_FROM_ISR(tache_reveillee);
}

/* Tâche imposée par CubeMX (CMSIS_V2 exige au moins une tâche), générée
 * « As weak » dans freertos.c. Cette définition la remplace : elle se
 * supprime à son premier lancement et sa mémoire retourne au tas. */
void StartDefaultTask(void *argument)
{
    (void)argument;
    vTaskDelete(NULL);
}
