/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Main program body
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
#include "main.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */
#include <stdio.h>    // snprintf
#include <stdlib.h>   // atoi
#include <string.h>   // strncmp
/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */

/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */
#define TS_S              	0.01f                                  // période de TIM5 : 10 ms
#define COMPTES_PAR_TOUR  	(14.0f * 4.0f * 244904.0f / 12000.0f)  // ≈ 1142.9 comptes / tour de sortie
#define K_RPM             	(60.0f / (TS_S * COMPTES_PAR_TOUR))    // RPM = dcount × K_RPM
#define N_HIST            	100                                    // 100 × 10 ms = 1 s
#define PWM_MAX           	3999
#define PWM_ZONE_MORTE    	2350.0f   	// juste sous le seuil d'arrêt mesuré (2370)
#define CONSIGNE_MAX_RPM  	350.0f    	// borne de sécurité sur la consigne (Max mesurée à 342)

#define INA_ADDR			0x40 << 1	// adresse I2C du capteur de courant
#define I_MAX_DEFAULT_mA	400.0f		// seuil de surintensité (mA)
#define N_DEPASSEMENTS		10			// lectures consécutives > seuil
volatile float i_max_mA = I_MAX_DEFAULT_mA;	// seuil actif (mA)
/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/

/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/

I2C_HandleTypeDef hi2c1;

TIM_HandleTypeDef htim1;
TIM_HandleTypeDef htim2;
TIM_HandleTypeDef htim5;
TIM_HandleTypeDef htim6;

UART_HandleTypeDef huart2;

/* USER CODE BEGIN PV */
/* --- Mesure de vitesse (écrites dans l'IT de TIM5) --- */
volatile uint16_t cnt_enc = 0;          // lecture brute de TIM1
volatile int16_t  dcount = 0;           // variation corrigée (passage par zéro géré)
volatile int32_t  dcount_naif = 0;      // variation NAÏVE, pour la démo du point 4
volatile float    vitesse_rpm = 0.0f;   // vitesse instantanée
volatile float    vitesse_naif_rpm = 0.0f;
volatile float    hist_rpm[N_HIST];     // table static (point 4)
volatile float    hist_naif_rpm[N_HIST];
volatile uint16_t idx_hist = 0;
volatile float    vitesse_moy_rpm = 0.0f;   // moyenne sur 1 s
volatile uint8_t  flag_affichage = 0;       // levé chaque seconde
static   uint16_t cnt_prec = 0;

/* --- UART --- */
uint8_t  rx_octet;                      // caractère reçu
char     cmd_buf[16];                   // commande en construction
volatile uint8_t  cmd_len = 0;
volatile uint8_t  uart_ready = 0;       // le flag de l'énoncé
volatile uint32_t pwm_val = 0;          // rapport cyclique courant (0 à 3999)

/* --- PID --- */
volatile uint8_t  mode_pid = 0;        // 0 = PWM manuel, 1 = régulation PID
volatile float    consigne_rpm = 0.0f; // vitesse de référence (RPM)
volatile float    Kp = 2.0f;           // gains de départ (à régler)
volatile float    Ki = 15.0f;
volatile float    Kd = 0.005f;
volatile float    coef_Ki = 0.0f;      // Ki * Ts  (précalculé)
volatile float    coef_Kd = 0.0f;      // Kd / Ts  (précalculé)
volatile float    u_pid = 0.0f;        // sortie du PID (= PWM)
volatile float    erreur_rpm = 0.0f;   // pour les Live Expressions

/* --- Mesure du temps d'exécution de l'ISR (TIM6) --- */
volatile uint16_t duree_isr_ticks = 0; // 1 tick = 12,5 ns

