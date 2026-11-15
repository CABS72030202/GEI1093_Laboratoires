# Lab 3 – Bras mécanique en SUPERLOOP : notes de préparation

## 1. Les normes JPL

Le standard est celui du **Jet Propulsion Laboratory (NASA/JPL)**, souvent résumé par les
**« Power of 10 »** de Gerard Holzmann. But : un code **prévisible, vérifiable et sûr**.

| # | Règle | Où on l'applique dans `robot.c` |
|---|-------|---------------------------------|
| 1 | Flot de contrôle simple : pas de `goto`, pas de récursion | Machine à états; toutes les transitions sont dans une seule fonction, `ProchainEtat()` |
| 2 | Toutes les boucles ont une borne fixe | Lecture SPI ≤ 3 octets, vidage FIFO ≤ 4, timeouts partout (exception justifiée : gel fail-safe) |
| 3 | Pas d'allocation dynamique après l'init | Aucun `malloc`, tout est `static` |
| 4 | Fonctions courtes (≈ 1 page) | Une fonction par état, fonctions utilitaires séparées |
| 5 | Assertions (≥ 2 par fonction en moyenne) | `if (!ROBOT_ASSERT(c)) { return RES_ECHEC; }` : assertion avec action de reprise, comme le recommande la règle (utilisée aux endroits critiques seulement, pas 2 par fonction) |
| 6 | Portée minimale des données | Variables `static` dans le module; seul `g_robot_stats` est exporté |
| 7 | Vérifier les valeurs de retour et valider les paramètres | Retours HAL vérifiés; `Position_EstAtteignable()` avant `acos()` |
| 8 | Usage limité du préprocesseur | Seulement des constantes nommées et une macro d'assertion |
| 9 | Pointeurs limités (un niveau, pas de pointeurs de fonctions) | Pointeurs simples vers des structures `const` |
| 10 | Compiler avec tous les avertissements, zéro avertissement | Vérifié avec `-Wall -Wextra` : aucun avertissement dans nos fichiers |

Autres bonnes pratiques appliquées : types à taille fixe (`uint16_t`…), constantes nommées au lieu de
nombres magiques, état d'erreur fatale « absorbant » qui met le bras au repos.

## 2. Fonctionnement du projet

### Matériel
- **STM32L476RG (contrôleur, notre code)** : génère les 3 PWM des servos, lit les angles par SPI,
  lit le capteur de force (ADC), commande la pince, la DEL rouge et lit le bouton fail-safe.
- **STM32L432KC (simulateur fourni)** : mesure nos PWM (input capture), renvoie les angles par SPI,
  simule le capteur de force (DAC) et les fautes (boutons PA9 et PA10).

| Fonction | Broche L476 | Périphérique |
|----------|-------------|--------------|
| Servo base / a1 / a2 | PA0 / PA1 / PB10 | TIM2 CH1-CH3, PSC 399, ARR 3999 → 20 ms, 4000 points de 5 µs |
| Demande des angles | PA10 → PA11 (L432) | GPIO sortie (impulsion) |
| Réception des angles | PB13 SCK, PC3 MOSI, PB12 NSS | SPI2 esclave, réception seule |
| Capteur de force | PA4 | ADC1 canal 9 |
| Pince | PB5 → PA6 (L432) | GPIO sortie |
| DEL rouge | PA8 | GPIO sortie |
| Bouton fail-safe | PA9 | EXTI (seule interruption) |

