#ifndef TRANSFERT_DMA_H
#define TRANSFERT_DMA_H

#include "xaxidma.h"

// Fonction d'initialisation
int init_transfert_dma(void);
void receive_and_forward_task(void *pvParameters);
#endif
