/**
 * @file    robot.c
 * @brief   GEI1093 - Laboratoire 3 : contrôle du bras mécanique en SUPERLOOP.
 *
 * Carte : STM32L476RG (contrôleur). Le bras est émulé par la STM32L432KC.
 *
 * Architecture
 * ------------
 * Une machine à états finis exécutée par une superloop à période fixe
 * (LOOP_PERIOD_MS). Chaque itération :
 *   1. exécute l'action de l'état courant (Etat_xxx), sans attente bloquante;
 *      l'action retourne un résultat (Resultat_t) mais ne choisit PAS l'état
 *      suivant;
 *   2. ProchainEtat() décide de la transition : toute la séquence du cycle est
 *      définie à cet unique endroit;
 *   3. attend la fin de la période (« timer buffer »).
 * Aucune interruption n'est utilisée, sauf le bouton fail-safe (EXTI) qui gèle
 * la superloop. L'aiguillage des interruptions (HAL_GPIO_EXTI_Callback) est
 * dans main.c; il appelle Robot_FailSafe() pour la broche du bouton.
 *
 *   CALCUL -> MOUVEMENT -> STABILISATION -> DEMANDE_ANGLES -> RECEPTION_ANGLES
 *        ^                        ^                                   |
 *        |                        +------ CORRECTION_BASE <-- VERIFICATION
 *        |                                                            |
 *     RELACHE <- RETOUR <- LECTURE_FORCE <- PREHENSION <--------------+
 *
 *   Tout résultat RES_ECHEC -> ERREUR_FATALE (bras au repos, DEL clignote).
 *
 * Correspondance avec les étapes de l'énoncé
 * ------------------------------------------
 *   1. Calcul des CCR ............................ ETAT_CALCUL
 *   2. CCR imposés + DEL rouge allumée ........... ETAT_MOUVEMENT
 *   3. Lecture des angles par SPI ................ ETAT_DEMANDE / RECEPTION
 *   4. Vérification de la position ............... ETAT_VERIFICATION
 *   5. Activation de la pince .................... ETAT_PREHENSION
 *   6. Lecture du capteur de force (ADC) ......... ETAT_LECTURE_FORCE
 *   7. Retour au repos + DEL éteinte ............. ETAT_RETOUR
 *   8. Pièce suivante ............................ ETAT_RELACHE -> ETAT_CALCUL
 *
 * Règles JPL appliquées
 * ---------------------
 *   - Pas d'allocation dynamique, pas de récursion, pas de goto.
 *   - Flot de contrôle simple : les transitions sont toutes dans ProchainEtat().
 *   - Toutes les boucles et attentes sont bornées (compteur ou timeout),
 *     sauf le gel fail-safe, dont la durée est voulue (personne détectée).
 *   - Valeurs de retour HAL vérifiées; entrées validées (programmation défensive).
 *   - Variables à portée minimale (static), types à taille fixe, constantes nommées.
 *   - Assertions avec action de reprise : if (!ROBOT_ASSERT(c)) { return RES_ECHEC; }
 */

#include "robot.h"
#include "main.h"
#include "adc.h"
#include "spi.h"
#include "tim.h"

#include <math.h>
#include <stdbool.h>
#include <stdlib.h>

#ifndef M_PI
#define M_PI (3.14159265358979323846)
#endif

/* ========================================================================= */
/*  Paramètres                                                                */
/* ========================================================================= */

/* --- Temporisation de la superloop ------------------------------------- */
#define LOOP_PERIOD_MS          (10U)   /* timer buffer : période fixe          */
#define SETTLE_MS               (60U)   /* Choix de conception (non exigé par
                                           l'énoncé) : >= 1 période PWM (20 ms)
                                           pour que l'input capture du
                                           simulateur mesure le nouveau CCR,
                                           + marge. Ne pas descendre sous 20 ms */
#define SPI_TIMEOUT_MS          (300U)  /* simulateur : HAL_Delay(100) + envoi  */
#define PINCE_SETTLE_MS         (150U)  /* le simulateur peut être bloqué 100 ms
                                           avant de mettre son DAC à jour       */
#define ADC_TIMEOUT_MS          (2U)
#define CLIGNOTEMENT_ERREUR_MS  (250U)

/* --- Tolérances et essais ---------------------------------------------- */
#define TOL_BASE_DEG            (10)    /* mode fail opérationnel : écart > 10° */
#define TOL_BRAS_DEG            (10)    /* a1 et a2                              */
#define MAX_CORRECTIONS_BASE    (3U)
#define MAX_ESSAIS_SPI          (3U)
#define MAX_ESSAIS_POSITION     (3U)

/* --- Capteur de force -------------------------------------------------- */
/* Le simulateur écrit 1024 dans son DAC 12 bits (≈ 0,83 V ≈ 1024 comptes)
 * quand la pince tient un objet, 0 sinon. À AJUSTER après mesure au banc. */
#define SEUIL_FORCE_ADC         (512U)

/* --- Servomoteurs (TIM2 : 4000 points = 20 ms, 1 point = 5 µs) ----------- */
#define CCR_MIN                 (1000U) /* -90° */
#define CCR_MAX                 (2000U) /* +90° */
#define CCR_REPOS               (1500U) /*   0° */
#define CCR_PAR_DEGRE           ((double)(CCR_MAX - CCR_MIN) / 180.0)

/* Le simulateur retire 4 % de la largeur mesurée avant de convertir en angle
 * (Sensor_gei1093_3/main.c). Sans compensation, la base reviendrait ~13° trop
 * bas à chaque cycle et le mode fail opérationnel se déclencherait toujours.
 * 1 = l'angle attendu reproduit cette calibration. À valider au banc. */
#define COMPENSER_CALIB_SIM     (1)

/* --- Géométrie --------------------------------------------------------- */
#define LONGUEUR_SEGMENT_MM     (75.0)
#define NB_POSITIONS            (2U)
#define NB_OCTETS_ANGLES        (3U)
#define SPI_FIFO_PROFONDEUR     (4U)    /* FIFO RX 32 bits = 4 octets           */

/* Assertion JPL (règle 5) : évalue la condition et retourne son résultat pour
 * que l'appelant applique une action de reprise explicite :
 *     if (!ROBOT_ASSERT(cond)) { return RES_ECHEC; }                         */
#define ROBOT_ASSERT(cond)      (((cond) != 0) ? true : false)

/* ========================================================================= */
/*  Types                                                                     */
/* ========================================================================= */

typedef enum
{
    ETAT_CALCUL = 0,
    ETAT_MOUVEMENT,
    ETAT_STABILISATION,
    ETAT_DEMANDE_ANGLES,
    ETAT_RECEPTION_ANGLES,
    ETAT_VERIFICATION,
    ETAT_CORRECTION_BASE,
    ETAT_PREHENSION,
    ETAT_LECTURE_FORCE,
    ETAT_RETOUR,
    ETAT_RELACHE,
    ETAT_ERREUR_FATALE
} Etat_t;

/* Résultat de l'action d'un état; ProchainEtat() en déduit la transition. */
typedef enum
{
    RES_EN_COURS = 0,   /* l'état n'a pas fini (attente) : on y reste         */
    RES_TERMINE,        /* l'état a fini normalement : étape suivante         */
    RES_REESSAYER,      /* mesure à refaire (timeout SPI, bras pas en place)  */
    RES_CORRECTION,     /* écart de la base > 10° : mode fail opérationnel    */
    RES_ECHEC           /* faute non récupérable : erreur fatale              */
} Resultat_t;

typedef struct
{
    double x;
    double y;
    double z;
} Position_t;

typedef struct
{
    uint16_t base;
    uint16_t a1;
    uint16_t a2;
} Ccr_t;

/* Fonction fournie avec le laboratoire (xyz_2_ccr.txt). */
typedef struct
{
    double   angle_base;
    double   angle_a1;
    double   angle_a2;
    uint16_t ccr_base;
    uint16_t ccr_a1;
    uint16_t ccr_a2;
} ArmAnglesCCR_t;

/* ========================================================================= */
/*  Données                                                                   */
/* ========================================================================= */

/* Les pièces alternent entre ces deux positions (mm). */
static const Position_t k_positions[NB_POSITIONS] =
{
    { 30.0,  65.0, 10.0 },
    { 30.0, -65.0, 10.0 }
};

static const Ccr_t k_ccr_repos = { CCR_REPOS, CCR_REPOS, CCR_REPOS };

volatile Robot_Stats_t g_robot_stats;

static Etat_t   s_etat;
static uint32_t s_t_entree_etat;        /* HAL_GetTick() à l'entrée de l'état   */
static uint8_t  s_index_position;
static Ccr_t    s_ccr_cible;
static uint8_t  s_angles_recus[NB_OCTETS_ANGLES];
static uint8_t  s_nb_octets_recus;
static uint8_t  s_essais_spi;
static uint8_t  s_essais_position;
static uint8_t  s_corrections_base;

