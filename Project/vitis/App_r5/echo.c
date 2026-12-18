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

// METTRE À 1 POUR LE TEST AUTONOME (Sinus), METTRE À 0 POUR L'INTÉGRATION/* ============================================================================
 * echo.c  -  GEI-1093 Projet de session - Partie 3 (Acquisition et Ethernet)
 * ARM Cortex-R5 #0 (psu_cortexr5_0) : FreeRTOS + lwIP
 *
 * Responsabilites :
 *   1) Acquisition depuis la file OCM partagee (sync_shared.h, 100 kHz)
 *      OU generateur de signal sinus 1 kHz en mode test autonome
 *   2) Decimation (1 echantillon sur 100 -> 1 kHz)
 *   3) Tampon circulaire sans verrou (1024 echantillons = 16 Ko ~ 1,024 s)
 *      avec gestion explicite du debordement et barrieres memoire (dmb sy)
 *   4) Envoi UDP temps reel au PC (paquets de 50 echantillons = 800 octets,
 *      20 paquets/s, port 5005) : {t, ia, wm, wL} en float32 little-endian
 *   5) Reception UDP non-bloquante des consignes PC : {wL_ref, TL} en float32
 *      ecrites en OCM via cmd_write() (seqlock de sync_shared.h)
 *   6) Mesure du budget temporel via le compteur de cycles PMU du R5 (500 MHz)
 * ========================================================================== */

#include <stdio.h>
#include <string.h>
#include <math.h>

#include "xparameters.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "xil_mpu.h"
#include "xreg_cortexr5.h"

#include "lwip/sockets.h"
#include "netif/xadapter.h"
#include "lwipopts.h"

#include "FreeRTOS.h"
#include "task.h"

#include "sync_shared.h"

/* ============================================================================
 * PARAMETRES DE LA PARTIE 3
 * ========================================================================== */
#define UDP_PORT            5005U   /* Port UDP d'ecoute et d'envoi (Partie 4) */
#define SAMPLES_PER_PACKET  50U     /* N = 50 echantillons / paquet (800 octets) */
#define DECIMATION_FACTOR   100U    /* 1 echantillon sur 100 (100 kHz -> 1 kHz) */
#define RING_BUFFER_SIZE    1024U   /* Puissance de 2 : 1024 * 16 o = 16 Ko */

#ifndef XPAR_CPU_CORTEXR5_0_CPU_CLK_FREQ_HZ
#define R5_CPU_FREQ_MHZ     500U
#else
#define R5_CPU_FREQ_MHZ     ((u32)(XPAR_CPU_CORTEXR5_0_CPU_CLK_FREQ_HZ / 1000000U))
#endif

/* Garantit au moins 1 tick meme avec configTICK_RATE_HZ = 100 (10 ms/tick) */
#define MS_TO_TICKS_SAFE(ms) \
    (((TickType_t)pdMS_TO_TICKS(ms) > (TickType_t)0U) ? (TickType_t)pdMS_TO_TICKS(ms) : (TickType_t)1U)

/* 1 = Mode test autonome (signal sinus 1 kHz, sans R5 #1 ni A53)
 * 0 = Mode integre (lecture de la file OCM 0xFFFC0000 de sync_shared.h) */
#ifndef MODE_TEST_SINUS
#define MODE_TEST_SINUS     0
#endif

/* ============================================================================
 * FORMATS DE PAQUETS UDP (CONTRAT PARTIE 3 <-> PARTIE 4)
 * ========================================================================== */
typedef struct __attribute__((packed)) {
    float t;    /* Temps [s] */
    float ia;   /* Courant d'induit [A] */
    float wm;   /* Vitesse mecanique rotor [rad/s] */
    float wL;   /* Vitesse mecanique charge [rad/s] */
} udp_sample_t; /* 16 octets */

typedef struct __attribute__((packed)) {
    float wL_ref; /* Consigne de vitesse charge [rad/s] */
    float TL;     /* Couple resistif [N.m] */
} udp_command_t;  /* 8 octets */

/* ============================================================================
 * MESURE DU BUDGET TEMPOREL (PMU DU CORTEX-R5 : 500 MHz -> 2 ns/cycle)
 * ========================================================================== */
