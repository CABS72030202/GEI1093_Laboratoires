/**
 * @file    app_onduleur.c
 * @brief   Émulateur du drive (onduleur) et de son moteur (NUCLEO-L432KC).
 *
 * ===========================================================================
 * RÔLE
 * ===========================================================================
 * Cette carte remplace l'onduleur et le moteur réels sur le banc. Elle se
 * comporte, vue du bus CAN, comme l'onduleur : même identifiants, mêmes
 * formats, même verrouillage d'activation. L'ECU développée sur le banc doit
 * donc fonctionner sans modification avec l'onduleur réel (aux formats près,
 * à vérifier dans la documentation du drive réel).
 *
 *   ECU --0x0C0 commande------------------> [ cet émulateur ]
 *   BMS --0x6B0 tension du pack-----------> [               ]
 *                                           [ modèle moteur ] --0x0A5..0x0AB--> ECU, BMS
 *
 * ===========================================================================
 * MODÈLE (intégré par Euler explicite toutes les 10 ms)
 * ===========================================================================
 * 1. Couple appliqué
 *      T = couple demandé, borné par :
 *        - la limite de couple de la commande (ou 150 N·m par défaut),
 *        - une réduction au-delà de 6000 tr/min (limite de vitesse),
 *        - une réduction quand la tension nécessaire approche la tension
 *          disponible Vdc / sqrt(3) : plus le pack est déchargé, plus la
 *          vitesse maximale baisse (couplage avec le BMS).
 *
 * 2. Mécanique (moteur + charge ramenée à l'arbre)
 *      J dω/dt = T - b ω
 *      Régime permanent à 10 N·m : ω = T / b = 500 rad/s = 4775 tr/min,
 *      constante de temps J / b = 2,5 s.
 *
 * 3. Électrique (machine synchrone à aimants, commande vectorielle Id = 0)
 *      Iq = T / Kt                  courant crête de phase
 *      ωe = p ω                     pulsation électrique (p paires de pôles)
 *      λ  = Kt / (1,5 p)            flux des aimants
 *      Vq = R Iq + ωe λ,  Vd = -ωe L Iq
 *      Pertes cuivre  Pcu  = 1,5 R Iq²
 *      Pertes onduleur Pond = 20 W + 2 % de la puissance de sortie
 *      Puissance CC   Pdc  = T ω + Pcu + Pond
 *      Courant CC     Idc  = Pdc / Vdc   (Vdc = tension reçue du BMS)
 *    Ce courant Idc est diffusé dans 0x0A6 ; le BMS le lit pour calculer son
 *    état de charge. C'est ce qui couple les deux émulateurs.
 *
 * 4. Thermique (un nœud par élément, refroidi par le liquide à 30 °C)
 *      C dθ/dt = P - (θ - θliq) / Rth
 *      moteur : Rth = 0,5 K/W, C = 200 J/K (τ = 100 s), pertes = Pcu
 *      module : Rth = 0,1 K/W, C = 300 J/K (τ = 30 s),  pertes = Pond
 *
 * Les valeurs sont plausibles pour un moteur de Formule SAE électrique mais NE SONT
 * PAS celles de la voiture : elles servent à produire des signaux cohérents.
 *
 * ===========================================================================
 * FAUTES ÉMULÉES (mémorisées jusqu'à leur effacement)
 * ===========================================================================
 *   - entrée FAUTE (PB0 = D3) reliée à GND        -> FAUTE_RUN_MATERIELLE
 *   - commande 0x0C0 perdue alors que l'onduleur était actif -> FAUTE_RUN_PERTE_CMD
 *   - vitesse > 7000 tr/min                        -> FAUTE_RUN_SURVITESSE
 *   - module > 85 °C / moteur > 120 °C             -> SURCHAUFFE_OND / _MOT
 *   - Vdc < 200 V / > 430 V                        -> SOUS_TENSION / SURTENSION
 *   Toute faute désactive l'onduleur et le reverrouille.
 *   Effacement (simplification) : quand la cause a disparu ET qu'une commande
 *   arrive avec l'activation à 0. Sur l'onduleur réel, l'effacement se fait par
 *   un message de paramètre : voir la documentation du drive réel.
 *
 * ===========================================================================
 * CONFIGURATION CUBEMX (en plus de CAN1 et USART2, voir README)
 * ===========================================================================
 *   PB0 (D3) : GPIO_Input, Pull-up, étiquette FAUTE
 *   PB3      : LD3 (DEL verte de la carte), clignote à la réception des commandes
 */
