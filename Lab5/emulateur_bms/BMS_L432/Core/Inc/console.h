/**
 * @file    console.h
 * @brief   Console série non bloquante sur USART2 (port COM virtuel du ST-Link), sans printf.
 *
 * POURQUOI PAS printf ?
 *   - printf vient de <stdio.h>, interdit par MISRA-C:2012 (règle 21.6) : son
 *     comportement dépend de la chaîne de format, vérifiée seulement à l'exécution.
 *   - Redirigé vers HAL_UART_Transmit, printf est BLOQUANT : une ligne de
 *     100 caractères à 115200 bauds occupe le processeur pendant 8,7 ms, soit
 *     presque une période complète de la boucle de 10 ms.
 *
 * PRINCIPE
 *   On compose une ligne avec les fonctions console_*(), puis console_envoyer()
 *   la confie à l'UART par interruption (HAL_UART_Transmit_IT) et retourne
 *   immédiatement. Deux tampons alternent : pendant que l'UART envoie l'un, on
 *   écrit dans l'autre. Si l'UART n'a pas fini la ligne précédente, la nouvelle
 *   ligne est abandonnée et comptée (console_nb_perdues()) : on préfère perdre
 *   un affichage que retarder la commande du moteur.
 *
 * UTILISATION
 *     console_texte("V = ");
 *     console_decimal1(v_dV);        // 4012 -> "401.2"
 *     console_texte(" V");
 *     console_envoyer();             // ajoute "\r\n" et lance l'envoi
 *
 * CONFIGURATION CUBEMX : USART2 en mode asynchrone, 115200 bauds 8N1,
 *   et « USART2 global interrupt » coché dans l'onglet NVIC.
 *
 * Une seule tâche (ou la seule boucle principale) doit utiliser la console :
 * ces fonctions ne sont pas protégées contre les accès concurrents.
 */
#ifndef CONSOLE_H
#define CONSOLE_H

#include <stdint.h>

/** Taille d'une ligne, "\r\n" compris. Les caractères en trop sont ignorés. */
#define CONSOLE_TAILLE_LIGNE   160u

/** Ajoute une chaîne terminée par '\0'. */
void console_texte(const char texte[]);

/** Ajoute un entier signé en base 10. */
void console_entier(int32_t valeur);

/** Ajoute un entier non signé en base 10. */
void console_naturel(uint32_t valeur);

/** Ajoute une valeur exprimée en dixièmes avec une décimale : -125 -> "-12.5". */
void console_decimal1(int32_t valeur_x10);

/** Ajoute une valeur en hexadécimal sur nb_chiffres chiffres (1 à 8) : 0x6B0, 3 -> "6B0". */
void console_hex(uint32_t valeur, uint8_t nb_chiffres);

/** Termine la ligne par "\r\n" et lance l'envoi. Retourne 1 si envoyée, 0 si abandonnée. */
uint8_t console_envoyer(void);

/** Attend (au plus delai_ms) que l'UART ait fini. À n'utiliser qu'à l'initialisation. */
void console_attendre(uint32_t delai_ms);

/** Nombre de lignes abandonnées parce que l'UART était occupé. */
uint32_t console_nb_perdues(void);

#endif /* CONSOLE_H */