static inline void pmu_init_cycle_counter(void)
{
    /* PMCR : bit 0 = Enable, bit 2 = Reset CCNT, bit 3 = 0 (comptage 1:1) */
    u32 pmcr = (1U << 0) | (1U << 2);
    __asm__ volatile("mcr p15, 0, %0, c9, c12, 0" :: "r"(pmcr));
    /* PMCNTENSET : activer le compteur de cycles CCNT (bit 31) */
    __asm__ volatile("mcr p15, 0, %0, c9, c12, 1" :: "r"(0x80000000U));
}

static inline u32 pmu_get_cycles(void)
{
    u32 cycles;
    __asm__ volatile("mrc p15, 0, %0, c9, c13, 0" : "=r"(cycles));
    return cycles;
}

static inline u32 cycles_to_us(u32 cyc)
{
    return cyc / R5_CPU_FREQ_MHZ;
}

static inline u32 cycles_to_ns(u32 cyc)
{
    return (u32)(((u64)cyc * 1000ULL) / (u64)R5_CPU_FREQ_MHZ);
}

static volatile u32 wcet_push_cycles     = 0U; /* Insertion 1 echantillon tampon local */
static volatile u32 wcet_drain_cycles    = 0U; /* Vidange d'un lot OCM + decimation    */
static volatile u32 wcet_udp_send_cycles = 0U; /* Empaquetage 50 ech. + lwip_sendto    */
static volatile u32 wcet_udp_rx_cycles   = 0U; /* Reception commande UDP + cmd_write   */
static volatile u32 ocm_max_batch        = 0U; /* Lot max retire de la file OCM        */
static volatile u32 udp_tx_errors        = 0U;

/* ============================================================================
 * TAMPON CIRCULAIRE SPSC (UN PRODUCTEUR, UN CONSOMMATEUR, SANS VERROU)
 * ========================================================================== */
typedef struct {
    udp_sample_t buffer[RING_BUFFER_SIZE];
    volatile u32 head;          /* Modifie uniquement par le producteur */
    volatile u32 tail;          /* Modifie uniquement par le consommateur */
    volatile u32 overflow_cnt;  /* Echantillons rejetes (tampon plein) */
    volatile u32 max_fill;      /* Remplissage maximal atteint */
} RingBuffer_t;

static RingBuffer_t rx_ring_buffer = {
    .head = 0U,
    .tail = 0U,
    .overflow_cnt = 0U,
    .max_fill = 0U
};

/* Buffers reseau statiques (hors pile FreeRTOS) */
static udp_sample_t tx_packet[SAMPLES_PER_PACKET];
static u8 recv_buf[64];

static struct sockaddr_in pc_addr;
static volatile int pc_connected = 0;

/* Consignes courantes (utilisees en mode test et en attente d'OCM) */
static volatile float current_w_ref  = 100.0f;
static volatile float current_T_load = 5.0f;
static volatile int   pending_cmd    = 0;

#if MODE_TEST_SINUS == 0
static volatile int ocm_ready = 0;
static volatile u32 ocm_overflow_baseline = 0U;
#endif

static inline u32 ring_buffer_count(void)
{
    return (rx_ring_buffer.head - rx_ring_buffer.tail) & (RING_BUFFER_SIZE - 1U);
}

static u32 get_ocm_overflows(void)
{
#if MODE_TEST_SINUS == 0
    if (ocm_ready) {
        u32 cur = SHARED->ring_overflow;
        if (cur < ocm_overflow_baseline) {
            ocm_overflow_baseline = 0U;
        }
        return cur - ocm_overflow_baseline;
    }
#endif
    return 0U;
}

static void print_fixed2(float val)
{
    if (val < 0.0f) {
        xil_printf("-");
        val = -val;
    }
    int whole = (int)val;
    int frac  = (int)((val - (float)whole) * 100.0f + 0.5f);
    if (frac >= 100) {
        whole++;
        frac -= 100;
    }
    xil_printf("%d.%02d", whole, frac);
}

/* ============================================================================
 * INSERTION DANS LE TAMPON CIRCULAIRE (APPELABLE DEPUIS HANDOFF OU TEST)
 * ========================================================================== */