#include "main.h"
#include <math.h>
#include "app.h"
#include "can_bus.h"
#include "can_ids.h"
#include "console.h"
#include "section_critique.h"

/* ===========================================================================
 * Paramètres du modèle
 * ======================================================================== */
#define DT_S                    ((float)PERIODE_RAPIDE_MS / 1000.0f)
#define PI_F                    3.14159265f
#define DEUX_PI_F               6.28318531f
#define RAD_S_VERS_TR_MIN       9.54929659f     /* 60 / (2 pi) */
#define RACINE3_F               1.73205081f

/* Mécanique */
#define J_KG_M2                 0.05f
#define B_NM_S_RAD              0.02f

/* Électrique */
#define KT_NM_PAR_A             0.5f            /* couple par ampère crête de Iq        */
#define NB_PAIRES_POLES         10.0f           /* moteur à 10 paires de pôles          */
#define LAMBDA_WB               (KT_NM_PAR_A / (1.5f * NB_PAIRES_POLES))
#define R_PHASE_OHM             0.02f
#define L_PHASE_H               0.0001f
#define PERTES_FIXES_W          20.0f
#define PERTES_PROP             0.02f

/* Limites */
#define COUPLE_LIMITE_DEFAUT_NM 150.0f          /* « valeur EEPROM » si la commande envoie 0 */
#define VITESSE_DEBUT_REDUC     6000.0f         /* tr/min : début de la réduction de couple  */
#define VITESSE_FIN_REDUC       6500.0f         /* tr/min : couple nul                       */
#define VITESSE_SURVITESSE      7000.0f         /* tr/min : faute                            */
#define TENSION_DEFAUT_V        400.0f          /* avant la première trame du BMS            */
#define TENSION_MIN_V           200.0f
#define TENSION_MAX_V           430.0f

/* Thermique */
#define T_LIQUIDE_C             30.0f
#define RTH_MOTEUR_K_W          0.5f
#define CTH_MOTEUR_J_K          200.0f
#define RTH_MODULE_K_W          0.1f
#define CTH_MODULE_J_K          300.0f
#define T_MAX_MODULE_C          85.0f
#define T_MAX_MOTEUR_C          120.0f

/* Affichage et DEL */
#define PERIODE_AFFICHAGE_MS    250u            /* une ligne sur deux en alternance */
#define CMD_PAR_CLIGNOTEMENT    25u             /* 25 commandes = 250 ms             */

/* ===========================================================================
 * Données écrites SOUS INTERRUPTION (app_can_reception)
 *   volatile : le compilateur doit relire la mémoire à chaque accès, car la
 *   valeur peut changer à tout moment en dehors du flot normal du programme.
 * ======================================================================== */
typedef struct
{
    int16_t  couple_dNm;
    int16_t  limite_dNm;
    uint8_t  activation;
    uint32_t t_ms;          /* instant de réception ; 0 = jamais reçue */
} CommandeRecue;

static volatile CommandeRecue g_cmd = {0, 0, 0u, 0u};
static volatile uint16_t      g_vdc_dV = 0u;      /* 0 = jamais reçue */
static volatile uint32_t      g_nb_cmd = 0u;

/* ===========================================================================
 * État de l'émulateur (boucle principale seulement)
 * ======================================================================== */
