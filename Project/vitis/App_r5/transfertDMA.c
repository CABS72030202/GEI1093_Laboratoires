#include "transfertDMA.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "xil_cache.h"
#include "FreeRTOS.h"
#include "task.h"
#include "xil_mpu.h"

// DMA
#define DMA_DEV_ID      XPAR_AXIDMA_0_DEVICE_ID

// Memoire partagee
#define SHARED_FLAG     ((volatile u32*)0x7000000)
#define SHARED_COUNT    ((volatile u32*)0x7000004)
#define SHARED_DATA     ((volatile u32*)0x7000008)

// Variables globales
static u32 RxBuffer[256] __attribute__((aligned(64)));
static XAxiDma AxiDma;

// Tache de reception et transfert
void receive_and_forward_task(void *pvParameters)
{
    int Status, i ;

    xil_printf("\r\nR5: Attente initialisation systeme...\r\n");
    //vTaskDelay((1 * 60 * 1000) / portTICK_RATE_MS);  // Attendre 1 minutes


    xil_printf("  R5:  FPGA vers A53 \r\n");


    //for (envoi = 0; envoi < 6; envoi++) {


        xil_printf("R5: Attente donnees FPGA...\r\n");

        // Preparer buffer RX
        for (i = 0; i < 10; i++) {
            RxBuffer[i] = 0;
        }
        Xil_DCacheInvalidateRange((UINTPTR)RxBuffer, 40);

        // Recevoir 10 donnees du FPGA via DMA
        Status = XAxiDma_SimpleTransfer(&AxiDma, (UINTPTR)RxBuffer,
                                       40, XAXIDMA_DEVICE_TO_DMA);

        if (Status != XST_SUCCESS) {
            xil_printf("R5: ERREUR - DMA RX echoue\r\n");
            vTaskDelete(NULL);  // Terminer la tâche
            return;
        }

        // Attendre fin reception
        while (XAxiDma_Busy(&AxiDma, XAXIDMA_DEVICE_TO_DMA));

        Xil_DCacheInvalidateRange((UINTPTR)RxBuffer, 40);

        xil_printf("R5: Donnees recues du FPGA:\r\n");
        for (i = 0; i < 10; i++) {
            xil_printf("  RxBuffer[%d] = 0x%08X (%d)\r\n", i, RxBuffer[i], RxBuffer[i]);
        }

        // Attendre que A53 soit pret
        xil_printf("R5: Transfert vers A53...\r\n");
        while (*SHARED_FLAG != 0) {
            vTaskDelay(10);
        }

        // Copier dans la memoire partagee
        *SHARED_COUNT = 10;
        for (i = 0; i < 10; i++) {
            SHARED_DATA[i] = RxBuffer[i];
        }

       // Xil_DCacheFlushRange(0x7000000, 64);
        *SHARED_FLAG = 1;
        Xil_DCacheFlushRange((UINTPTR)SHARED_FLAG, 4);

      //  xil_printf("R5: Transfere au A53\r\n");

        // Attendre 2 secondes avant la prochaine reception
   // }

   // xil_printf("  R5: transferts termines avec succes\r\n");


    vTaskDelete(NULL);
}

// Fonction d'initialisation du DMA
int init_transfert_dma(void)
{
    XAxiDma_Config *Config;
    int Status;

    // Initialiser DMA
    Config = XAxiDma_LookupConfig(DMA_DEV_ID);
    if (!Config) {
        xil_printf("R5: ERREUR - Config DMA introuvable\r\n");
        return XST_FAILURE;
    }

    Status = XAxiDma_CfgInitialize(&AxiDma, Config);
    if (Status != XST_SUCCESS) {
        xil_printf("R5: ERREUR - Init DMA echouee\r\n");
        return XST_FAILURE;
    }

    if (XAxiDma_HasSg(&AxiDma)) {
        xil_printf("R5: ERREUR - DMA en mode SG\r\n");
        return XST_FAILURE;
    }

    XAxiDma_Reset(&AxiDma);
    while (!XAxiDma_ResetIsDone(&AxiDma));

    xil_printf("R5: DMA initialise\r\n");

    //  CONFIGURATION MEMOIRE NON-CACHEABLE

    Xil_SetTlbAttributes(0x70000000,  0xC06); //  Xil_SetTlbAttributes(0x70000000, DEVICE_MEMORY);

    // Remplacer Xil_SetTlbAttributes(0x70000000, 0xC06); par :
    //Xil_SetMPURegion(0x07000000, 0x10000, PRIV_RW_USER_RW | NON_CACHEABLE);

    // Initialiser memoire partagee
    *SHARED_FLAG = 0;
    *SHARED_COUNT = 0;
    xil_printf("R5: Memoire partagee initialisee (0x7000000)\r\n");

    return XST_SUCCESS;
}