/* --- INA219 --- */
uint8_t ina_cfg[2] 	 = {0x39, 0x9F};	// Config 0x399F : plage bus 32 V, PGA /8 (±320 mV → ±3,2 A avec 0,1 Ω), ADC 12 bits shunt + bus, mode continu
uint8_t ina_calib[2] = {0x10, 0x00};	// Cal = trunc(0,04096 / (Current_LSB × R_shunt)) = trunc(0,04096 / (0,0001 × 0,1)) = 4096 = 0x1000
volatile uint8_t  flag_ina    = 0;      // levé par TIM5, consommé par la boucle principale
volatile float    i_mesure_mA = 0.0f;   // dernier courant lu
volatile float    i_moy_mA    = 0.0f;   // moyenne sur 1 s (pour le point 4.2.3)
volatile HAL_StatusTypeDef ina_status = HAL_OK;   // retour de la dernière lecture I2C
volatile uint8_t  faute_verrouillee   = 0; 		  // 1 = moteur interdit jusqu'à "Reset"
volatile uint16_t delai_coupure_ticks = 0; 		  // TIM6 : fin de lecture → PWM à 0 (1 tick = 12,5 ns)

/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
static void MX_GPIO_Init(void);
static void MX_I2C1_Init(void);
static void MX_TIM1_Init(void);
static void MX_TIM2_Init(void);
static void MX_TIM5_Init(void);
static void MX_TIM6_Init(void);
static void MX_USART2_UART_Init(void);
/* USER CODE BEGIN PFP */

/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */

/* Précalcule Ki·Ts et Kd/Ts HORS de l'ISR (aucune division dans l'interruption) */
static void PID_MajCoefficients(void)
{
    coef_Ki = Ki * TS_S;
    coef_Kd = Kd / TS_S;
}