### Superloop
`main.c` appelle `Robot_Init()` puis `Robot_SuperloopStep()` en boucle. Chaque itération :
1. exécute l'action de **l'état courant** (jamais d'attente bloquante). L'action retourne un
   résultat (`RES_EN_COURS`, `RES_TERMINE`, `RES_REESSAYER`, `RES_CORRECTION`, `RES_ECHEC`) mais ne
   choisit pas l'état suivant;
2. `ProchainEtat(etat, resultat)` décide de la transition : **toute la séquence est définie à cet
   unique endroit**. Une combinaison imprévue mène à l'erreur fatale;
3. attend la fin de la période fixe de **10 ms** (*timer buffer*). Un dépassement est compté dans
   `depassements_boucle`.

### Cycle (une pièce)
| État | Étape de l'énoncé |
|------|-------------------|
| `CALCUL` | 1. CCR calculés avec `ArmAnglesCCR_centered()` (fonction fournie) |
| `MOUVEMENT` → `STABILISATION` | 2. CCR imposés, DEL rouge allumée, attente de 60 ms (choix de conception, voir questions) |
| `DEMANDE_ANGLES` → `RECEPTION_ANGLES` | 3. Impulsion sur PA10, réception non bloquante des 3 octets (timeout 300 ms, 3 essais) |
| `VERIFICATION` | 4. Comparaison angles mesurés / attendus (tolérance de 10°) |
| `PREHENSION` | 5. Pince fermée |
| `LECTURE_FORCE` | 6. Attente de 150 ms puis lecture ADC, comparaison au seuil |
| `RETOUR` → `RELACHE` | 7. CCR = 1500, DEL éteinte, pince ouverte |
| retour à `CALCUL` | 8. Position suivante : (30, 65, 10) puis (30, −65, 10)… |

### Les trois modes
- **Fail-safe** : le bouton déclenche l'EXTI. `HAL_GPIO_EXTI_Callback()` (dans `main.c`) ne fait
  qu'aiguiller selon la broche et appelle `Robot_FailSafe()` (dans `robot.c`). Cette fonction boucle tant que le bouton est enfoncé :
  la superloop est **gelée**. Les PWM, générées par le matériel, gardent leurs valeurs, donc le bras
  reste immobile. Le SysTick a la même priorité, donc `HAL_GetTick()` est figé : aucun timeout
  n'expire et l'exécution **reprend exactement où elle était**. La DEL LD2 indique le gel.
- **Erreur** : si l'ADC est sous le seuil, `pieces_manquees` augmente et le cycle continue.
- **Fail opérationnel** : si l'écart de la base est > 10°, on recalcule **seulement** le CCR de la
  base (un seul `atan2`), on le réimpose et on relit les angles. Après 3 corrections, arrêt sûr.

### Erreur fatale
Timeout SPI répété, position inatteignable, échec ADC ou base qui ne converge pas → bras au repos,
pince ouverte, DEL rouge qui clignote. Il faut un RESET pour repartir.

### Pièges du simulateur (voir `AnalyseClaude_PIEGES_SIMULATEUR.txt`)
- Calibration de −4 % : au repos, le simulateur renvoie ~79° au lieu de 90°. `Angle_Attendu()`
  reproduit cette calibration (`COMPENSER_CALIB_SIM = 1`), sinon le fail opérationnel se
  déclencherait à chaque cycle.
- Capteur de force à ~0,83 V (≈ 1024 comptes) et non 1,65 V → `SEUIL_FORCE_ADC = 512`.
- `HAL_Delay(100)` avant l'envoi SPI → on lit sans bloquer, avec un timeout.
- Le bouton PA9 de la L432 **bascule** : les pièces restent « manquées » jusqu'au prochain appui.

## 3. Questions probables du professeur

**Pourquoi les états ne choisissent-ils pas eux-mêmes l'état suivant ?**
Pour que la séquence soit lisible et vérifiable à un seul endroit (`ProchainEtat()`), comme un
diagramme d'états. On peut vérifier qu'aucune transition n'est oubliée, et toute combinaison
état/résultat imprévue mène à l'erreur fatale. Ajouter un état ne touche qu'une fonction.

**D'où vient le délai de stabilisation de 60 ms ? Il n'est pas dans l'énoncé.**
C'est un choix de conception. Le simulateur mesure chaque impulsion par input capture : après un
changement de CCR, la nouvelle valeur n'est mesurée qu'à la fin de l'impulsion suivante (jusqu'à
20 ms). Il faut donc au moins une période PWM avant de demander les angles; 60 ms laisse une marge.
Avec un vrai bras, ce délai couvrirait aussi le temps de déplacement des servos.

**Pourquoi une superloop plutôt qu'un RTOS ?**
Simple, déterministe et facile à analyser : l'ordre d'exécution est fixe et le pire temps d'une
itération est mesurable. En revanche, la réactivité est limitée à la période de la boucle et une
tâche lente retarde toutes les autres.

**Pourquoi aucune attente bloquante ?**
Un `HAL_SPI_Receive()` bloquant gèlerait la boucle ≥ 100 ms et masquerait les autres événements.
Chaque état teste une condition et rend la main; le temps est mesuré avec `HAL_GetTick()`.

**À quoi sert le timer buffer ?**
Il rend la période de la boucle constante (10 ms) peu importe l'état exécuté. La marge restante
absorbe les tâches sporadiques et permet de détecter un dépassement.

**Pourquoi le fail-safe est-il la seule interruption ?**
Une personne détectée exige une réaction immédiate, sans attendre la fin d'une itération. Tout le
reste peut attendre au plus une période.

**Pourquoi la boucle du fail-safe n'est-elle pas bornée ? C'est contraire à JPL.**
C'est une exception volontaire et documentée : on ne connaît pas la durée du danger, et la seule
action sûre est de rester figé. La sortie utilise un anti-rebond (lectures stables consécutives).

**Pourquoi `HAL_GPIO_EXTI_Callback` est-il dans `main.c` et non dans `robot.c` ?**
JPL ne l'impose pas. C'est un choix d'architecture : ce callback est un point d'entrée global de la
HAL (fonction « weak », une seule définition possible) qui reçoit toutes les broches EXTI. `main.c`
fait l'aiguillage matériel → module; `robot.c` garde la logique et ne dépend pas de ce mécanisme.
Un autre module pourrait ajouter son interruption sans toucher à `robot.c`.

**Comment reprenez-vous « là où vous étiez » ?**
L'état courant et ses horodatages sont conservés, et `HAL_GetTick()` ne progresse pas pendant le
gel. Au retour de l'interruption, la machine continue avec le même état.

**Comment validez-vous les entrées ?**
`acos(h / 2L)` n'est défini que si h ≤ 2L = 150 mm. `Position_EstAtteignable()` le vérifie avant le
calcul. Les CCR sont aussi bornés entre 1000 et 2000.

**Pourquoi ne recalculer que la base en fail opérationnel ?**
L'énoncé le demande pour alléger le calcul : un seul `atan2` au lieu de `atan2` + `sqrt` + `acos`.
Les `double` sont émulés en logiciel sur le Cortex-M4 (son FPU ne fait que la simple précision).

**Pourquoi lire le registre SPI avec un accès 8 bits ?**
Sur le STM32L4, un accès 16 bits au registre `DR` retirerait 2 octets du FIFO d'un coup.

**Que se passe-t-il si le simulateur ne répond pas ?**
Timeout de 300 ms, 3 nouvelles demandes, puis erreur fatale (bras au repos). Le FIFO est vidé
avant chaque demande pour éviter de lire une vieille réponse.
