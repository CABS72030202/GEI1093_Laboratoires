# Banc CAN Formula SAE : émulateurs de l'onduleur et du BMS

Ce paquet contient tout ce qu'il faut pour faire tourner le **banc d'essai CAN** :
deux cartes NUCLEO-L432KC qui se comportent comme le drive (onduleur) et le BMS de la voiture,
reliées par un bus CAN à **votre ECU** (NUCLEO-L476RG).

Les émulateurs et le pilote CAN vous sont **fournis**. Vous devez quand même les
**comprendre et pouvoir les expliquer** : des questions à l'oral porteront sur ce code
(section 8). L'ECU est **à écrire par vous** ; voir `GUIDE_ECU_MISRA.md`.

## 1. Contenu

| Dossier / fichier | Rôle | Va dans |
|---|---|---|
| `commun/can_ids.h` | dictionnaire CAN : identifiants, formats, unités, encodage little-endian | les 3 projets, `Core/Inc` |
| `commun/can_bus.h`, `can_bus.c` | pilote CAN : filtres, réception par IT, file d'émission, diagnostic ESR | les 3 projets |
| `commun/console.h`, `console.c` | console série non bloquante, sans `printf` | les 3 projets |
| `commun/section_critique.h` | masquage des interruptions pour copier des données partagées | les 3 projets |
| `commun/app.h` | interface `app_init` / `app_boucle` / `app_can_reception` | les 3 projets |
| `emulateur_onduleur/app_onduleur.c` | onduleur + moteur (modèle mécanique, électrique, thermique) | L432KC n° 1 |
| `emulateur_bms/app_bms.c` | BMS + pack (SOC, tension, température, DCL/CCL, fautes) | L432KC n° 2 |

Les `.h` vont dans `Core/Inc`, les `.c` dans `Core/Src`. Chaque projet contient les fichiers
communs et **un seul** fichier `app_*.c`.

## 2. Ce que font les émulateurs

```
           0x0C0 commande (10 ms)                 0x0A5 vitesse, 0x0A6 courants,
   ECU  ------------------------------->  OND     0x0A7 tensions, 0x0AA états,
  (vous) <-------------------------------  (L432)  0x0AB fautes (10 ms) ; 0x0A0, 0x0A2 temp. (100 ms)
    ^                                      |  ^
    |      0x6B0 pack, 0x6B1 cellules      |  | 0x6B0 (tension du pack)
    +--------------------------------------+--+
                                           |  0x0A6 (courant CC)
                                           v
                                          BMS (L432)
```

Les deux émulateurs sont **couplés par le bus** :

1. L'ECU demande un couple ; l'onduleur accélère le moteur (J dω/dt = T − bω).
2. L'onduleur calcule la puissance consommée et publie le **courant CC** (0x0A6).
3. Le BMS lit ce courant, intègre son **état de charge**, calcule la **chute de tension**
   et l'**échauffement** du pack, et réduit sa **DCL** à bas SOC ou à chaud.
4. L'onduleur lit la tension du pack (0x6B0) : un pack déchargé limite la vitesse maximale.
5. L'ECU doit limiter son couple pour respecter la DCL : T ≤ η·V·DCL/ω.

Ordres de grandeur (couple de 10 N·m) : environ 4 775 tr/min en régime permanent
(constante de temps de 2,5 s), 13 à 14 A sous environ 380 V, SOC de 100 % à 5 % en
2 à 3 min (capacité volontairement réduite pour le banc).

**Entrée FAUTE** (D3 reliée à GND) :

- sur l'onduleur : faute matérielle, l'onduleur se désactive et se reverrouille ;
- sur le BMS : faute externe, DCL = 0. **Maintenue plus de 3 s : le pack est « rechargé » à 100 %.**

## 3. Création des trois projets (STM32CubeIDE)

1. *File > New > STM32 Project*, onglet **Board Selector** : NUCLEO-L476RG ou NUCLEO-L432KC.
   Répondre **Yes** à « Initialize all peripherals with their default Mode ».
2. **Clock Configuration : HCLK = 80 MHz et APB1 = 80 MHz sur CHAQUE carte.**
   Une carte à 32 MHz avec les mêmes réglages CAN tourne à 200 kbit/s et pollue tout le bus.