/* USER CODE END 0 */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{

  /* USER CODE BEGIN 1 */

  /* USER CODE END 1 */

  /* MCU Configuration--------------------------------------------------------*/

  /* Reset of all peripherals, Initializes the Flash interface and the Systick. */
  HAL_Init();

  /* USER CODE BEGIN Init */

  /* USER CODE END Init */

  /* Configure the system clock */
  SystemClock_Config();

  /* USER CODE BEGIN SysInit */

  /* USER CODE END SysInit */

  /* Initialize all configured peripherals */
  MX_GPIO_Init();
  MX_I2C1_Init();
  MX_TIM1_Init();
  MX_TIM2_Init();
  MX_TIM5_Init();
  MX_TIM6_Init();
  MX_USART2_UART_Init();


  /* USER CODE BEGIN 2 */

  // Sens de rotation : IN1 = 1, IN2 = 0
  HAL_GPIO_WritePin(GPIOC, GPIO_PIN_6, GPIO_PIN_SET);
  HAL_GPIO_WritePin(GPIOC, GPIO_PIN_8, GPIO_PIN_RESET);

  HAL_TIM_Encoder_Start(&htim1, TIM_CHANNEL_ALL);   // encodeur
  HAL_TIM_PWM_Start(&htim2, TIM_CHANNEL_1);         // PWM (0 % au départ)
  HAL_TIM_Base_Start(&htim6);                       // chronomètre
  HAL_UART_Receive_IT(&huart2, &rx_octet, 1);       // attend le 1er caractère

  // Setup INA219
  if (HAL_I2C_Mem_Write(&hi2c1, INA_ADDR, 0x00, I2C_MEMADD_SIZE_8BIT, ina_cfg, 2, 100) != HAL_OK ||
      HAL_I2C_Mem_Write(&hi2c1, INA_ADDR, 0x05, I2C_MEMADD_SIZE_8BIT, ina_calib, 2, 100) != HAL_OK)
  {
	  faute_verrouillee = 1;                               // capteur absent → moteur interdit
	  HAL_GPIO_WritePin(GPIOA, GPIO_PIN_5, GPIO_PIN_SET);  // LD2 allumée
	  HAL_UART_Transmit(&huart2, (uint8_t*)"Erreur init INA219\r\n", 20, 100);
  }

  cnt_prec = __HAL_TIM_GET_COUNTER(&htim1);         // référence initiale
  HAL_TIM_Base_Start_IT(&htim5);                    // EN DERNIER : démarre la boucle 10 ms

  HAL_UART_Transmit(&huart2, (uint8_t*)"Lab1 pret\r\n", 11, 100);

  PID_MajCoefficients();
  /* USER CODE END 2 */

  /* Infinite loop */
  /* USER CODE BEGIN WHILE */
  while (1)
  {

    /* USER CODE END WHILE */

    /* USER CODE BEGIN 3 */

	  /* --- Lecture du courant non bloquante --- */
	  if(flag_ina)
	  {
		  static float acc_i = 0.0f;		//
		  static uint8_t acc_dep = 0;		//
		  static uint16_t n_i = 0;			//
		  uint8_t buf[2];					//

		  flag_ina = 0;		// consume flag
		  ina_status = HAL_I2C_Mem_Read(&hi2c1, INA_ADDR, 0x04, I2C_MEMADD_SIZE_8BIT, buf, 2, 5);	// get data
		  uint16_t t_lecture = __HAL_TIM_GET_COUNTER(&htim6);	// chrono : lecture terminée

		  if (ina_status == HAL_OK)
		  {
			  int16_t brut = (int16_t)((buf[0] << 8) | buf[1]);
			  i_mesure_mA = brut * 0.1f;	// Current_LSB = 0,1 mA

			  acc_i += i_mesure_mA;
			  if (++n_i >= N_HIST)		// 100 × 10 ms = 1 s
			  {
				  i_moy_mA = acc_i / N_HIST;
				  acc_i = 0.0f;
				  n_i = 0;
			  }
		  }

		  /* =====================================================================
		   * Étape 4.2.3
		   *
		   *  PWM (%) | PWM (brut) | Courant (mA) | Vitesse (RPM)
		   * ---------+------------+--------------+---------------
		   *     0    |      0     |     25.1     |      0
		   *    25    |   1000     |  37.0 ± 0.1  |      0
		   *    50    |   2000     |  52.5 ± 0.1  |      0
		   *    75    |   3000     |   119 ± 1    |   146 ± 2
		   *   100    |   3999     |   182 ± 2    |   340 ± 1
		   *
		   * Rapport cyclique = CCR / (ARR + 1) = CCR / 4000
		   * ===================================================================== */

		  // Error detection
		  if (!faute_verrouillee)
		  {
			  uint8_t nouvelle_faute = 0;
			  if (ina_status != HAL_OK)
				  nouvelle_faute = 1;      // erreur I2C → faute immédiate

			  else if (i_mesure_mA > i_max_mA)
			  {
				  if (++acc_dep >= N_DEPASSEMENTS)
					  nouvelle_faute = 1;
			  }

			  else
				  acc_dep = 0;             // erreur non consécutive → on recommence

			  if (nouvelle_faute)
			  {
				  faute_verrouillee = 1;                              // AVANT de couper le PWM
				  __HAL_TIM_SET_COMPARE(&htim2, TIM_CHANNEL_1, 0);    // coupure
				  delai_coupure_ticks = (uint16_t)(__HAL_TIM_GET_COUNTER(&htim6) - t_lecture);
				  pwm_val  = 0;
				  mode_pid = 0;
				  acc_dep  = 0;
				  HAL_GPIO_WritePin(GPIOA, GPIO_PIN_5, GPIO_PIN_SET); // LD2 allumée
				  char msg[96];
				  int n = snprintf(msg, sizeof(msg),
						  "FAUTE %s : I = %.1f mA, seuil = %.1f mA, delai = %.2f us -> tapez Reset\r\n",
						  (ina_status != HAL_OK) ? "I2C" : "surintensite",
						  i_mesure_mA, i_max_mA, delai_coupure_ticks * 0.0125f);
				  HAL_UART_Transmit(&huart2, (uint8_t*)msg, n, 100);
			  }
		  }
	  }

	    /* --- Affichage de la vitesse moyenne, 1 fois par seconde --- */
	    if (flag_affichage)
	    {
	        flag_affichage = 0;
	        char msg[160];
	        int n = snprintf(msg, sizeof(msg),
	                "Cons: %5.1f | Vit moy: %6.1f RPM | I moy: %6.1f mA | PWM: %4lu | Kp: %.3f Ki: %.3f Kd: %.4f | I max: %6.1f mA | ISR: %.2f us\r\n",
	                consigne_rpm, vitesse_moy_rpm, i_moy_mA, (unsigned long)pwm_val,
	                Kp, Ki, Kd, i_max_mA,
	                duree_isr_ticks * 0.0125f);
	        HAL_UART_Transmit(&huart2, (uint8_t*)msg, n, 100);
	    }


	    /* --- Traitement d'une commande UART --- */
	    if (uart_ready)
	    {
	        char msg[64];
	        int  n;

	        if (strcmp(cmd_buf, "Reset") == 0)              // Reset → déverrouille la faute
	        {
	            faute_verrouillee = 0;
	            HAL_GPIO_WritePin(GPIOA, GPIO_PIN_5, GPIO_PIN_RESET);
	            n = snprintf(msg, sizeof(msg), "Faute effacee, moteur a l'arret\r\n");
	        }
	        else if (faute_verrouillee && cmd_buf[0] != 'I' && cmd_buf[0] != 'K')
	        {
	            n = snprintf(msg, sizeof(msg), "En faute : tapez Reset d'abord\r\n");
	        }
	        else if (cmd_buf[0] == 'V')                              // V200 → consigne 200 RPM
	        {
	            float v = atof(&cmd_buf[1]);
	            if (v < 0.0f)             v = 0.0f;
	            if (v > CONSIGNE_MAX_RPM) v = CONSIGNE_MAX_RPM;
	            consigne_rpm = v;
	            mode_pid = 1;
	            n = snprintf(msg, sizeof(msg), "Consigne = %.1f RPM (PID)\r\n", v);
	        }
	        else if (cmd_buf[0] == 'I')                        // I200 → courant max 200 mA
	        {
	        	float i = atof(&cmd_buf[1]);
	        	if (i < 0.0f)             i = 0.0f;
	        	i_max_mA = i;
	        	n = snprintf(msg, sizeof(msg), "Courant max = %.1f mA\r\n", i);
	        }
	        else if (strncmp(cmd_buf, "KP", 2) == 0)
	        {
	            Kp = atof(&cmd_buf[2]);
	            n = snprintf(msg, sizeof(msg), "Kp = %.4f\r\n", Kp);
	        }
	        else if (strncmp(cmd_buf, "KI", 2) == 0)
	        {
	            Ki = atof(&cmd_buf[2]);
	            PID_MajCoefficients();
	            n = snprintf(msg, sizeof(msg), "Ki = %.4f\r\n", Ki);
	        }
	        else if (strncmp(cmd_buf, "KD", 2) == 0)
	        {
	            Kd = atof(&cmd_buf[2]);
	            PID_MajCoefficients();
	            n = snprintf(msg, sizeof(msg), "Kd = %.5f\r\n", Kd);
	        }
	        else                                                // nombre seul → PWM manuel
	        {
	            int val = atoi(cmd_buf);
	            if (val < 0)       val = 0;
	            if (val > PWM_MAX) val = PWM_MAX;
	            mode_pid = 0;                                   // d'abord couper le PID…
	            pwm_val = (uint32_t)val;
	            __HAL_TIM_SET_COMPARE(&htim2, TIM_CHANNEL_1, pwm_val);   // …puis appliquer
	            n = snprintf(msg, sizeof(msg), "PWM manuel = %d\r\n", val);
	        }

	        HAL_UART_Transmit(&huart2, (uint8_t*)msg, n, 100);
	        cmd_len = 0;
	        uart_ready = 0;
	    }
	  }
  /* USER CODE END 3 */
}

