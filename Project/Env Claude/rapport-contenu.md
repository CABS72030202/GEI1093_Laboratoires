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

### Fonctionnement

Le convertisseur abaisseur est modélisé en représentation d'état avec des interrupteurs résistifs : le MOSFET S et la diode D valent $R_{on} = 1$ mΩ fermés et $R_{off} = 1$ MΩ ouverts. Les trois variables d'état sont le courant de l'inductance du filtre, la tension du condensateur et le courant d'induit ; les entrées sont $V_s = 100$ V et la f.c.é.m. $e = k_e\,\omega_m$. Les deux interrupteurs donnent quatre topologies, donc quatre jeux de matrices, repérés par le numéro de mode $m = 2S + D$.

La convention de `power_analyze` place l'état dans l'ordre $x = [-i_L ;\; v_C ;\; i_a]$ (le courant de $L_b$ est compté en sens inverse) et les mesures dans l'ordre $y = [v_D ;\; v_S ;\; i_a]$. Nous l'avons vérifié en réécrivant les équations de Kirchhoff à la main : les matrices obtenues sont identiques à celles de `Matrix_GEN.m` à $2\times10^{-13}$ près.

À chaque pas, le FPGA reproduit la commutation naturelle de la diode avec une itération supplémentaire, comme la fonction MATLAB du modèle fourni :

1. calcul de la tension de la diode $y_1 = C_1^{(m_0)} x + D_{11}^{(m_0)} V_s + D_{12}^{(m_0)} e$ avec l'ancien état de la diode ($m_0$) ;
2. la diode conduit si $y_1 \le 0{,}1$ V ;
3. calcul de l'état suivant et de la mesure de $i_a$ avec le jeu de matrices corrigé ($m_1$).

### Structure des calculs

Les matrices sont discrétisées par la méthode de Tustin (`c2d`) au pas de 200 ns. Avec Tustin, l'état discret n'est pas exactement l'état physique ; le FPGA publie donc la mesure $i_a = C_3 x + D_3 u$ et non la variable d'état. Pour garder la précision des termes très proches de 1 (par exemple $A_{33} = 1 - 4{,}3\times10^{-6}$), l'équation est écrite sous forme delta :

$$x[k+1] = x[k] + (A_d - I)\,x[k] + B_{d,1} V_s + B_{d,2}\, e$$

Le calcul est fait en virgule fixe. Une étude par simulation (dossier `outils_partie1/etude_virgule_fixe`) a fixé les formats :

| Grandeur | Format | Plage | Résolution |
|:--|:--|:--|:--|
| États et $e$ | signé 36 bits, 24 bits fractionnaires | ±2048 A ou V | $6\times10^{-8}$ |
| Coefficients des lignes d'état ($A_d - I$, $B_d$) | signé 36 bits, 33 bits fractionnaires | ±4 | $1{,}2\times10^{-10}$ |
| Coefficients des mesures ($C$, $D$) | signé 36 bits, 25 bits fractionnaires | ±1024 | $3\times10^{-8}$ |
| Accumulateurs | signé 76 bits | — | arrondi au plus proche, une seule fois par ligne |

Avec ces formats, l'écart avec un calcul en double précision reste sous $6{,}4\times10^{-4}$ A sur $i_a$ pendant un démarrage de 300 ms ; la moyenne en régime établi diffère de $2\times10^{-4}$ A. Un calcul en virgule flottante simple précision ne suffirait pas : à 100 A, sa résolution ($7{,}6\times10^{-6}$ A) représente environ 15 % de la variation de $i_a$ sur un pas de 200 ns. Les états sont saturés à ±2048 pour éviter tout repliement.

### Implémentation

Le cœur est écrit en VHDL : `sim_buck_pkg.vhd` (matrices et coefficients en virgule fixe), `buck_model.vhd` (modèle du buck), `sim_core.vhd` (base de temps, top de 10 µs, échanges) et `pwm_gen.vhd` (MLI à 20 kHz). Le package contient les matrices réelles de `BUCK_200ns.mat` et les convertit en virgule fixe à la compilation.

