<!--
=====================================================================
  COMMENT REMPLIR CE FICHIER
=====================================================================
- Écrivez dans VOTRE section (voir « Responsable » sous chaque titre).
- Les blocs de consignes comme celui-ci n'apparaissent pas dans le
  PDF. Laissez-les en place.
- Ne changez pas les titres (#, ##). Vous pouvez ajouter des ###.
- Markdown simple : **gras**, *italique*, listes avec « - », tableaux.
- Image : déposez le fichier dans rapport/fig/ puis écrivez
      ![Légende de la figure](fig/nom-du-fichier.png)
- Équation : $\omega_L$ dans une phrase, ou sur sa propre ligne :
      $$T_e = k_t \, i_a$$
- Code : court extrait seulement (le code complet va en annexe) :
      ```c
      ...
      ```
- Valeur inconnue pour l'instant : écrivez [À COMPLÉTER].
- Ne touchez pas à rapport-mise-en-page.qmd.
=====================================================================
-->

# Introduction

<!--
Responsable : Sébastien Cabana
Court (1/2 page) : contexte, objectif (simulation temps réel d'un moteur CC
alimenté par un buck sur le Zynq UltraScale+ de la ZUBoard 1CG), et
répartition des modèles : électronique sur le FPGA (200 ns), mécanique
sur l'A53 (10 µs), contrôle sur le R5 + MLI sur le FPGA (20 kHz).
-->

# Description des étapes

## Architecture générale

<!--
Responsable : Sokhna Falo Lo
- Figure : schéma des unités de calcul (FPGA, A53, R5 contrôle, R5 FreeRTOS,
  PC) avec les données échangées et le pas de calcul de chacune.
- Un paragraphe qui explique la figure.
-->

![Architecture du système : unités de calcul, données échangées et pas de calcul](fig/architecture-partie2.png)

Le FPGA contient le modèle électronique (pas de 200 ns), le générateur MLI (20 kHz) et le bloc `sync_core`, qui sert de base de temps commune. Toutes les 10 µs, `sync_core` fige les courants et la tension du modèle, puis envoie une interruption à l'A53 et au R5 n° 1. L'A53 calcule le modèle mécanique à chaque pas et renvoie $\omega_m$ et $\omega_L$ au FPGA. Le R5 n° 1 calcule le contrôle en cascade une fois toutes les 50 µs et renvoie le rapport cyclique à la MLI. Ces échanges passent par des registres AXI-Lite de `sync_core`. Les échanges entre processeurs passent par une mémoire partagée en OCM : le R5 n° 1 y dépose les échantillons $\{pas, i_a, \omega_m, \omega_L\}$, que le R5 n° 0 (FreeRTOS et lwIP) décime et envoie au PC en UDP. En sens inverse, les consignes du PC ($\omega_{ref}$, $T_L$) sont écrites dans l'OCM par le R5 n° 0, puis lues par le R5 n° 1 et l'A53.

Le contrôle tourne sur le R5 n° 1, et FreeRTOS avec lwIP sur le R5 n° 0. Ce choix garde intact le projet d'exemple du cours, qui utilise déjà le R5 n° 0 pour lwIP.

## Modèle d'électronique de puissance (FPGA)

<!--
Responsable : Yohan Lefebvre
- Fonctionnement : modèle résistif des interrupteurs, 3 variables d'état
  (iL, vC, ia), 4 jeux de matrices, commutation naturelle de la diode.
- Structure des calculs : équation d'état discrète, discrétisation avec
  Matrix_GEN.m (c2d, pas de 200 ns), format des nombres (virgule fixe ?).
- Implémentation : blocs/IP, ressources utilisées, timing atteint.
-->

## Modèle mécanique (ARM Cortex-A53)

<!--
Responsable : Yohan Lefebvre
- Fonctionnement : modèle à deux masses (Jm, JL, Ks), variables d'état
  ωm, ωL, θs ; Te = kt·ia ; couple résistif de base de 5 N·m.
- Structure des calculs : discrétisation avec Matrix_mec.m (pas de 10 µs).
- Implémentation : bare-metal, code (Embedded Coder ou à la main),
  déclenchement de chaque pas.
-->

## Modèle de contrôle (ARM Cortex-R5 et MLI sur FPGA)

<!--
Responsable : Yohan Lefebvre
- Fonctionnement : cascade boucle de vitesse / boucle de courant, MLI 20 kHz.
- Structure des calculs : PI discrets, réglage (Tune…), saturation de
  l'intégrateur à 0, période de chaque boucle.
- Implémentation : R5 en mode split, bare-metal ou FreeRTOS, MLI sur FPGA.
- Justifier le pas retenu par rapport à la période MLI de 50 µs.
-->

## Communication et synchronisation

<!--
Responsable : Sokhna Falo Lo
- Échanges : FPGA → R5/A53 (courants), A53 → R5/FPGA (vitesses),
  R5 → FPGA (rapport cyclique), R5 → A53 (consignes, paramètres).
- Mécanisme retenu (DMA, mémoire partagée, interruptions…) et comment
  le FPGA sert de base de temps commune.
-->

### Base de temps commune

Le bloc `sync_core` (Verilog, horloge PL de 100 MHz) compte 1000 cycles, puis déclenche un nouveau pas de 10 µs. À ce même front d'horloge :

1. le numéro du pas (`STEP_CNT`) augmente de 1, et la valeur d'un compteur libre de 64 bits (résolution 10 ns) est copiée dans `TICK_TIME` ;
2. $i_a$, $i_L$ et $v_C$ sont figés dans les registres `IA`, `IL` et `VC` ;
3. une impulsion de 160 ns est envoyée sur `pl_ps_irq0[0]` (interruption 121, front montant), reçue à la fois par le GIC de l'A53 et par celui du R5.

L'horloge du FPGA n'a pas de gigue logicielle, et un seul signal réveille l'A53 et le R5 au même instant. Grâce aux valeurs figées, les deux processeurs lisent exactement le même courant pendant tout le pas, même si le modèle électronique continue de tourner à 200 ns. Le R5 utilise la vitesse $\omega_L$ calculée par l'A53 au pas précédent : ce retard d'un pas (10 µs) est fixe, donc déterministe, et très court devant la constante de temps mécanique.

### Échanges à chaque pas : registres AXI-Lite

`sync_core` est relié au port M_AXI_HPM0_FPD, sur l'interconnect qui relie déjà le DMA de l'exemple, à l'adresse `0xA0010000`.

| Offset | Registre | Écrit par | Lu par | Contenu |
|:--|:--|:--|:--|:--|
| 0x00 | CTRL | R5 n° 1 | – | bit 0 : démarrage des pas ; bit 1 : mode TEST |
| 0x04 | PERIOD | R5 n° 1 | FPGA | cycles par pas (1000 à 100 MHz = 10 µs) |
| 0x08 | STEP_CNT | FPGA | A53, R5 | numéro du pas courant |
| 0x0C / 0x10 | TIME_LO / TIME_HI | FPGA | A53, R5 | compteur libre de 64 bits, résolution 10 ns |
| 0x14 | TICK_TIME | FPGA | A53, R5 | valeur du compteur au début du pas |
| 0x20 / 0x24 / 0x28 | IA / IL / VC | FPGA (figés au début du pas) | A53, R5 | $i_a$, $i_L$, $v_C$ en float32 |
| 0x30 / 0x34 | WM / WL | A53 | FPGA, R5 | $\omega_m$ et $\omega_L$ en float32 |
| 0x38 | DUTY | R5 n° 1 | FPGA (MLI) | rapport cyclique, entier de 0 à 5000 (0 à 100 % de 50 µs) |

Des registres directs ont été préférés au DMA pour ces échanges : il n'y a que quelques mots de 32 bits par pas, et un accès direct coûte de 250 à 400 ns, alors qu'une transaction DMA demande une configuration et une interruption de fin.

### Échanges entre processeurs : mémoire partagée en OCM

64 Ko d'OCM (`0xFFFC0000`) sont déclarés non cachés sur tous les cœurs (`Xil_SetTlbAttributes` sur l'A53, `Xil_SetMPURegion` sur les R5), ce qui évite les incohérences de cache.