void store_sample(float t, float ia, float wm, float wL)
{
    u32 t_start   = pmu_get_cycles();
    u32 head      = rx_ring_buffer.head;
    u32 next_head = (head + 1U) & (RING_BUFFER_SIZE - 1U);

    if (next_head == rx_ring_buffer.tail) {
        /* Tampon plein : on rejette le nouvel echantillon pour preserver
         * la continuite des paquets deja en attente d'envoi */
        rx_ring_buffer.overflow_cnt++;
    } else {
        rx_ring_buffer.buffer[head].t  = t;
        rx_ring_buffer.buffer[head].ia = ia;
        rx_ring_buffer.buffer[head].wm = wm;
        rx_ring_buffer.buffer[head].wL = wL;
        mem_barrier();
        rx_ring_buffer.head = next_head;

        u32 fill = (next_head - rx_ring_buffer.tail) & (RING_BUFFER_SIZE - 1U);
        if (fill > rx_ring_buffer.max_fill) {
            rx_ring_buffer.max_fill = fill;
        }
    }

    u32 elapsed = pmu_get_cycles() - t_start;
    if (elapsed > wcet_push_cycles) {
        wcet_push_cycles = elapsed;
    }
}

/* ============================================================================
 * ECRITURE DES CONSIGNES RECUES DU PC (UDP -> OCM OU MODELE FACTICE)
 * ========================================================================== */
void on_command_received(float w_ref, float T_load)
{
    current_w_ref  = w_ref;
    current_T_load = T_load;

#if MODE_TEST_SINUS == 0
    if (ocm_ready) {
        cmd_write(w_ref, T_load);
        pending_cmd = 0;
    } else {
        /* Le R5 #1 n'a pas encore initialise l'OCM : applique des qu'il sera pret */
        pending_cmd = 1;
    }
#else
    pending_cmd = 0;
#endif
}

/* ============================================================================
 * TACHE D'ACQUISITION : MODE TEST AUTONOME (SINUS 1 kHz) OU INTEGRE (OCM)
 * ========================================================================== */
#if MODE_TEST_SINUS == 1

static void fake_signal_generator_task(void *arg)
{
    (void)arg;
    u32 sample_idx = 0U;
    float wL_filt  = current_w_ref;
    const u32 samples_per_tick = (u32)portTICK_PERIOD_MS; /* 10 a 100 Hz, 1 a 1000 Hz */
    TickType_t last_wake = xTaskGetTickCount();

    xil_printf("[Partie 3] Mode test autonome actif (Sinus 1 kHz, tick=%lu ms, %lu ech/tick)\r\n",
               (unsigned long)portTICK_PERIOD_MS, (unsigned long)samples_per_tick);

    for (;;) {
        u32 t_batch_start = pmu_get_cycles();
        float w_ref = current_w_ref;
        float tl    = current_T_load;

        for (u32 k = 0U; k < samples_per_tick; k++) {
            float t = (float)((double)sample_idx * 0.001);
            /* Reponse 1er ordre (~100 ms) + ondulation sinus pour visualiser les echelons */
            wL_filt += 0.01f * (w_ref - wL_filt);
            float ia_fake = (tl * 3.33f) + 2.0f * sinf(2.0f * 3.14159265f * 5.0f * t);
            float wm_fake = wL_filt + 2.5f * cosf(2.0f * 3.14159265f * 2.0f * t);
            float wL_fake = wL_filt + 1.0f * sinf(2.0f * 3.14159265f * 2.0f * t);

            store_sample(t, ia_fake, wm_fake, wL_fake);
            sample_idx++;
        }

        u32 batch_cycles = pmu_get_cycles() - t_batch_start;
        if (batch_cycles > wcet_drain_cycles) {
            wcet_drain_cycles = batch_cycles;
        }

        vTaskDelayUntil(&last_wake, (TickType_t)1U);
    }
}

#else /* MODE_TEST_SINUS == 0 : INTEGRATION AVEC PARTIE 1 ET PARTIE 2 (OCM) */

