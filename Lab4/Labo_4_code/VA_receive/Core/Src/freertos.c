/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * File Name          : freertos.c
  * Description        : Code for freertos applications
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2026 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */
/* USER CODE END Header */

/* Includes ------------------------------------------------------------------*/
#include "FreeRTOS.h"
#include "task.h"
#include "main.h"
#include "cmsis_os.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "spi.h"
#include "usart.h"
/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */
/* Valeurs RMS partagees entre Task_RMS (ecriture) et la minuterie UART (lecture) */
typedef struct
{
  float i_rms;
  float v_rms;
  float p_rms;
} RmsValues_t;
/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */
/* --- Acquisition SPI/DMA ------------------------------------------------- */
#define NUM_POINTS           (20U)                           /* echantillons par bloc DMA      */
#define BYTES_PER_SAMPLE     (8U)                            /* 2 floats de 4 octets           */
#define RX_SIZE              (NUM_POINTS * BYTES_PER_SAMPLE) /* 160 octets                     */
/* Ordre des octets fixe par VA_GENERATION (L432KC) : sine_wave1 (120/60 V)
 * est envoyee en premier, sine_wave2 (10/100 A) en second.                  */
#define OFFSET_V             (0U)                            /* octets 0..3 : tension          */
#define OFFSET_I             (4U)                            /* octets 4..7 : courant          */

/* --- Ring buffer 48 bits ------------------------------------------------- */
#define RING_SIZE            (500U)                          /* nombre d'entrees               */
#define RING_ENTRY_BYTES     (6U)                            /* 32 bits float + 16 bits tick   */
#define RING_OFFSET_TS       (4U)                            /* position du timestamp          */

/* --- Calculs ------------------------------------------------------------- */
#define RMS_PERIOD_SAMPLES   (20U)                           /* 1 periode de 50 Hz a 1 kHz     */
#define INV_SQRT2            (0.70710678f)

/* --- Temps (en ms = ticks, TICK_RATE_HZ = 1000) -------------------------- */
#define UART_PERIOD_MS       (1000U)
#define UART_TX_TIMEOUT_MS   (100U)
#define UART_MUTEX_WAIT_MS   (100U)
#define DIAG_MUTEX_WAIT_MS   (500U)
#define RING_MUTEX_WAIT_MS   (5U)
#define DEBOUNCE_MS          (200U)
#define UART_LINE_MAX        (64U)
/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/
/* USER CODE BEGIN Variables */
/* Tampon ecrit par le DMA en mode circulaire (ne pas lire hors Task_DMA_Process) */
static uint8_t rxBuffer[RX_SIZE];

/* Ring buffer : 500 entrees de 48 bits stockees de facon compacte (3000 octets) */
static uint8_t  ringData[RING_SIZE * RING_ENTRY_BYTES];
static uint16_t ringHead  = 0U;   /* prochaine case a ecrire                   */
static uint16_t ringTail  = 0U;   /* premier mot a transmettre (le plus ancien) */
static uint16_t ringCount = 0U;   /* nombre d'entrees valides (<= RING_SIZE)    */

/* Copie statique pour le diagnostic : evite 3000 octets sur la pile de la tache */
static uint8_t diagSnapshot[RING_SIZE * RING_ENTRY_BYTES];

/* Derniers RMS calcules (proteges par section critique, 12 octets) */
static RmsValues_t rmsValues = {0.0f, 0.0f, 0.0f};