| Donnée | Écrit par | Lu par | Mécanisme |
|:--|:--|:--|:--|
| Consignes $\omega_{ref}$ [rad/s] et $T_L$ [N·m] | R5 n° 0 (reçues du PC) | R5 n° 1, A53 | seqlock : un compteur impair pendant l'écriture évite de lire une consigne à moitié écrite |
| Échantillons $\{pas, i_a, \omega_m, \omega_L\}$ | R5 n° 1 (à chaque pas) | R5 n° 0 | file circulaire de 2048 entrées (20,48 ms), un seul producteur et un seul consommateur, sans verrou |
| Statistiques de temps | A53, R5 n° 1 | A53 (affichage) | compteurs par cœur : latence min/moy/max, exécution max, pas manqués |

Une barrière mémoire (`dmb`) sépare l'écriture des données de la mise à jour des index, pour que l'autre cœur ne lise jamais une entrée incomplète. Le couple résistif vaut 5 N·m au démarrage, comme l'exige l'énoncé.

### Démarrage

Le R5 n° 1 dirige le démarrage : il initialise la mémoire partagée, configure son interruption, attend 100 ms que l'A53 soit prêt, puis met à 1 le bit EN de `CTRL`. L'A53 attend que la mémoire partagée soit initialisée avant d'activer son interruption.

### Validation de la communication sur la carte

Avec le bit TEST de `CTRL` à 1, le FPGA place le numéro du pas dans `IA`, et renvoie dans `VC` et `IL` les valeurs de `WM` et `DUTY` écrites au pas précédent. À chaque pas, chaque cœur vérifie que `IA` vaut le numéro du pas, que l'écho vaut le numéro du pas précédent, et que `STEP_CNT` n'a sauté aucune valeur. Le bloc `sync_core` a d'abord été validé en simulation (`tb_sync_core.v`, Icarus Verilog).

| Mesure sur la carte, régime permanent (36 s) | A53 | R5 n° 1 |
|:--|:--:|:--:|
| Pas traités | 3 621 529 | 3 623 028 |
| Cadence mesurée | 100 000 pas/s | 100 000 pas/s |
| Erreurs de vérification | 1, au moment de la remise à zéro | 0 |
| Pas manqués | 509, au moment de la remise à zéro | 0 |
| Dépassements (calcul plus long que 10 µs) | 0 | 0 |

Les 509 pas manqués et l'erreur de l'A53 datent tous de la remise à zéro des statistiques : le débogueur suspend brièvement l'A53 pour écrire en mémoire. Aucun nouveau pas manqué n'apparaît ensuite. Lors d'un premier essai de 25 minutes (149,7 millions de pas), le compteur de l'A53 est aussi resté constant après le démarrage.

## Acquisition et communication Ethernet (ARM-R5, FreeRTOS et lwIP)

<!--
Responsable : Walid Ben Yahia
- Tampon circulaire : taille, données stockées, gestion du débordement.
- lwIP : protocole (TCP/UDP), format des paquets, facteur de décimation.
-->

## Interface graphique Python

<!--
Responsable : Sébastien Cabana
- Connexion au SoC, affichage en temps réel des courants et des vitesses.
- Modification de la consigne de vitesse et du couple résistif.
- Capture d'écran de l'interface.
-->

# Validation

<!--
Responsable : Yohan Lefebvre
Comparer le SoC au modèle Simulink hors ligne : superposer ia(t) et ωL(t).
Préciser les conditions : valeur de la consigne, du couple, durée,
décimation des données du SoC.
-->

## Échelon de consigne de vitesse

<!-- Figure(s) : ia(t) et ωL(t), SoC et Simulink superposés. -->

## Échelon de couple résistif

<!-- Figure(s) : ia(t) et ωL(t), SoC et Simulink superposés. -->

## Analyse des écarts

<!-- Écarts observés (amplitude, retard, oscillations) et leurs causes. -->

# Budget temporel

<!-- Responsable : Sokhna Falo Lo -->

## Méthode de mesure

<!--
Comment chaque temps a été mesuré (timer global, compteur du FPGA, ILA,
GPIO + oscilloscope…), nombre de mesures, comment le pire cas est obtenu.
-->

Tous les temps sont mesurés avec le compteur libre de 64 bits de `sync_core` (100 MHz, résolution 10 ns). L'A53 et le R5 lisent ce même compteur, donc leurs mesures sont directement comparables.

