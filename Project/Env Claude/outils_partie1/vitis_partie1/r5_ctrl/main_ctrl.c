/**
 * @file    main_ctrl.c
 * @brief   Application bare-metal du R5 n°0 (mode split) : contrôle en cascade.
 *
 * Boucle temps réel cadencée par le FPGA (top de 10 us) :
 *   1. attendre le top suivant (registre TICK_CNT du cœur FPGA)
 *   2. lire ia (FPGA) et wL (mémoire partagée, publiée par l'A53)
 *   3. calculer le contrôle (control.c)
 *   4. écrire le rapport cyclique au FPGA (pris en compte au début de la période MLI)
 *   5. mesurer le temps d'exécution (pire cas) et les tops manqués
 *
 * Cette application utilise la carte de registres proposée (sim_axi_lite.vhd). Si la
 * partie 2 choisit un autre transport (DMA, interruption), seules les fonctions
 * io_* ci-dessous changent ; control.c reste identique.
 */
#include "xil_io.h"
#include "xil_printf.h"
#include "xtime_l.h"
#include "sim_interface.h"
#include "control.h"

#ifndef SIM_BASE_ADDR
#define SIM_BASE_ADDR   (0xA0010000U)   /* à aligner sur l'Address Editor de Vivado */
#endif

/* Accès matériels : conversions entier -> pointeur nécessaires (écart MISRA 11.4, voir README) */
#define SHM             ((volatile sim_shm_t *)SIM_SHM_ADDR)

static uint32_t io_lire_tick(void)
{
    return Xil_In32(SIM_BASE_ADDR + SIM_REG_TICK_CNT);
}

static float64_t io_lire_ia(void)
{
    return sim_from_q16((int32_t)Xil_In32(SIM_BASE_ADDR + SIM_REG_IA));
}

static void io_ecrire_duty(uint32_t n)
{
    Xil_Out32(SIM_BASE_ADDR + SIM_REG_DUTY, n);
}

static uint32_t ns_depuis(XTime t0)
{
    XTime t1;
    XTime_GetTime(&t1);
    /* COUNTS_PER_SECOND : fréquence du compteur global (xtime_l.h) */
    return (uint32_t)(((t1 - t0) * 1000000000ULL) / (XTime)COUNTS_PER_SECOND);
}

int main(void)
{
    ctrl_params_t p;
    ctrl_state_t  s;
    uint32_t      tick_prec;
    uint32_t      tick;
    uint32_t      n;
    uint32_t      dt;
    uint32_t      wcet = 0U;
    uint32_t      manques = 0U;
    float64_t     w_ref;
    float64_t     w_l;
    float64_t     ia;
    XTime         t0;

    ctrl_default_params(&p);
    ctrl_init(&s);
    SHM->w_ref_q16 = sim_to_q16(100.0);   /* consigne par défaut, remplacée par l'IHM */
    xil_printf("R5 controle : demarrage (base 0x%08x)\r\n", SIM_BASE_ADDR);

    tick_prec = io_lire_tick();
    for (;;) {
        /* 1. attente active du top suivant (latence < 100 ns) */
        do {
            tick = io_lire_tick();
        } while (tick == tick_prec);
        XTime_GetTime(&t0);
        if ((tick - tick_prec) > 1U) {
            manques = manques + ((tick - tick_prec) - 1U);
        }
        tick_prec = tick;

        /* 2. entrées */
        ia    = io_lire_ia();
        w_l   = sim_from_q16(SHM->omega_l_q16);
        w_ref = sim_from_q16(SHM->w_ref_q16);

        /* 3-4. contrôle et sortie */
        n = ctrl_step(&s, &p, w_ref, w_l, ia);
        io_ecrire_duty(n);

        /* 5. budget temporel */
        dt = ns_depuis(t0);
        if (dt > wcet) {
            wcet = dt;
            SHM->wcet_ctrl_ns = wcet;
        }
        if (manques != 0U) {
            SHM->overruns_ctrl = manques;
        }
    }
}