typedef struct
{
    /* logique */
    uint8_t  actif;
    uint8_t  verrou;
    uint8_t  vsm;
    uint32_t fautes;
    /* modèle */
    float    omega_rad_s;
    float    theta_e_rad;
    float    couple_nm;
    float    iq_a;
    float    idc_a;
    float    vdc_v;
    float    vd_v;
    float    vq_v;
    float    t_moteur_c;
    float    t_module_c;
    /* copie de la dernière commande */
    CommandeRecue cmd;
} Onduleur;

static Onduleur s_ond;
static uint32_t s_t_cycle;
static uint32_t s_t_affichage;
static uint8_t  s_ligne;            /* 0 ou 1 : ligne affichée à tour de rôle */
static uint32_t s_nb_cmd_led;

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

/* Copie cohérente de la commande reçue (voir section_critique.h). */
static void lire_entrees(void)
{
    uint32_t primask = section_critique_entrer();
    s_ond.cmd.couple_dNm = g_cmd.couple_dNm;
    s_ond.cmd.limite_dNm = g_cmd.limite_dNm;
    s_ond.cmd.activation = g_cmd.activation;
    s_ond.cmd.t_ms       = g_cmd.t_ms;
    s_ond.vdc_v = (g_vdc_dV == 0u) ? TENSION_DEFAUT_V : ((float)g_vdc_dV / 10.0f);
    section_critique_sortir(primask);
}

/* ===========================================================================
 * 1. Logique d'activation, de verrouillage et de fautes
 * ======================================================================== */
static void mettre_a_jour_logique(uint32_t maintenant)
{
    float vitesse_tr_min = s_ond.omega_rad_s * RAD_S_VERS_TR_MIN;
    uint32_t causes = 0u;
    uint8_t cmd_valide;

    cmd_valide = ((s_ond.cmd.t_ms != 0u) &&
                  ((maintenant - s_ond.cmd.t_ms) < DELAI_COMMANDE_OND_MS)) ? 1u : 0u;

    /* Causes de faute présentes MAINTENANT. */
    if (HAL_GPIO_ReadPin(FAUTE_GPIO_Port, FAUTE_Pin) == GPIO_PIN_RESET)
    {
        causes |= FAUTE_RUN_MATERIELLE;
    }
    if ((cmd_valide == 0u) && (s_ond.actif != 0u))
    {
        causes |= FAUTE_RUN_PERTE_CMD;
    }
    if (fabsf(vitesse_tr_min) > VITESSE_SURVITESSE)
    {
        causes |= FAUTE_RUN_SURVITESSE;
    }
    if (s_ond.t_module_c > T_MAX_MODULE_C)
    {
        causes |= FAUTE_RUN_SURCHAUFFE_OND;
    }
    if (s_ond.t_moteur_c > T_MAX_MOTEUR_C)
    {
        causes |= FAUTE_RUN_SURCHAUFFE_MOT;
    }
    if (s_ond.vdc_v < TENSION_MIN_V)
    {
        causes |= FAUTE_RUN_SOUS_TENSION;
    }
    if (s_ond.vdc_v > TENSION_MAX_V)
    {
        causes |= FAUTE_RUN_SURTENSION;
    }

    /* Les fautes sont MÉMORISÉES : une faute brève reste visible. */
    s_ond.fautes |= causes;

    /* Effacement et déverrouillage : commande valide, activation à 0, plus
     * aucune cause. C'est exactement ce que l'ECU doit envoyer dans son
     * état « prêt » pour pouvoir ensuite activer l'onduleur. */
    if ((cmd_valide != 0u) && (s_ond.cmd.activation == 0u) && (causes == 0u))
    {
        s_ond.fautes = 0u;
        s_ond.verrou = 0u;
    }

    if ((s_ond.fautes != 0u) || (cmd_valide == 0u))
    {
        s_ond.actif  = 0u;
        s_ond.verrou = 1u;          /* il faudra une commande à 0 pour repartir */
    }
    else if (s_ond.cmd.activation == 0u)
    {
        s_ond.actif = 0u;
    }
    else if (s_ond.verrou == 0u)
    {
        s_ond.actif = 1u;
    }
    else
    {
        s_ond.actif = 0u;           /* activation demandée mais encore verrouillé */
    }

    /* État de la machine VSM rapporté dans 0x0AA. */
    if (s_ond.fautes != 0u)
    {
        s_ond.vsm = ETAT_VSM_FAUTE;
    }
    else if (s_ond.cmd.t_ms == 0u)
    {
        s_ond.vsm = ETAT_VSM_ATTENTE;
    }
    else if (s_ond.actif != 0u)
    {
        s_ond.vsm = ETAT_VSM_MOTEUR;
    }
    else
    {
        s_ond.vsm = ETAT_VSM_PRET;
    }
}