/* Compteurs d'erreurs (consultables au debogueur) */
static volatile uint32_t errQueueFull    = 0U;
static volatile uint32_t errRingMutex    = 0U;
static volatile uint32_t errUart         = 0U;
/* USER CODE END Variables */
/* Definitions for Task_DMA_Process */
osThreadId_t Task_DMA_ProcessHandle;
const osThreadAttr_t Task_DMA_Process_attributes = {
  .name = "Task_DMA_Process",
  .stack_size = 256 * 4,
  .priority = (osPriority_t) osPriorityRealtime,
};
/* Definitions for Task_Power_Instant */
osThreadId_t Task_Power_InstantHandle;
const osThreadAttr_t Task_Power_Instant_attributes = {
  .name = "Task_Power_Instant",
  .stack_size = 256 * 4,
  .priority = (osPriority_t) osPriorityHigh,
};
/* Definitions for Task_RMS */
osThreadId_t Task_RMSHandle;
const osThreadAttr_t Task_RMS_attributes = {
  .name = "Task_RMS",
  .stack_size = 256 * 4,
  .priority = (osPriority_t) osPriorityNormal,
};
/* Definitions for Task_Diagnostic */
osThreadId_t Task_DiagnosticHandle;
const osThreadAttr_t Task_Diagnostic_attributes = {
  .name = "Task_Diagnostic",
  .stack_size = 512 * 4,
  .priority = (osPriority_t) osPriorityLow,
};
/* Definitions for Queue_I1 */
osMessageQueueId_t Queue_I1Handle;
const osMessageQueueAttr_t Queue_I1_attributes = {
  .name = "Queue_I1"
};
/* Definitions for Queue_V1 */
osMessageQueueId_t Queue_V1Handle;
const osMessageQueueAttr_t Queue_V1_attributes = {
  .name = "Queue_V1"
};
/* Definitions for Queue_I2 */
osMessageQueueId_t Queue_I2Handle;
const osMessageQueueAttr_t Queue_I2_attributes = {
  .name = "Queue_I2"
};
/* Definitions for Queue_V2 */
osMessageQueueId_t Queue_V2Handle;
const osMessageQueueAttr_t Queue_V2_attributes = {
  .name = "Queue_V2"
};
/* Definitions for Timer_UART */
osTimerId_t Timer_UARTHandle;
const osTimerAttr_t Timer_UART_attributes = {
  .name = "Timer_UART"
};
/* Definitions for Mutex_RingBuffer */
osMutexId_t Mutex_RingBufferHandle;
const osMutexAttr_t Mutex_RingBuffer_attributes = {
  .name = "Mutex_RingBuffer"
};
/* Definitions for Mutex_UART */
osMutexId_t Mutex_UARTHandle;
const osMutexAttr_t Mutex_UART_attributes = {
  .name = "Mutex_UART"
};
/* Definitions for Sem_DMA */
osSemaphoreId_t Sem_DMAHandle;
const osSemaphoreAttr_t Sem_DMA_attributes = {
  .name = "Sem_DMA"
};
/* Definitions for Sem_Button */
osSemaphoreId_t Sem_ButtonHandle;
const osSemaphoreAttr_t Sem_Button_attributes = {
  .name = "Sem_Button"
};

/* Private function prototypes -----------------------------------------------*/
/* USER CODE BEGIN FunctionPrototypes */
static void     put_pair(osMessageQueueId_t qI, osMessageQueueId_t qV, const float *pI, const float *pV);
static void     dispatch_block(const uint8_t *block);
static void     ring_push(float power, uint16_t timestamp);
static uint16_t ring_snapshot(void);
static void     uart_send_locked(const char *line, int len);
static void     run_diagnostic(void);
/* USER CODE END FunctionPrototypes */

void StartTaskDMAProcess(void *argument);
void StartTaskPowerInstant(void *argument);
void StartTaskRMS(void *argument);
void StartTaskDiagnostic(void *argument);
void Callback_Timer_UART(void *argument);

void MX_FREERTOS_Init(void); /* (MISRA C 2004 rule 8.1) */

/* Hook prototypes */
void vApplicationStackOverflowHook(xTaskHandle xTask, signed char *pcTaskName);
void vApplicationMallocFailedHook(void);

/* USER CODE BEGIN 4 */
void vApplicationStackOverflowHook(xTaskHandle xTask, signed char *pcTaskName)
{
  /* Debordement de pile detecte (CHECK_FOR_STACK_OVERFLOW = 2).
   * pcTaskName indique la tache fautive : placer un point d'arret ici. */
  (void)xTask;
  (void)pcTaskName;
  taskDISABLE_INTERRUPTS();
  for (;;)
  {
  }
}
/* USER CODE END 4 */

/* USER CODE BEGIN 5 */
void vApplicationMallocFailedHook(void)
{
  /* Heap FreeRTOS insuffisant : augmenter TOTAL_HEAP_SIZE dans CubeMX. */
  taskDISABLE_INTERRUPTS();
  for (;;)
  {
  }
}
/* USER CODE END 5 */

/**
  * @brief  FreeRTOS initialization
  * @param  None
  * @retval None
  */
