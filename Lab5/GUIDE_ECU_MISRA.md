# Guide de l'ECU : version bare-metal (MISRA-C:2012) et version FreeRTOS

Vous écrivez l'ECU de la voiture sur la NUCLEO-L476RG, **deux fois** :

1. **Version A, bare-metal**, conforme aux règles MISRA-C:2012 de la section 4.
2. **Version B, FreeRTOS** (API native), avec **le même code métier** que la version A.

Les émulateurs, le pilote CAN, la console et `can_ids.h` sont fournis (voir `README_ETUDIANTS.md`).
Vous ne modifiez pas le pilote ; vous l'utilisez.

## 1. Exigences fonctionnelles (identiques pour A et B)

| N° | Exigence |
|---|---|
| F1 | Recevoir et décoder **tous** les messages de l'onduleur (0x0A0, 0x0A2, 0x0A5, 0x0A6, 0x0A7, 0x0AA, 0x0AB) et du BMS (0x6B0, 0x6B1). Filtres matériels limités à ces identifiants. |
| F2 | Rejeter une trame dont le DLC n'est pas 8 et compter les trames rejetées. |
| F3 | Envoyer la commande 0x0C0 **toutes les 10 ms**, sans dérive. |
| F4 | Machine à états **ATTENTE → PRÊT → ROULE**, et **FAUTE**. En PRÊT, l'onduleur reçoit l'activation à 0 (levée du verrouillage). |
| F5 | **Demande du pilote** : en PRÊT, un appui court sur B1 fait passer en ROULE seulement si l'onduleur est déverrouillé. En ROULE, un appui court bascule la demande de couple entre 0 et 10 N·m ; un appui long (≥ 1 s) ramène en PRÊT. |
| F6 | **Après une faute, jamais de redémarrage automatique.** La sortie de FAUTE se fait vers PRÊT, seulement quand toutes les causes ont disparu **et** que B1 est relâché ; il faut ensuite un nouvel appui. |
| F7 | Causes de faute : perte de l'onduleur (pas de 0x0AA depuis 100 ms), perte du BMS (pas de 0x6B0 depuis 500 ms), code de faute de l'onduleur non nul, drapeau de faute du BMS, onduleur toujours inactif 300 ms après l'entrée en ROULE. |
| F8 | En FAUTE, PRÊT et ATTENTE : couple = 0 et activation = 0 dans 0x0C0. |
| F9 | **Limite de puissance** : couple ≤ η · V_pack · DCL / max(\|ω\|, ω_min), avec η = 0,9 et ω_min = 50 rad/s. DCL = 0 donne un couple nul. |
| F10 | Affichage sur la console (sans `printf`) de l'état ECU, de l'onduleur, du BMS et du bus, au moins toutes les 500 ms, sans jamais retarder la commande. |
| F11 | Compteurs de santé : cycles manqués (dépassement de 10 ms), débordements de la file de réception. |
| F12 | DEL LD2 : allumée en ROULE, clignotante en FAUTE, éteinte sinon. |

## 2. Architecture imposée : séparer la logique du matériel

```
ecu_donnees.h      structures : image du bus (dernière valeur de chaque signal + horodatage)
ecu_decodage.c/.h  decodage_trame(bus, id, données, dlc, t_ms)     PUR : ni HAL ni RTOS
ecu_commande.c/.h  commande_pas(cmd, bus, bouton, t_ms)            PUR
                   commande_encoder(cmd, trame[8])                  PUR
ecu_affichage.c/.h une ligne de console par appel
app_ecu.c          version A : interruptions, minuterie, boucle
app_ecu_rtos.c     version B : tâches, file, mutex
```

**Pur** veut dire : pas d'appel au HAL, à FreeRTOS ni aux variables globales ; tout passe
par les paramètres. Ces modules se **testent sans le bus** (section 5), et sont
repris **sans modification** dans la version B. C'est un critère d'évaluation.

## 3. Les deux versions

### Version A : bare-metal

- **TIM7 à 100 Hz** (Prescaler 7999, Period 99 avec 80 MHz ; *TIM7 global interrupt* coché).
  L'interruption incrémente un compteur ; la boucle exécute un cycle quand le compteur a
  changé, et compte un **retard** si plus d'un tick s'est écoulé.