/* ===========================================================================
 * 2. Modèle physique (un pas de DT_S secondes)
 * ======================================================================== */
static float couple_disponible(float demande_nm)
{
    float limite_nm;
    float vitesse = fabsf(s_ond.omega_rad_s * RAD_S_VERS_TR_MIN);
    float facteur_vitesse;
    float facteur_tension;
    float v_dispo;
    float v_besoin;

    /* Limite demandée par l'ECU (octets 6-7), ou valeur par défaut. */
    limite_nm = (s_ond.cmd.limite_dNm > 0) ? ((float)s_ond.cmd.limite_dNm / 10.0f)
                                           : COUPLE_LIMITE_DEFAUT_NM;

    /* Réduction linéaire entre 6000 et 6500 tr/min. */
    facteur_vitesse = borner((VITESSE_FIN_REDUC - vitesse) /
                             (VITESSE_FIN_REDUC - VITESSE_DEBUT_REDUC), 0.0f, 1.0f);

    /* Réduction quand la force contre-électromotrice approche la tension
     * disponible : entre 90 % et 100 % de Vdc / sqrt(3). */
    v_dispo  = s_ond.vdc_v / RACINE3_F;
    v_besoin = NB_PAIRES_POLES * fabsf(s_ond.omega_rad_s) * LAMBDA_WB;
    facteur_tension = borner((v_dispo - v_besoin) / (0.1f * v_dispo), 0.0f, 1.0f);

    limite_nm = limite_nm * facteur_vitesse * facteur_tension;
    return borner(demande_nm, -limite_nm, limite_nm);
}

static void integrer_modele(void)
{
    float omega_e;
    float p_meca;
    float p_cu;
    float p_ond;
    float p_dc;

    /* Couple : nul si l'onduleur n'est pas actif (la MLI est arrêtée). */
    if (s_ond.actif != 0u)
    {
        s_ond.couple_nm = couple_disponible((float)s_ond.cmd.couple_dNm / 10.0f);
    }
    else
    {
        s_ond.couple_nm = 0.0f;
    }

    /* Mécanique : J dω/dt = T - b ω */
    s_ond.omega_rad_s += (DT_S / J_KG_M2) * (s_ond.couple_nm - (B_NM_S_RAD * s_ond.omega_rad_s));

    /* Angle électrique, ramené dans [0, 2 pi[ */
    omega_e = NB_PAIRES_POLES * s_ond.omega_rad_s;
    s_ond.theta_e_rad += omega_e * DT_S;
    while (s_ond.theta_e_rad >= DEUX_PI_F) { s_ond.theta_e_rad -= DEUX_PI_F; }
    while (s_ond.theta_e_rad < 0.0f)       { s_ond.theta_e_rad += DEUX_PI_F; }

    /* Électrique */
    s_ond.iq_a = s_ond.couple_nm / KT_NM_PAR_A;
    s_ond.vq_v = (R_PHASE_OHM * s_ond.iq_a) + (omega_e * LAMBDA_WB);
    s_ond.vd_v = -omega_e * L_PHASE_H * s_ond.iq_a;

    p_meca = s_ond.couple_nm * s_ond.omega_rad_s;
    if (s_ond.actif != 0u)
    {
        p_cu  = 1.5f * R_PHASE_OHM * s_ond.iq_a * s_ond.iq_a;
        p_ond = PERTES_FIXES_W + (PERTES_PROP * fabsf(p_meca));
    }
    else
    {
        p_cu  = 0.0f;
        p_ond = 0.0f;
    }
    p_dc = p_meca + p_cu + p_ond;
    s_ond.idc_a = p_dc / s_ond.vdc_v;   /* vdc_v >= TENSION_MIN_V/2 en pratique, jamais 0 */

    /* Thermique : C dθ/dt = P - (θ - θliq) / Rth */
    s_ond.t_moteur_c += (DT_S / CTH_MOTEUR_J_K) *
                        (p_cu - ((s_ond.t_moteur_c - T_LIQUIDE_C) / RTH_MOTEUR_K_W));
    s_ond.t_module_c += (DT_S / CTH_MODULE_J_K) *
                        (p_ond - ((s_ond.t_module_c - T_LIQUIDE_C) / RTH_MODULE_K_W));
}

