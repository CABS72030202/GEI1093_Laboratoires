/**
 * @file    main_mech.c
 * @brief   Application bare-metal de l'A53 n°0 : modèle mécanique au pas de 10 us.
 *
 *   1. attendre le top suivant (registre TICK_CNT du cœur FPGA)
 *   2. lire ia (FPGA) et le couple résistif TL (mémoire partagée)
 *   3. exécuter un pas du modèle (mech_model.c)
 *   4. écrire wm au FPGA (f.c.é.m.) et publier wm, wL pour le R5
 *   5. mesurer le temps d'exécution (pire cas) et les tops manqués
 *
 * Utilise la carte de registres proposée (sim_axi_lite.vhd) ; seules les fonctions
 * io_* changent si la partie 2 retient un autre transport.
 */
#include "xil_io.h"
#include "xil_printf.h"
#include "xil_mmu.h"
#include "xtime_l.h"
#include "sim_interface.h"
#include "mech_model.h"
#include "mech_coeffs.h"

#ifndef SIM_BASE_ADDR
#define SIM_BASE_ADDR   (0xA0010000U)   /* à aligner sur l'Address Editor de Vivado */
#endif

#define SHM             ((volatile sim_shm_t *)SIM_SHM_ADDR)

static uint32_t io_lire_tick(void)
{
    return Xil_In32(SIM_BASE_ADDR + SIM_REG_TICK_CNT);
}

static uint32_t ns_depuis(XTime t0)
{
    XTime t1;
    XTime_GetTime(&t1);
    return (uint32_t)(((t1 - t0) * 1000000000ULL) / (XTime)COUNTS_PER_SECOND);
}

int main(void)
{
    mech_state_t ms;
    mech_out_t   mo;
    uint32_t     tick_prec;
    uint32_t     tick;
    uint32_t     dt;
    uint32_t     wcet = 0U;
    float64_t    ia;
    float64_t    tl;
    XTime        t0;

    /* zone partagée non cacheable (section de 1 Mo contenant SIM_SHM_ADDR) */
    Xil_SetTlbAttributes((UINTPTR)SIM_SHM_SECTION, NORM_NONCACHE);
    SHM->tl_q16 = sim_to_q16(MECH_TL_BASE);   /* 5 N.m par défaut (énoncé) */
    mech_init(&ms);
    xil_printf("A53 mecanique : demarrage\r\n");

    tick_prec = io_lire_tick();
    for (;;) {
        do {
            tick = io_lire_tick();
        } while (tick == tick_prec);
        XTime_GetTime(&t0);
        if ((tick - tick_prec) > 1U) {
            SHM->overruns_mech = SHM->overruns_mech + ((tick - tick_prec) - 1U);
        }
        tick_prec = tick;

        ia = sim_from_q16((int32_t)Xil_In32(SIM_BASE_ADDR + SIM_REG_IA));
        tl = sim_from_q16(SHM->tl_q16);
        mech_step(&ms, ia, tl, &mo);

        Xil_Out32(SIM_BASE_ADDR + SIM_REG_OMEGA_M, (uint32_t)sim_to_q16(mo.omega_m));
        SHM->omega_m_q16 = sim_to_q16(mo.omega_m);
        SHM->omega_l_q16 = sim_to_q16(mo.omega_l);
        SHM->mech_tick   = tick;

        dt = ns_depuis(t0);
        if (dt > wcet) {
            wcet = dt;
            SHM->wcet_mech_ns = wcet;
        }
    }
}