static void handoff_init(void)
{
    /* Declarer les 64 Ko d'OCM partagee (0xFFFC0000) comme non caches sur R5 #0 */
    Xil_SetMPURegion(SHARED_BASE, SHARED_SIZE, NORM_SHARED_NCACHE | PRIV_RW_USER_RW);

    xil_printf("[Partie 3] Attente initialisation memoire partagee OCM (0x%08lx)...\r\n",
               (unsigned long)SHARED_BASE);
    while (SHARED->magic != SHARED_MAGIC) {
        vTaskDelay(MS_TO_TICKS_SAFE(10));
    }

    ocm_ready = 1;
    if (pending_cmd) {
        cmd_write(current_w_ref, current_T_load);
        pending_cmd = 0;
    }

    /* Vider les echantillons accumules avant le demarrage de la tache */
    sample_t discard;
    while (ring_pop(&discard)) { }
    ocm_overflow_baseline = SHARED->ring_overflow;

    xil_printf("[Partie 3] OCM prete ! Vidange toutes les %lu ms, decimation 1:%u (1 kHz).\r\n",
               (unsigned long)(MS_TO_TICKS_SAFE(5) * portTICK_PERIOD_MS),
               DECIMATION_FACTOR);
}

static void handoff_task(void *arg)
{
    (void)arg;
    sample_t x;
    const TickType_t period_ticks = MS_TO_TICKS_SAFE(5); /* 10 ms a 100 Hz (< 20,48 ms) */

    handoff_init();
    TickType_t last_wake = xTaskGetTickCount();

    for (;;) {
        u32 t_drain_start = pmu_get_cycles();
        u32 popped = 0U;

        /* Vider toute la file OCM (R5 #1 pousse a 100 kHz, file de 2048 = 20,48 ms) */
        while (ring_pop(&x)) {
            popped++;
            if ((x.step % DECIMATION_FACTOR) == 0U) {
                float t_sec = (float)((double)x.step * ((double)STEP_US * 1e-6));
                store_sample(t_sec, x.ia, x.wm, x.wl);
            }
        }

        if (popped > 0U) {
            u32 drain_cycles = pmu_get_cycles() - t_drain_start;
            if (drain_cycles > wcet_drain_cycles) {
                wcet_drain_cycles = drain_cycles;
            }
            if (popped > ocm_max_batch) {
                ocm_max_batch = popped;
            }
        }

        vTaskDelayUntil(&last_wake, period_ticks);
    }
}

#endif /* MODE_TEST_SINUS */

/* ============================================================================
 * TACHE RESEAU UDP (RECEPTION NON-BLOQUANTE + ENVOI CONTINU PAR PAQUETS)
 * ========================================================================== */
void print_echo_app_header(void)
{
    xil_printf("%20s %6u %s\r\n", "UDP Temps Reel", UDP_PORT, "Script Python (Partie 4)");
}

