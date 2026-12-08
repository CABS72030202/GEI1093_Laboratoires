/**
 * @file    app_bms.c
 * @brief   Émulateur du BMS et du pack de batteries (NUCLEO-L432KC).
 *
 * ===========================================================================
 * RÔLE
 * ===========================================================================
 * Cette carte remplace le BMS et l'accumulateur sur le banc. Elle MESURE le
 * courant du pack en lisant le courant CC que l'onduleur publie (0x0A6,
 * octets 6-7) : plus l'ECU demande de couple, plus le courant augmente, plus
 * le SOC baisse vite, plus la tension chute, plus le pack chauffe, et plus
 * le BMS réduit la limite de décharge (DCL) qu'il annonce à l'ECU.
 *
 *   Onduleur --0x0A6 courant CC--> [ cet émulateur ] --0x6B0, 0x6B1--> ECU, onduleur
 *
 * Sur la voiture, le BMS mesure le courant avec son propre capteur à effet
 * Hall ; utiliser 0x0A6 est une simplification propre au banc.
 *
 * ===========================================================================
 * MODÈLE (calculé toutes les 10 ms, diffusé toutes les 100 ms)
 * ===========================================================================
 * 1. État de charge par comptage de coulombs
 *      SOC(k+1) = SOC(k) - I dt / (3600 Q)      Q en A·h, I > 0 en décharge
 *    Q = 0,5 A·h : capacité VOLONTAIREMENT RÉDUITE pour qu'une décharge se
 *    voie en quelques minutes sur le banc (le vrai pack est beaucoup plus gros).
 *
 * 2. Tension (modèle de Thévenin le plus simple)
 *      V_cellule = OCV(SOC) - I R_cellule
 *      V_pack    = 96 V_cellule
 *    OCV(SOC) : courbe typique Li-ion NMC, interpolée dans un tableau.
 *    Un déséquilibre fixe de ±8 mV donne les cellules min. et max.
 *
 * 3. Température (un nœud thermique)
 *      C dθ/dt = R_pack I² - (θ - θamb) / Rth      (τ = Rth C = 400 s)
 *
 * 4. Limites annoncées
 *      DCL = 200 A, réduite linéairement si SOC < 20 % (0 A à 5 %)
 *                   et si θ > 45 °C (0 A à 60 °C)
 *      CCL =  50 A, réduite si SOC > 90 % (0 A à 100 %) et avec la température
 *
 * 5. Fautes (drapeaux de 0x6B0, octet 7)
 *      SOUS_TENSION  : cellule min. < 3,000 V   (mémorisée jusqu'à la recharge)
 *      SURCHAUFFE    : θ > 60 °C                (effacée sous 55 °C)
 *      FAUTE_EXTERNE : entrée FAUTE (PB0 = D3) à GND
 *      FAUTE         : au moins une des précédentes ; DCL et CCL forcées à 0
 *
 * 6. Recharge du banc : maintenir D3 à GND plus de 3 s remet le SOC à 100 %
 *    (la faute externe disparaît quand on relâche).
 *
 * ===========================================================================
 * CONFIGURATION CUBEMX (en plus de CAN1 et USART2, voir README)
 * ===========================================================================
 *   PB0 (D3) : GPIO_Input, Pull-up, étiquette FAUTE
 *   PB3      : LD3, clignote à la réception du courant de l'onduleur
 */
#include "main.h"
#include "app.h"
#include "can_bus.h"
#include "can_ids.h"
#include "console.h"
#include "section_critique.h"

/* ===========================================================================
 * Paramètres
 * ======================================================================== */
#define DT_S                    ((float)PERIODE_RAPIDE_MS / 1000.0f)
#define NB_CELLULES             96.0f
#define CAPACITE_AH             0.5f        /* réduite pour la démonstration */
#define R_PACK_OHM              0.08f
#define R_CELLULE_OHM           (R_PACK_OHM / NB_CELLULES)
#define DESEQUILIBRE_V          0.008f
#define SOC_INITIAL             1.0f

#define T_AMBIANTE_C            25.0f
#define RTH_PACK_K_W            2.0f
#define CTH_PACK_J_K            200.0f

#define DCL_NOMINALE_A          200.0f
#define CCL_NOMINALE_A          50.0f
#define SOC_DEBUT_REDUC_DCL     0.20f
#define SOC_FIN_REDUC_DCL       0.05f
#define SOC_DEBUT_REDUC_CCL     0.90f
#define T_DEBUT_REDUC_C         45.0f
#define T_FIN_REDUC_C           60.0f
#define T_FAUTE_C               60.0f
#define T_RETOUR_C              55.0f
#define V_CELLULE_MIN_V         3.000f