/**
  * @brief System Clock Configuration
  * @retval None
  */
void SystemClock_Config(void)
{
  RCC_OscInitTypeDef RCC_OscInitStruct = {0};
  RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};

  /** Configure the main internal regulator output voltage
  */
  if (HAL_PWREx_ControlVoltageScaling(PWR_REGULATOR_VOLTAGE_SCALE1) != HAL_OK)
  {
    Error_Handler();
  }

  /** Initializes the RCC Oscillators according to the specified parameters
  * in the RCC_OscInitTypeDef structure.
  */
  RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI;
  RCC_OscInitStruct.HSIState = RCC_HSI_ON;
  RCC_OscInitStruct.HSICalibrationValue = RCC_HSICALIBRATION_DEFAULT;
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
  RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSI;
  RCC_OscInitStruct.PLL.PLLM = 1;
  RCC_OscInitStruct.PLL.PLLN = 10;
  RCC_OscInitStruct.PLL.PLLP = RCC_PLLP_DIV7;
  RCC_OscInitStruct.PLL.PLLQ = RCC_PLLQ_DIV2;
  RCC_OscInitStruct.PLL.PLLR = RCC_PLLR_DIV2;
  if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
  {
    Error_Handler();
  }

  /** Initializes the CPU, AHB and APB buses clocks
  */
  RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
                              |RCC_CLOCKTYPE_PCLK1|RCC_CLOCKTYPE_PCLK2;
  RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
  RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
  RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV1;
  RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;

  if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_4) != HAL_OK)
  {
    Error_Handler();
  }
}