/* ===========================================================================
 * 3. Diffusion des messages
 * ======================================================================== */
static void diffuser_rapide(void)
{
    uint8_t d[8];
    float ia;
    float ib;
    float v_sortie;
    uint8_t octet6;

    /* 0x0A5 : angle, vitesse, fréquence électrique */
    can_put_i16(&d[0], can_sat_i16(s_ond.theta_e_rad * (1800.0f / PI_F)));   /* 0,1 degré */
    can_put_i16(&d[2], can_sat_i16(s_ond.omega_rad_s * RAD_S_VERS_TR_MIN));
    can_put_i16(&d[4], can_sat_i16((NB_PAIRES_POLES * s_ond.omega_rad_s / DEUX_PI_F) * 10.0f));
    can_put_i16(&d[6], 0);
    (void)can_bus_envoyer(CAN_ID_OND_VITESSE, d, 8u);

    /* 0x0A6 : courants de phase instantanés (système triphasé équilibré) et courant CC */
    ia = s_ond.iq_a * sinf(s_ond.theta_e_rad);
    ib = s_ond.iq_a * sinf(s_ond.theta_e_rad - (DEUX_PI_F / 3.0f));
    can_put_i16(&d[0], can_sat_i16(ia * 10.0f));
    can_put_i16(&d[2], can_sat_i16(ib * 10.0f));
    can_put_i16(&d[4], can_sat_i16(-(ia + ib) * 10.0f));
    can_put_i16(&d[6], can_sat_i16(s_ond.idc_a * 10.0f));
    (void)can_bus_envoyer(CAN_ID_OND_COURANTS, d, 8u);

    /* 0x0A7 : tensions */
    v_sortie = sqrtf((s_ond.vd_v * s_ond.vd_v) + (s_ond.vq_v * s_ond.vq_v));
    can_put_i16(&d[0], can_sat_i16(s_ond.vdc_v * 10.0f));
    can_put_i16(&d[2], can_sat_i16(v_sortie * 10.0f));
    can_put_i16(&d[4], can_sat_i16(s_ond.vd_v * 10.0f));
    can_put_i16(&d[6], can_sat_i16(s_ond.vq_v * 10.0f));
    (void)can_bus_envoyer(CAN_ID_OND_TENSIONS, d, 8u);

    /* 0x0AA : états internes */
    octet6 = 0u;
    if (s_ond.actif != 0u)  { octet6 |= ETAT_BIT_ACTIF; }
    if (s_ond.verrou != 0u) { octet6 |= ETAT_BIT_VERROU; }
    can_put_u16(&d[0], (uint16_t)s_ond.vsm);
    d[2] = 12u;                     /* MLI à 12 kHz */
    d[3] = 0u;
    d[4] = 0u;
    d[5] = 0u;                      /* mode couple */
    d[6] = octet6;
    d[7] = CMD_DIRECTION_AVANT;
    (void)can_bus_envoyer(CAN_ID_OND_ETATS, d, 8u);

    /* 0x0AB : fautes (aucune faute POST) */
    can_put_u32(&d[0], 0u);
    can_put_u32(&d[4], s_ond.fautes);
    (void)can_bus_envoyer(CAN_ID_OND_FAUTES, d, 8u);
}