**Choix de l'architecture.** Un pas compte 5 produits scalaires de 4 termes ($y_1$, trois lignes d'état, $i_a$), soit 20 multiplications 36 × 36 bits, dont 16 dépendent de la décision de la diode. Il doit tenir en 20 cycles de 10 ns. Nous avons implémenté et mesuré trois architectures, qui donnent toutes les mêmes résultats bit pour bit en simulation :

| Architecture | Principe | Cycles par pas | WNS à 100 MHz | DSP | LUT | Registres |
|:--|:--|:--:|:--:|:--:|:--:|:--:|
| Sans optimisation | Tout le pas dans un seul cycle | 1 | **−6,384 ns** (échec) | 49 | 3 243 | 833 |
| **Parallèle (retenue)** | 4 multiplicateurs pour $y_1$, puis 16 en parallèle pour les 4 lignes, avec des registres entre les étages | **11** | **+4,780 ns** | **82 (38 %)** | 3 033 | 3 882 |
| Pipeline | 4 multiplicateurs réutilisés pour les 5 calculs | 17 | +5,357 ns | 20 (9,3 %) | 1 421 | 1 627 |

*Mesures Vivado 2022.2, `sim_core` synthétisé et implémenté hors contexte avec une contrainte d'horloge de 10 ns.*

La version sans optimisation montre pourquoi des registres sont nécessaires : son plus long chemin (MOSFET → mode → multiplication → décision de la diode → multiplication → somme → état) dure 16,4 ns, pour 10 ns disponibles. Les deux autres découpent chaque produit scalaire en 4 étages (multiplication, deuxième registre absorbé dans les DSP, deux sommes partielles en parallèle, somme finale), et chaque tronçon dure moins de 5,2 ns.

Nous avons retenu la **version parallèle** : son code suit directement l'algorithme (une phase pour la diode, une phase pour les 4 lignes), elle termine un pas en 11 cycles sur 20 et respecte le timing avec une marge de 4,78 ns. Le pipeline est plus économe (4 fois moins de DSP) ; avec 82 DSP sur 216, la version parallèle reste toutefois largement dans le budget de la puce, puisque les autres parties n'en utilisent pas.

- **Déroulement d'un pas.** Un compteur `etape` (0 à 10) cadence le calcul : à l'étape 0, les opérandes et les coefficients de $y_1$ sont mémorisés ; à l'étape 5, $y_1$ est disponible, la diode est décidée et les coefficients des 4 lignes du bon mode sont chargés ; à l'étape 10, les états sont mis à jour.
- **Base de temps.** `sim_core` produit un pas toutes les 200 ns et un top toutes les 10 µs (50 pas). À chaque top, $i_a$, $i_L$ et $v_C$ sont figés et publiés en Q16.16, et la vitesse $\omega_m$ écrite par l'A53 devient la nouvelle valeur de $e = k_e\,\omega_m$. Le pire chemin de la conception est d'ailleurs ce calcul de $e$ (`produit_fcem → fcem_prochaine`, 5,16 ns).
- **Vérification.** Un modèle C (`outils_partie1/vitis_partie1/tests/buck_fx_ref.c`) reproduit le calcul du FPGA bit pour bit. Le banc d'essai `tb_sim_core.vhd` compare les deux à chaque top : **0 écart** sur 300 tops en boucle fermée (démarrage) et 300 tops en boucle ouverte pour la version parallèle, et sur 3 500 tops pour les versions pipeline et sans optimisation.

![Modèle FPGA en régime établi : commutation de S et D, ondulation de iL (environ 12 A crête à crête) et de vC](fig/buck-formes-onde.png)


## Modèle mécanique (ARM Cortex-A53)

<!--
Responsable : Yohan Lefebvre
- Fonctionnement : modèle à deux masses (Jm, JL, Ks), variables d'état
  ωm, ωL, θs ; Te = kt·ia ; couple résistif de base de 5 N·m.
- Structure des calculs : discrétisation avec Matrix_mec.m (pas de 10 µs).
- Implémentation : bare-metal, code (Embedded Coder ou à la main),
  déclenchement de chaque pas.
-->

### Fonctionnement

Le rotor ($J_m = 0{,}014$ kg·m²) et la charge ($J_L = 0{,}05$ kg·m²) sont reliés par un arbre de raideur $K_s = 0{,}3$ N·m/rad, amorti par $B_{ml} = 0{,}25$ N·m·s/rad. Le couple électromagnétique $T_e = k_t\, i_a$ (avec $k_t = 0{,}3$ N·m/A) agit sur le rotor ; le couple résistif $T_L$ (5 N·m de base) agit sur la charge :

$$J_m \dot\omega_m = T_e - K_s\theta_s - B_{ml}(\omega_m - \omega_L)$$
$$J_L \dot\omega_L = K_s\theta_s + B_{ml}(\omega_m - \omega_L) - T_L \qquad \dot\theta_s = \omega_m - \omega_L$$

Nous avons retenu les trois états de l'énoncé, $x = [\omega_m ;\; \omega_L ;\; \theta_s]$, plutôt que les quatre états du script fourni ($\theta_m$, $\theta_L$, $\omega_m$, $\omega_L$). La torsion remplace les deux angles : il n'y a plus de modulo $2\pi$, qui crée un saut de couple de $K_s \cdot 2\pi \approx 1{,}9$ N·m quand un seul des deux angles reboucle. Le couple résistif est une entrée séparée, appliquée à la charge comme le demande l'énoncé ; le modèle fourni l'applique au rotor.

### Structure des calculs

Le script `Matrix_mec_3etats.m` (équivalent Python dans `gen_coeffs.py`) discrétise le modèle par Tustin au pas de 10 µs. À chaque pas :

$$y[k] = C_d\, x[k] + D_d\, u[k], \qquad x[k+1] = A_d\, x[k] + B_d\, u[k], \qquad u = [k_t i_a ;\; T_L]$$

Cela fait 30 multiplications-additions en double précision. Les pôles continus sont $0$, $-1{,}27$ et $-21{,}6$ s⁻¹ : le mode de torsion est suramorti. En régime établi, l'arbre est tordu de $T_L/K_s = 16{,}7$ rad sous 5 N·m.

### Implémentation

Le modèle est codé à la main en C, conforme MISRA-C:2012 (`mech_model.c`, coefficients dans `mech_coeffs.h`), sur le cœur A53 n° 0 en bare-metal. Il est appelé dans la routine d'interruption de la partie 2 (`a53_meca/src/main.c`), déclenchée par le top de 10 µs du FPGA : lecture de $i_a$ (registre IA, Q16.16), lecture de $T_L$ en mémoire partagée, un pas du modèle, puis écriture de $\omega_m$ (registre WM, Q16.16, lu par le FPGA pour calculer $e$) et de $\omega_L$ (registre WL, lu par le R5).

Les tests sur PC (`tests/test_unitaires.c`) comparent le code à la solution exacte du modèle continu (`scipy.signal.lsim`). L'écart est inférieur à $3\times10^{-4}$ rad/s après 2 s d'accélération, et la torsion en régime établi vaut 16,667 rad comme prévu.


## Modèle de contrôle (ARM Cortex-R5 et MLI sur FPGA)

<!--
Responsable : Yohan Lefebvre
- Fonctionnement : cascade boucle de vitesse / boucle de courant, MLI 20 kHz.
- Structure des calculs : PI discrets, réglage (Tune…), saturation de
  l'intégrateur à 0, période de chaque boucle.
- Implémentation : R5 en mode split, bare-metal ou FreeRTOS, MLI sur FPGA.
- Justifier le pas retenu par rapport à la période MLI de 50 µs.
-->

### Fonctionnement

Le contrôle est une cascade : une boucle de vitesse externe calcule le couple voulu, converti en consigne de courant par $1/k_t$ ; une boucle de courant interne calcule la tension voulue, convertie en rapport cyclique par $1/V_s$. Le FPGA génère la MLI à 20 kHz : un compteur avance d'un cran tous les 200 ns et reboucle à 250 (50 µs), et le MOSFET est fermé tant que le compteur est inférieur au rapport cyclique, exprimé en nombre de pas (0 à 250).

### Structure des calculs

Les deux régulateurs PI sont discrets, en forme parallèle, intégrés par Euler avant comme les blocs du modèle Simulink : $u[k] = K_p e[k] + I[k]$ et $I[k+1] = I[k] + K_i T e[k]$. Les gains sont ceux du modèle fourni (vitesse : $K_p = 0{,}5$, $K_i = 0{,}3$ ; courant : $K_p = 0{,}1$, $K_i = 1{,}35$), ce qui rend la comparaison avec la référence directe. Nous n'avons pas pu utiliser le bouton *Tune…*, faute de MATLAB pendant cette étape ; un nouveau réglage reste possible sans toucher au code, en changeant les valeurs de `ctrl_default_params()`.

Saturations :

- **Courant.** L'intégrateur est borné à $[0 ;\; V_s]$ (borne basse imposée par l'énoncé), et la sortie à $[0 ;\; V_s]$.
- **Vitesse.** La consigne de courant est bornée à ±200 A, au-dessus du pic de démarrage d'environ 155 A. L'intégrateur est borné à $\pm k_t I_{max}$ pour éviter qu'il diverge pendant les phases où le buck ne peut pas freiner.

Les calculs sont en double précision : le R5F du Zynq UltraScale+ a une FPU double, et en simple précision l'incrément $K_i T e$ (environ $10^{-6}$ V) serait perdu devant l'intégrateur (environ 30 V).

### Implémentation et choix des pas

`control.c` (MISRA-C:2012) tourne en bare-metal sur le **R5 n° 1**, les deux R5 étant en mode split ; le R5 n° 0 exécute FreeRTOS et lwIP (partie 3). Le contrôle est appelé dans la routine d'interruption de la partie 2 (`r5_ctrl/src/main.c`), déclenchée par le top de 10 µs : lecture de $i_a$ (registre IA), de $\omega_L$ (registre WL) et de la consigne en mémoire partagée, puis écriture du rapport cyclique dans le registre DUTY, en nombre de pas de 200 ns (0 à 250), qui est l'unité de `pwm_gen`.

- **Boucle de courant à 50 µs, synchronisée sur la MLI.** Le FPGA n'applique le rapport cyclique qu'au début de chaque période MLI de 50 µs (registre fantôme). Le calculer plus souvent ne changerait rien : seule la dernière valeur serait appliquée. Le contrôle est donc exécuté un top sur cinq, avec $T = 50$ µs dans l'intégrateur. L'énoncé permet ce choix s'il est justifié par la synchronisation sur la MLI. En co-simulation, exécuter la boucle de courant à 10 µs ou à 50 µs change $\omega_L$ de moins de 0,05 rad/s.
- **Boucle de vitesse à 100 µs** (un appel de la boucle de courant sur deux). Sa bande passante est d'environ 1 Hz (7,8 rad/s), contre environ 240 rad/s pour la boucle de courant, soit un rapport d'environ 30, et toutes deux restent sous la résonance LC (environ 2 000 rad/s).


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

La validation sur la carte reste à faire. En attendant, nous avons validé toute la chaîne hors carte par **co-simulation** (`outils_partie1/vitis_partie1/tests/cosim.c`). Celle-ci exécute le code embarqué réel :

- le modèle du FPGA, bit pour bit identique au VHDL, à 200 ns avec la MLI à 20 kHz ;
- `mech_model.c` à 10 µs ;
- `control.c` (courant à 50 µs, vitesse à 100 µs).

