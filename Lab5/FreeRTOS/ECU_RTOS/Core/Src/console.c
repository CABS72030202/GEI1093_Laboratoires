/**
 * @file    console.c
 * @brief   Console série non bloquante (USART2, interruption, double tampon), sans printf.
 *
 * Fonctionnement des deux tampons :
 *
 *    s_ecriture = 0                     s_ecriture = 1
 *    +-----------+  console_envoyer()  +-----------+
 *    | tampon 0  | ------------------> | tampon 0  |  -> en cours d'envoi par l'UART
 *    | (écriture)|                     +-----------+
 *    +-----------+                     | tampon 1  |  <- les console_*() écrivent ici
 *    | tampon 1  |                     | (écriture)|
 *    +-----------+                     +-----------+
 *
 * s_occupe passe à 1 au lancement d'un envoi et revient à 0 dans le rappel
 * HAL_UART_TxCpltCallback (interruption USART2, fin de transmission).
 */
#include "main.h"
#include "console.h"

extern UART_HandleTypeDef huart2;

static uint8_t           s_tampon[2][CONSOLE_TAILLE_LIGNE];
static uint16_t          s_longueur = 0u;      /* caractères dans le tampon d'écriture */
static uint8_t           s_ecriture = 0u;      /* indice du tampon d'écriture (0 ou 1)  */
static volatile uint8_t  s_occupe = 0u;        /* 1 pendant un envoi (modifié sous IT)  */
static uint32_t          s_perdues = 0u;

/* Ajoute un caractère en gardant 2 places pour "\r\n". */
static void ajouter(uint8_t c)
{
    if (s_longueur < (CONSOLE_TAILLE_LIGNE - 2u))
    {
        s_tampon[s_ecriture][s_longueur] = c;
        s_longueur++;
    }
}

void console_texte(const char texte[])
{
    uint16_t i = 0u;

    if (texte != NULL)
    {
        while ((i < CONSOLE_TAILLE_LIGNE) && (texte[i] != '\0'))
        {
            ajouter((uint8_t)texte[i]);
            i++;
        }
    }
}

void console_naturel(uint32_t valeur)
{
    uint8_t chiffres[10];               /* 2^32 - 1 = 4 294 967 295 : 10 chiffres */
    uint8_t n = 0u;
    uint32_t v = valeur;

    /* Les chiffres sortent du moins significatif au plus significatif... */
    do
    {
        chiffres[n] = (uint8_t)((uint8_t)'0' + (uint8_t)(v % 10u));
        n++;
        v /= 10u;
    } while ((v != 0u) && (n < 10u));

    /* ...on les ajoute donc à l'envers. */
    while (n > 0u)
    {
        n--;
        ajouter(chiffres[n]);
    }
}

/* Valeur absolue sans débordement : |INT32_MIN| ne tient pas dans un int32_t. */
static uint32_t valeur_absolue(int32_t valeur)
{
    uint32_t a;
    if (valeur < 0)
    {
        a = (uint32_t)(-(valeur + 1)) + 1u;
    }
    else
    {
        a = (uint32_t)valeur;
    }
    return a;
}

void console_entier(int32_t valeur)
{
    if (valeur < 0)
    {
        ajouter((uint8_t)'-');
    }
    console_naturel(valeur_absolue(valeur));
}

void console_decimal1(int32_t valeur_x10)
{
    uint32_t a = valeur_absolue(valeur_x10);

    if (valeur_x10 < 0)
    {
        ajouter((uint8_t)'-');
    }
    console_naturel(a / 10u);
    ajouter((uint8_t)'.');
    ajouter((uint8_t)((uint8_t)'0' + (uint8_t)(a % 10u)));
}

void console_hex(uint32_t valeur, uint8_t nb_chiffres)
{
    static const char hex[16] =
    {
        '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'
    };
    uint8_t n = (nb_chiffres > 8u) ? 8u : nb_chiffres;

    while (n > 0u)
    {
        n--;
        ajouter((uint8_t)hex[(valeur >> (4u * (uint32_t)n)) & 0x0Fu]);
    }
}

uint8_t console_envoyer(void)
{
    uint8_t envoyee = 0u;

    s_tampon[s_ecriture][s_longueur] = (uint8_t)'\r';
    s_longueur++;
    s_tampon[s_ecriture][s_longueur] = (uint8_t)'\n';
    s_longueur++;

    if (s_occupe != 0u)
    {
        s_perdues++;                    /* l'UART n'a pas fini : on abandonne cette ligne */
    }
    else
    {
        s_occupe = 1u;
        if (HAL_UART_Transmit_IT(&huart2, s_tampon[s_ecriture], s_longueur) == HAL_OK)
        {
            s_ecriture ^= 1u;           /* on écrira désormais dans l'autre tampon */
            envoyee = 1u;
        }
        else
        {
            s_occupe = 0u;
            s_perdues++;
        }
    }
    s_longueur = 0u;
    return envoyee;
}

void console_attendre(uint32_t delai_ms)
{
    uint32_t debut = HAL_GetTick();

    while ((s_occupe != 0u) && ((HAL_GetTick() - debut) < delai_ms))
    {
        /* attente active, acceptable seulement à l'initialisation */
    }
}

uint32_t console_nb_perdues(void)
{
    return s_perdues;
}

/*
 * Rappel du HAL, appelé sous interruption USART2 quand le dernier octet est
 * parti. Si votre projet utilise une autre UART en mode interruption, gardez
 * une seule définition de cette fonction et testez huart.
 */
void HAL_UART_TxCpltCallback(UART_HandleTypeDef *huart)
{
    if (huart == &huart2)
    {
        s_occupe = 0u;
    }
}