void MX_FREERTOS_Init(void) {
  /* USER CODE BEGIN Init */

  /* USER CODE END Init */
  /* Create the mutex(es) */
  /* creation of Mutex_RingBuffer */
  Mutex_RingBufferHandle = osMutexNew(&Mutex_RingBuffer_attributes);

  /* creation of Mutex_UART */
  Mutex_UARTHandle = osMutexNew(&Mutex_UART_attributes);

  /* USER CODE BEGIN RTOS_MUTEX */
  /* add mutexes, ... */
  /* USER CODE END RTOS_MUTEX */

  /* Create the semaphores(s) */
  /* creation of Sem_DMA */
  Sem_DMAHandle = osSemaphoreNew(1, 1, &Sem_DMA_attributes);

  /* creation of Sem_Button */
  Sem_ButtonHandle = osSemaphoreNew(1, 1, &Sem_Button_attributes);

  /* USER CODE BEGIN RTOS_SEMAPHORES */
  /* add semaphores, ... */
  /* USER CODE END RTOS_SEMAPHORES */

  /* Create the timer(s) */
  /* creation of Timer_UART */
  Timer_UARTHandle = osTimerNew(Callback_Timer_UART, osTimerPeriodic, NULL, &Timer_UART_attributes);

  /* USER CODE BEGIN RTOS_TIMERS */
  /* La periode n'est pas reglable dans CubeMX : elle est donnee au demarrage. */
  if (osTimerStart(Timer_UARTHandle, UART_PERIOD_MS) != osOK)
  {
    Error_Handler();
  }
/* USER CODE END RTOS_TIMERS */

  /* Create the queue(s) */
  /* creation of Queue_I1 */
  Queue_I1Handle = osMessageQueueNew (40, sizeof(float), &Queue_I1_attributes);

  /* creation of Queue_V1 */
  Queue_V1Handle = osMessageQueueNew (40, sizeof(float), &Queue_V1_attributes);

  /* creation of Queue_I2 */
  Queue_I2Handle = osMessageQueueNew (40, sizeof(float), &Queue_I2_attributes);

  /* creation of Queue_V2 */
  Queue_V2Handle = osMessageQueueNew (40, sizeof(float), &Queue_V2_attributes);

  /* USER CODE BEGIN RTOS_QUEUES */
  /* add queues, ... */
  /* USER CODE END RTOS_QUEUES */

  /* Create the thread(s) */
  /* creation of Task_DMA_Process */
  Task_DMA_ProcessHandle = osThreadNew(StartTaskDMAProcess, NULL, &Task_DMA_Process_attributes);

  /* creation of Task_Power_Instant */
  Task_Power_InstantHandle = osThreadNew(StartTaskPowerInstant, NULL, &Task_Power_Instant_attributes);

  /* creation of Task_RMS */
  Task_RMSHandle = osThreadNew(StartTaskRMS, NULL, &Task_RMS_attributes);

  /* creation of Task_Diagnostic */
  Task_DiagnosticHandle = osThreadNew(StartTaskDiagnostic, NULL, &Task_Diagnostic_attributes);

  /* USER CODE BEGIN RTOS_THREADS */
  /* add threads, ... */
  /* USER CODE END RTOS_THREADS */

  /* USER CODE BEGIN RTOS_EVENTS */
  /* add events, ... */
  /* USER CODE END RTOS_EVENTS */

}

/* USER CODE BEGIN Header_StartTaskDMAProcess */
/**
  * @brief  Function implementing the Task_DMA_Process thread.
  * @param  argument: Not used
  * @retval None
  */
/* USER CODE END Header_StartTaskDMAProcess */
void StartTaskDMAProcess(void *argument)
{
  /* USER CODE BEGIN StartTaskDMAProcess */
  uint8_t localBlock[RX_SIZE];

  (void)argument;
  configASSERT(Sem_DMAHandle != NULL);
  configASSERT(Queue_I1Handle != NULL);

  /* CubeMX cree le semaphore binaire disponible (compte initial = 1) : on le vide. */
  (void)osSemaphoreAcquire(Sem_DMAHandle, 0U);

  /* Le DMA demarre ici, une fois le semaphore cree, et non dans main(). */
  if (HAL_SPI_Receive_DMA(&hspi2, rxBuffer, (uint16_t)RX_SIZE) != HAL_OK)
  {
    Error_Handler();
  }

  for (;;)
  {
    if (osSemaphoreAcquire(Sem_DMAHandle, osWaitForever) == osOK)
    {
      /* Echeance ~1 ms : le DMA recommence a ecrire l'octet 0 au prochain echantillon. */
      (void)memcpy(localBlock, rxBuffer, RX_SIZE);
      dispatch_block(localBlock);
    }
  }
/* USER CODE END StartTaskDMAProcess */
}

