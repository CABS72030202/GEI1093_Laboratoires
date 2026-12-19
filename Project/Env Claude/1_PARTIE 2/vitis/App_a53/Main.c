#include "xaxidma.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "xil_cache.h"
#include "xil_mmu.h"  // ← Pour Xil_SetTlbAttributes

#define DMA_DEV_ID          XPAR_AXIDMA_0_DEVICE_ID
#define TRANSFER_SIZE       40  // 10 données x 4 octets

//  Memoire partagee
#define SHARED_FLAG     ((volatile u32*)0x7000000)
#define SHARED_COUNT    ((volatile u32*)0x7000004)
#define SHARED_DATA     ((volatile u32*)0x7000008)

XAxiDma AxiDma;

// Buffers statiques alignés sur 64 octets (taille de ligne de cache A53)
static u32 TxBuffer[10] __attribute__((aligned(64)));
static u32 RxBuffer[10] __attribute__((aligned(64)));

int main(void)
{
    XAxiDma_Config *Config;
    int Status, i;

    xil_printf("\r\n  Transfert bidirectionnel ARM vers FPGA \r\n");

    // 1. Vérifier la config
    Config = XAxiDma_LookupConfig(DMA_DEV_ID);
    if (!Config) {
        xil_printf("Erreur: Config DMA introuvable\r\n");
        return XST_FAILURE;
    }

    // 2. Initialiser avec gestion d'erreur
    Status = XAxiDma_CfgInitialize(&AxiDma, Config);
    if (Status != XST_SUCCESS) {
        xil_printf("Erreur: Initialisation DMA échouee\r\n");
        return XST_FAILURE;
    }

    // Vérifier le mode Simple
    if (XAxiDma_HasSg(&AxiDma)) {
        xil_printf("Erreur: DMA en mode SG, mode Simple requis\r\n");
        return XST_FAILURE;
    }

    // Reset DMA
    XAxiDma_Reset(&AxiDma);
    while (!XAxiDma_ResetIsDone(&AxiDma));


    xil_printf("\r\n--- Preparation des buffers ---\r\n");

    // Initialiser le buffer RX à zéro
    for (i = 0; i < 10; i++) {
        RxBuffer[i] = 0;
    }

    // Remplir le buffer TX avec 10 données
    for (i = 0; i < 10; i++) {
        TxBuffer[i] = 0x1000 + i;
        xil_printf("TxBuffer[%d] = 0x%08X\r\n", i, TxBuffer[i]);
    }

    xil_printf("Adresse TxBuffer: 0x%08X (alignement: %d)\r\n",
               (u32)TxBuffer, (u32)TxBuffer % 64);
    xil_printf("Adresse RxBuffer: 0x%08X (alignement: %d)\r\n",
               (u32)RxBuffer, (u32)RxBuffer % 64);

    // CRITIQUE: Invalider cache RX AVANT de démarrer le transfert
    Xil_DCacheInvalidateRange((UINTPTR)RxBuffer, TRANSFER_SIZE);

    // Flush cache TX
    Xil_DCacheFlushRange((UINTPTR)TxBuffer, TRANSFER_SIZE);


    // IMPORTANT: Démarrer RX AVANT TX pour ne pas manquer de données
    Status = XAxiDma_SimpleTransfer(&AxiDma, (UINTPTR)RxBuffer,
                                   TRANSFER_SIZE, XAXIDMA_DEVICE_TO_DMA);
    if (Status != XST_SUCCESS) {
        xil_printf("Erreur: Armement RX echoue\r\n");
        return XST_FAILURE;
    }
    xil_printf("RX arme et pret à recevoir\r\n");

    // Maintenant on peut envoyer vers le FPGA
    Status = XAxiDma_SimpleTransfer(&AxiDma, (UINTPTR)TxBuffer,
                                   TRANSFER_SIZE, XAXIDMA_DMA_TO_DEVICE);
    if (Status != XST_SUCCESS) {
        xil_printf("Erreur: Transfert TX echoue\r\n");
        return XST_FAILURE;
    }
    xil_printf("TX demarre\r\n");



    // Attendre la fin du TX
    while (XAxiDma_Busy(&AxiDma, XAXIDMA_DMA_TO_DEVICE));
    xil_printf("TX termine\r\n");

    // Attendre la fin du RX
    while (XAxiDma_Busy(&AxiDma, XAXIDMA_DEVICE_TO_DMA));
    xil_printf("RX termine\r\n");


    // Invalider le cache après réception pour lire les vraies données
    Xil_DCacheInvalidateRange((UINTPTR)RxBuffer, TRANSFER_SIZE);


    xil_printf("\r\n--- Donnees recues du FPGA ---\r\n");
    for (i = 0; i < 10; i++) {
        xil_printf("RxBuffer[%d] = 0x%08X (%d)\r\n", i, RxBuffer[i], RxBuffer[i]);
    }

    xil_printf("\r\n Transferts termines avec succes!\r\n");

    return XST_SUCCESS;
}


/*
int main(void)
{
    int i;

    xil_printf("\r\n=== A53: Surveillance memoire partagee ===\r\n");

    // NORM_NONCACHE = 0x401UL pour A53 (défini dans xil_mmu.h)
    Xil_SetTlbAttributes(0x70000000, NORM_NONCACHE);

    // Boucle infinie de surveillance
    while (1) {
        // Lire le flag
        Xil_DCacheInvalidateRange((UINTPTR)SHARED_FLAG, 4);

        // Si flag = 1, afficher les donnees
        if (*SHARED_FLAG == 1) {
            xil_printf("\r\nA53: Donnees detecter\r\n");

            // Invalider cache pour lire les vraies donnees
            Xil_DCacheInvalidateRange((UINTPTR)SHARED_COUNT, 4);
            Xil_DCacheInvalidateRange((UINTPTR)SHARED_DATA, 40);

            u32 count = *SHARED_COUNT;

            // Afficher les donnees
            xil_printf("A53: Lecture de %d donnees:\r\n", count);
            for (i = 0; i < count; i++) {
                xil_printf("  Data[%d] = 0x%08X (%d)\r\n", i, SHARED_DATA[i], SHARED_DATA[i]);
            }

            // Liberer pour R5 (signaler qu'on a lu)
            *SHARED_FLAG = 0;
            Xil_DCacheFlushRange((UINTPTR)SHARED_FLAG, 4);

            xil_printf("A53: Lecture terminee (FLAG=0)\r\n");
        }

        // Petite pause avant de revérifier
        usleep(10000);  // 10 ms
    }

    return XST_SUCCESS;
}
*/