/* ========================================================================= */
/*  Prototypes privés                                                         */
/* ========================================================================= */

static ArmAnglesCCR_t ArmAnglesCCR_centered(double x, double y, double z);
static bool     Position_EstAtteignable(const Position_t *p);
static uint16_t Ccr_Borner(uint16_t ccr);
static bool     Ccr_CalculerBase(const Position_t *p, uint16_t *ccr_base);
static int16_t  Angle_Attendu(uint16_t ccr);

static void Servos_Imposer(const Ccr_t *ccr);
static void Spi_ViderFifo(void);
static bool Spi_LireOctet(uint8_t *octet);
static bool Adc_LireForce(uint16_t *valeur);

static Resultat_t ExecuterEtat(Etat_t etat);
static Etat_t     ProchainEtat(Etat_t etat, Resultat_t resultat);
static void       ChangerEtat(Etat_t nouvel_etat);
static uint32_t   TempsDansEtat(void);
static void       MettreEnSecurite(void);
static void       AttendreFinPeriode(uint32_t debut);

static Resultat_t Etat_Calcul(void);
static Resultat_t Etat_Mouvement(void);
static Resultat_t Etat_Stabilisation(void);
static Resultat_t Etat_DemandeAngles(void);
static Resultat_t Etat_ReceptionAngles(void);
static Resultat_t Etat_Verification(void);
static Resultat_t Etat_CorrectionBase(void);
static Resultat_t Etat_Prehension(void);
static Resultat_t Etat_LectureForce(void);
static Resultat_t Etat_Retour(void);
static Resultat_t Etat_Relache(void);
static Resultat_t Etat_ErreurFatale(void);

/* ========================================================================= */
/*  API publique                                                              */
/* ========================================================================= */

void Robot_Init(void)
{
    HAL_GPIO_WritePin(LED_ROUGE_GPIO_Port, LED_ROUGE_Pin, GPIO_PIN_RESET);
    HAL_GPIO_WritePin(PINCE_CMD_GPIO_Port, PINCE_CMD_Pin, GPIO_PIN_RESET);
    HAL_GPIO_WritePin(REQ_ANGLES_GPIO_Port, REQ_ANGLES_Pin, GPIO_PIN_RESET);

    if (HAL_ADCEx_Calibration_Start(&hadc1, ADC_SINGLE_ENDED) != HAL_OK)
    {
        Error_Handler();
    }

    /* Bras au repos avant de démarrer les PWM. */
    Servos_Imposer(&k_ccr_repos);
    if ((HAL_TIM_PWM_Start(&htim2, TIM_CHANNEL_1) != HAL_OK) ||
        (HAL_TIM_PWM_Start(&htim2, TIM_CHANNEL_2) != HAL_OK) ||
        (HAL_TIM_PWM_Start(&htim2, TIM_CHANNEL_3) != HAL_OK))
    {
        Error_Handler();
    }

    /* SPI2 esclave en réception seule : on l'active une fois et on lit le
     * registre DR en scrutation (pas d'interruption, pas d'appel bloquant). */
    __HAL_SPI_ENABLE(&hspi2);
    Spi_ViderFifo();

    s_index_position = 0U;
    ChangerEtat(ETAT_CALCUL);
}

void Robot_SuperloopStep(void)
{
    const uint32_t   debut    = HAL_GetTick();
    const Resultat_t resultat = ExecuterEtat(s_etat);
    const Etat_t     suivant  = ProchainEtat(s_etat, resultat);

    if (suivant != s_etat)
    {
        if (suivant == ETAT_ERREUR_FATALE)
        {
            MettreEnSecurite();
        }
        ChangerEtat(suivant);
    }

    AttendreFinPeriode(debut);
}

/* ========================================================================= */
/*  MODE FAIL-SAFE (seule interruption du système)                            */
/* ========================================================================= */

/* Nombre de lectures consécutives « bouton relâché » avant de reprendre
 * (anti-rebond). SysTick a la même priorité que l'EXTI : HAL_GetTick() est
 * figé pendant le gel, on compte donc des lectures (~quelques dizaines de ms). */
#define FAILSAFE_LECTURES_STABLES  (200000UL)

/* Appelée depuis HAL_GPIO_EXTI_Callback() (main.c), en contexte d'interruption. */
void Robot_FailSafe(void)
{
    uint32_t lectures_stables = 0UL;

    if (HAL_GPIO_ReadPin(BTN_FAILSAFE_GPIO_Port, BTN_FAILSAFE_Pin) != GPIO_PIN_SET)
    {
        return;  /* front descendant ou rebond : rien à faire */
    }

    g_robot_stats.arrets_failsafe++;
    HAL_GPIO_WritePin(LD2_GPIO_Port, LD2_Pin, GPIO_PIN_SET);

    /* Gel : la superloop est suspendue tant qu'une personne est détectée.
     * Les PWM sont générées par le matériel et gardent leurs CCR : le bras
     * reste immobile. Comme HAL_GetTick() est figé, aucun timeout n'expire
     * et la machine à états reprend exactement là où elle s'était arrêtée.
     * Boucle non bornée VOLONTAIRE (exception JPL justifiée : la durée du
     * danger n'est pas connue). */
    while (lectures_stables < FAILSAFE_LECTURES_STABLES)
    {
        if (HAL_GPIO_ReadPin(BTN_FAILSAFE_GPIO_Port, BTN_FAILSAFE_Pin) == GPIO_PIN_RESET)
        {
            lectures_stables++;
        }
        else
        {
            lectures_stables = 0UL;
        }
    }

    HAL_GPIO_WritePin(LD2_GPIO_Port, LD2_Pin, GPIO_PIN_RESET);
    __HAL_GPIO_EXTI_CLEAR_IT(BTN_FAILSAFE_Pin);  /* ignore les rebonds du gel */
}

/* ========================================================================= */
/*  Séquence du cycle                                                        */
/* ========================================================================= */

static Etat_t ProchainEtat(Etat_t etat, Resultat_t resultat)
{
    Etat_t suivant = ETAT_ERREUR_FATALE;  /* toute combinaison imprévue est une faute */

    if (resultat == RES_ECHEC)
    {
        suivant = ETAT_ERREUR_FATALE;
    }
    else if (resultat == RES_EN_COURS)
    {
        suivant = etat;
    }
    else
    {
        switch (etat)
        {
            case ETAT_CALCUL:
                suivant = (resultat == RES_TERMINE) ? ETAT_MOUVEMENT : ETAT_ERREUR_FATALE;
                break;
            case ETAT_MOUVEMENT:
                suivant = (resultat == RES_TERMINE) ? ETAT_STABILISATION : ETAT_ERREUR_FATALE;
                break;
            case ETAT_STABILISATION:
                suivant = (resultat == RES_TERMINE) ? ETAT_DEMANDE_ANGLES : ETAT_ERREUR_FATALE;
                break;
            case ETAT_DEMANDE_ANGLES:
                suivant = (resultat == RES_TERMINE) ? ETAT_RECEPTION_ANGLES : ETAT_ERREUR_FATALE;
                break;
            case ETAT_RECEPTION_ANGLES:
                if (resultat == RES_TERMINE)        { suivant = ETAT_VERIFICATION; }
                else if (resultat == RES_REESSAYER) { suivant = ETAT_DEMANDE_ANGLES; }
                else                                { suivant = ETAT_ERREUR_FATALE; }
                break;
            case ETAT_VERIFICATION:
                if (resultat == RES_TERMINE)         { suivant = ETAT_PREHENSION; }
                else if (resultat == RES_CORRECTION) { suivant = ETAT_CORRECTION_BASE; }
                else if (resultat == RES_REESSAYER)  { suivant = ETAT_STABILISATION; }
                else                                 { suivant = ETAT_ERREUR_FATALE; }
                break;
            case ETAT_CORRECTION_BASE:
                suivant = (resultat == RES_TERMINE) ? ETAT_STABILISATION : ETAT_ERREUR_FATALE;
                break;
            case ETAT_PREHENSION:
                suivant = (resultat == RES_TERMINE) ? ETAT_LECTURE_FORCE : ETAT_ERREUR_FATALE;
                break;
            case ETAT_LECTURE_FORCE:
                suivant = (resultat == RES_TERMINE) ? ETAT_RETOUR : ETAT_ERREUR_FATALE;
                break;
            case ETAT_RETOUR:
                suivant = (resultat == RES_TERMINE) ? ETAT_RELACHE : ETAT_ERREUR_FATALE;
                break;
            case ETAT_RELACHE:
                suivant = (resultat == RES_TERMINE) ? ETAT_CALCUL : ETAT_ERREUR_FATALE;
                break;
            case ETAT_ERREUR_FATALE:   /* absorbant : seul un RESET permet d'en sortir */
            default:
                suivant = ETAT_ERREUR_FATALE;
                break;
        }
    }
    return suivant;
}