/* USER CODE BEGIN Header_StartTaskPowerInstant */
/**
* @brief Function implementing the Task_Power_Instant thread.
* @param argument: Not used
* @retval None
*/
/* USER CODE END Header_StartTaskPowerInstant */
void StartTaskPowerInstant(void *argument)
{
  /* USER CODE BEGIN StartTaskPowerInstant */
  float current = 0.0f;
  float voltage = 0.0f;

  (void)argument;
  configASSERT(Queue_I1Handle != NULL);
  configASSERT(Mutex_RingBufferHandle != NULL);

  for (;;)
  {
    if ((osMessageQueueGet(Queue_I1Handle, &current, NULL, osWaitForever) == osOK) &&
        (osMessageQueueGet(Queue_V1Handle, &voltage, NULL, osWaitForever) == osOK))
    {
      const float    power     = voltage * current;
      const uint16_t timestamp = (uint16_t)(osKernelGetTickCount() & 0xFFFFU);

      if (osMutexAcquire(Mutex_RingBufferHandle, RING_MUTEX_WAIT_MS) == osOK)
      {
        ring_push(power, timestamp);
        (void)osMutexRelease(Mutex_RingBufferHandle);
      }
      else
      {
        errRingMutex++;
      }
    }
  }
/* USER CODE END StartTaskPowerInstant */
}

/* USER CODE BEGIN Header_StartTaskRMS */
/**
* @brief Function implementing the Task_RMS thread.
* @param argument: Not used
* @retval None
*/
/* USER CODE END Header_StartTaskRMS */
void StartTaskRMS(void *argument)
{
  /* USER CODE BEGIN StartTaskRMS */
  float    current = 0.0f;
  float    voltage = 0.0f;
  float    peakI   = 0.0f;
  float    peakV   = 0.0f;
  uint32_t count   = 0U;

  (void)argument;
  configASSERT(Queue_I2Handle != NULL);
  configASSERT(Queue_V2Handle != NULL);

  for (;;)
  {
    if ((osMessageQueueGet(Queue_I2Handle, &current, NULL, osWaitForever) == osOK) &&
        (osMessageQueueGet(Queue_V2Handle, &voltage, NULL, osWaitForever) == osOK))
    {
      const float absI = (current < 0.0f) ? -current : current;
      const float absV = (voltage < 0.0f) ? -voltage : voltage;

      if (absI > peakI) { peakI = absI; }
      if (absV > peakV) { peakV = absV; }
      count++;

      if (count >= RMS_PERIOD_SAMPLES)
      {
        RmsValues_t result;
        result.i_rms = peakI * INV_SQRT2;   /* sinus parfait : RMS = crete / sqrt(2) */
        result.v_rms = peakV * INV_SQRT2;
        result.p_rms = result.v_rms * result.i_rms;   /* dephasage nul */

        taskENTER_CRITICAL();
        rmsValues = result;
        taskEXIT_CRITICAL();

        peakI = 0.0f;
        peakV = 0.0f;
        count = 0U;
      }
    }
  }
/* USER CODE END StartTaskRMS */
}