void echo_application_thread(void *p)
{
    (void)p;
    int sock;
    struct sockaddr_in local_addr, from_addr;
    socklen_t from_len;
    u32 packet_counter = 0U;

    pmu_init_cycle_counter();

    if ((sock = lwip_socket(AF_INET, SOCK_DGRAM, 0)) < 0) {
        xil_printf("ERREUR : creation du socket UDP echouee\r\n");
        vTaskDelete(NULL);
        return;
    }

    memset(&local_addr, 0, sizeof(local_addr));
    local_addr.sin_family      = AF_INET;
    local_addr.sin_port        = htons(UDP_PORT);
    local_addr.sin_addr.s_addr = INADDR_ANY;

    if (lwip_bind(sock, (struct sockaddr *)&local_addr, sizeof(local_addr)) < 0) {
        xil_printf("ERREUR : bind UDP port %u echoue\r\n", UDP_PORT);
        close(sock);
        vTaskDelete(NULL);
        return;
    }

    xil_printf("[Partie 3] Serveur UDP pret sur le port %u (N=%u ech/paquet, %u octets)\r\n",
               UDP_PORT, SAMPLES_PER_PACKET, (unsigned)(SAMPLES_PER_PACKET * sizeof(udp_sample_t)));

    /* Priorite legerement superieure pour la tache d'acquisition afin de garantir
     * la vidange deterministe de la file OCM sans debordement */
#if MODE_TEST_SINUS == 1
    sys_thread_new("fake_sin", fake_signal_generator_task, NULL,
                   1024, DEFAULT_THREAD_PRIO + 1);
#else
    sys_thread_new("ocm_acq", handoff_task, NULL,
                   1024, DEFAULT_THREAD_PRIO + 1);
#endif

    for (;;) {
        /* 1. Lire toutes les consignes UDP en attente sans bloquer */
        for (;;) {
            from_len = sizeof(from_addr);
            int n = lwip_recvfrom(sock, recv_buf, sizeof(recv_buf), MSG_DONTWAIT,
                                  (struct sockaddr *)&from_addr, &from_len);
            if (n <= 0) {
                break;
            }

            u32 t_rx_start = pmu_get_cycles();
            pc_addr = from_addr;

            if (!pc_connected) {
                /* Reinitialiser le tampon et les compteurs pour demarrer en direct */
                rx_ring_buffer.tail         = rx_ring_buffer.head;
                rx_ring_buffer.overflow_cnt = 0U;
                rx_ring_buffer.max_fill     = 0U;
                pc_connected = 1;
                xil_printf("[UDP] PC connecte ! Envoi du flux temps reel active.\r\n");
            }

            if (n == (int)sizeof(udp_command_t)) {
                udp_command_t cmd;
                memcpy(&cmd, recv_buf, sizeof(udp_command_t));
                on_command_received(cmd.wL_ref, cmd.TL);

                u32 rx_cycles = pmu_get_cycles() - t_rx_start;
                if (rx_cycles > wcet_udp_rx_cycles) {
                    wcet_udp_rx_cycles = rx_cycles;
                }

                xil_printf("[UDP] Consigne recue : wL_ref=");
                print_fixed2(cmd.wL_ref);
                xil_printf(" rad/s, TL=");
                print_fixed2(cmd.TL);
                xil_printf(" N.m\r\n");
            }
        }

        /* 2. Envoyer chaque paquet complet de N echantillons disponibles */
        while (ring_buffer_count() >= SAMPLES_PER_PACKET) {
            u32 t_tx_start = pmu_get_cycles();
            u32 tail = rx_ring_buffer.tail;

            mem_barrier();
            for (u32 i = 0U; i < SAMPLES_PER_PACKET; i++) {
                tx_packet[i] = rx_ring_buffer.buffer[tail];
                tail = (tail + 1U) & (RING_BUFFER_SIZE - 1U);
            }
            mem_barrier();
            rx_ring_buffer.tail = tail;

            if (pc_connected) {
                int sent = lwip_sendto(sock, tx_packet, sizeof(tx_packet), 0,
                                       (struct sockaddr *)&pc_addr, sizeof(pc_addr));

                u32 tx_cycles = pmu_get_cycles() - t_tx_start;
                if (tx_cycles > wcet_udp_send_cycles) {
                    wcet_udp_send_cycles = tx_cycles;
                }

                if (sent < 0) {
                    udp_tx_errors++;
                } else {
                    packet_counter++;
                    if ((packet_counter % 20U) == 0U) {
                        /* Affichage budget temporel ~1 fois/s (20 paquets * 50 ms = 1 s) */
                        xil_printf("[Budget] pkts=%lu | push=%lu cyc (%lu ns) | acq=%lu cyc (%lu us) | "
                                   "udp_tx=%lu cyc (%lu us) | udp_rx=%lu cyc (%lu us) | "
                                   "fill=%lu/%u | ocm_lot=%lu | ovf_loc=%lu | ovf_ocm=%lu | err=%lu\r\n",
                                   (unsigned long)packet_counter,
                                   (unsigned long)wcet_push_cycles,     (unsigned long)cycles_to_ns(wcet_push_cycles),
                                   (unsigned long)wcet_drain_cycles,    (unsigned long)cycles_to_us(wcet_drain_cycles),
                                   (unsigned long)wcet_udp_send_cycles, (unsigned long)cycles_to_us(wcet_udp_send_cycles),
                                   (unsigned long)wcet_udp_rx_cycles,   (unsigned long)cycles_to_us(wcet_udp_rx_cycles),
                                   (unsigned long)rx_ring_buffer.max_fill, RING_BUFFER_SIZE,
                                   (unsigned long)ocm_max_batch,
                                   (unsigned long)rx_ring_buffer.overflow_cnt,
                                   (unsigned long)get_ocm_overflows(),
                                   (unsigned long)udp_tx_errors);
                    }
                }
            }
        }

        /* Attendre 1 tick (10 ms a 100 Hz) pour laisser tourner lwIP et l'acquisition */
        vTaskDelay(MS_TO_TICKS_SAFE(10));
    }
}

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