static Resultat_t ExecuterEtat(Etat_t etat)
{
    Resultat_t resultat = RES_ECHEC;

    switch (etat)
    {
        case ETAT_CALCUL:            resultat = Etat_Calcul();          break;
        case ETAT_MOUVEMENT:         resultat = Etat_Mouvement();       break;
        case ETAT_STABILISATION:     resultat = Etat_Stabilisation();   break;
        case ETAT_DEMANDE_ANGLES:    resultat = Etat_DemandeAngles();   break;
        case ETAT_RECEPTION_ANGLES:  resultat = Etat_ReceptionAngles(); break;
        case ETAT_VERIFICATION:      resultat = Etat_Verification();    break;
        case ETAT_CORRECTION_BASE:   resultat = Etat_CorrectionBase();  break;
        case ETAT_PREHENSION:        resultat = Etat_Prehension();      break;
        case ETAT_LECTURE_FORCE:     resultat = Etat_LectureForce();    break;
        case ETAT_RETOUR:            resultat = Etat_Retour();          break;
        case ETAT_RELACHE:           resultat = Etat_Relache();         break;
        case ETAT_ERREUR_FATALE:     resultat = Etat_ErreurFatale();    break;
        default:                     resultat = RES_ECHEC;              break;
    }
    return resultat;
}

/* ========================================================================= */
/*  Actions des états                                                        */
/* ========================================================================= */

/* Étape 1 : calcul des CCR à partir de (x, y, z). */
static Resultat_t Etat_Calcul(void)
{
    const Position_t *p;
    ArmAnglesCCR_t r;

    if (!ROBOT_ASSERT(s_index_position < NB_POSITIONS))
    {
        return RES_ECHEC;
    }
    p = &k_positions[s_index_position];

    if (!Position_EstAtteignable(p))
    {
        return RES_ECHEC;  /* acos() retournerait NaN */
    }

    r = ArmAnglesCCR_centered(p->x, p->y, p->z);
    s_ccr_cible.base = Ccr_Borner(r.ccr_base);
    s_ccr_cible.a1   = Ccr_Borner(r.ccr_a1);
    s_ccr_cible.a2   = Ccr_Borner(r.ccr_a2);

    s_essais_spi       = 0U;
    s_essais_position  = 0U;
    s_corrections_base = 0U;
    return RES_TERMINE;
}

/* Étape 2 : imposer les CCR et allumer la DEL rouge (bras en mouvement). */
static Resultat_t Etat_Mouvement(void)
{
    Servos_Imposer(&s_ccr_cible);
    HAL_GPIO_WritePin(LED_ROUGE_GPIO_Port, LED_ROUGE_Pin, GPIO_PIN_SET);
    return RES_TERMINE;
}

/* Laisser le temps au simulateur de mesurer les nouvelles PWM. */
static Resultat_t Etat_Stabilisation(void)
{
    return (TempsDansEtat() >= SETTLE_MS) ? RES_TERMINE : RES_EN_COURS;
}

/* Étape 3a : front montant sur PA10 (-> PA11 du simulateur). */
static Resultat_t Etat_DemandeAngles(void)
{
    Spi_ViderFifo();
    s_nb_octets_recus = 0U;
    HAL_GPIO_WritePin(REQ_ANGLES_GPIO_Port, REQ_ANGLES_Pin, GPIO_PIN_SET);
    return RES_TERMINE;
}