- **Réception** : `app_can_reception()` (sous IT) copie la trame dans une **file circulaire**
  (un seul producteur : l'IT, un seul consommateur : la boucle). Le décodage se fait dans la
  boucle, jamais dans l'interruption.
- Aucune attente active dans la boucle (pas de `HAL_Delay`, pas d'UART bloquante).

### Version B : FreeRTOS (API native)

CubeMX ajoute le noyau (interface CMSIS_V2, *Timebase Source* = TIM6) ; votre code utilise
seulement `xTaskCreate`, `vTaskDelayUntil`, `xQueueSendFromISR`, `xQueueReceive`,
`xSemaphoreCreateMutex`, etc.

| Tâche | Déclenchement | Priorité | Rôle |
|---|---|---|---|
| réception | file de trames (bloquante) | la plus haute | décodage sous mutex |
| commande | `vTaskDelayUntil`, 10 ms | moyenne | machine à états, 0x0C0 |
| affichage | `vTaskDelayUntil`, 100 ms | la plus basse | copie sous mutex, puis console hors mutex |

Contraintes :

- les interruptions qui appellent une fonction `...FromISR` (CAN1 RX0) ont une **priorité numérique ≥ 5** ;
- attente **bornée** sur le mutex, avec une commande sûre (couple 0, activation 0) en cas d'échec ;
- le CAN démarre **après** la création de la file (sinon une IT utiliserait une file nulle) ;
- vérifier chaque `xTaskCreate` (comparer à `pdPASS`) ;
- afficher la **marge de pile** de chaque tâche (`uxTaskGetStackHighWaterMark`) et le tas minimal.

## 4. Lignes directrices MISRA-C:2012 du projet

MISRA-C:2012 (avec ses amendements) est la norme de codage C de l'automobile. Le texte des
règles est protégé : procurez-vous le document par la bibliothèque. Le tableau ci-dessous
**résume avec nos mots** les règles retenues pour le projet. *Obligatoire* : non négociable.
*Requise* : à suivre ; le code généré par CubeMX, le HAL et FreeRTOS n'est pas concerné.
*Conseillée* : à suivre sauf bonne raison.

### 4.1 Types et constantes

| Règle | Catégorie | En résumé | Exemple |
|---|---|---|---|
| Dir 4.6 | conseillée | Types à taille explicite (`uint8_t`, `int16_t`, `uint32_t`), pas `int`, `short`, `long`. | `uint16_t dcl_A;` |
| 7.2 | requise | Suffixe `u` sur toute constante non signée. | `0x0C0u`, `10u` |
| 10.1, 10.3, 10.4 | requises | Pas de mélange implicite signé / non signé ou entier / flottant ; pas d'affectation vers un type plus étroit sans conversion explicite. | `d[4] = (uint8_t)(v & 0xFFu);` |
| 10.8 | requise | Ne pas convertir le résultat d'une expression composée vers un type plus large ; convertir les opérandes. | `(uint32_t)a * (uint32_t)b` |
| 12.2 | requise | Le décalage doit être plus petit que la largeur du type. | `(uint32_t)d[3] << 24u` |

### 4.2 Pointeurs et tableaux

| Règle | Catégorie | En résumé | Exemple |
|---|---|---|---|
| 11.3 | requise | Pas de conversion entre pointeurs vers des types différents. | interdit : `*(int16_t *)&d[2]` ; utiliser `can_get_i16(&d[2])` |
| 8.13 | conseillée | Un pointeur qui ne sert qu'à lire est `const`. | `const DonneesBus *bus` |
| 18.1 | requise | Ne jamais lire hors du tableau : vérifier le DLC et les indices avant. | `if (dlc == 8u) { ... }` |
| 17.5 | conseillée | Un paramètre tableau a la taille attendue. | `void encoder(uint8_t trame[8])` |

### 4.3 Contrôle du déroulement

| Règle | Catégorie | En résumé |
|---|---|---|
| 14.4 | requise | Une condition est un vrai booléen : `if (x != 0u)`, pas `if (x)`. |
| 15.1 | conseillée | Pas de `goto`. |
| 15.5 | conseillée | Un seul `return`, à la fin de la fonction. |
| 15.6 | requise | Accolades autour de tout corps de `if`, `else`, `for`, `while`, même d'une ligne. |
| 15.7 | requise | Une chaîne `if ... else if` se termine par un `else` (vide et commenté au besoin). |
| 16.3, 16.4 | requises | Chaque `case` d'un `switch` se termine par `break` ; un `default` est toujours présent. |
| 13.5 | requise | Pas d'effet de bord (appel qui modifie un état, `++`) à droite de `&&` ou `\|\|`. |
| 12.1 | conseillée | Parenthèses explicites : `(a & 0x01u) != 0u`. |
| 17.2 | requise | Pas de récursivité. |
| 17.7 | requise | Une valeur de retour est utilisée, ou ignorée explicitement par `(void)`. |
| 2.7 | conseillée | Un paramètre inutilisé est marqué `(void)param;`. |

### 4.4 Portée, déclarations, préprocesseur

| Règle | Catégorie | En résumé |
|---|---|---|
| 8.2, 8.4 | requises | Prototypes complets, avec le nom des paramètres ; déclaration visible avant la définition. |
| 8.7, 8.8 | conseillée / requise | Ce qui n'est pas utilisé hors du fichier est `static`. |
| 8.9 | conseillée | Une donnée utilisée par une seule fonction y est déclarée. |
| 9.1 | obligatoire | Une variable automatique est initialisée avant d'être lue. |
| 5.3 | requise | Un nom local ne masque pas un nom global. |
| Dir 4.9 | conseillée | Fonction (éventuellement `static inline`) plutôt que macro-fonction. |
| Dir 4.10 | requise | Garde d'inclusion dans chaque `.h`. |
| Dir 4.4 | conseillée | Pas de code mis en commentaire. |

### 4.5 Bibliothèque et ressources

| Règle | Catégorie | En résumé |
|---|---|---|
| 21.6 | requise | Pas de `<stdio.h>` : pas de `printf`. Utiliser `console.h`. |
| 21.3, Dir 4.12 | requises | Pas d'allocation dynamique (`malloc`, `free`). |
| Dir 4.7 | requise | Tester les codes de retour (`HAL_OK`, `pdPASS`). |
| Dir 4.1 | requise | Éviter les erreurs à l'exécution : division par zéro, débordement, saturation avant conversion `float` → entier. |

### 4.6 Règles propres au projet (en plus de MISRA)

- Toute donnée écrite sous interruption et lue ailleurs est `volatile` **et** copiée en
  section critique si elle fait plus d'un mot.
- Aucune attente active ni appel bloquant dans la boucle ou dans une tâche périodique.
- Aucune trame décodée dans une interruption.
- Les valeurs restent en entiers à l'échelle du message (`_dNm`, `_dV`...) jusqu'au calcul.
- Les seuils, périodes et délais sont des constantes nommées (`#define` en majuscules), jamais
  des nombres magiques.

## 5. Vérification

**Compilation** : ajouter `-Wall -Wextra -Wconversion -Wsign-conversion` aux options du
compilateur (*Properties > C/C++ Build > Settings > MCU GCC Compiler > Miscellaneous*).
Zéro avertissement dans vos fichiers.

**Tests unitaires sur la carte** : un fichier `test_ecu.c` dont la suite de tests s'exécute au
démarrage, avant la boucle principale. Elle appelle `decodage_trame()` et `commande_pas()`
avec des trames fabriquées, affiche le résultat de chaque test à la console et vérifie au minimum :

1. décodage d'une trame de chaque message, y compris une valeur négative ;
2. rejet d'un identifiant inconnu et d'un DLC incorrect ;
3. ATTENTE → PRÊT → ROULE ;
4. faute de l'onduleur avec B1 maintenu : on reste en FAUTE ; B1 relâché : PRÊT, **pas** ROULE ;
5. perte du BMS en ROULE → FAUTE ;
6. limite de puissance : 300 V, DCL = 10 A, 4775 tr/min → 5,4 N·m ;
7. appui long en ROULE → PRÊT.

**Essais sur le banc** : la section 6 de `README_ETUDIANTS.md`, avec captures de la console.

## 6. Livrables

Aucun rapport n'est demandé. À la validation, présentez :

1. les deux projets STM32CubeIDE (A et B), compilables sans avertissement ;
2. la sortie de `test_ecu.c` à la console ;
3. le tableau de validation de l'énoncé et le tableau des priorités et des piles de la version B.

## 7. Grille d'évaluation

| Critère | Points |
|---|---|
| F1–F3 : décodage complet, filtres, période de 10 ms sans dérive | 15 |
| F4–F8 : machine à états, verrouillage, pas de redémarrage automatique | 20 |
| F9 : limite de puissance | 10 |
| Séparation logique / matériel ; modules purs réutilisés tels quels en B | 10 |
| Version A : TIM7, file RX sans verrou, détection des retards | 10 |
| Version B : tâches, priorités justifiées, mutex, `...FromISR`, marges de pile | 15 |
| MISRA : lignes directrices appliquées ; zéro avertissement `-Wconversion` | 10 |
| Tests unitaires sur la carte | 5 |
| Oral : explication du pilote CAN et des émulateurs fournis | 5 |
| **Total** | **100** |

## 8. Questions types à l'oral sur votre ECU

1. Pourquoi décoder hors de l'interruption ? Que se passerait-il si on décodait dedans ?
2. Votre file RX n'a pas de verrou : pourquoi est-ce correct ? Dans quel cas cela deviendrait faux ?
3. À quoi sert `__DMB()` dans la file ?
4. Comment détectez-vous un cycle de 10 ms manqué dans chaque version ?
5. Pourquoi la tâche de réception a-t-elle la priorité la plus haute ?
6. Qu'est-ce qu'une inversion de priorité ? Comment le mutex l'évite-t-il ?
7. Pourquoi une IT de priorité 2 ne peut-elle pas appeler `xQueueSendFromISR` ?
8. Pourquoi ne pas tenir le mutex pendant l'affichage ?
9. Montrez l'endroit où l'ECU empêche le redémarrage automatique après une faute.
10. Pourquoi l'onduleur refuse-t-il de s'activer si l'ECU envoie l'activation à 1 dès le démarrage ?
11. Quelle règle MISRA interdit `if (fautes)` ? Réécrivez la ligne.
