/**
 * @file    can_bus.h
 * @brief   Pilote CAN du banc (bxCAN, CAN1) au-dessus du HAL STM32, commun aux trois cartes.
 *
 * CE QUE FAIT CE PILOTE
 *   1. Filtres matériels : seules les trames dont l'identifiant figure dans
 *      une liste sont copiées dans la FIFO de réception. Les autres sont
 *      ignorées par le matériel, sans coûter de temps processeur.
 *   2. Réception par interruption : chaque trame acceptée est remise à
 *      app_can_reception() (fonction écrite dans l'application).
 *   3. Émission non bloquante avec file logicielle : le contrôleur n'a que
 *      3 boîtes d'émission. Si elles sont pleines, la trame attend dans une
 *      file de CAN_TX_FILE_TAILLE trames, vidée par l'interruption « boîte
 *      d'émission libre ».
 *   4. Diagnostic : compteurs d'erreurs TEC/REC et dernier code d'erreur (LEC)
 *      lus dans le registre ESR.
 *
 * CONFIGURATION CUBEMX REQUISE (les trois cartes)
 *   - CAN1 activé, 500 kbit/s : Prescaler 10, BS1 13 tq, BS2 2 tq, SJW 1 tq
 *     (horloge APB1 = 80 MHz). Automatic Bus-Off Management = Enable,
 *     Automatic Retransmission = Enable, Transmit FIFO Priority = Disable,
 *     Operating Mode = Normal.
 *   - NVIC : « CAN1 RX0 interrupt » ET « CAN1 TX interrupt » cochés.
 */
#ifndef CAN_BUS_H
#define CAN_BUS_H

#include "main.h"
#include <stdint.h>

/** Nombre de trames que la file d'émission logicielle peut contenir. */
#define CAN_TX_FILE_TAILLE       16u

/** Nombre maximal d'identifiants filtrés : 14 bancs de 4 identifiants (16 bits, mode liste). */
#define CAN_NB_IDS_MAX           56u

/** État du contrôleur, lu dans le registre ESR (Error Status Register). */
typedef struct
{
    uint8_t tec;      /**< Transmit Error Counter : +8 par erreur en émission, -1 par succès   */
    uint8_t rec;      /**< Receive Error Counter  : +1 par erreur en réception, -1 par succès  */
    uint8_t lec;      /**< Last Error Code : 0 = aucune, 1 = bourrage, 2 = forme, 3 = ACK,
                           4 = bit récessif, 5 = bit dominant, 6 = CRC, 7 = réservé       */
    uint8_t passif;   /**< 1 si TEC ou REC > 127 (error passive)                               */
    uint8_t bus_off;  /**< 1 si TEC > 255 : le contrôleur s'est retiré du bus                  */
} CanEtat;

/** Statistiques du pilote (utile pour le rapport et le débogage). */
typedef struct
{
    uint32_t nb_tx;          /**< trames remises au matériel                         */
    uint32_t nb_rx;          /**< trames reçues et remises à l'application           */
    uint32_t nb_rejets_tx;   /**< trames perdues : file d'émission pleine            */
    uint8_t  max_file_tx;    /**< occupation maximale observée de la file d'émission */
} CanStats;

/**
 * Configure les filtres, démarre CAN1 et active les interruptions.
 *
 * @param ids     liste des identifiants à recevoir (11 bits)
 * @param nb_ids  nombre d'éléments de ids ; 0 = tout accepter (mode « espion »)
 * @return HAL_OK, ou HAL_ERROR si nb_ids > CAN_NB_IDS_MAX ou si le HAL refuse.
 */
HAL_StatusTypeDef can_bus_init(const uint16_t ids[], uint8_t nb_ids);

/**
 * Envoie une trame standard de données. Ne bloque jamais.
 *
 * @return HAL_OK si la trame est partie au matériel ou attend dans la file,
 *         HAL_BUSY si la file est pleine (trame perdue, nb_rejets_tx incrémenté),
 *         HAL_ERROR si dlc > 8.
 * Peut être appelée depuis la boucle principale ou depuis une tâche FreeRTOS.
 * Ne pas l'appeler depuis une interruption de priorité supérieure à celle de CAN1 TX.
 */
HAL_StatusTypeDef can_bus_envoyer(uint16_t id, const uint8_t donnees[], uint8_t dlc);

/** Lit le registre ESR et le décode. */
CanEtat can_bus_etat(void);

/** Copie des statistiques du pilote. */
CanStats can_bus_stats(void);

/** Texte court du code LEC, pour l'affichage. */
const char *can_bus_texte_lec(uint8_t lec);

#endif /* CAN_BUS_H */