/* Étape 3b : réception NON bloquante des 3 octets, avec timeout borné. */
static Resultat_t Etat_ReceptionAngles(void)
{
    Resultat_t resultat = RES_EN_COURS;
    uint8_t i;
    uint8_t octet;

    /* Fin de l'impulsion de demande (largeur = une période de boucle). */
    HAL_GPIO_WritePin(REQ_ANGLES_GPIO_Port, REQ_ANGLES_Pin, GPIO_PIN_RESET);

    for (i = 0U; (i < NB_OCTETS_ANGLES) && (s_nb_octets_recus < NB_OCTETS_ANGLES); i++)
    {
        if (!Spi_LireOctet(&octet))
        {
            break;
        }
        s_angles_recus[s_nb_octets_recus] = octet;
        s_nb_octets_recus++;
    }

    if (s_nb_octets_recus >= NB_OCTETS_ANGLES)
    {
        for (i = 0U; i < NB_OCTETS_ANGLES; i++)
        {
            g_robot_stats.derniers_angles[i] = s_angles_recus[i];
        }
        resultat = RES_TERMINE;
    }
    else if (TempsDansEtat() >= SPI_TIMEOUT_MS)
    {
        g_robot_stats.timeouts_spi++;
        s_essais_spi++;
        resultat = (s_essais_spi < MAX_ESSAIS_SPI) ? RES_REESSAYER : RES_ECHEC;
    }
    else
    {
        /* Rien reçu encore : on rend la main à la superloop. */
    }
    return resultat;
}

/* Étape 4 : comparer les angles mesurés aux angles attendus. */
static Resultat_t Etat_Verification(void)
{
    const int16_t err_base = (int16_t)s_angles_recus[0] - Angle_Attendu(s_ccr_cible.base);
    const int16_t err_a1   = (int16_t)s_angles_recus[1] - Angle_Attendu(s_ccr_cible.a1);
    const int16_t err_a2   = (int16_t)s_angles_recus[2] - Angle_Attendu(s_ccr_cible.a2);
    Resultat_t resultat;

    if ((abs(err_a1) > TOL_BRAS_DEG) || (abs(err_a2) > TOL_BRAS_DEG))
    {
        /* Bras pas encore en place (ou mesure aberrante) : on remesure. */
        s_essais_position++;
        resultat = (s_essais_position < MAX_ESSAIS_POSITION) ? RES_REESSAYER : RES_ECHEC;
    }
    else if (abs(err_base) > TOL_BASE_DEG)
    {
        resultat = RES_CORRECTION;  /* MODE FAIL OPÉRATIONNEL */
    }
    else
    {
        resultat = RES_TERMINE;
    }
    return resultat;
}

/* MODE FAIL OPÉRATIONNEL : recalcul de la PWM de la base seulement. */
static Resultat_t Etat_CorrectionBase(void)
{
    uint16_t ccr_base = 0U;

    s_corrections_base++;
    g_robot_stats.corrections_base++;

    if (s_corrections_base > MAX_CORRECTIONS_BASE)
    {
        return RES_ECHEC;  /* la base ne converge pas : arrêt sûr */
    }
    if (!ROBOT_ASSERT(s_index_position < NB_POSITIONS))
    {
        return RES_ECHEC;
    }
    if (!Ccr_CalculerBase(&k_positions[s_index_position], &ccr_base))
    {
        return RES_ECHEC;
    }

    s_ccr_cible.base = ccr_base;
    Servos_Imposer(&s_ccr_cible);
    return RES_TERMINE;  /* puis stabilisation et nouvelle lecture des angles */
}

/* Étape 5 : fermer la pince. */
static Resultat_t Etat_Prehension(void)
{
    HAL_GPIO_WritePin(PINCE_CMD_GPIO_Port, PINCE_CMD_Pin, GPIO_PIN_SET);
    return RES_TERMINE;
}

/* Étape 6 : capteur de force -> pièce saisie ou manquée (MODE ERREUR). */
static Resultat_t Etat_LectureForce(void)
{
    uint16_t force = 0U;

    if (TempsDansEtat() < PINCE_SETTLE_MS)
    {
        return RES_EN_COURS;
    }
    if (!Adc_LireForce(&force))
    {
        return RES_ECHEC;
    }

    g_robot_stats.derniere_force_adc = force;
    if (force >= SEUIL_FORCE_ADC)
    {
        g_robot_stats.pieces_saisies++;
    }
    else
    {
        g_robot_stats.pieces_manquees++;  /* MODE ERREUR : on compte et on continue */
    }
    return RES_TERMINE;
}

/* Étape 7 : retour au repos (CCR = 1500) et DEL éteinte. */
static Resultat_t Etat_Retour(void)
{
    Servos_Imposer(&k_ccr_repos);
    HAL_GPIO_WritePin(LED_ROUGE_GPIO_Port, LED_ROUGE_Pin, GPIO_PIN_RESET);
    return RES_TERMINE;
}

/* Étape 8 : déposer la pièce au repos et passer à la position suivante. */
static Resultat_t Etat_Relache(void)
{
    if (TempsDansEtat() < SETTLE_MS)
    {
        return RES_EN_COURS;
    }
    HAL_GPIO_WritePin(PINCE_CMD_GPIO_Port, PINCE_CMD_Pin, GPIO_PIN_RESET);
    g_robot_stats.cycles_termines++;
    s_index_position = (uint8_t)((s_index_position + 1U) % NB_POSITIONS);
    return RES_TERMINE;
}

/* État sûr : bras au repos, pince ouverte (MettreEnSecurite()), DEL rouge
 * clignotante. Une réinitialisation (bouton RESET) est nécessaire. */
static Resultat_t Etat_ErreurFatale(void)
{
    if (((HAL_GetTick() / CLIGNOTEMENT_ERREUR_MS) % 2U) == 0U)
    {
        HAL_GPIO_WritePin(LED_ROUGE_GPIO_Port, LED_ROUGE_Pin, GPIO_PIN_SET);
    }
    else
    {
        HAL_GPIO_WritePin(LED_ROUGE_GPIO_Port, LED_ROUGE_Pin, GPIO_PIN_RESET);
    }
    return RES_EN_COURS;
}

/* ========================================================================= */
/*  Outils de la machine à états et de la superloop                          */
/* ========================================================================= */

static void ChangerEtat(Etat_t nouvel_etat)
{
    s_etat = nouvel_etat;
    s_t_entree_etat = HAL_GetTick();
}

static uint32_t TempsDansEtat(void)
{
    return HAL_GetTick() - s_t_entree_etat;  /* correct même après débordement */
}

/* Action d'entrée de l'erreur fatale : bras au repos, sorties désactivées. */
static void MettreEnSecurite(void)
{
    Servos_Imposer(&k_ccr_repos);
    HAL_GPIO_WritePin(PINCE_CMD_GPIO_Port, PINCE_CMD_Pin, GPIO_PIN_RESET);
    HAL_GPIO_WritePin(REQ_ANGLES_GPIO_Port, REQ_ANGLES_Pin, GPIO_PIN_RESET);
}

/* Timer buffer : chaque itération dure exactement LOOP_PERIOD_MS. Le temps
 * restant sert de marge pour les tâches sporadiques (gel fail-safe exclu). */
static void AttendreFinPeriode(uint32_t debut)
{
    if ((HAL_GetTick() - debut) >= LOOP_PERIOD_MS)
    {
        g_robot_stats.depassements_boucle++;
        return;
    }
    while ((HAL_GetTick() - debut) < LOOP_PERIOD_MS)
    {
        /* attente active bornée par la période */
    }
}

/* ========================================================================= */
/*  Accès au matériel                                                         */
/* ========================================================================= */

static void Servos_Imposer(const Ccr_t *ccr)
{
    __HAL_TIM_SET_COMPARE(&htim2, TIM_CHANNEL_1, Ccr_Borner(ccr->base));  /* PA0  */
    __HAL_TIM_SET_COMPARE(&htim2, TIM_CHANNEL_2, Ccr_Borner(ccr->a1));    /* PA1  */
    __HAL_TIM_SET_COMPARE(&htim2, TIM_CHANNEL_3, Ccr_Borner(ccr->a2));    /* PB10 */
}

/* Jette les octets résiduels (ex. réponse arrivée après un timeout). */
static void Spi_ViderFifo(void)
{
    uint8_t i;
    uint8_t poubelle;

    for (i = 0U; i < SPI_FIFO_PROFONDEUR; i++)
    {
        if (!Spi_LireOctet(&poubelle))
        {
            break;
        }
    }
    __HAL_SPI_CLEAR_OVRFLAG(&hspi2);
}

/* Lecture d'un octet si disponible, sans jamais bloquer. */
static bool Spi_LireOctet(uint8_t *octet)
{
    if (__HAL_SPI_GET_FLAG(&hspi2, SPI_FLAG_RXNE) == RESET)
    {
        return false;
    }
    /* Accès 8 bits obligatoire : un accès 16 bits viderait 2 octets du FIFO. */
    *octet = *((__IO uint8_t *)&hspi2.Instance->DR);
    return true;
}

static bool Adc_LireForce(uint16_t *valeur)
{
    bool ok = false;

    if (HAL_ADC_Start(&hadc1) == HAL_OK)
    {
        if (HAL_ADC_PollForConversion(&hadc1, ADC_TIMEOUT_MS) == HAL_OK)
        {
            *valeur = (uint16_t)HAL_ADC_GetValue(&hadc1);
            ok = true;
        }
        (void)HAL_ADC_Stop(&hadc1);
    }
    return ok;
}

/* ========================================================================= */
/*  Calculs                                                                   */
/* ========================================================================= */

/* Programmation défensive : acos(h / 2L) n'est défini que si h <= 2L. */
static bool Position_EstAtteignable(const Position_t *p)
{
    const double h = sqrt((p->x * p->x) + (p->y * p->y) + (p->z * p->z));

    return (isfinite(h) != 0) && (h > 0.0) && (h <= (2.0 * LONGUEUR_SEGMENT_MM));
}

static uint16_t Ccr_Borner(uint16_t ccr)
{
    uint16_t r = ccr;

    if (r < CCR_MIN)
    {
        r = CCR_MIN;
    }
    else if (r > CCR_MAX)
    {
        r = CCR_MAX;
    }
    else
    {
        /* dans la plage */
    }
    return r;
}

/* Fail opérationnel : on ne recalcule que la base (un seul atan2). */
static bool Ccr_CalculerBase(const Position_t *p, uint16_t *ccr_base)
{
    const double angle_deg = atan2(p->y, p->x) * 180.0 / M_PI;
    const int32_t ccr = (int32_t)CCR_REPOS + (int32_t)(angle_deg * CCR_PAR_DEGRE);

    if (!ROBOT_ASSERT((ccr >= 0) && (ccr <= (int32_t)UINT16_MAX)))
    {
        return false;
    }
    *ccr_base = Ccr_Borner((uint16_t)ccr);
    return true;
}

/* Angle (0..180°) que le simulateur devrait renvoyer pour un CCR donné.
 * Reproduit ccr_to_angle() du simulateur, et sa calibration de -4 %. */
static int16_t Angle_Attendu(uint16_t ccr)
{
    uint32_t c = ccr;
    int16_t angle;

#if (COMPENSER_CALIB_SIM == 1)
    c = c - (4U * (c / 100U));
#endif

    if (c <= CCR_MIN)
    {
        angle = 0;
    }
    else if (c >= CCR_MAX)
    {
        angle = 180;
    }
    else
    {
        angle = (int16_t)(((c - CCR_MIN) * 180U) / (CCR_MAX - CCR_MIN));
    }
    return angle;
}

/* ------------------------------------------------------------------------- */
/*  Fonction fournie avec le laboratoire (xyz_2_ccr.txt). Seuls changements : */
/*  « static » et CCR_MIN_/CCR_MAX_ (conflit avec les macros du module).     */
/*  Ses entrées sont validées par Position_EstAtteignable().                 */
/* ------------------------------------------------------------------------- */
static ArmAnglesCCR_t ArmAnglesCCR_centered(double x, double y, double z)
{
    ArmAnglesCCR_t result;

    // ---- Paramètres physiques ----
    const double L = 75.0;          // longueur des segments (mm)
    const uint16_t CCR_MIN_ = 1000; // CCR correspondant à -90°
    const uint16_t CCR_MAX_ = 2000; // CCR correspondant à +90°
    const uint16_t CCR_CENTER = (CCR_MIN_ + CCR_MAX_) / 2;
    const double CCR_SCALE = (CCR_MAX_ - CCR_MIN_) / 180.0; // µs par degré

    // ---- Calcul des angles ----
    double b = atan2(y, x);               // angle base (radians)
    double l = sqrt(x*x + y*y);           // distance horizontale
    double h = sqrt(l*l + z*z);           // distance totale
    double phi = atan2(z, l);             // angle vertical de l'axe
    double theta = acos(h / (2.0 * L));   // loi du cos pour bras

    double a1 = phi + theta;              // angle bras 1 (radians)
    double a2 = phi - theta;              // angle bras 2 (radians)

    // conversion en degrés
    result.angle_base = b  * 180.0 / M_PI;
    result.angle_a1   = a1 * 180.0 / M_PI;
    result.angle_a2   = a2 * 180.0 / M_PI;

    // ---- Conversion en CCR centrés ----
    result.ccr_base = CCR_CENTER + (int16_t)(result.angle_base * CCR_SCALE);
    result.ccr_a1   = CCR_CENTER + (int16_t)(result.angle_a1 * CCR_SCALE);
    result.ccr_a2   = CCR_CENTER + (int16_t)(result.angle_a2 * CCR_SCALE);

    return result;
}
