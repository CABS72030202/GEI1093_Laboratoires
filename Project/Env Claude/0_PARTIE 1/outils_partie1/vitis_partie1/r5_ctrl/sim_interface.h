/**
 * @file    sim_interface.h
 * @brief   Formats et constantes partagés entre le FPGA, l'A53 et le R5 (partie 1).
 *
 * Ce fichier est identique dans a53/ et r5_ctrl/ (copier les deux s'il change).
 * Il fixe le CONTRAT des données échangées ; le transport (DMA, mémoire partagée,
 * registres AXI) relève de la partie 2 (communication et synchronisation).
 *
 * Code conforme MISRA-C:2012 (voir vitis/partie1/README.md pour les écarts).
 */
#ifndef SIM_INTERFACE_H
#define SIM_INTERFACE_H

#include <stdint.h>

/* Types flottants explicites (directive MISRA 4.6) */
typedef float  float32_t;
typedef double float64_t;

/* ---------------------------------------------------------------------------
 * Bases de temps (énoncé : FPGA 200 ns, A53 10 us, MLI 20 kHz)
 * ------------------------------------------------------------------------- */
#define SIM_STEP_NS           (200U)    /* pas du modèle du buck sur le FPGA        */
#define SIM_TICK_STEPS        (50U)     /* 50 x 200 ns = 10 us : top commun         */
#define SIM_PWM_PERIOD_STEPS  (250U)    /* 250 x 200 ns = 50 us : MLI à 20 kHz       */
#define SIM_TICK_S            (10.0e-6) /* période du top commun (s)                */

/* ---------------------------------------------------------------------------
 * Format des grandeurs échangées : virgule fixe signée Q16.16 sur 32 bits
 *   courant (A), tension (V), vitesse (rad/s) ; résolution 1/65536 = 15,3 u
 *   plage +/- 32768
 * Rapport cyclique : nombre de pas de 200 ns à l'état fermé, 0..250 (uint32)
 * ------------------------------------------------------------------------- */
#define SIM_Q16_ONE           (65536.0)
#define SIM_Q16_MAX_F         (32767.99998)

/** Convertit un réel en Q16.16 avec saturation et arrondi au plus proche. */
static inline int32_t sim_to_q16(float64_t v)
{
    float64_t s = v;
    int32_t   r;

    if (s > SIM_Q16_MAX_F) {
        s = SIM_Q16_MAX_F;
    } else if (s < -SIM_Q16_MAX_F) {
        s = -SIM_Q16_MAX_F;
    } else {
        /* dans la plage */
    }
    s = s * SIM_Q16_ONE;
    if (s >= 0.0) {
        r = (int32_t)(s + 0.5);
    } else {
        r = (int32_t)(s - 0.5);
    }
    return r;
}

/** Convertit un Q16.16 en réel. */
static inline float64_t sim_from_q16(int32_t q)
{
    return ((float64_t)q) / SIM_Q16_ONE;
}

/* ---------------------------------------------------------------------------
 * Carte de registres proposée pour le cœur FPGA (sim_axi_lite.vhd).
 * Adresse de base à fixer dans Vivado (Address Editor), ex. 0xA0010000.
 * La partie 2 peut aussi remplacer ce bloc par des flux DMA : seuls les formats
 * ci-dessus sont alors à respecter.
 * ------------------------------------------------------------------------- */
#define SIM_REG_CTRL        (0x00U) /* RW b0 = marche, b1 = remise à zéro des états  */
#define SIM_REG_STATUS      (0x04U) /* R  b0 = S, b1 = D (au dernier top)            */
#define SIM_REG_DUTY        (0x08U) /* RW rapport cyclique, 0..250 pas              */
#define SIM_REG_OMEGA_M     (0x0CU) /* RW vitesse du rotor wm, Q16.16 rad/s         */
#define SIM_REG_IA          (0x10U) /* R  courant d'induit ia, Q16.16 A             */
#define SIM_REG_IL          (0x14U) /* R  courant du filtre iL, Q16.16 A            */
#define SIM_REG_VC          (0x18U) /* R  tension du condensateur vC, Q16.16 V      */
#define SIM_REG_TICK_CNT    (0x1CU) /* R  nombre de tops de 10 us depuis la marche   */
#define SIM_REG_VERSION     (0x20U) /* R  version du cœur                           */
#define SIM_REG_TICK_FLAG   (0x24U) /* R/W1C b0 = top survenu (écrire 1 pour effacer) */

#define SIM_CTRL_RUN        (0x1U)
#define SIM_CTRL_CLEAR      (0x2U)


/* ---------------------------------------------------------------------------
 * Proposition de zone de mémoire partagée (non cacheable) pour les échanges
 * entre cœurs qui ne passent pas par le FPGA. À valider avec la partie 2
 * (adresse et attributs MPU/TLB). Écritures 32 bits atomiques uniquement.
 * ------------------------------------------------------------------------- */
#define SIM_SHM_ADDR        (0x07000100U)
#define SIM_SHM_SECTION     (0x07000000U)   /* section MMU de 1 Mo qui la contient */

typedef struct {
    int32_t  omega_m_q16;   /* A53 -> R5 : vitesse du rotor (rad/s, Q16.16)       */
    int32_t  omega_l_q16;   /* A53 -> R5 : vitesse de la charge (rad/s, Q16.16)   */
    uint32_t mech_tick;     /* A53 -> R5 : top auquel ces vitesses correspondent  */
    int32_t  w_ref_q16;     /* R5 réseau -> R5 contrôle : consigne de vitesse     */
    int32_t  tl_q16;        /* R5 réseau -> A53 : couple résistif (N.m, Q16.16)   */
    uint32_t wcet_mech_ns;  /* A53 : pire temps d'exécution mesuré du pas         */
    uint32_t wcet_ctrl_ns;  /* R5 : pire temps d'exécution mesuré du contrôle     */
    uint32_t overruns_mech; /* A53 : nombre de tops manqués                        */
    uint32_t overruns_ctrl; /* R5 : nombre de tops manqués                         */
} sim_shm_t;

#endif /* SIM_INTERFACE_H */