#define DELAI_COURANT_MS        DELAI_PERTE_RAPIDE_MS   /* au-delà : I = 0 */
#define DUREE_RECHARGE_MS       3000u
#define PERIODE_AFFICHAGE_MS    250u
#define TRAMES_PAR_CLIGNOTEMENT 25u

/* Courbe OCV(SOC) d'une cellule, tous les 10 % de SOC (0 % à 100 %). */
static const float OCV_V[11] =
{
    3.00f, 3.45f, 3.55f, 3.62f, 3.68f, 3.74f, 3.82f, 3.90f, 3.98f, 4.08f, 4.20f
};

/* ===========================================================================
 * Données écrites sous interruption
 * ======================================================================== */
static volatile int16_t  g_idc_dA = 0;
static volatile uint32_t g_t_courant_ms = 0u;    /* 0 = jamais reçu */
static volatile uint32_t g_nb_rx = 0u;

/* ===========================================================================
 * État du pack (boucle principale)
 * ======================================================================== */
typedef struct
{
    float    soc;            /* 0,0 à 1,0 */
    float    courant_a;      /* > 0 en décharge */
    float    tension_v;
    float    v_cell_min_v;
    float    v_cell_max_v;
    float    temp_c;
    float    dcl_a;
    float    ccl_a;
    uint8_t  drapeaux;
    uint8_t  sous_tension;   /* faute mémorisée */
    uint8_t  surchauffe;     /* avec hystérésis */
} Pack;

static Pack     s_pack;
static uint32_t s_t_cycle;
static uint32_t s_t_affichage;
static uint32_t s_t_appui_ms;       /* début de l'appui sur FAUTE, 0 = relâché */
static uint8_t  s_ligne;
static uint32_t s_nb_rx_led;

/* ===========================================================================
 * Fonctions utilitaires
 * ======================================================================== */
static float borner(float x, float min, float max)
{
    float r = x;
    if (r < min) { r = min; }
    if (r > max) { r = max; }
    return r;
}

/* Interpolation linéaire dans le tableau OCV_V. */
static float ocv_cellule(float soc)
{
    float s = borner(soc, 0.0f, 1.0f) * 10.0f;   /* 0 à 10 */
    uint8_t i = (uint8_t)s;                       /* troncature : 0 à 10 */
    float v;

    if (i >= 10u)
    {
        v = OCV_V[10];
    }
    else
    {
        float frac = s - (float)i;
        v = OCV_V[i] + (frac * (OCV_V[i + 1u] - OCV_V[i]));
    }
    return v;
}

/* Facteur 1 -> 0 quand x va de debut à fin (debut et fin dans un ordre quelconque). */
static float facteur_reduction(float x, float debut, float fin)
{
    return borner((x - fin) / (debut - fin), 0.0f, 1.0f);
}

/* ===========================================================================
 * Modèle du pack (toutes les 10 ms)
 * ======================================================================== */
static void lire_courant(uint32_t maintenant)
{
    int16_t  idc;
    uint32_t t_rx;
    uint32_t primask = section_critique_entrer();
    idc  = g_idc_dA;
    t_rx = g_t_courant_ms;
    section_critique_sortir(primask);

    /* Sans nouvelles de l'onduleur, on suppose qu'il ne consomme rien. */
    if ((t_rx == 0u) || ((maintenant - t_rx) > DELAI_COURANT_MS))
    {
        s_pack.courant_a = 0.0f;
    }
    else
    {
        s_pack.courant_a = (float)idc / 10.0f;
    }
}

static void gerer_entree_faute(uint32_t maintenant, uint8_t *faute_externe)
{
    if (HAL_GPIO_ReadPin(FAUTE_GPIO_Port, FAUTE_Pin) == GPIO_PIN_RESET)
    {
        *faute_externe = 1u;
        if (s_t_appui_ms == 0u)
        {
            s_t_appui_ms = maintenant;          /* début de l'appui */
        }
        else if ((maintenant - s_t_appui_ms) >= DUREE_RECHARGE_MS)
        {
            s_pack.soc          = 1.0f;         /* « recharge » du banc */
            s_pack.sous_tension = 0u;
        }
        else
        {
            /* appui en cours */
        }
    }
    else
    {
        *faute_externe = 0u;
        s_t_appui_ms   = 0u;
    }
}