3. **Connectivity > CAN1** : *Activated*.
   - L476RG : PB8 = CAN1_RX, PB9 = CAN1_TX (cliquer sur les broches si CubeMX propose PA11/PA12).
   - L432KC : PA11 = CAN1_RX (D10), PA12 = CAN1_TX (D2).
4. Paramètres de CAN1, identiques sur les trois cartes :

   | Débit | Prescaler | Bit Segment 1 | Bit Segment 2 | SJW |
   |---|---|---|---|---|
   | 500 kbit/s | 10 | 13 Times | 2 Times | 1 Time |

   *Automatic Bus-Off Management* = Enable, *Automatic Retransmission* = Enable,
   *Transmit Fifo Priority* = Disable, **Operating Mode = Normal**
   (le mode *Loopback combined with Silent* ne sert qu'à tester une carte seule).
5. **NVIC** : cocher **CAN1 RX0 interrupt**, **CAN1 TX interrupt** et **USART2 global interrupt**.
   Sans l'interruption TX, la file d'émission ne se vide jamais ; sans celle de l'USART2,
   la console n'affiche qu'une ligne.
6. **Émulateurs (L432KC)** : PB0 (D3) en *GPIO_Input*, *Pull-up*, étiquette **FAUTE**.
7. USART2 : configuration par défaut (115200 bauds, 8N1, port COM virtuel du ST-Link).
8. Générer le code, copier les fichiers, puis ajouter dans `main.c`, **uniquement dans les zones USER CODE** :

```c
/* USER CODE BEGIN Includes */
#include "app.h"
/* USER CODE END Includes */

  /* USER CODE BEGIN 2 */
  app_init();
  /* USER CODE END 2 */

  /* USER CODE BEGIN 3 */
  app_boucle();
  /* USER CODE END 3 */
```

Hors de ces zones, CubeMX efface vos lignes à la prochaine génération.

## 4. Câblage (Adafruit CAN Pal)

| Nucleo | CAN Pal | Remarque |
|---|---|---|
| 3V3 | VCC | le TJA1051 de la CAN Pal accepte 3,3 V |
| GND | GND | **masse commune** à toutes les cartes |
| CAN1_TX | TX | pas de croisement : TX va à TX |
| CAN1_RX | RX | |
| GND | SLNT | SLNT flottant ou à 1 = transceiver muet |

Le bus relie les borniers verts (CAN H, GND au milieu, CAN L) des trois modules en ligne.
**Terminaison** : commutateur *Termination* à ON sur les **deux modules des extrémités**,
OFF au milieu. **Vérification obligatoire, alimentation coupée : 60 Ω environ entre H et L.**
120 Ω = une seule terminaison ; plusieurs kΩ = aucune (erreurs de bourrage garanties).

## 5. Débogage des trois cartes dans une seule instance de STM32CubeIDE

Chaque configuration de débogage (*Debug Configurations > Debugger*) doit avoir :

- le **numéro de série** de son ST-Link (*ST-LINK S/N*, bouton *Scan*), vérifié dans la
  console (« Board: NUCLEO-L432KC » ou « NUCLEO-L476RG ») ;
- un **port GDB différent** (par exemple 61234, 61244, 61254).

Sinon, le code d'une carte est flashé sur une autre. Les compteurs d'erreurs se lisent
dans la vue **SFRs** (CAN1 > ESR) ou dans *Live Expressions*.

## 6. Mise en service pas à pas

1. **Une carte, mode Silent Loopback** : elle reçoit ses propres trames (`rx` augmente).
2. **Une carte, mode Normal** : `err ACK` et TEC qui monte jusqu'à 128 (error passive).
   Normal : personne n'acquitte. Les trames restent dans les boîtes, la file se remplit,
   `rejets` augmente.
3. **Onduleur + BMS** : les deux consoles affichent `err ok`, TEC = REC = 0. Le BMS voit
   `I 0.0 A` ; l'onduleur affiche `ATTENTE` (aucune commande reçue).
4. **Avec l'ECU** : l'onduleur passe en `PRET`, puis `MOTEUR` quand l'ECU l'active.
   La DEL verte de chaque émulateur clignote (2 Hz) quand il reçoit ses trames.
5. **D3 à GND sur l'onduleur** : `FAUTE`, fautes = 0x00000100. L'ECU doit couper le couple
   et exiger un **nouvel appui du pilote** après la disparition de la faute.
6. **Débrancher un émulateur** : l'ECU doit détecter la perte (≤ 100 ms pour l'onduleur,
   ≤ 500 ms pour le BMS) et passer en faute.