/**
  * @brief I2C1 Initialization Function
  * @param None
  * @retval None
  */
static void MX_I2C1_Init(void)
{

  /* USER CODE BEGIN I2C1_Init 0 */

  /* USER CODE END I2C1_Init 0 */

  /* USER CODE BEGIN I2C1_Init 1 */

  /* USER CODE END I2C1_Init 1 */
  hi2c1.Instance = I2C1;
  hi2c1.Init.Timing = 0x00F12981;
  hi2c1.Init.OwnAddress1 = 0;
  hi2c1.Init.AddressingMode = I2C_ADDRESSINGMODE_7BIT;
  hi2c1.Init.DualAddressMode = I2C_DUALADDRESS_DISABLE;
  hi2c1.Init.OwnAddress2 = 0;
  hi2c1.Init.OwnAddress2Masks = I2C_OA2_NOMASK;
  hi2c1.Init.GeneralCallMode = I2C_GENERALCALL_DISABLE;
  hi2c1.Init.NoStretchMode = I2C_NOSTRETCH_DISABLE;
  if (HAL_I2C_Init(&hi2c1) != HAL_OK)
  {
    Error_Handler();
  }

  /** Configure Analogue filter
  */
  if (HAL_I2CEx_ConfigAnalogFilter(&hi2c1, I2C_ANALOGFILTER_ENABLE) != HAL_OK)
  {
    Error_Handler();
  }

  /** Configure Digital filter
  */
  if (HAL_I2CEx_ConfigDigitalFilter(&hi2c1, 0) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN I2C1_Init 2 */

  /* USER CODE END I2C1_Init 2 */

}

/**
  * @brief TIM1 Initialization Function
  * @param None
  * @retval None
  */
static void MX_TIM1_Init(void)
{

  /* USER CODE BEGIN TIM1_Init 0 */

  /* USER CODE END TIM1_Init 0 */

  TIM_Encoder_InitTypeDef sConfig = {0};
  TIM_MasterConfigTypeDef sMasterConfig = {0};

  /* USER CODE BEGIN TIM1_Init 1 */

  /* USER CODE END TIM1_Init 1 */
  htim1.Instance = TIM1;
  htim1.Init.Prescaler = 0;
  htim1.Init.CounterMode = TIM_COUNTERMODE_UP;
  htim1.Init.Period = 65535;
  htim1.Init.ClockDivision = TIM_CLOCKDIVISION_DIV1;
  htim1.Init.RepetitionCounter = 0;
  htim1.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_ENABLE;
  sConfig.EncoderMode = TIM_ENCODERMODE_TI12;
  sConfig.IC1Polarity = TIM_ICPOLARITY_RISING;
  sConfig.IC1Selection = TIM_ICSELECTION_DIRECTTI;
  sConfig.IC1Prescaler = TIM_ICPSC_DIV1;
  sConfig.IC1Filter = 10;
  sConfig.IC2Polarity = TIM_ICPOLARITY_RISING;
  sConfig.IC2Selection = TIM_ICSELECTION_DIRECTTI;
  sConfig.IC2Prescaler = TIM_ICPSC_DIV1;
  sConfig.IC2Filter = 10;
  if (HAL_TIM_Encoder_Init(&htim1, &sConfig) != HAL_OK)
  {
    Error_Handler();
  }
  sMasterConfig.MasterOutputTrigger = TIM_TRGO_RESET;
  sMasterConfig.MasterOutputTrigger2 = TIM_TRGO2_RESET;
  sMasterConfig.MasterSlaveMode = TIM_MASTERSLAVEMODE_DISABLE;
  if (HAL_TIMEx_MasterConfigSynchronization(&htim1, &sMasterConfig) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN TIM1_Init 2 */

  /* USER CODE END TIM1_Init 2 */

}

/**
  * @brief TIM2 Initialization Function
  * @param None
  * @retval None
  */
static void MX_TIM2_Init(void)
{

  /* USER CODE BEGIN TIM2_Init 0 */

  /* USER CODE END TIM2_Init 0 */

  TIM_ClockConfigTypeDef sClockSourceConfig = {0};
  TIM_MasterConfigTypeDef sMasterConfig = {0};
  TIM_OC_InitTypeDef sConfigOC = {0};

  /* USER CODE BEGIN TIM2_Init 1 */

  /* USER CODE END TIM2_Init 1 */
  htim2.Instance = TIM2;
  htim2.Init.Prescaler = 0;
  htim2.Init.CounterMode = TIM_COUNTERMODE_UP;
  htim2.Init.Period = 3999;
  htim2.Init.ClockDivision = TIM_CLOCKDIVISION_DIV1;
  htim2.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_DISABLE;
  if (HAL_TIM_Base_Init(&htim2) != HAL_OK)
  {
    Error_Handler();
  }
  sClockSourceConfig.ClockSource = TIM_CLOCKSOURCE_INTERNAL;
  if (HAL_TIM_ConfigClockSource(&htim2, &sClockSourceConfig) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_TIM_PWM_Init(&htim2) != HAL_OK)
  {
    Error_Handler();
  }
  sMasterConfig.MasterOutputTrigger = TIM_TRGO_RESET;
  sMasterConfig.MasterSlaveMode = TIM_MASTERSLAVEMODE_DISABLE;
  if (HAL_TIMEx_MasterConfigSynchronization(&htim2, &sMasterConfig) != HAL_OK)
  {
    Error_Handler();
  }
  sConfigOC.OCMode = TIM_OCMODE_PWM1;
  sConfigOC.Pulse = 0;
  sConfigOC.OCPolarity = TIM_OCPOLARITY_HIGH;
  sConfigOC.OCFastMode = TIM_OCFAST_DISABLE;
  if (HAL_TIM_PWM_ConfigChannel(&htim2, &sConfigOC, TIM_CHANNEL_1) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN TIM2_Init 2 */

  /* USER CODE END TIM2_Init 2 */
  HAL_TIM_MspPostInit(&htim2);

}

/**
  * @brief TIM5 Initialization Function
  * @param None
  * @retval None
  */
static void MX_TIM5_Init(void)
{

  /* USER CODE BEGIN TIM5_Init 0 */

  /* USER CODE END TIM5_Init 0 */

  TIM_ClockConfigTypeDef sClockSourceConfig = {0};
  TIM_MasterConfigTypeDef sMasterConfig = {0};

  /* USER CODE BEGIN TIM5_Init 1 */

  /* USER CODE END TIM5_Init 1 */
  htim5.Instance = TIM5;
  htim5.Init.Prescaler = 7999;
  htim5.Init.CounterMode = TIM_COUNTERMODE_UP;
  htim5.Init.Period = 99;
  htim5.Init.ClockDivision = TIM_CLOCKDIVISION_DIV1;
  htim5.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_ENABLE;
  if (HAL_TIM_Base_Init(&htim5) != HAL_OK)
  {
    Error_Handler();
  }
  sClockSourceConfig.ClockSource = TIM_CLOCKSOURCE_INTERNAL;
  if (HAL_TIM_ConfigClockSource(&htim5, &sClockSourceConfig) != HAL_OK)
  {
    Error_Handler();
  }
  sMasterConfig.MasterOutputTrigger = TIM_TRGO_RESET;
  sMasterConfig.MasterSlaveMode = TIM_MASTERSLAVEMODE_DISABLE;
  if (HAL_TIMEx_MasterConfigSynchronization(&htim5, &sMasterConfig) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN TIM5_Init 2 */

  /* USER CODE END TIM5_Init 2 */

}

/**
  * @brief TIM6 Initialization Function
  * @param None
  * @retval None
  */
static void MX_TIM6_Init(void)
{

  /* USER CODE BEGIN TIM6_Init 0 */

  /* USER CODE END TIM6_Init 0 */

  TIM_MasterConfigTypeDef sMasterConfig = {0};

  /* USER CODE BEGIN TIM6_Init 1 */

  /* USER CODE END TIM6_Init 1 */
  htim6.Instance = TIM6;
  htim6.Init.Prescaler = 0;
  htim6.Init.CounterMode = TIM_COUNTERMODE_UP;
  htim6.Init.Period = 65535;
  htim6.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_DISABLE;
  if (HAL_TIM_Base_Init(&htim6) != HAL_OK)
  {
    Error_Handler();
  }
  sMasterConfig.MasterOutputTrigger = TIM_TRGO_RESET;
  sMasterConfig.MasterSlaveMode = TIM_MASTERSLAVEMODE_DISABLE;
  if (HAL_TIMEx_MasterConfigSynchronization(&htim6, &sMasterConfig) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN TIM6_Init 2 */

  /* USER CODE END TIM6_Init 2 */

}

/**
  * @brief USART2 Initialization Function
  * @param None
  * @retval None
  */
static void MX_USART2_UART_Init(void)
{

  /* USER CODE BEGIN USART2_Init 0 */

  /* USER CODE END USART2_Init 0 */

  /* USER CODE BEGIN USART2_Init 1 */

  /* USER CODE END USART2_Init 1 */
  huart2.Instance = USART2;
  huart2.Init.BaudRate = 115200;
  huart2.Init.WordLength = UART_WORDLENGTH_8B;
  huart2.Init.StopBits = UART_STOPBITS_1;
  huart2.Init.Parity = UART_PARITY_NONE;
  huart2.Init.Mode = UART_MODE_TX_RX;
  huart2.Init.HwFlowCtl = UART_HWCONTROL_NONE;
  huart2.Init.OverSampling = UART_OVERSAMPLING_16;
  huart2.Init.OneBitSampling = UART_ONE_BIT_SAMPLE_DISABLE;
  huart2.AdvancedInit.AdvFeatureInit = UART_ADVFEATURE_NO_INIT;
  if (HAL_UART_Init(&huart2) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN USART2_Init 2 */

  /* USER CODE END USART2_Init 2 */

}

/**
  * @brief GPIO Initialization Function
  * @param None
  * @retval None
  */
static void MX_GPIO_Init(void)
{
  GPIO_InitTypeDef GPIO_InitStruct = {0};
  /* USER CODE BEGIN MX_GPIO_Init_1 */

  /* USER CODE END MX_GPIO_Init_1 */

  /* GPIO Ports Clock Enable */
  __HAL_RCC_GPIOC_CLK_ENABLE();
  __HAL_RCC_GPIOH_CLK_ENABLE();
  __HAL_RCC_GPIOA_CLK_ENABLE();
  __HAL_RCC_GPIOB_CLK_ENABLE();

  /*Configure GPIO pin Output Level */
  HAL_GPIO_WritePin(GPIOA, GPIO_PIN_5, GPIO_PIN_RESET);

  /*Configure GPIO pin Output Level */
  HAL_GPIO_WritePin(GPIOC, GPIO_PIN_6|GPIO_PIN_8, GPIO_PIN_RESET);

  /*Configure GPIO pin : PA5 */
  GPIO_InitStruct.Pin = GPIO_PIN_5;
  GPIO_InitStruct.Mode = GPIO_MODE_OUTPUT_PP;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_LOW;
  HAL_GPIO_Init(GPIOA, &GPIO_InitStruct);

  /*Configure GPIO pins : PC6 PC8 */
  GPIO_InitStruct.Pin = GPIO_PIN_6|GPIO_PIN_8;
  GPIO_InitStruct.Mode = GPIO_MODE_OUTPUT_PP;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_LOW;
  HAL_GPIO_Init(GPIOC, &GPIO_InitStruct);

  /* USER CODE BEGIN MX_GPIO_Init_2 */

  /* USER CODE END MX_GPIO_Init_2 */
}

/* USER CODE BEGIN 4 */

/* ===== Boucle temps réel : appelée toutes les 10 ms par TIM5 ===== */
void HAL_TIM_PeriodElapsedCallback(TIM_HandleTypeDef *htim)
{
	 if (htim->Instance == TIM5)
	    {
	        uint16_t t0 = __HAL_TIM_GET_COUNTER(&htim6);     // chrono : début de l'ISR

	        static float    somme = 0.0f;
	        static uint16_t n = 0;
	        static float    e1 = 0.0f, e2 = 0.0f;            // e[k-1], e[k-2]
	        static float    consigne_prec = 0.0f;

	        /* ===== 1. Mesure de vitesse (étape 2, inchangé) ===== */
	        cnt_enc = __HAL_TIM_GET_COUNTER(&htim1);
	        dcount_naif = (int32_t)cnt_enc - (int32_t)cnt_prec;
	        dcount = (int16_t)(cnt_enc - cnt_prec);
	        cnt_prec = cnt_enc;

	        vitesse_rpm      = dcount      * K_RPM;
	        vitesse_naif_rpm = dcount_naif * K_RPM;

	        hist_rpm[idx_hist]      = vitesse_rpm;
	        hist_naif_rpm[idx_hist] = vitesse_naif_rpm;
	        if (++idx_hist >= N_HIST) idx_hist = 0;

	        somme += vitesse_rpm;
	        if (++n >= N_HIST)
	        {
	            vitesse_moy_rpm = somme / N_HIST;
	            somme = 0.0f;  n = 0;
	            flag_affichage = 1;
	        }

	        /* ===== 2. Régulateur PID — forme incrémentale ===== */
	        if (faute_verrouillee)                        // moteur interdit : PWM forcé à 0
	        {
	            __HAL_TIM_SET_COMPARE(&htim2, TIM_CHANNEL_1, 0);
	            u_pid = 0.0f;  e1 = 0.0f;  e2 = 0.0f;
	            consigne_prec = 0.0f;                     // après Reset, on repartira de la zone morte
	        }
	        else if (mode_pid)
	        {
	            float cons = consigne_rpm;

	            if (cons <= 0.0f)                         // consigne nulle → arrêt propre
	            {
	                u_pid = 0.0f;
	                e1 = 0.0f;  e2 = 0.0f;
	                erreur_rpm = 0.0f;
	            }
	            else
	            {
	                float e = cons - vitesse_rpm;         // erreur e[k]

	                if (consigne_prec <= 0.0f)            // démarrage depuis l'arrêt :
	                {
	                    u_pid = PWM_ZONE_MORTE;           //  → on saute la zone morte
	                    e1 = 0.0f;  e2 = 0.0f;            //  → le 1er pas applique Kp·e complet
	                }

	                float du = Kp      * (e - e1)                   // P
	                         + coef_Ki * e                          // I
	                         + coef_Kd * (e - 2.0f * e1 + e2);      // D
	                u_pid += du;                                    // u[k] = u[k-1] + Δu

	                /* Saturation = anti-windup */
	                if (u_pid > (float)PWM_MAX) u_pid = (float)PWM_MAX;
	                if (u_pid < 0.0f)           u_pid = 0.0f;

	                e2 = e1;  e1 = e;                     // décalage de l'historique
	                erreur_rpm = e;
	            }
	            consigne_prec = cons;

	            pwm_val = (uint32_t)u_pid;
	            __HAL_TIM_SET_COMPARE(&htim2, TIM_CHANNEL_1, pwm_val);
	        }
	        else
	        {
	            consigne_prec = 0.0f;   // au prochain passage en PID, on repartira de la zone morte
	        }

	        /* ===== 3. Demande d'une lecture du courant à la boucle principale ===== */
	        flag_ina = 1;

	        duree_isr_ticks = (uint16_t)(__HAL_TIM_GET_COUNTER(&htim6) - t0);   // chrono : fin
	    }
}

/* ===== Réception UART : 1 caractère par interruption ===== */
void HAL_UART_RxCpltCallback(UART_HandleTypeDef *huart)
{
    if (huart->Instance == USART2)
    {
        if (rx_octet == '\r' || rx_octet == '\n')          // touche Entrée
        {
            if (cmd_len > 0)
            {
                cmd_buf[cmd_len] = '\0';
                uart_ready = 1;                            // flag pour la boucle principale
            }
        }
        else if (!uart_ready && cmd_len < sizeof(cmd_buf) - 1)
        {
            cmd_buf[cmd_len++] = rx_octet;
        }
        HAL_UART_Receive_IT(&huart2, &rx_octet, 1);        // ré-armer pour le suivant
    }
}


/* USER CODE END 4 */

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
  /* USER CODE BEGIN Error_Handler_Debug */
  /* User can add his own implementation to report the HAL error return state */
  __disable_irq();
  while (1)
  {
  }
  /* USER CODE END Error_Handler_Debug */
}
#ifdef USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
  /* USER CODE BEGIN 6 */
  /* User can add his own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
  /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */
