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

## Résultats

<!-- Chaque responsable remplit SA ligne. Ajoutez des lignes au besoin. -->

| Unité de calcul | Tâche | Pas exigé | Pas retenu | Temps d'exécution pire cas | Latence de communication |
|:--|:--|:--:|:--:|:--:|:--:|
| FPGA | Modèle électronique | 200 ns | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| FPGA | MLI | 50 µs (20 kHz) | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| ARM-A53 | Modèle mécanique | 10 µs | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| ARM-R5 (0) | Boucle de courant | ≈ 10 µs | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| ARM-R5 (0) | Boucle de vitesse | Multiple du pas de courant | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| ARM-R5 (1) | FreeRTOS, lwIP | — | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |

## Justification des pas retenus

<!-- Pour chaque pas différent du pas exigé : pourquoi, et l'effet. -->

# Conclusion

<!--
Responsable : Sébastien Cabana
Chaque membre ajoute ses problèmes dans la liste ci-dessous.
Le texte final sera rédigé à partir de cette liste.
-->

- **Problème :** [À COMPLÉTER] — **Cause :** [À COMPLÉTER] — **Solution ou contournement :** [À COMPLÉTER]

# Annexes

<!--
Liste des codes et des configurations remis en pièce jointe
(nom du fichier ou du dossier + une ligne de description).
-->

- [À COMPLÉTER]
