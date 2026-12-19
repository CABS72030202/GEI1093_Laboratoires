/* ============================================================================
 * Exemple pour la Partie 3 (R5 #0 = psu_cortexr5_0, FreeRTOS + lwIP, projet App_r5 du cours)
 * Comment recuperer les echantillons et transmettre les consignes.
 * A integrer dans le projet "echo server" de la Partie 3.
 * ========================================================================== */
#include "FreeRTOS.h"
#include "task.h"
#include "xil_mpu.h"
#include "sync_shared.h"

#define DECIMATION 100U   /* 1 echantillon sur 100 -> 1 kHz vers le PC */

/* A appeler une fois au demarrage, avant de lire la memoire partagee */
void handoff_init(void)
{
    Xil_SetMPURegion(SHARED_BASE, SHARED_SIZE, NORM_SHARED_NCACHE | PRIV_RW_USER_RW);
    while (SHARED->magic != SHARED_MAGIC) {
        vTaskDelay(pdMS_TO_TICKS(10));
    }
}

/* Tache FreeRTOS : vide la file toutes les 5 ms (la file tient 20 ms).
 * Chaque echantillon garde est donne a store_sample() : le tampon circulaire
 * de la Partie 3, qui l'enverra ensuite au PC en UDP. */
extern void store_sample(float t, float ia, float wm, float wl);

void handoff_task(void *arg)
{
    (void)arg;
    sample_t x;
    handoff_init();
    for (;;) {
        while (ring_pop(&x)) {
            if ((x.step % DECIMATION) == 0U) {
                store_sample(x.step * (STEP_US * 1e-6f), x.ia, x.wm, x.wl);
            }
        }
        vTaskDelay(pdMS_TO_TICKS(5));
    }
}

/* A appeler a la reception d'un paquet UDP du PC {w_ref, T_load} */
void on_command_received(float w_ref, float T_load)
{
    cmd_write(w_ref, T_load);
}
