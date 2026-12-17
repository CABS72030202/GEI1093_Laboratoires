#include <stdio.h>
#include <string.h>
#include <math.h>

#include "lwip/sockets.h"
#include "netif/xadapter.h"
#include "lwipopts.h"
#include "xil_printf.h"
#include "xil_cache.h"
#include "FreeRTOS.h"
#include "task.h"
#include "transfertDMA.h"

/* =========================================================================
 * PARAMÈTRES DE LA PARTIE 3
 * ========================================================================= */
#define UDP_PORT            5005    // Port UDP d'écoute et d'envoi
#define SAMPLES_PER_PACKET  50      // N = 50 échantillons par paquet UDP (800 octets)
#define DECIMATION_FACTOR   100     // 1 échantillon gardé sur 100 (10 us * 100 = 1 ms)
#define RING_BUFFER_SIZE    1024    // Taille du tampon circulaire (puissance de 2)
#define R5_CPU_FREQ_MHZ     500U    // Fréquence CPU Cortex-R5 (500 MHz)

// METTRE À 1 POUR LE TEST AUTONOME (Sinus), METTRE À 0 POUR L'INTÉGRATION
#define MODE_TEST_SINUS     1

/* =========================================================================
 * MESURE DU BUDGET TEMPOREL (PMU du Cortex-R5)
 * ========================================================================= */
static inline void pmu_init_cycle_counter(void) {
    __asm__ volatile("mcr p15, 0, %0, c9, c12, 0" :: "r"(1));
    __asm__ volatile("mcr p15, 0, %0, c9, c12, 1" :: "r"(0x80000000));
}

static inline u32 pmu_get_cycles(void) {
    u32 cycles;
    __asm__ volatile("mrc p15, 0, %0, c9, c13, 0" : "=r"(cycles));
    return cycles;
}

static u32 wcet_push_cycles = 0;
static u32 wcet_udp_send_cycles = 0;

/* =========================================================================
 * TAMPON CIRCULAIRE (RING BUFFER) & BUFFERS STATIQUES (hors stack!)
 * ========================================================================= */
typedef struct {
    Sample_t buffer[RING_BUFFER_SIZE];
    volatile u32 head;
    volatile u32 tail;
    u32 decimation_cnt;
} RingBuffer_t;

static RingBuffer_t rx_ring_buffer = { .head = 0, .tail = 0, .decimation_cnt = 0 };
static Sample_t tx_packet[SAMPLES_PER_PACKET];
static u8 recv_buf[64];

static struct sockaddr_in pc_addr;
static volatile int pc_connected = 0;

static inline u32 ring_buffer_count(void) {
    return (rx_ring_buffer.head - rx_ring_buffer.tail) & (RING_BUFFER_SIZE - 1);
}

void acquisition_push_sample(float t, float ia, float wm, float wL) {
    u32 t_start = pmu_get_cycles();

    rx_ring_buffer.decimation_cnt++;
    if (rx_ring_buffer.decimation_cnt < DECIMATION_FACTOR) {
        return;
    }
    rx_ring_buffer.decimation_cnt = 0;

    u32 next_head = (rx_ring_buffer.head + 1) & (RING_BUFFER_SIZE - 1);
    if (next_head != rx_ring_buffer.tail) {
        rx_ring_buffer.buffer[rx_ring_buffer.head].t  = t;
        rx_ring_buffer.buffer[rx_ring_buffer.head].ia = ia;
        rx_ring_buffer.buffer[rx_ring_buffer.head].wm = wm;
        rx_ring_buffer.buffer[rx_ring_buffer.head].wL = wL;
        rx_ring_buffer.head = next_head;
    }

    u32 elapsed = pmu_get_cycles() - t_start;
    if (elapsed > wcet_push_cycles) {
        wcet_push_cycles = elapsed;
    }
}

/* =========================================================================
 * GÉNÉRATEUR DE SIGNAL FACTICE (Mode test autonome)
 * ========================================================================= */
#if MODE_TEST_SINUS == 1
void fake_signal_generator_task(void *p) {
    float t = 0.0f;
    const float dt = 0.001f;

    SHARED_MEM->wL_ref = 100.0f;
    SHARED_MEM->TL     = 5.0f;

    xil_printf("[Partie 3] Mode test autonome actif (Sinus 1 kHz)\r\n");

    while (1) {
        vTaskDelay(pdMS_TO_TICKS(1));

        float w_ref = SHARED_MEM->wL_ref;
        float tl    = SHARED_MEM->TL;

        float ia_fake = (tl * 1.5f) + 3.0f * sinf(2.0f * 3.14159265f * 5.0f * t);
        float wm_fake = w_ref + 8.0f * cosf(2.0f * 3.14159265f * 2.0f * t);
        float wL_fake = w_ref - (0.5f * tl) + 4.0f * sinf(2.0f * 3.14159265f * 2.0f * t);

        rx_ring_buffer.decimation_cnt = DECIMATION_FACTOR - 1;
        acquisition_push_sample(t, ia_fake, wm_fake, wL_fake);

        t += dt;
    }
}
#endif