| Mesure | Méthode |
|:--|:--|
| Latence d'interruption | `TIME_LO` lu à l'entrée de l'interruption − `TICK_TIME` (instant du début du pas) |
| Temps d'exécution | `TIME_LO` en fin d'interruption − `TIME_LO` à l'entrée |
| Latence d'un accès AXI | écart entre deux lectures consécutives de `TIME_LO`, minimum sur 1000 essais |
| Pas manqués, dépassements | saut de `STEP_CNT` entre deux interruptions ; `STEP_CNT` modifié avant la fin de l'interruption |

Chaque cœur met à jour ses statistiques à chaque pas (minimum, moyenne, maximum) dans la mémoire partagée, et l'A53 les affiche une fois par seconde. Le pire cas est le maximum observé sur toute la durée de la mesure. Les statistiques sont remises à zéro après le démarrage (base de temps arrêtée pendant l'opération), pour exclure la phase de lancement par le débogueur. Les résultats ci-dessous portent sur 3,6 millions de pas (36 s) en mode TEST : ils couvrent les échanges, la synchronisation et les mesures elles-mêmes, mais pas encore les calculs des modèles. Ils sont à remesurer après l'intégration des modèles de la Partie 1.

## Résultats

<!-- Chaque responsable remplit SA ligne. Ajoutez des lignes au besoin. -->

| Unité de calcul | Tâche | Pas exigé | Pas retenu | Temps d'exécution pire cas | Latence de communication |
|:--|:--|:--:|:--:|:--:|:--:|
| FPGA | Modèle électronique | 200 ns | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| FPGA | MLI | 50 µs (20 kHz) | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| ARM-A53 | Modèle mécanique | 10 µs | [À COMPLÉTER] | [À COMPLÉTER] | IRQ : 470 ns moy., 2,47 µs max ; lecture AXI : 250 ns |
| ARM-R5 (0) | Boucle de courant | ≈ 10 µs | [À COMPLÉTER] | [À COMPLÉTER] | IRQ : 490 ns moy., 550 ns max ; lecture AXI : 400 ns |
| ARM-R5 (0) | Boucle de vitesse | Multiple du pas de courant | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| ARM-R5 (1) | FreeRTOS, lwIP | — | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| FPGA | Base de temps et valeurs figées (`sync_core`) | 10 µs | 10 µs | 1 cycle (10 ns) | – |
| ARM-A53 | Synchronisation et échanges (mode TEST) | 10 µs | 10 µs | 1,89 µs (1,59 µs moy.) | inclus ci-dessus |
| ARM-R5 (contrôle) | Synchronisation et échanges (mode TEST) | 10 µs | 10 µs | 2,89 µs (2,82 µs moy.) | inclus ci-dessus |