/* USER CODE BEGIN Header_StartTaskDiagnostic */
/**
* @brief Function implementing the Task_Diagnostic thread.
* @param argument: Not used
* @retval None
*/
/* USER CODE END Header_StartTaskDiagnostic */
void StartTaskDiagnostic(void *argument)
{
  /* USER CODE BEGIN StartTaskDiagnostic */
  uint32_t lastPress = 0U;

  (void)argument;
  configASSERT(Sem_ButtonHandle != NULL);

  /* Semaphore cree disponible par CubeMX : on le vide avant la boucle. */
  (void)osSemaphoreAcquire(Sem_ButtonHandle, 0U);

  for (;;)
  {
    if (osSemaphoreAcquire(Sem_ButtonHandle, osWaitForever) == osOK)
    {
      const uint32_t now = osKernelGetTickCount();

      /* Anti-rebond logiciel : on ignore les appuis trop rapproches. */
      if ((now - lastPress) >= DEBOUNCE_MS)
      {
        run_diagnostic();

        /* Les appuis survenus pendant l'envoi (~1,2 s) ont deja libere le
         * semaphore : on le vide pour les ignorer, et l'anti-rebond repart
         * de la FIN du diagnostic plutot que de son debut. */
        (void)osSemaphoreAcquire(Sem_ButtonHandle, 0U);
        lastPress = osKernelGetTickCount();
      }
    }
  }
/* USER CODE END StartTaskDiagnostic */
}

/* Callback_Timer_UART function */
void Callback_Timer_UART(void *argument)
{
  /* USER CODE BEGIN Callback_Timer_UART */
  RmsValues_t snapshot;
  char        line[UART_LINE_MAX];
  int         len;

  (void)argument;

  taskENTER_CRITICAL();
  snapshot = rmsValues;
  taskEXIT_CRITICAL();

  len = snprintf(line, sizeof(line), "RMS  I=%.3f A  V=%.3f V  P=%.3f W\r\n",
                 (double)snapshot.i_rms, (double)snapshot.v_rms, (double)snapshot.p_rms);

  /* Attente bornee : le callback tourne dans la tache Timer Service partagee. */
  if (osMutexAcquire(Mutex_UARTHandle, UART_MUTEX_WAIT_MS) == osOK)
  {
    uart_send_locked(line, len);
    (void)osMutexRelease(Mutex_UARTHandle);
  }
/* USER CODE END Callback_Timer_UART */
}

/* Private application code --------------------------------------------------*/
/* USER CODE BEGIN Application */
/* ===================== Callbacks d'interruption (contexte ISR) ============ */

/* Fin du transfert DMA complet (160 octets) : on reveille Task_DMA_Process.
 * osSemaphoreRelease() detecte le contexte ISR et utilise xSemaphoreGiveFromISR(). */
void HAL_SPI_RxCpltCallback(SPI_HandleTypeDef *hspi)
{
  if ((hspi != NULL) && (hspi->Instance == SPI2))
  {
    (void)osSemaphoreRelease(Sem_DMAHandle);
  }
}

/* Bouton B1 (PC13, EXTI15_10) : demande de diagnostic. */
void HAL_GPIO_EXTI_Callback(uint16_t GPIO_Pin)
{
  if (GPIO_Pin == B1_Pin)
  {
    (void)osSemaphoreRelease(Sem_ButtonHandle);
  }
}

/* ===================== Fonctions utilitaires ============================== */

/* Envoie une paire (I, V) seulement si les deux files ont de la place, pour que
 * les deux files restent toujours alignees echantillon par echantillon.
 * Task_DMA_Process est la seule productrice et la plus prioritaire : l'espace
 * libre ne peut pas diminuer entre la verification et l'envoi. */
static void put_pair(osMessageQueueId_t qI, osMessageQueueId_t qV, const float *pI, const float *pV)
{
  configASSERT((pI != NULL) && (pV != NULL));

  if ((osMessageQueueGetSpace(qI) > 0U) && (osMessageQueueGetSpace(qV) > 0U))
  {
    (void)osMessageQueuePut(qI, pI, 0U, 0U);
    (void)osMessageQueuePut(qV, pV, 0U, 0U);
  }
  else
  {
    errQueueFull++;
  }
}

/* Reconstruit les 20 paires (I, V) en float32 et les distribue dans les 4 files. */
static void dispatch_block(const uint8_t *block)
{
  uint32_t k;

  configASSERT(block != NULL);

  for (k = 0U; k < NUM_POINTS; k++)
  {
    const uint32_t base = k * BYTES_PER_SAMPLE;
    float voltage;
    float current;

    /* memcpy : conversion octets -> float sans violer l'aliasing strict */
    (void)memcpy(&voltage, &block[base + OFFSET_V], sizeof(float));
    (void)memcpy(&current, &block[base + OFFSET_I], sizeof(float));

    put_pair(Queue_I1Handle, Queue_V1Handle, &current, &voltage);
    put_pair(Queue_I2Handle, Queue_V2Handle, &current, &voltage);
  }
}