/* =========================================================================
 * TÂCHE RÉSEAU UDP UNIQUE (Réception non-bloquante + Envoi continu)
 * ========================================================================= */
void print_echo_app_header() {
    xil_printf("%20s %6d %s\r\n", "UDP Temps Reel", UDP_PORT, "Script Python (Partie 4)");
}

void echo_application_thread(void *p) {
    int sock;
    struct sockaddr_in local_addr, from_addr;
    socklen_t from_len = sizeof(from_addr);
    u32 packet_counter = 0;

    pmu_init_cycle_counter();

    if ((sock = lwip_socket(AF_INET, SOCK_DGRAM, 0)) < 0) {
        xil_printf("ERREUR: Creation socket UDP echouee\r\n");
        vTaskDelete(NULL);
        return;
    }

    memset(&local_addr, 0, sizeof(local_addr));
    local_addr.sin_family = AF_INET;
    local_addr.sin_port = htons(UDP_PORT);
    local_addr.sin_addr.s_addr = INADDR_ANY;

    if (lwip_bind(sock, (struct sockaddr *)&local_addr, sizeof(local_addr)) < 0) {
        xil_printf("ERREUR: Bind UDP port %d echoue\r\n", UDP_PORT);
        close(sock);
        vTaskDelete(NULL);
        return;
    }

    xil_printf("[Partie 3] Serveur UDP pret sur le port %d (Socket unique non-bloquant)\r\n", UDP_PORT);

#if MODE_TEST_SINUS == 1
    sys_thread_new("fake_sin", fake_signal_generator_task, NULL, 1024, DEFAULT_THREAD_PRIO);
#endif

    while (1) {
        // 1. Vérifier s'il y a une consigne reçue du PC (SANS BLOQUER grâce à MSG_DONTWAIT)
        from_len = sizeof(from_addr);
        int n = lwip_recvfrom(sock, recv_buf, sizeof(recv_buf), MSG_DONTWAIT,
                              (struct sockaddr *)&from_addr, &from_len);
        if (n > 0) {
            pc_addr = from_addr;
            if (!pc_connected) {
                pc_connected = 1;
                xil_printf("[UDP] PC connecte ! Envoi du flux temps reel active.\r\n");
            }

            if (n == sizeof(Command_t)) {
                Command_t cmd;
                memcpy(&cmd, recv_buf, sizeof(Command_t));
                SHARED_MEM->wL_ref = cmd.wL_ref;
                SHARED_MEM->TL     = cmd.TL;
                Xil_DCacheFlushRange((UINTPTR)SHARED_MEM, sizeof(SharedMemory_t));

                xil_printf("[UDP] Consigne mise a jour : wL_ref=%d rad/s, TL=%d N.m\r\n",
                           (int)cmd.wL_ref, (int)cmd.TL);
            }
        }

        // 2. Si on a accumulé au moins N échantillons dans le tampon circulaire, on envoie
        if (ring_buffer_count() >= SAMPLES_PER_PACKET) {
            u32 t_start = pmu_get_cycles();

            for (int i = 0; i < SAMPLES_PER_PACKET; i++) {
                tx_packet[i] = rx_ring_buffer.buffer[rx_ring_buffer.tail];
                rx_ring_buffer.tail = (rx_ring_buffer.tail + 1) & (RING_BUFFER_SIZE - 1);
            }

            if (pc_connected) {
                lwip_sendto(sock, tx_packet, sizeof(tx_packet), 0,
                            (struct sockaddr *)&pc_addr, sizeof(pc_addr));

                u32 elapsed = pmu_get_cycles() - t_start;
                if (elapsed > wcet_udp_send_cycles) {
                    wcet_udp_send_cycles = elapsed;
                }

                packet_counter++;
                if (packet_counter % 20 == 0) { // Affiche toutes les ~1 seconde
                    u32 wcet_push_us = wcet_push_cycles / R5_CPU_FREQ_MHZ;
                    u32 wcet_udp_us  = wcet_udp_send_cycles / R5_CPU_FREQ_MHZ;
                    xil_printf("[Budget Temporel] WCET Tampon: %u cycles (%u us) | WCET Envoi UDP: %u cycles (%u us)\r\n",
                               wcet_push_cycles, wcet_push_us, wcet_udp_send_cycles, wcet_udp_us);
                }
            }
        } else {
            // Petite pause de 1 ms pour laisser tourner les autres tâches FreeRTOS
            vTaskDelay(pdMS_TO_TICKS(1));
        }
    }
}