static void diffuser_lent(void)
{
    uint8_t d[8];
    int16_t t_mod = can_sat_i16(s_ond.t_module_c * 10.0f);
    float   t_carte = T_LIQUIDE_C + 5.0f + (0.3f * (s_ond.t_module_c - T_LIQUIDE_C));

    /* 0x0A0 : modules A, B, C (même température ici) et carte de commande */
    can_put_i16(&d[0], t_mod);
    can_put_i16(&d[2], t_mod);
    can_put_i16(&d[4], t_mod);
    can_put_i16(&d[6], can_sat_i16(t_carte * 10.0f));
    (void)can_bus_envoyer(CAN_ID_OND_TEMP1, d, 8u);

    /* 0x0A2 : liquide, point chaud (non émulé), moteur, shudder (non émulé) */
    can_put_i16(&d[0], can_sat_i16(T_LIQUIDE_C * 10.0f));
    can_put_i16(&d[2], 0);
    can_put_i16(&d[4], can_sat_i16(s_ond.t_moteur_c * 10.0f));
    can_put_i16(&d[6], 0);
    (void)can_bus_envoyer(CAN_ID_OND_TEMP3, d, 8u);
}

/* ===========================================================================
 * 4. Affichage (deux lignes en alternance, une toutes les 250 ms)
 * ======================================================================== */
static const char *texte_vsm(uint8_t vsm)
{
    const char *t;
    switch (vsm)
    {
        case ETAT_VSM_ATTENTE: t = "ATTENTE"; break;
        case ETAT_VSM_PRET:    t = "PRET   "; break;
        case ETAT_VSM_MOTEUR:  t = "MOTEUR "; break;
        case ETAT_VSM_FAUTE:   t = "FAUTE  "; break;
        default:               t = "?      "; break;
    }
    return t;
}

static void afficher(void)
{
    if (s_ligne == 0u)
    {
        console_texte("OND ");
        console_texte(texte_vsm(s_ond.vsm));
        console_texte(" act=");
        console_naturel(s_ond.actif);
        console_texte(" verr=");
        console_naturel(s_ond.verrou);
        console_texte(" | cmd ");
        console_decimal1(s_ond.cmd.couple_dNm);
        console_texte(" Nm  T ");
        console_decimal1(can_sat_i16(s_ond.couple_nm * 10.0f));
        console_texte(" Nm | ");
        console_entier(can_sat_i16(s_ond.omega_rad_s * RAD_S_VERS_TR_MIN));
        console_texte(" tr/min | Idc ");
        console_decimal1(can_sat_i16(s_ond.idc_a * 10.0f));
        console_texte(" A  Vdc ");
        console_decimal1(can_sat_i16(s_ond.vdc_v * 10.0f));
        console_texte(" V");
    }
    else
    {
        CanEtat  e  = can_bus_etat();
        CanStats st = can_bus_stats();

        console_texte("    Tmod ");
        console_decimal1(can_sat_i16(s_ond.t_module_c * 10.0f));
        console_texte(" Tmot ");
        console_decimal1(can_sat_i16(s_ond.t_moteur_c * 10.0f));
        console_texte(" C | fautes 0x");
        console_hex(s_ond.fautes, 8u);
        console_texte(" | tx ");
        console_naturel(st.nb_tx);
        console_texte(" rx ");
        console_naturel(st.nb_rx);
        console_texte(" rejets ");
        console_naturel(st.nb_rejets_tx);
        console_texte(" fileMax ");
        console_naturel(st.max_file_tx);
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
    }
    (void)console_envoyer();
    s_ligne ^= 1u;
}