static void integrer_modele(uint32_t maintenant)
{
    float ocv;
    float chute_cellule;
    float facteur_t;
    uint8_t faute_externe = 0u;

    gerer_entree_faute(maintenant, &faute_externe);

    /* 1. Comptage de coulombs */
    s_pack.soc -= (s_pack.courant_a * DT_S) / (3600.0f * CAPACITE_AH);
    s_pack.soc  = borner(s_pack.soc, 0.0f, 1.0f);

    /* 2. Tensions */
    ocv           = ocv_cellule(s_pack.soc);
    chute_cellule = s_pack.courant_a * R_CELLULE_OHM;
    s_pack.tension_v    = NB_CELLULES * (ocv - chute_cellule);
    s_pack.v_cell_min_v = ocv - chute_cellule - DESEQUILIBRE_V;
    s_pack.v_cell_max_v = ocv - chute_cellule + DESEQUILIBRE_V;

    /* 3. Température */
    s_pack.temp_c += (DT_S / CTH_PACK_J_K) *
                     ((R_PACK_OHM * s_pack.courant_a * s_pack.courant_a) -
                      ((s_pack.temp_c - T_AMBIANTE_C) / RTH_PACK_K_W));

    /* 5. Fautes */
    if (s_pack.v_cell_min_v < V_CELLULE_MIN_V)
    {
        s_pack.sous_tension = 1u;
    }
    if (s_pack.temp_c > T_FAUTE_C)
    {
        s_pack.surchauffe = 1u;
    }
    else if (s_pack.temp_c < T_RETOUR_C)
    {
        s_pack.surchauffe = 0u;                 /* hystérésis de 5 °C */
    }
    else
    {
        /* entre 55 et 60 °C : on garde l'état précédent */
    }

    s_pack.drapeaux = 0u;
    if (s_pack.sous_tension != 0u) { s_pack.drapeaux |= BMS_BIT_SOUS_TENSION; }
    if (s_pack.surchauffe != 0u)   { s_pack.drapeaux |= BMS_BIT_SURCHAUFFE; }
    if (faute_externe != 0u)       { s_pack.drapeaux |= BMS_BIT_FAUTE_EXTERNE; }
    if (s_pack.drapeaux != 0u)     { s_pack.drapeaux |= BMS_BIT_FAUTE; }

    /* 4. Limites de courant */
    facteur_t    = facteur_reduction(s_pack.temp_c, T_DEBUT_REDUC_C, T_FIN_REDUC_C);
    s_pack.dcl_a = DCL_NOMINALE_A * facteur_t *
                   facteur_reduction(s_pack.soc, SOC_DEBUT_REDUC_DCL, SOC_FIN_REDUC_DCL);
    s_pack.ccl_a = CCL_NOMINALE_A * facteur_t *
                   facteur_reduction(s_pack.soc, SOC_DEBUT_REDUC_CCL, 1.0f);
    if ((s_pack.drapeaux & BMS_BIT_FAUTE) != 0u)
    {
        s_pack.dcl_a = 0.0f;
        s_pack.ccl_a = 0.0f;
    }
}

/* ===========================================================================
 * Diffusion (toutes les 100 ms)
 * ======================================================================== */
static void diffuser(void)
{
    uint8_t d[8];

    /* 0x6B0 : courant, tension, SOC, DCL, drapeaux */
    can_put_i16(&d[0], can_sat_i16(s_pack.courant_a * 10.0f));
    can_put_u16(&d[2], can_sat_u16(s_pack.tension_v * 10.0f));
    d[4] = (uint8_t)can_sat_u16(s_pack.soc * 200.0f);            /* 0,5 % : 0 à 200 */
    can_put_u16(&d[5], can_sat_u16(s_pack.dcl_a));
    d[7] = s_pack.drapeaux;
    (void)can_bus_envoyer(CAN_ID_BMS_PACK, d, 8u);

    /* 0x6B1 : CCL, cellules min. et max., températures */
    can_put_u16(&d[0], can_sat_u16(s_pack.ccl_a));
    can_put_u16(&d[2], can_sat_u16(s_pack.v_cell_min_v * 1000.0f));
    can_put_u16(&d[4], can_sat_u16(s_pack.v_cell_max_v * 1000.0f));
    d[6] = (uint8_t)can_sat_i16(s_pack.temp_c + 2.0f);           /* point le plus chaud */
    d[7] = (uint8_t)can_sat_i16(s_pack.temp_c);
    (void)can_bus_envoyer(CAN_ID_BMS_CELLULES, d, 8u);
}

/* ===========================================================================
 * Affichage
 * ======================================================================== */