7. **Rouler jusqu'à 20 % de SOC** : la DCL baisse ; l'ECU doit réduire son couple.

## 7. Dépannage

| Symptôme | Cause probable |
|---|---|
| `err ACK`, TEC qui monte | carte seule, TX/RX inversés, SLNT non relié à GND, débits différents |
| `err bourrage` ou `forme` | terminaisons absentes (mesurer 60 Ω), APB1 différent d'une carte à l'autre |
| `rx` reste à 0 sans erreur | identifiant absent des filtres, interruption CAN1 RX0 non cochée |
| `rejets` augmente, `fileMax` = 16 | interruption CAN1 TX non cochée, ou personne n'acquitte |
| une seule ligne à la console | interruption USART2 non cochée |
| `BUS-OFF` | court-circuit H-L, transceiver non alimenté |
| rien ne se passe | `app_init()` / `app_boucle()` absents de `main.c` ou hors des zones USER CODE |
| code d'une carte sur une autre | même S/N de ST-Link dans deux configurations de débogage |

## 8. Ce que vous devez savoir expliquer

Le code fourni est commenté pour être lu. À l'oral, vous devez pouvoir répondre à
des questions comme celles-ci, **en montrant les lignes concernées** :

**Bus et contrôleur**

1. Comment le débit de 500 kbit/s est-il obtenu à partir de 80 MHz ? Où est le point d'échantillonnage ?
2. Que se passe-t-il si une carte est à 32 MHz et les autres à 80 MHz ?
3. Pourquoi faut-il deux résistances de 120 Ω, et pourquoi mesure-t-on 60 Ω ?
4. Qui gagne l'arbitrage entre 0x0A5 et 0x0C0 ? Pourquoi ?
5. Que signifient TEC, REC, error passive et bus-off ? Quand une carte seule atteint-elle TEC = 128 ?

**Pilote `can_bus.c`**

6. Un filtre est-il une priorité ? Que fait un filtre en mode liste 16 bits ? Pourquoi `id << 5` ?
7. Combien d'identifiants tient un banc de filtres en mode liste 16 bits ?
8. Pourquoi une file d'émission logicielle ? Que se passe-t-il sans elle quand l'onduleur envoie 5 trames d'un coup ?
9. Pourquoi `can_bus_envoyer()` masque-t-elle les interruptions, et pas `vider_file()` ?
10. Pourquoi `app_can_reception()` doit-elle rester courte ? Que se passe-t-il si la FIFO matérielle (3 trames) déborde ?

**Données et concurrence**

11. Pourquoi les variables écrites sous interruption sont-elles `volatile` ? Que ne garantit PAS `volatile` ?
12. Dans `app_onduleur.c`, pourquoi `lire_entrees()` copie-t-elle la commande en section critique ?
13. Pourquoi lire les octets avec `can_get_i16()` plutôt qu'avec `*(int16_t *)&d[2]` ?
14. Pourquoi sature-t-on (`can_sat_i16`) avant de convertir un `float` en entier ?

**Console**

15. Pourquoi pas de `printf` ? Combien de temps prend une ligne de 100 caractères à 115200 bauds ?
16. Comment fonctionne le double tampon ? Pourquoi une ligne peut-elle être « perdue » ?

**Modèles**

17. Écrire l'équation mécanique de l'onduleur et calculer la vitesse en régime permanent pour 10 N·m.
18. Comment le courant CC est-il calculé ? Pourquoi dépend-il de la tension du BMS ?
19. Comment le BMS calcule-t-il son SOC ? Quelle est l'erreur de cette méthode sur une vraie voiture ?
20. Que fait le verrouillage d'activation de l'onduleur, et quelle séquence l'ECU doit-elle envoyer pour le lever ?
