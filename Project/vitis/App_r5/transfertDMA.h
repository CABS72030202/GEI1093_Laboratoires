#ifndef TRANSFERT_DMA_H
#define TRANSFERT_DMA_H

#include "xaxidma.h"
#include "xil_types.h"

/* =========================================================================
 * CONTRAT DE COMMUNICATION (PARTIE 3 <-> PARTIE 4 & PARTIE 2)
 * ========================================================================= */
// Échantillon envoyé au PC (16 octets)
typedef struct __attribute__((packed)) {
    float t;       // Temps [s]
    float ia;      // Courant d'induit [A]
    float wm;      // Vitesse mécanique rotor [rad/s]
    float wL;      // Vitesse mécanique charge [rad/s]
} Sample_t;

// Consigne reçue du PC (8 octets)
typedef struct __attribute__((packed)) {
    float wL_ref;  // Consigne de vitesse [rad/s]
    float TL;      // Couple résistif [N.m]
} Command_t;

// Structure en mémoire partagée (0x07000000) entre R5 (FreeRTOS), R5 (Contrôle) et A53 (Mécanique)
typedef struct {
    volatile u32 flag_data_ready;   // 0x07000000 : 1 quand un nouvel échantillon est prêt
    volatile u32 sample_count;      // 0x07000004 : Compteur de pas de 10 us
    volatile float ia;              // 0x07000008 : Courant ia (venant du FPGA)
    volatile float wm;              // 0x0700000C : Vitesse rotor (venant du A53)
    volatile float wL;              // 0x07000010 : Vitesse charge (venant du A53)
    volatile float wL_ref;          // 0x07000014 : Consigne vitesse (venant du PC via Partie 3)
    volatile float TL;              // 0x07000018 : Couple résistif (venant du PC via Partie 3)
} SharedMemory_t;

#define SHARED_MEM ((volatile SharedMemory_t*)0x07000000)

// Fonctions DMA / Partie 2
int init_transfert_dma(void);
void receive_and_forward_task(void *pvParameters);

// Fonction de la Partie 3 (Tampon circulaire + Décimation)
void acquisition_push_sample(float t, float ia, float wm, float wL);

#endif