static void afficher(void)
{
    if (s_ligne == 0u)
    {
        console_texte("BMS SOC ");
        console_decimal1(can_sat_i16(s_pack.soc * 1000.0f));
        console_texte(" % | ");
        console_decimal1(can_sat_i16(s_pack.tension_v * 10.0f));
        console_texte(" V  I ");
        console_decimal1(can_sat_i16(s_pack.courant_a * 10.0f));
        console_texte(" A | DCL ");
        console_naturel(can_sat_u16(s_pack.dcl_a));
        console_texte(" A CCL ");
        console_naturel(can_sat_u16(s_pack.ccl_a));
        console_texte(" A | cell ");
        console_naturel(can_sat_u16(s_pack.v_cell_min_v * 1000.0f));
        console_texte("-");
        console_naturel(can_sat_u16(s_pack.v_cell_max_v * 1000.0f));
        console_texte(" mV | T ");
        console_decimal1(can_sat_i16(s_pack.temp_c * 10.0f));
        console_texte(" C | drapeaux 0x");
        console_hex(s_pack.drapeaux, 2u);
    }
    else
    {
        CanEtat  e  = can_bus_etat();
        CanStats st = can_bus_stats();

        console_texte("    tx ");
        console_naturel(st.nb_tx);
        console_texte(" rx ");
        console_naturel(st.nb_rx);
        console_texte(" rejets ");
        console_naturel(st.nb_rejets_tx);
        console_texte(" | TEC ");
        console_naturel(e.tec);
        console_texte(" REC ");
        console_naturel(e.rec);
        console_texte(" err ");
        console_texte(can_bus_texte_lec(e.lec));
        if (e.bus_off != 0u)
        {
            console_texte(" BUS-OFF");
        }
        if (s_t_appui_ms != 0u)
        {
            console_texte(" | FAUTE maintenue : recharge apres 3 s");
        }
    }
    (void)console_envoyer();
    s_ligne ^= 1u;
}

/* ===========================================================================
 * Interface avec main.c
 * ======================================================================== */
void app_init(void)
{
    /* Identifiants reçus : seulement le courant de l'onduleur. */
    static const uint16_t IDS_RECUS[] = { CAN_ID_OND_COURANTS };

    s_pack.soc          = SOC_INITIAL;
    s_pack.courant_a    = 0.0f;
    s_pack.tension_v    = NB_CELLULES * OCV_V[10];
    s_pack.v_cell_min_v = OCV_V[10];
    s_pack.v_cell_max_v = OCV_V[10];
    s_pack.temp_c       = T_AMBIANTE_C;
    s_pack.dcl_a        = 0.0f;
    s_pack.ccl_a        = 0.0f;
    s_pack.drapeaux     = 0u;
    s_pack.sous_tension = 0u;
    s_pack.surchauffe   = 0u;

    console_texte("=== Emulateur du BMS (NUCLEO-L432KC) ===");
    (void)console_envoyer();
    console_attendre(50u);

    if (can_bus_init(IDS_RECUS, (uint8_t)(sizeof(IDS_RECUS) / sizeof(IDS_RECUS[0]))) != HAL_OK)
    {
        console_texte("ERREUR : initialisation CAN");
        (void)console_envoyer();
        console_attendre(50u);
        Error_Handler();
    }

    s_t_cycle     = HAL_GetTick();
    s_t_affichage = s_t_cycle;
    s_t_appui_ms  = 0u;
    s_ligne       = 0u;
    s_nb_rx_led   = 0u;
}

void app_boucle(void)
{
    uint32_t maintenant = HAL_GetTick();

    if ((maintenant - s_t_cycle) >= PERIODE_RAPIDE_MS)
    {
        static uint8_t compteur = 0u;

        s_t_cycle += PERIODE_RAPIDE_MS;
        lire_courant(maintenant);
        integrer_modele(maintenant);

        compteur++;
        if (compteur >= (uint8_t)(PERIODE_LENTE_MS / PERIODE_RAPIDE_MS))
        {
            compteur = 0u;
            diffuser();
        }
    }

    if ((g_nb_rx - s_nb_rx_led) >= TRAMES_PAR_CLIGNOTEMENT)
    {
        s_nb_rx_led += TRAMES_PAR_CLIGNOTEMENT;
        HAL_GPIO_TogglePin(LD3_GPIO_Port, LD3_Pin);
    }

    if ((maintenant - s_t_affichage) >= PERIODE_AFFICHAGE_MS)
    {
        s_t_affichage += PERIODE_AFFICHAGE_MS;
        afficher();
    }
}

/* SOUS INTERRUPTION : on ne garde que le courant CC (octets 6-7 de 0x0A6). */
void app_can_reception(uint16_t id, const uint8_t donnees[], uint8_t dlc)
{
    if ((id == CAN_ID_OND_COURANTS) && (dlc == 8u))
    {
        g_idc_dA       = can_get_i16(&donnees[6]);
        g_t_courant_ms = HAL_GetTick();
        g_nb_rx++;
    }
}