Note : dans notre implémentation, le contrôle tourne sur le R5 n° 1 et FreeRTOS avec lwIP sur le R5 n° 0 (projet d'exemple du cours). Les numéros (0) et (1) du tableau sont donc inversés par rapport au matériel.

Pire cas d'occupation d'un pas de 10 µs, en mode TEST : (2,47 µs + 1,89 µs) / 10 µs = 44 % pour l'A53, et (0,55 µs + 2,89 µs) / 10 µs = 34 % pour le R5. Il reste donc environ 5,6 µs par pas sur l'A53 et 6,5 µs sur le R5 pour les calculs des modèles. La latence du R5 ne varie que de 60 ns (490 à 550 ns), ce qui confirme le déterminisme du mécanisme. Une lecture AXI coûte 400 ns depuis le R5 contre 250 ns depuis l'A53, car le port HPM0_FPD est dans le domaine FPD, plus éloigné du R5 ; le port HPM0_LPD réduirait cette latence pour le contrôle.

## Justification des pas retenus

<!-- Pour chaque pas différent du pas exigé : pourquoi, et l'effet. -->

- **Boucle de courant : 50 µs au lieu d'environ 10 µs.** Le rapport cyclique n'est appliqué qu'une fois par période de MLI (50 µs à 20 kHz) : un calcul plus fréquent produirait des valeurs jamais utilisées. Le R5 calcule le contrôle 1 pas sur 5, et la MLI redémarre sa période sur le même signal de pas (`step_tick`) : chaque nouveau rapport cyclique est prêt pour la période suivante. L'effet est un retard d'au plus une période de MLI, inhérent à toute commande échantillonnée à la fréquence de la MLI.
- **Boucle de vitesse : 50 µs**, un multiple entier du pas de la boucle de courant, comme demandé.
- **Vitesse $\omega_L$ lue par le R5 avec un pas de retard (10 µs).** L'A53 et le R5 démarrent au même instant ; le R5 utilise donc la valeur du pas précédent. Ce retard est fixe et négligeable devant la constante de temps mécanique.

# Conclusion

<!--
Responsable : Sébastien Cabana
Chaque membre ajoute ses problèmes dans la liste ci-dessous.
Le texte final sera rédigé à partir de cette liste.
-->

- **Problème :** [À COMPLÉTER] — **Cause :** [À COMPLÉTER] — **Solution ou contournement :** [À COMPLÉTER]
- **Problème :** Vivado échoue à l'implémentation (opt_design, `dbg_hub`) — **Cause :** chemin du projet trop long sous Windows pour générer le module de débogage de l'ILA de l'exemple — **Solution ou contournement :** ILA supprimée, elle ne servait qu'à observer le compteur de l'exemple.
- **Problème :** risque d'écraser des programmes en DDR — **Cause :** le R5 n° 0 (exemple lwIP) occupe la DDR à partir de 0x100000 et l'A53 démarre à 0x0 — **Solution ou contournement :** contrôle placé entièrement dans les TCM du R5 n° 1 ; programme de l'A53 déplacé à 0x10000000.
- **Problème :** le R5 n° 1 s'arrête sur une *data abort* après le premier pas — **Cause :** les TCM ont un code correcteur d'erreurs (ECC) que le chargement par JTAG n'initialise pas ; la première écriture d'un octet dans la pile (`xil_printf`) déclenche l'erreur — **Solution ou contournement :** remise à zéro des deux TCM par XSCT (`mwr`) avant le chargement du programme.
- **Problème :** Vitis refuse de lancer le R5 dans une deuxième session (erreur « can't read map ») — **Cause :** limitation de Vitis 2022.2 sans réinitialisation de la carte — **Solution ou contournement :** une seule configuration de lancement charge l'A53 et le R5 n° 1 en même temps ; le code gère l'ordre de démarrage.
- **Problème :** maximums de latence faussés — **Cause :** le lancement par le débogueur suspend les cœurs au démarrage — **Solution ou contournement :** statistiques remises à zéro en cours de fonctionnement, base de temps arrêtée pendant l'opération.
- **Problème :** deux R5 en mode split partagent le même contrôleur d'interruptions (GIC) — **Cause :** l'initialisation du GIC par un cœur peut effacer la configuration de l'autre — **Solution ou contournement :** ordre de lancement fixe (R5 n° 0, puis A53, puis R5 n° 1) ; option `USE_AMP=1` sur le R5 n° 1 si nécessaire.

# Annexes

<!--
Liste des codes et des configurations remis en pièce jointe
(nom du fichier ou du dossier + une ligne de description).
-->

- [À COMPLÉTER]
- `Zuboard_exemple_comm/Zuboard_Vivado/Zuboard_Vivado.srcs/sources_1/new/sync_core.v` : bloc de synchronisation (base de temps 10 µs, registres d'échange, compteur de mesure, mode TEST).
- `Zuboard_exemple_comm/Zuboard_Vivado/Zuboard_Vivado.srcs/sim_1/new/tb_sync_core.v` : banc d'essai de `sync_core`.
- `vitis/a53_meca/` : application de l'A53 (interruption de pas, appel du modèle mécanique, mesures et affichage du budget temporel).
- `vitis/r5_ctrl/` : application du R5 n° 1 (démarrage, interruption de pas, appel du contrôle, envoi des échantillons), dans les TCM.
- `vitis/partie2_pour_partie3/` : interface pour le R5 n° 0 (lecture des échantillons, écriture des consignes) et `sync_shared.h`.
- `vitis/README_partie2.md` : intégration dans Vivado et Vitis, procédure de lancement et de mesure sur la carte.