/* ===========================================================================
 * Interface avec main.c
 * ======================================================================== */
void app_init(void)
{
    /* Identifiants que cette carte veut recevoir (filtres matériels). */
    static const uint16_t IDS_RECUS[] = { CAN_ID_OND_COMMANDE, CAN_ID_BMS_PACK };

    s_ond.actif       = 0u;
    s_ond.verrou      = 1u;
    s_ond.vsm         = ETAT_VSM_ATTENTE;
    s_ond.fautes      = 0u;
    s_ond.omega_rad_s = 0.0f;
    s_ond.theta_e_rad = 0.0f;
    s_ond.couple_nm   = 0.0f;
    s_ond.iq_a        = 0.0f;
    s_ond.idc_a       = 0.0f;
    s_ond.vdc_v       = TENSION_DEFAUT_V;
    s_ond.vd_v        = 0.0f;
    s_ond.vq_v        = 0.0f;
    s_ond.t_moteur_c  = T_LIQUIDE_C;
    s_ond.t_module_c  = T_LIQUIDE_C;
    s_ond.cmd.couple_dNm = 0;
    s_ond.cmd.limite_dNm = 0;
    s_ond.cmd.activation = 0u;
    s_ond.cmd.t_ms       = 0u;

    console_texte("=== Emulateur du drive (NUCLEO-L432KC) ===");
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
    s_ligne       = 0u;
    s_nb_cmd_led  = 0u;
}

void app_boucle(void)
{
    uint32_t maintenant = HAL_GetTick();

    /* Cycle de 10 ms. On avance l'échéance de 10 ms (et non « maintenant + 10 »)
     * pour ne pas accumuler de dérive si un cycle commence en retard. */
    if ((maintenant - s_t_cycle) >= PERIODE_RAPIDE_MS)
    {
        static uint8_t compteur_lent = 0u;

        s_t_cycle += PERIODE_RAPIDE_MS;
        lire_entrees();
        mettre_a_jour_logique(maintenant);
        integrer_modele();
        diffuser_rapide();

        compteur_lent++;
        if (compteur_lent >= (uint8_t)(PERIODE_LENTE_MS / PERIODE_RAPIDE_MS))
        {
            compteur_lent = 0u;
            diffuser_lent();
        }
    }

    /* DEL : bascule toutes les 25 commandes reçues (preuve que l'ECU parle). */
    if ((g_nb_cmd - s_nb_cmd_led) >= CMD_PAR_CLIGNOTEMENT)
    {
        s_nb_cmd_led += CMD_PAR_CLIGNOTEMENT;
        HAL_GPIO_TogglePin(LD3_GPIO_Port, LD3_Pin);
    }

    if ((maintenant - s_t_affichage) >= PERIODE_AFFICHAGE_MS)
    {
        s_t_affichage += PERIODE_AFFICHAGE_MS;
        afficher();
    }
}

/* SOUS INTERRUPTION : copie seulement. Les filtres garantissent que seuls
 * 0x0C0 et 0x6B0 arrivent ici ; on vérifie quand même l'identifiant et la
 * longueur (programmation défensive). */
void app_can_reception(uint16_t id, const uint8_t donnees[], uint8_t dlc)
{
    if ((id == CAN_ID_OND_COMMANDE) && (dlc == 8u))
    {
        g_cmd.couple_dNm = can_get_i16(&donnees[0]);
        g_cmd.activation = ((donnees[5] & CMD_BIT_ACTIVATION) != 0u) ? 1u : 0u;
        g_cmd.limite_dNm = can_get_i16(&donnees[6]);
        g_cmd.t_ms       = HAL_GetTick();
        g_nb_cmd++;
    }
    else if ((id == CAN_ID_BMS_PACK) && (dlc == 8u))
    {
        g_vdc_dV = can_get_u16(&donnees[2]);
    }
    else
    {
        /* trame inattendue : ignorée */
    }
}