/* Ajoute une entree de 48 bits. Si le buffer est plein, la plus vieille entree
 * est ecrasee et ringTail avance : il pointe toujours sur le premier mot a
 * transmettre. Appelant : doit detenir Mutex_RingBuffer. */
static void ring_push(float power, uint16_t timestamp)
{
  const uint32_t offset = (uint32_t)ringHead * RING_ENTRY_BYTES;

  configASSERT(ringHead < RING_SIZE);
  configASSERT(ringCount <= RING_SIZE);

  (void)memcpy(&ringData[offset], &power, sizeof(float));
  (void)memcpy(&ringData[offset + RING_OFFSET_TS], &timestamp, sizeof(uint16_t));

  ringHead = (uint16_t)((ringHead + 1U) % RING_SIZE);

  if (ringCount < RING_SIZE)
  {
    ringCount = (uint16_t)(ringCount + 1U);
  }
  else
  {
    ringTail = ringHead;   /* plein : le plus ancien vient d'etre ecrase */
  }
}

/* Copie le contenu du ring buffer dans diagSnapshot, du plus ancien au plus
 * recent (2 memcpy au plus). Retourne le nombre d'entrees copiees.
 * Appelant : doit detenir Mutex_RingBuffer. */
static uint16_t ring_snapshot(void)
{
  const uint16_t count     = ringCount;
  const uint16_t untilWrap = (uint16_t)(RING_SIZE - ringTail);
  const uint16_t first     = (count < untilWrap) ? count : untilWrap;

  configASSERT(count <= RING_SIZE);
  configASSERT(ringTail < RING_SIZE);

  (void)memcpy(&diagSnapshot[0], &ringData[(uint32_t)ringTail * RING_ENTRY_BYTES],
               (uint32_t)first * RING_ENTRY_BYTES);
  (void)memcpy(&diagSnapshot[(uint32_t)first * RING_ENTRY_BYTES], &ringData[0],
               (uint32_t)(count - first) * RING_ENTRY_BYTES);

  return count;
}

/* Transmission bloquante d'une ligne. Appelant : doit detenir Mutex_UART. */
static void uart_send_locked(const char *line, int len)
{
  configASSERT(line != NULL);

  if ((len > 0) && (len < (int)UART_LINE_MAX))
  {
    if (HAL_UART_Transmit(&huart2, (const uint8_t *)line, (uint16_t)len, UART_TX_TIMEOUT_MS) != HAL_OK)
    {
      errUart++;
    }
  }
}

/* Mode diagnostic : copie rapide du ring buffer sous mutex, puis envoi des
 * entrees par UART sans bloquer Task_Power_Instant pendant la transmission. */
static void run_diagnostic(void)
{
  char     line[UART_LINE_MAX];
  uint16_t count = 0U;
  uint16_t k;
  int      len;

  if (osMutexAcquire(Mutex_RingBufferHandle, DIAG_MUTEX_WAIT_MS) != osOK)
  {
    return;
  }
  count = ring_snapshot();
  (void)osMutexRelease(Mutex_RingBufferHandle);

  if (osMutexAcquire(Mutex_UARTHandle, DIAG_MUTEX_WAIT_MS) != osOK)
  {
    return;
  }

  len = snprintf(line, sizeof(line), "--- DIAGNOSTIC : %u mesures ---\r\n", (unsigned int)count);
  uart_send_locked(line, len);

  for (k = 0U; k < count; k++)
  {
    const uint32_t offset = (uint32_t)k * RING_ENTRY_BYTES;
    float    power;
    uint16_t timestamp;

    (void)memcpy(&power, &diagSnapshot[offset], sizeof(float));
    (void)memcpy(&timestamp, &diagSnapshot[offset + RING_OFFSET_TS], sizeof(uint16_t));

    len = snprintf(line, sizeof(line), "%3u;%5u;%.3f\r\n",
                   (unsigned int)k, (unsigned int)timestamp, (double)power);
    uart_send_locked(line, len);
  }

  len = snprintf(line, sizeof(line), "--- FIN DIAGNOSTIC ---\r\n");
  uart_send_locked(line, len);

  (void)osMutexRelease(Mutex_UARTHandle);
}
/* USER CODE END Application */