Les unités échangent leurs valeurs au top de 10 µs, avec un retard d'un top. Une seconde vérification exécute les **vraies routines d'interruption** de la partie 2 avec nos modèles intégrés (`1_PARTIE 2/vitis/test_integration_partie1`) : elle donne 0 écart sur $i_a$, $i_L$, $v_C$ et le rapport cyclique par rapport à la co-simulation.

La référence est la structure du modèle Simulink fourni (même fonction MATLAB du buck, mêmes PI, mêmes retards), reproduite en Python (`outils_partie1/ref_prof.py`) car MATLAB n'était pas disponible pendant cette étape. Cette reproduction donne les mêmes courbes que les scopes du modèle original à 5 kHz : pic de $i_a$ de 176 A, et $\omega_L$ qui culmine à 105,5 rad/s à 0,92 s.

Pour la comparaison, la référence tourne avec `fsw = 20e3`, au pas de 1 µs, avec le couple résistif appliqué à la charge. Conditions : consigne de 100 rad/s à $t = 0$, $T_L = 5$ N·m, puis échelon de $T_L$ à 10 N·m à $t = 3$ s ; durée 5 s ; données décimées à 100 µs.

**Point important pour la validation sur la carte.** Au pas de 10 µs du modèle fourni, une période MLI de 50 µs ne compte que 5 pas : le rapport cyclique ne peut prendre que 6 valeurs. Lancé tel quel avec `fsw = 20e3`, le modèle Simulink donne un pic de courant de 280 A au lieu d'environ 155 A. La référence Simulink doit donc être relancée avec un pas plus fin (1 µs) : `Ts` dans *Model Properties*, en régénérant les matrices du buck et de la mécanique à ce pas.


## Échelon de consigne de vitesse

<!-- Figure(s) : ia(t) et ωL(t), SoC et Simulink superposés. -->

![Échelon de consigne : co-simulation du code embarqué et référence](fig/validation-echelon-vitesse.png)

Les deux réponses se superposent : même accélération, à environ 70 A ; même dépassement (108,0 rad/s pour le code embarqué, 108,6 rad/s pour la référence) ; même courant moyen en régime établi (16,6 et 16,4 A, contre 16,7 A en théorie, soit $T_L/k_t$). [À COMPLÉTER : superposer les courbes mesurées sur le SoC.]


## Échelon de couple résistif

<!-- Figure(s) : ia(t) et ωL(t), SoC et Simulink superposés. -->

![Échelon de couple résistif de 5 à 10 N·m : co-simulation et référence](fig/validation-echelon-couple.png)

Après l'échelon, la vitesse chute à 90,0 rad/s (référence : 88,7 rad/s), puis remonte lentement, parce que le gain intégral de vitesse est faible ($K_i = 0{,}3$). Le courant moyen passe à 33,4 A (référence : 34,1 A ; théorie : 33,3 A). [À COMPLÉTER : courbes mesurées sur le SoC.]


## Analyse des écarts

<!-- Écarts observés (amplitude, retard, oscillations) et leurs causes. -->

| Indicateur | Code embarqué (co-sim.) | Référence | Écart |
|:--|:--:|:--:|:--:|
| Pic de $\omega_L$ (rad/s) | 108,0 | 108,6 à 0,99 s | −0,6 |
| Temps pour atteindre 90 rad/s (s) | 0,47 | 0,54 | −0,07 |
| $i_a$ moyen, $T_L = 5$ N·m (A) | 16,6 | 16,4 | +0,2 |
| Creux de $\omega_L$ après l'échelon de couple (rad/s) | 90,0 | 88,7 | +1,3 |
| $i_a$ moyen, $T_L = 10$ N·m (A) | 33,4 | 34,1 | −0,7 |

Les écarts viennent de trois sources :

- **Résolution de la MLI.** Elle est de 250 niveaux sur la carte, contre 50 niveaux dans la référence au pas de 1 µs. La référence applique donc des rapports cycliques plus grossiers, ce qui explique sa réponse un peu plus lente.
- **Retards d'échange.** Un top de 10 µs sépare les unités, la boucle de courant tourne à 50 µs et la boucle de vitesse à 100 µs.
- **Pic de démarrage.** Le pic de $i_a$ vaut environ 151 A contre 155 A.

Les deux simulations partagent par ailleurs deux limites du modèle fourni :

- **Seuil de la diode.** Le seuil de 0,1 V laisse passer jusqu'à $0{,}1/R_{on} = 100$ A en sens inverse avant de bloquer la diode. C'est pourquoi $i_L$ devient parfois négatif et pourquoi la conduction discontinue n'apparaît presque jamais.
- **Résonance LC.** Le filtre résonne vers 300 Hz sans presque aucun amortissement, d'où les oscillations de $v_C$.

[À COMPLÉTER : écarts SoC – Simulink une fois les mesures faites.]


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
| FPGA | Modèle électronique | 200 ns | 200 ns (20 cycles à 100 MHz) | 110 ns (11 cycles, latence fixe) ; WNS +4,780 ns | Sorties figées au top de 10 µs ; $e$ pris en compte au top suivant |
| FPGA | MLI | 50 µs (20 kHz) | 50 µs (250 pas de 200 ns) | — (matériel) | Rapport cyclique appliqué au début de la période suivante |
| ARM-A53 | Modèle mécanique | 10 µs | 10 µs (interruption du top du FPGA) | [À COMPLÉTER : exec max avec le vrai modèle] | [À COMPLÉTER : latence max] (mode TEST de la partie 2 : 2,47 µs) |
| ARM-R5 (1) | Boucle de courant | ≈ 10 µs | 50 µs (1 top sur 5, synchronisé sur la MLI) | [À COMPLÉTER : exec max avec le vrai contrôle] | [À COMPLÉTER : latence max] (mode TEST de la partie 2 : 0,55 µs) |
| ARM-R5 (1) | Boucle de vitesse | Multiple du pas de courant | 100 µs (2 × 50 µs) | inclus dans la ligne précédente | 1 top (lecture de $\omega_L$ écrite par l'A53) |
| ARM-R5 (0) | FreeRTOS, lwIP | — | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |

## Justification des pas retenus

<!-- Pour chaque pas différent du pas exigé : pourquoi, et l'effet. -->

- **Boucle de courant (50 µs au lieu d'environ 10 µs)** : le rapport cyclique n'est appliqué qu'une fois par période MLI de 50 µs ; le calcul est synchronisé sur cette période. Effet sur $\omega_L$ en co-simulation : moins de 0,05 rad/s.
- **Boucle de vitesse (100 µs)** : multiple du pas de courant, comme demandé ; sa bande passante est d'environ 1 Hz.
- **Modèle électronique** : le pas exigé de 200 ns est respecté ; le calcul n'en occupe que 11 cycles sur 20.


# Conclusion

<!--
Responsable : Sébastien Cabana
Chaque membre ajoute ses problèmes dans la liste ci-dessous.
Le texte final sera rédigé à partir de cette liste.
-->

- **Problème :** `Undefined function 'power_analyze'` au lancement de `Matrix_GEN.m` — **Cause :** Simscape Electrical non installé (licence disponible) — **Solution ou contournement :** installation par l'Add-On Explorer ; équations du buck réécrites à la main en Python pour vérifier les matrices (écart de 2e-13).
- **Problème :** `Matrix_mec.m` ne s'exécute pas — **Cause :** variable `Ks` au lieu de `ks` — **Solution ou contournement :** correction ; nouveau script `Matrix_mec_3etats.m` à 3 états avec l'entrée TL séparée.
- **Problème :** la référence Simulink lancée à 20 kHz donne un pic de courant de 280 A — **Cause :** au pas de 10 µs, une période MLI ne compte que 5 pas — **Solution ou contournement :** référence relancée au pas de 1 µs.
- **Problème :** le courant iL devient négatif malgré la diode — **Cause :** le seuil de 0,1 V du modèle fourni laisse passer jusqu'à 100 A en sens inverse — **Solution ou contournement :** seuil conservé pour rester comparable à la référence ; limite documentée.
- **Problème :** précision insuffisante du FPGA en flottant 32 bits — **Cause :** les incréments d'état par pas de 200 ns sont environ 10⁶ fois plus petits que les états — **Solution ou contournement :** virgule fixe 36 bits en forme delta, arrondi unique, accumulateurs 76 bits.
- **Problème :** erreur de compilation VHDL « no declaration for fs » — **Cause :** la constante `FS` entre en conflit avec l'unité de temps `fs` (femtoseconde) — **Solution ou contournement :** constantes renommées `F_X`, `F_CA`, `F_CC`.
- **Problème :** la version du modèle du buck calculée en un seul cycle échoue au timing (WNS −6,384 ns) alors que la simulation est parfaite — **Cause :** la simulation suppose des calculs instantanés ; le pas complet forme un chemin de 16,4 ns pour 10 ns disponibles — **Solution ou contournement :** registres entre les étages de chaque produit scalaire (versions parallèle et pipeline).
- **Problème :** formats incompatibles entre la partie 1 et la partie 2 (rapport cyclique de 0 à 5 000 au lieu de 0 à 250, flottants 32 bits au lieu de Q16.16) — **Cause :** interface définie séparément par chaque partie — **Solution ou contournement :** conversions dans le code C des deux cœurs, sans modifier le bloc `sync_core` ; documentées dans `MODIFICATIONS_PARTIE1.md`.
- **Problème :** caractères accentués mal affichés dans Vivado, puis caractère « œ » refusé — **Cause :** Vivado lit les sources en Latin-1 ; « œ » n'existe pas dans cet encodage — **Solution ou contournement :** sources VHDL enregistrées en Latin-1, « œ » remplacé par « oe ».
- **Problème :** [À COMPLÉTER] — **Cause :** [À COMPLÉTER] — **Solution ou contournement :** [À COMPLÉTER]

# Annexes

<!--
Liste des codes et des configurations remis en pièce jointe
(nom du fichier ou du dossier + une ligne de description).
-->

- `0_PARTIE 1/1_1_ElecPuissance/Parallele/` (**version retenue**) : `sim_buck_pkg.vhd` (matrices et coefficients), `buck_model.vhd` (modèle du buck, architecture parallèle), `sim_core.vhd` (base de temps, top de 10 µs, échanges)
- `0_PARTIE 1/1_1_ElecPuissance/PIPELINE/` et `Non_opti/` : architectures de comparaison (pipeline et calcul en un cycle), avec l'analyse du timing de la seconde
- `0_PARTIE 1/1_1_ElecPuissance/PIPELINE/Matrix_GEN.m`, `BUCK_200ns.mat`, `Buck_SPS.slx` : génération des matrices du buck au pas de 200 ns
- `0_PARTIE 1/1_3_ModeleControle/pwm_gen.vhd` : MLI à 20 kHz
- `0_PARTIE 1/1_2_ModeleMec/` : `Matrix_mec_3etats.m`, `MEC_3etats.mat`, `a53/mech_model.c` (modèle mécanique, MISRA-C:2012)
- `0_PARTIE 1/1_3_ModeleControle/r5/control.c` : contrôle en cascade (MISRA-C:2012)
- `1_PARTIE 2/vitis/a53_meca/src/`, `1_PARTIE 2/vitis/r5_ctrl/src/` : intégration dans les applications de la partie 2 ; `MODIFICATIONS_PARTIE1.md`
- `outils_partie1/` : génération des coefficients, référence de validation, étude de la virgule fixe, bancs d'essai VHDL, tests sur PC et co-simulation (`vitis_partie1/tests/`)
- [À COMPLÉTER]
