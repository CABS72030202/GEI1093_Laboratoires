<!--
  COMMENT REMPLIR CE FICHIER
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
-->

# Introduction

<!--
Responsable : Sébastien Cabana
Court (1/2 page) : contexte, objectif (simulation temps réel d'un moteur CC
alimenté par un buck sur le Zynq UltraScale+ de la ZUBoard 1CG), et
répartition des modèles : électronique sur le FPGA (200 ns), mécanique
sur l'A53 (10 µs), contrôle sur le R5 + MLI sur le FPGA (20 kHz).
-->

Ce rapport présente le projet de session, qui consiste à simuler en temps réel un moteur à courant continu alimenté par un convertisseur abaisseur (buck). La simulation est déployée sur le SoC Zynq UltraScale+ de la carte ZUBoard 1CG, qui réunit deux cœurs ARM Cortex-A53, deux cœurs ARM Cortex-R5 et une partie FPGA. L'objectif est de répartir les modèles du système entre ces unités de calcul selon leurs contraintes temporelles, et de les faire fonctionner ensemble de façon synchrone et déterministe.

Le modèle d'électronique de puissance, qui doit être calculé toutes les 200 ns, est implémenté sur le FPGA, tout comme la MLI à 20 kHz et le bloc `sync_core`, qui sert de base de temps commune : il signale le début de chaque pas de 10 µs aux processeurs par une interruption. À chaque pas, un cœur Cortex-A53 calcule le modèle mécanique en bare-metal. Le R5 n° 1 exécute le contrôle en cascade : la boucle de courant toutes les 50 µs, synchronisée sur la MLI, et la boucle de vitesse toutes les 100 µs. Le R5 n° 0 exécute FreeRTOS et la pile lwIP : il décime les résultats de la simulation, les accumule dans un tampon circulaire et les transmet en UDP à une interface graphique Python, qui les affiche en temps réel et permet de modifier la consigne de vitesse et le couple résistif.

Le rapport décrit d'abord l'architecture générale, puis chaque modèle, la communication et la synchronisation entre les unités de calcul, la liaison Ethernet et l'interface graphique. Il compare ensuite les résultats obtenus sur la carte à une co-simulation validée contre le modèle Simulink fourni, présente le budget temporel de chaque unité de calcul, et se termine par les problèmes rencontrés et les solutions retenues.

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
- **Base de temps.** `sim_core` produit un pas toutes les 200 ns et un top toutes les 10 µs (50 pas). À chaque top, $i_a$, $i_L$ et $v_C$ sont figés et publiés en Q16.16, et la vitesse $\omega_m$ écrite par l'A53 devient la nouvelle valeur de $e = k_e\,\omega_m$. Hors contexte, le pire chemin est ce calcul de $e$ (`produit_fcem → fcem_prochaine`, 5,16 ns).
- **Vérification.** Un modèle C (`outils_partie1/vitis_partie1/tests/buck_fx_ref.c`) reproduit le calcul du FPGA bit pour bit. Le banc d'essai `tb_sim_core.vhd` compare les deux à chaque top : **0 écart** sur 300 tops en boucle fermée (démarrage) et 300 tops en boucle ouverte pour la version parallèle, et sur 3 500 tops pour les versions pipeline et sans optimisation.

### Intégration dans le système complet

Le bloc de synchronisation de la partie 2 (`sync_core`) a sa propre base de temps de 10 µs. Pour le brancher sur `sim_core` dans le *block design*, nous avons écrit une enveloppe, `sim_core_bd.vhd`, qui :

- expose des ports `std_logic_vector`, les seuls acceptés par un *module reference* (`sim_core` utilise `signed` et `unsigned`) ;
- convertit le reset du *block design*, actif à 0, en `reinit`, actif à 1 ;
- **aligne les deux bases de temps** : `sim_core` reste arrêté jusqu'au 5ᵉ `step_tick` de `sync_core`, puis démarre 994 cycles plus tard. Son top (valeurs figées) arrive ainsi **2 cycles avant** la capture de `sync_core`, à chaque pas : l'A53 et le R5 lisent au pas $k$ la valeur calculée à la fin du pas $k-1$. La MLI prend aussi son nouveau rapport cyclique juste après le calcul du R5 (voir le modèle de contrôle) ;
- **se réaligne après chaque arrêt** de la base de temps : s'il s'écoule plus de 1 000 cycles sans `step_tick` (EN remis à 0), le modèle est arrêté, ses états sont effacés et le démarrage aligné recommence.

L'alignement a été vérifié en simulation (GHDL) : marge de 2 cycles à chaque capture et valeurs identiques à celles d'un `sim_core` seul, sur un démarrage puis sur 4 démarrages successifs (0 erreur).

Résultat de l'implémentation du système complet (parties 1 et 2, avec le PS, l'exemple DMA et `sync_core`) :

| Mesure | Valeur |
|:--|:--|
| WNS / WHS | **+5,250 ns** / +0,010 ns, 0 chemin en échec sur 28 212 |
| DSP | 82 (38 %), tous dans le modèle du buck |
| LUT / registres | 6 714 (17,9 %) / 9 285 (12,4 %) |
| Pire chemin | dans le buck : `resultats_lignes_reg → etat_reg` |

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

Sur la carte, en mode normal, la routine d'interruption de l'A53 dure au plus **3,11 µs** (2,98 µs en moyenne), avec une latence d'interruption d'au plus 0,84 µs, soit 40 % du pas de 10 µs (pire cas observé sur environ 16 h de fonctionnement).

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

- **Boucle de courant à 50 µs, synchronisée sur la MLI.** Le FPGA n'applique le rapport cyclique qu'au début de chaque période MLI de 50 µs (registre fantôme). L'enveloppe `sim_core_bd` place ce début de période juste après les pas où le R5 calcule (pas 5, 10, 15…) : la nouvelle valeur est appliquée au top suivant, sans attendre une période complète. Le calculer plus souvent ne changerait rien : seule la dernière valeur serait appliquée. Le contrôle est donc exécuté un top sur cinq, avec $T = 50$ µs dans l'intégrateur. L'énoncé permet ce choix s'il est justifié par la synchronisation sur la MLI. En co-simulation, exécuter la boucle de courant à 10 µs ou à 50 µs change $\omega_L$ de moins de 0,05 rad/s.
- **Boucle de vitesse à 100 µs** (un appel de la boucle de courant sur deux). Sa bande passante est d'environ 1 Hz (7,8 rad/s), contre environ 240 rad/s pour la boucle de courant, soit un rapport d'environ 30, et toutes deux restent sous la résonance LC (environ 2 000 rad/s).

Sur la carte, la routine d'interruption du R5 dure au plus **5,64 µs** (3,98 µs en moyenne, en comptant les pas sans calcul), avec une latence d'interruption d'au plus 0,57 µs, soit 62 % du pas de 10 µs (pire cas observé sur environ 16 h).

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

L'application d'acquisition et de communication réseau s'exécute sur le cœur **ARM Cortex-R5 n° 0** (`psu_cortexr5_0`) sous **FreeRTOS** avec la pile **lwIP** (*Socket API*). Ce cœur récupère en continu les échantillons générés par la simulation temps réel, les décime, les stocke dans un tampon circulaire, les transmet au PC hôte en UDP et relaie les consignes reçues du PC vers la mémoire partagée OCM.

### Acquisition depuis la mémoire partagée OCM et décimation

En mode intégré (`MODE_TEST_SINUS = 0`), la zone partagée de 64 Ko en OCM (`0xFFFC0000`, `sync_shared.h`) est configurée en mémoire **non cachée** sur le R5 n° 0 par `Xil_SetMPURegion(SHARED_BASE, SHARED_SIZE, NORM_SHARED_NCACHE | PRIV_RW_USER_RW)`. Une tâche FreeRTOS dédiée (`handoff_task`, priorité `DEFAULT_THREAD_PRIO + 1`) attend l'initialisation par le R5 n° 1 (`SHARED->magic == SHARED_MAGIC`), puis vide la file OCM (`ring_pop()`) toutes les **10 ms** grâce à `vTaskDelayUntil`. Comme le R5 n° 1 pousse un échantillon toutes les 10 µs (100 kHz) dans une file de 2 048 entrées (capacité de 20,48 ms), une vidange toutes les 10 ms traite environ 1 000 échantillons par lot (< 50 % de la capacité), ce qui évite tout débordement inter-cœurs.

Un **facteur de décimation de 100** est appliqué une seule fois dans `handoff_task` (`x.step % 100 == 0`), ramenant le flux de **100 kHz à 1 kHz** (pas de 1 ms). L'horodatage $t$ est calculé en double précision (`step * 10e-6`) puis stocké en `float32`. Un mode de test autonome (`MODE_TEST_SINUS = 1`, signal sinusoïdal à exactement 1 kHz par lots de 10 échantillons par tick de 10 ms) permet de valider la chaîne d'acquisition, le tampon circulaire et le serveur UDP indépendamment des autres cœurs.

### Tampon circulaire

Les échantillons décimés sont enregistrés dans un tampon circulaire statique (alloué hors pile FreeRTOS, en DDR `.bss`) de **1 024 entrées** (puissance de 2 permettant un modulo par masque binaire `& 1023`). Chaque entrée occupe **16 octets** (`udp_sample_t` compacté : `{t, ia, wm, wL}` en `float32`), soit **16 Ko** au total, ce qui offre **1,024 s** de réserve à 1 kHz (plus de 20 paquets UDP d'avance pour absorber la gigue réseau ou FreeRTOS).

| Paramètre | Valeur retenue |
|:--|:--|
| Capacité du tampon | 1 024 entrées (16 Ko, ≈ 1,024 s à 1 kHz) |
| Données par entrée | $\{t, i_a, \omega_m, \omega_L\}$ en `float32` little-endian (16 octets) |
| Synchronisation | File SPSC sans verrou (*Single-Producer, Single-Consumer*) avec barrière mémoire `dmb sy` |
| Gestion du débordement | Rejet du nouvel échantillon si `(head + 1) & 1023 == tail` ; compteur `overflow_cnt` et suivi du remplissage max `max_fill` |

Le rejet du nouvel échantillon en cas de tampon plein (sans modifier `tail`, propriété exclusive du consommateur) évite toute condition de course entre la tâche d'acquisition et la tâche réseau, tout en préservant la continuité des paquets déjà en attente d'envoi.

### Protocole lwIP (UDP) et stabilité matérielle

Le protocole **UDP** est retenu plutôt que TCP afin d'éviter les blocages par retransmission en affichage temps réel. La carte utilise une adresse IP statique (`192.168.1.10`, masque `255.255.255.0`, port UDP **`5005`**). Une tâche réseau unique (`echo_application_thread`, pile dédiée de 2 048 mots) combine, sur le même socket non bloquant (`MSG_DONTWAIT`) :

- **Réception PC → carte :** lecture des commandes de 8 octets (`<ff` : `w_ref` [rad/s] et `T_load` [N·m]) et mémorisation automatique de l'adresse et du port source du PC. En mode intégré, chaque consigne est écrite de façon atomique en OCM via `cmd_write()` (*seqlock*). Tant qu'aucune commande n'a été reçue, la carte n'émet pas de paquets ; à la première connexion, le tampon local est remis à zéro pour démarrer directement en temps réel.
- **Émission carte → PC :** dès que $N = 50$ échantillons sont prêts dans le tampon, ils sont copiés avec barrière mémoire dans un paquet de **800 octets** (inférieur au MTU Ethernet de 1 500 octets, sans fragmentation IP) et envoyés à **20 paquets/s** (16 ko/s, soit 128 kbit/s), conformément au @tbl-protocole.

Deux correctifs spécifiques au matériel de la ZUBoard 1CG ont été ajoutés dans `main.c` sans modifier le BSP : désactivation du polling périodique `eth_link_detect` (`eth_link_status = ETH_LINK_UNDEFINED`) qui réinitialisait le PHY en boucle avec `CONFIG_LINKSPEED100`, et renégociation **100 Mbps Full Duplex** sans reset logiciel (`configure_phy_100m_fd()`) sur le PHY Microchip KSZ9131RNXC afin d'assurer un lien stable avec tout PC en négociation automatique. De plus, l'option `-DUSE_AMP=1` est activée dans le BSP du R5 n° 1 (`Platform_R5_1`) afin qu'il ne réinitialise pas le distributeur d'interruptions GIC utilisé par le R5 n° 0.

Les temps d'exécution pire cas (WCET) du R5 n° 0 sont mesurés par le compteur de cycles matériel **PMU** (`CCNT` à 500 MHz, résolution de 2 ns), sans trafic AXI supplémentaire. Lors de l'essai intégré complet des 4 parties sur la ZUBoard (plus de 40 millions de pas de simulation, soit 7 740 paquets UDP / 387 000 échantillons décimés), la file OCM et le tampon circulaire local ont enregistré **0 débordement** (`ocm_lot` max = 1 030 / 2 048, remplissage local max = 51 / 1 024, 0 erreur lwIP), sans aucune perturbation sur les cœurs A53 (0 pas manqué, 3,11 µs max) et R5 n° 1 (0 pas manqué, 5,65 µs max), et les échelons de consigne envoyés par UDP ($\omega_{ref}$ : 100 → 150 rad/s, $T_L$ : 5 → 10 N·m) ont été appliqués en temps réel en boucle fermée.

## Interface graphique Python

<!--
Responsable : Sébastien Cabana
- Connexion au SoC, affichage en temps réel des courants et des vitesses.
- Modification de la consigne de vitesse et du couple résistif.
- Capture d'écran de l'interface.
-->

L'interface graphique s'exécute sur le PC hôte. Elle reçoit les mesures envoyées par la carte, les affiche en temps réel et transmet à la carte la consigne de vitesse de la charge et le couple résistif. Elle est écrite en Python avec PySide6, pour les fenêtres et les champs de saisie (ou PyQt5 si PySide6 ne se charge pas, par exemple avec Anaconda), et pyqtgraph, pour les graphiques. Le code est réparti en cinq fichiers : `protocole.py` définit le format des paquets, `tampon.py` contient le tampon circulaire, `synchro.py` date les consignes dans le temps de la carte, `interface.py` contient l'interface et `simulateur_carte.py` imite la carte pour les essais.

### Protocole de communication

Le format des paquets est celui du code de la partie 3. Les échanges utilisent UDP : une perte de paquet ne fait que retirer quelques points des graphiques, alors que TCP retarderait toutes les données suivantes pour retransmettre le paquet perdu, ce qui nuirait à l'affichage en temps réel. Les nombres sont codés en virgule flottante de 32 bits en little-endian, l'ordre natif de l'ARM et du PC, ce qui évite toute conversion du côté de la carte.

| Sens | Port | Contenu | Taille |
|:--|:--:|:--|:--:|
| PC → carte | 5005 | Consigne $\omega_L^*$ [rad/s] et couple résistif $T_L$ [N·m] | 8 octets |
| Carte → PC | Port source de la commande | $N$ fois $(t, i_a, \omega_m, \omega_L)$, sans en-tête | $16N$ octets |

: Format des paquets UDP échangés entre la carte et le PC {#tbl-protocole}

La carte garde un échantillon par milliseconde, soit un facteur de décimation de 100 sur le pas de calcul de 10 µs, et les regroupe par paquets de $N = 50$. Elle envoie donc 20 paquets de 800 octets par seconde, soit 16 ko/s, ce qui est négligeable sur un lien Ethernet. La carte n'a pas besoin de connaître l'adresse du PC : elle envoie ses mesures à l'adresse d'où provient la dernière commande reçue. L'interface envoie donc une commande dès la connexion. Comme les paquets n'ont pas d'en-tête, l'interface détecte les pertes à partir du temps $t$ des échantillons : un saut de plus d'une période entre deux paquets correspond à des échantillons perdus, et un temps qui recule signale un redémarrage de la carte.

### Réception et affichage

Une minuterie Qt déclenche environ 30 fois par seconde la lecture de tous les paquets en attente sur un socket non bloquant, puis la mise à jour des graphiques. Tout se fait donc dans le fil principal de l'interface, sans fil d'exécution supplémentaire ni verrou. Le tampon de réception du socket est porté à 1 Mo afin qu'aucun paquet ne soit perdu entre deux lectures.

Chaque paquet valide est décodé directement dans un tableau NumPy, puis copié dans un tampon circulaire qui conserve les 120 dernières secondes, soit 120 000 échantillons. Les paquets dont la taille n'est pas un multiple de celle d'un échantillon sont rejetés et comptés. Les graphiques affichent seulement la fenêtre de temps choisie, de 10 s par défaut, et pyqtgraph réduit le nombre de points tracés à la résolution de l'écran tout en conservant les extremums, de sorte que les oscillations rapides restent visibles. Le panneau d'état indique si des données arrivent, le nombre de paquets reçus, le nombre d'échantillons perdus et les dernières valeurs de $i_a$ et de $\omega_L$.

### Envoi et datation des consignes

La consigne de vitesse peut être saisie en rad/s ou en tr/min. Elle est toujours convertie en rad/s avant l'envoi, et le graphique des vitesses suit l'unité choisie. Le couple résistif vaut 5 N·m par défaut, comme l'exige l'énoncé. Chaque clic sur *Envoyer* transmet un paquet de commande, et la consigne est tracée en pointillé sur le graphique des vitesses.

Pour la validation, l'interface exporte en CSV les colonnes $t$, $i_a$, $\omega_m$, $\omega_L$, $\omega_L^*$ et $T_L$. La carte n'envoie toutefois pas la consigne en vigueur. L'interface tient donc un journal des consignes qu'elle envoie, daté dans le temps de la carte. Pour chaque paquet reçu, l'écart entre l'heure du PC à la lecture et le temps $t$ du dernier échantillon vaut le décalage entre les deux horloges, plus un retard variable dû à l'envoi, au réseau et à l'attente de la minuterie. Le minimum de cet écart sur les 10 dernières secondes élimine la partie variable, selon le même principe que le filtre de minimum de NTP, et suit la lente dérive entre les deux horloges. Le temps courant de la carte est alors estimé en retranchant ce décalage de l'heure du PC au moment de l'envoi.

### Simulateur de la carte

Pour développer et tester l'interface sans dépendre du matériel, `simulateur_carte.py` se comporte comme la carte vue du réseau : il attend une commande, puis envoie ses mesures au même rythme et dans le même format. Il calcule un modèle moyenné du système, sans la commutation du convertisseur, avec les paramètres et les gains PI du modèle Simulink fourni : filtre LC du convertisseur abaisseur, induit du moteur, modèle mécanique à deux masses et contrôle en cascade avec la saturation de l'intégrateur de courant à 0. Il utilise un pas de 50 µs, la période de la MLI, ce qui suffit pour un affichage décimé à 1 ms. Le temps simulé suit le temps réel par tranches de 2 ms, de sorte qu'une consigne reçue est appliquée en quelques millisecondes, comme sur la carte. La @fig-simulateur montre sa réponse à un échelon de consigne puis à un échelon de couple.

![Réponse du simulateur à un échelon de consigne de vitesse (t = 1 s), puis à un échelon de couple résistif (t = 6 s)](fig/python-simulateur.png){#fig-simulateur width=90%}

La vitesse de la charge suit la consigne et revient à 100 rad/s après l'augmentation du couple. Les courants du modèle moyenné présentent toutefois une oscillation entretenue d'environ 320 Hz, qui correspond à la résonance du filtre LC du convertisseur. Elle est identique avec un pas de 10 µs : elle provient donc du modèle et de ses gains, et non du pas du simulateur.

### Essais

Avec le simulateur, la réception a traité 20 paquets par seconde sans aucune perte, et les paquets dont la taille est invalide ont été rejetés. Le tampon circulaire a été vérifié lorsqu'il déborde, y compris lorsqu'un seul ajout dépasse sa capacité. Les consignes datées par l'interface ont été comparées aux instants où le simulateur les a réellement appliquées : l'écart est inférieur à 1 ms. Ces vérifications sont automatisées dans `tests.py`.

La chaîne complète a ensuite été vérifiée à partir d'un export CSV de l'interface : 32 600 échantillons reçus du simulateur, sans perte, avec trois changements de consigne et de couple envoyés depuis l'interface. Les consignes du journal ont été rejouées hors ligne dans le modèle du simulateur, sans réseau ni interface, et les deux réponses ont été superposées (@fig-validation-simulateur). L'écart sur $\omega_L$ est de 0,024 rad/s RMS pour une variation de 30 rad/s. Il ne dépasse 0,1 rad/s que pendant quelques dizaines de millisecondes après chaque changement de consigne, l'effet de l'erreur de datation de quelques millisecondes. En régime permanent, $\omega_L$ suit la consigne à moins de 0,08 rad/s, et le courant moyen vaut $T_L / k_t$ à moins de 0,1 % près. L'export CSV fournit donc des données fiables pour la validation sur la carte.

![Vitesse de la charge reçue par l'interface et rejouée hors ligne à partir du journal des consignes (haut), et écart entre les deux (bas)](fig/python-validation-simulateur.png){#fig-validation-simulateur width=90%}

L'interface a enfin été essayée avec la carte, les trois cœurs en fonctionnement (20 décembre). La consigne de vitesse est passée de 0 à 100 rad/s, puis le couple résistif de 5 à 10 N·m environ 14 s plus tard (@fig-carte-echelons). Sur 61,3 s d'enregistrement, soit 61 300 échantillons à 1 kHz, aucun échantillon n'a été perdu. Le courant d'induit moyen passe de 16,67 A à 33,33 A, ce qui correspond bien au couple résistif divisé par la constante de couple. Cet essai visait la chaîne d'acquisition : la carte tournait déjà depuis environ 45 minutes et avait reçu d'autres consignes. Ses intégrateurs n'étaient donc pas à zéro, et sa réponse à l'échelon de vitesse est plus lente (90 % de la consigne en 0,60 s, sans dépassement). La validation des modèles a été refaite à partir d'un lancement neuf (section sur la validation, @fig-validation-1khz). Les données sont dans `python/validation/essai_carte_100rads_10Nm.csv`.

![Interface connectée à la carte : échelon de vitesse de 0 à 100 rad/s, puis échelon de couple de 5 à 10 N·m](fig/python-carte-echelons.png){#fig-carte-echelons width=90%}

Cinq corrections ont été nécessaires pendant cet essai :

- Le délai interne d'émission RGMII de la puce Ethernet KSZ9131 est désactivé au démarrage : la carte recevait les trames du PC, mais ses réponses arrivaient corrompues. Le délai est maintenant activé dans `configure_phy_100m_fd()` (R5 n° 0);
- L'interface ignore désormais les paquets qui ne viennent pas de l'adresse de la carte, car un simulateur resté ouvert sur le PC envoyait aussi sur le port 5006;
- L'export CSV écrit le temps au 0,1 ms près, au lieu de six chiffres significatifs, qui ne suffisaient plus après environ 2 000 s de fonctionnement;
- Avec Anaconda, PySide6 ne se charge pas (`DLL load failed`) : l'interface utilise alors PyQt5, fourni avec Anaconda;
- Avec une fenêtre d'affichage de 25 s ou plus, l'interface ne répondait plus à la saisie : les courbes sont maintenant tracées avec un trait de 1 pixel, que Qt dessine beaucoup plus rapidement.

Les temps de traitement de l'interface ont été mesurés afin de vérifier qu'ils tiennent dans la période de rafraîchissement d'environ 33 ms (@tbl-temps-interface). La première mesure a montré que l'extraction de la fenêtre affichée copiait les 120 s du tampon à chaque image, ce qui prenait jusqu'à 9,3 ms. Le tampon estime maintenant le nombre d'échantillons de la fenêtre à partir de la période d'échantillonnage et ne copie que celle-ci, ce qui ramène le pire cas mesuré à 0,52 ms. Ces maximums sont mesurés et non garantis, puisque le système d'exploitation du PC n'est pas temps réel, ce qui est acceptable pour un affichage dont la contrainte est souple.

| Opération | Moyenne | Maximum mesuré |
|:--|--:|--:|
| Décodage d'un paquet | 1,0 µs | 42 µs |
| Ajout de 50 échantillons au tampon | 13 µs | 0,90 ms |
| Extraction d'une fenêtre de 10 s (avant optimisation) | 2,7 ms | 9,3 ms |
| Extraction d'une fenêtre de 10 s (après optimisation) | 0,12 ms | 0,52 ms |

: Temps de traitement de l'interface par image (20 000 mesures, 500 pour l'extraction) {#tbl-temps-interface}

Le simulateur cadence ses calculs sur une échéance absolue : le nombre de pas à calculer est déduit du temps écoulé depuis le départ, et non du temps écoulé depuis le dernier calcul, comme le fait `vTaskDelayUntil` dans FreeRTOS. Sur 220 paquets, l'intervalle moyen vaut 49,99 ms avec un écart-type de 1,1 ms, et l'écart entre le temps simulé et le temps réel reste borné à 3,6 ms : la gigue de chaque période ne s'accumule pas. Comme chaque échantillon est horodaté par la carte, cette gigue n'a aucun effet sur l'exactitude des courbes affichées.

# Validation

<!--
Responsable : Yohan Lefebvre
Comparer le SoC au modèle Simulink hors ligne : superposer ia(t) et ωL(t).
Préciser les conditions : valeur de la consigne, du couple, durée,
décimation des données du SoC.
-->

La validation s'est faite en deux étapes : d'abord hors carte, en comparant le code embarqué à la référence du modèle fourni, puis sur la carte, en comparant le SoC au code embarqué.

**1. Hors carte : code embarqué contre référence.** La **co-simulation** (`outils_partie1/vitis_partie1/tests/cosim.c`) exécute le code embarqué réel : le modèle du FPGA, bit pour bit identique au VHDL, à 200 ns avec la MLI à 20 kHz ; `mech_model.c` à 10 µs ; `control.c` (courant à 50 µs, vitesse à 100 µs). Les unités échangent leurs valeurs au top de 10 µs. Une seconde vérification exécute les vraies routines d'interruption de la partie 2 avec nos modèles intégrés : 0 écart sur $i_a$, $i_L$, $v_C$ et le rapport cyclique.

La référence est la structure du modèle Simulink fourni (même fonction MATLAB du buck, mêmes PI, mêmes retards), reproduite en Python (`outils_partie1/ref_prof.py`), car MATLAB n'était pas disponible pendant cette étape. Elle donne les mêmes courbes que les scopes du modèle original à 5 kHz : pic de $i_a$ de 176 A, et $\omega_L$ qui culmine à 105,5 rad/s à 0,92 s. Pour la comparaison, elle tourne avec `fsw = 20e3` au pas de 1 µs, le couple résistif appliqué à la charge. Au pas de 10 µs du modèle fourni, une période MLI ne compte que 5 pas ; lancé ainsi à 20 kHz, il donne un pic de 280 A au lieu d'environ 155 A.

**2. Sur la carte : SoC contre co-simulation.** Les parties 1 et 2 intégrées tournent sur la ZUBoard. Conditions :

- départ d'un lancement neuf (intégrateurs à zéro), $T_L = 5$ N·m ;
- échelon de consigne de 0 à 100 rad/s, observé pendant 5 s ;
- puis échelon de $T_L$ de 5 à 10 N·m, observé pendant 5 s ;
- acquisition : lecture des registres de `sync_core` par le débogueur (XSCT), environ 16 lectures par seconde, temps donné par l'horloge du PC. Il n'y a pas de décimation au sens de la chaîne Ethernet : chaque lecture est un instantané d'un pas de 10 µs. La chaîne des parties 3 et 4 a ensuite permis une acquisition à 1 kHz (@fig-validation-1khz).

![Validation sur la carte : ωL et ia du SoC (points) superposés à la co-simulation (traits), pour l'échelon de vitesse et l'échelon de couple](fig/validation-soc-echelons.png)

La validation a enfin été reprise sur la carte le 20 décembre, à 1 kHz, avec l'acquisition des parties 3 et 4. La carte part d'un lancement neuf, avec une consigne nulle pendant environ 135 s ; elle reçoit ensuite l'échelon de vitesse, puis l'échelon de couple 7,86 s plus tard, envoyés par l'interface. L'interface a reçu 18 600 échantillons à 1 kHz après l'échelon de vitesse, sans aucune perte. La co-simulation est lancée aux mêmes instants et avec les mêmes pas, dans deux conditions initiales : au repos (intégrateurs et courant à zéro) et en équilibre (consigne nulle pendant 60 s, ce qui donne le même état que la carte au moment de l'échelon : $\omega_L = -0{,}56$ rad/s et $i_a = 16{,}67$ A).

| Critère | Carte (1 kHz) | Co-simulation en équilibre | Co-simulation au repos |
|:--|:--:|:--:|:--:|
| $t_{90}$ ($\omega_L \geq 90$ rad/s) | 0,424 s | 0,404 s | 0,474 s |
| Pic de $\omega_L$ | 109,9 rad/s à 0,81 s | 112,8 rad/s à 0,79 s | 108,0 rad/s à 0,85 s |
| Creux de $\omega_L$ après l'échelon de couple | 89,0 rad/s à 0,28 s | 89,0 rad/s à 0,28 s | 89,0 rad/s à 0,28 s |
| $i_a$ moyen à 5 N·m / à 10 N·m | 16,62 A / 33,71 A | 16,61 A / 33,71 A | 16,65 A / 33,71 A |
| $\omega_L$ 5 s après l'échelon de couple | 99,48 rad/s | 99,47 rad/s | 99,48 rad/s |

: Validation à 1 kHz : carte contre co-simulation partie en équilibre et au repos {#tbl-validation-1khz}

L'échelon de couple, qui part d'un régime permanent, se superpose à la co-simulation : même creux, au même instant, et même courant moyen. Le courant $i_a$ de la carte reste dans l'enveloppe de la co-simulation pendant les deux échelons, et sa moyenne et son écart-type concordent à 2 % près, même si l'acquisition à 1 kHz ne voit qu'un échantillon de l'oscillation du filtre LC tous les 100 pas. L'échelon de vitesse, lui, dépend de l'état des intégrateurs au départ : la carte se situe entre les deux conditions initiales de la co-simulation, avec un pic 2,8 rad/s (2,5 %) sous celui de la co-simulation en équilibre. Sur l'ensemble de l'essai, l'écart RMS de $\omega_L$ avec la co-simulation en équilibre est de 0,75 rad/s. Le détail et le script d'analyse sont dans `Env Claude/INTEGRATION/validation/ANALYSE_VALIDATION.md`, section 6.

![Validation à 1 kHz : ωL et ia de la carte, reçus par l'interface, superposés à la co-simulation en équilibre, pour l'échelon de vitesse et l'échelon de couple](fig/validation-soc-1khz.png){#fig-validation-1khz width=100%}

## Échelon de consigne de vitesse

<!-- Figure(s) : ia(t) et ωL(t), SoC et Simulink superposés. -->

![Échelon de consigne : co-simulation du code embarqué et référence](fig/validation-echelon-vitesse.png)

Hors carte, la co-simulation et la référence se superposent : même accélération, à environ 70 A ; même dépassement (108,0 rad/s contre 108,6 rad/s) ; même courant moyen en régime établi (16,6 et 16,4 A, contre 16,7 A en théorie, soit $T_L/k_t$).

Sur la carte, $\omega_L$ suit la co-simulation à quelques rad/s près pendant toute la réponse :

| Critère | SoC | Co-simulation |
|:--|:--:|:--:|
| Temps pour atteindre 90 rad/s | 0,45 s | 0,47 s |
| Pic de $\omega_L$ | 106,7 rad/s à 0,81 s | 108,0 rad/s à 0,85 s |
| $i_a$ moyen en régime établi | 16,1 A | 16,6 A |

## Échelon de couple résistif

<!-- Figure(s) : ia(t) et ωL(t), SoC et Simulink superposés. -->

![Échelon de couple résistif de 5 à 10 N·m : co-simulation et référence](fig/validation-echelon-couple.png)

Après l'échelon, la vitesse chute puis remonte lentement, parce que le gain intégral de vitesse est faible ($K_i = 0{,}3$). Le courant moyen passe d'environ 16,6 A à environ 33,4 A ($T_L/k_t = 33{,}3$ A).

| Critère | SoC | Co-simulation | Référence |
|:--|:--:|:--:|:--:|
| Creux de $\omega_L$ | 89,0 rad/s à 0,25 s | 90,0 rad/s à 0,28 s | 88,7 rad/s |
| $i_a$ moyen après l'échelon | 32,9 A | 33,4 A | 34,1 A |

## Analyse des écarts

<!-- Écarts observés (amplitude, retard, oscillations) et leurs causes. -->

**Code embarqué (co-simulation) contre référence :**

| Indicateur | Code embarqué (co-sim.) | Référence | Écart |
|:--|:--:|:--:|:--:|
| Pic de $\omega_L$ (rad/s) | 108,0 | 108,6 à 0,99 s | −0,6 |
| Temps pour atteindre 90 rad/s (s) | 0,47 | 0,54 | −0,07 |
| $i_a$ moyen, $T_L = 5$ N·m (A) | 16,6 | 16,4 | +0,2 |
| Creux de $\omega_L$ après l'échelon de couple (rad/s) | 90,0 | 88,7 | +1,3 |
| $i_a$ moyen, $T_L = 10$ N·m (A) | 33,4 | 34,1 | −0,7 |

Ces écarts viennent de la résolution de la MLI (250 niveaux sur la carte, contre 50 dans la référence au pas de 1 µs, d'où une réponse un peu plus lente de la référence), des retards d'échange (un top de 10 µs entre les unités, boucles à 50 et 100 µs) et d'un pic de démarrage légèrement différent (environ 151 A contre 155 A).

**SoC contre co-simulation :**

- **Dynamique mécanique.** Les écarts sur le pic (−1,3 rad/s) et sur le creux (−1,0 rad/s) sont de l'ordre de la précision de la mesure : à environ 16 lectures par seconde, le vrai maximum ou minimum peut tomber entre deux lectures. Au début de l'échelon de vitesse, le SoC paraît légèrement en avance (11,4 contre 7,7 rad/s à 0,07 s) : la première lecture arrive quelques dizaines de millisecondes après la consigne, et le temps vient de l'horloge du PC (±10 ms environ).
- **Courant $i_a$.** Il oscille d'environ ±20 à 30 A à cause de la résonance du filtre LC (voir plus bas). Les instantanés du SoC tombent dans l'enveloppe de la co-simulation, et les moyennes concordent à 3 % près avec la co-simulation et avec $T_L/k_t$. Une superposition point par point de $i_a(t)$ demande une acquisition à 1 kHz au moins (parties 3 et 4).
- **État initial des intégrateurs.** Un premier essai, commencé par une consigne nulle pendant 5 s alors que la charge tournait à 100 rad/s, a donné une montée sans dépassement (90 rad/s atteints en 1,05 s). Pendant la décélération, l'intégrateur du PI de vitesse avait perdu environ 20 N·m, qu'il a dû regagner. Ce n'est pas un défaut des modèles : la référence et la co-simulation partent du repos avec des intégrateurs à zéro, comme l'essai retenu.

Les deux simulations et le SoC partagent par ailleurs deux limites du modèle fourni :

- **Seuil de la diode.** Le seuil de 0,1 V laisse passer jusqu'à $0{,}1/R_{on} = 100$ A en sens inverse avant de bloquer la diode. C'est pourquoi $i_L$ devient parfois négatif et pourquoi la conduction discontinue n'apparaît presque jamais.
- **Résonance LC.** Le filtre résonne vers 290 Hz sans presque aucun amortissement, d'où les oscillations de $v_C$, de $i_L$ et de $i_a$.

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
| FPGA | Modèle électronique | 200 ns | 200 ns (20 cycles à 100 MHz) | 110 ns (11 cycles, latence fixe) ; WNS +5,250 ns | Valeurs figées 2 cycles (20 ns) avant la capture de `sync_core` ; $e$ prise en compte au top suivant |
| FPGA | MLI | 50 µs (20 kHz) | 50 µs (250 pas de 200 ns) | — (matériel) | Rapport cyclique appliqué au début de la période suivante, juste après le calcul du R5 |
| ARM-A53 | Modèle mécanique | 10 µs | 10 µs (interruption du top du FPGA) | 3,11 µs (moyenne 2,98 µs) | Latence d'interruption max 0,84 µs ; lecture AXI 250 ns |
| ARM-R5 (1) | Boucle de courant | ≈ 10 µs | 50 µs (1 top sur 5, synchronisé sur la MLI) | 5,64 µs (routine complète, moyenne 3,98 µs) | Latence d'interruption max 0,57 µs ; lecture AXI 400 ns |
| ARM-R5 (1) | Boucle de vitesse | Multiple du pas de courant | 100 µs (2 × 50 µs) | incluse dans la ligne précédente | 1 top (lecture de $\omega_L$ écrite par l'A53) |
| ARM-R5 (0) | FreeRTOS, lwIP (vidange OCM 10 ms, décimation 1:100, tampon circulaire, UDP 50 ms) | — | 10 ms (vidange OCM) / 50 ms (UDP, 20 paquets/s) | Vidange OCM (lot ≤ 1 030 éch.) : 456 µs (4,6 % de 10 ms) ; envoi UDP (800 o) : 38 µs ; réc. UDP + `cmd_write` : 22 µs ; push : 9,93 µs (0 débordement sur 7 740 paquets) | RTT Ethernet (ping) < 1 ms ; lien 100 Mbps Full Duplex |
| PC | Interface Python (réception et affichage) | ≈ 33 ms (30 images/s) | 33 ms (minuterie Qt) | 0,52 ms (extraction de la fenêtre affichée, maximum mesuré) | Moins de 0,1 s entre la carte et l'écran (paquet de 50 ms + minuterie de 33 ms) |

<!-- À FUSIONNER (Yohan et Sokhna) : deux versions de ce tableau existaient. Celle de la partie 1 (ci-dessus) contient les mesures avec les modèles ; celle de la partie 2 (ci-dessous) contient les mesures en mode TEST et les notes. Gardez un seul tableau, puis retirez ce commentaire. -->

| Unité de calcul | Tâche | Pas exigé | Pas retenu | Temps d'exécution pire cas | Latence de communication |
|:--|:--|:--:|:--:|:--:|:--:|
| FPGA | Modèle électronique | 200 ns | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| FPGA | MLI | 50 µs (20 kHz) | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| ARM-A53 | Modèle mécanique | 10 µs | [À COMPLÉTER] | [À COMPLÉTER] | IRQ : 470 ns moy., 2,47 µs max ; lecture AXI : 250 ns |
| ARM-R5 (0) | Boucle de courant | ≈ 10 µs | [À COMPLÉTER] | [À COMPLÉTER] | IRQ : 490 ns moy., 550 ns max ; lecture AXI : 400 ns |
| ARM-R5 (0) | Boucle de vitesse | Multiple du pas de courant | [À COMPLÉTER] | [À COMPLÉTER] | [À COMPLÉTER] |
| ARM-R5 (1) | FreeRTOS, lwIP (vidange OCM 10 ms, décimation 1:100, tampon circulaire, UDP 50 ms) | — | 10 ms (vidange OCM) / 50 ms (UDP, 20 paquets/s) | Vidange OCM (lot ≤ 1 030 éch.) : 456 µs (4,6 % de 10 ms) ; envoi UDP (800 o) : 38 µs ; réc. UDP + `cmd_write` : 22 µs ; push : 9,93 µs (0 débordement sur 7 740 paquets) | RTT Ethernet (ping) < 1 ms ; lien 100 Mbps Full Duplex |
| FPGA | Base de temps et valeurs figées (`sync_core`) | 10 µs | 10 µs | 1 cycle (10 ns) | – |
| ARM-A53 | Synchronisation et échanges (mode TEST) | 10 µs | 10 µs | 1,89 µs (1,59 µs moy.) | inclus ci-dessus |
| ARM-R5 (contrôle) | Synchronisation et échanges (mode TEST) | 10 µs | 10 µs | 2,89 µs (2,82 µs moy.) | inclus ci-dessus |

Note : dans notre implémentation, le contrôle tourne sur le R5 n° 1 et FreeRTOS avec lwIP sur le R5 n° 0 (projet d'exemple du cours). Les numéros (0) et (1) du tableau sont donc inversés par rapport au matériel.

Pire cas d'occupation d'un pas de 10 µs, en mode TEST : (2,47 µs + 1,89 µs) / 10 µs = 44 % pour l'A53, et (0,55 µs + 2,89 µs) / 10 µs = 34 % pour le R5. Il reste donc environ 5,6 µs par pas sur l'A53 et 6,5 µs sur le R5 pour les calculs des modèles. La latence du R5 ne varie que de 60 ns (490 à 550 ns), ce qui confirme le déterminisme du mécanisme. Une lecture AXI coûte 400 ns depuis le R5 contre 250 ns depuis l'A53, car le port HPM0_FPD est dans le domaine FPD, plus éloigné du R5 ; le port HPM0_LPD réduirait cette latence pour le contrôle.

## Justification des pas retenus

<!-- Pour chaque pas différent du pas exigé : pourquoi, et l'effet. -->

- **Modèle électronique (200 ns)** : le pas exigé est respecté ; le calcul n'occupe que 11 cycles sur 20.
- **Boucle de courant (50 µs au lieu d'environ 10 µs)** : le rapport cyclique n'est appliqué qu'une fois par période MLI de 50 µs ; le calcul est synchronisé sur cette période. Effet sur $\omega_L$ en co-simulation : moins de 0,05 rad/s.
- **Boucle de vitesse (100 µs)** : multiple du pas de courant, comme demandé ; sa bande passante est d'environ 1 Hz.

<!-- À FUSIONNER (Yohan et Sokhna) : deux versions de cette section existaient (partie 1 ci-dessus, partie 2 ci-dessous). Elles se contredisent sur la boucle de vitesse (100 µs ou 50 µs) : gardez la valeur réellement implémentée, puis retirez ce commentaire. -->

- **Boucle de courant : 50 µs au lieu d'environ 10 µs.** Le rapport cyclique n'est appliqué qu'une fois par période de MLI (50 µs à 20 kHz) : un calcul plus fréquent produirait des valeurs jamais utilisées. Le R5 calcule le contrôle 1 pas sur 5, et la MLI redémarre sa période sur le même signal de pas (`step_tick`) : chaque nouveau rapport cyclique est prêt pour la période suivante. L'effet est un retard d'au plus une période de MLI, inhérent à toute commande échantillonnée à la fréquence de la MLI.
- **Boucle de vitesse : 50 µs**, un multiple entier du pas de la boucle de courant, comme demandé.
- **Vitesse $\omega_L$ lue par le R5 avec un pas de retard (10 µs).** L'A53 et le R5 démarrent au même instant ; le R5 utilise donc la valeur du pas précédent. Ce retard est fixe et négligeable devant la constante de temps mécanique.

# Conclusion

<!--
Responsable : Sébastien Cabana
Texte rédigé à partir des problèmes listés par chaque membre (liste d'origine ci-dessous, invisible dans le PDF).

- **Problème :** `Undefined function 'power_analyze'` au lancement de `Matrix_GEN.m` — **Cause :** Simscape Electrical non installé (licence disponible) — **Solution ou contournement :** installation par l'Add-On Explorer ; équations du buck réécrites à la main en Python pour vérifier les matrices (écart de 2e-13).
- **Problème :** `Matrix_mec.m` ne s'exécute pas — **Cause :** variable `Ks` au lieu de `ks` — **Solution ou contournement :** correction ; nouveau script `Matrix_mec_3etats.m` à 3 états avec l'entrée TL séparée.
- **Problème :** la référence Simulink lancée à 20 kHz donne un pic de courant de 280 A — **Cause :** au pas de 10 µs, une période MLI ne compte que 5 pas — **Solution ou contournement :** référence relancée au pas de 1 µs.
- **Problème :** le courant iL devient négatif malgré la diode — **Cause :** le seuil de 0,1 V du modèle fourni laisse passer jusqu'à 100 A en sens inverse — **Solution ou contournement :** seuil conservé pour rester comparable à la référence ; limite documentée.
- **Problème :** précision insuffisante du FPGA en flottant 32 bits — **Cause :** les incréments d'état par pas de 200 ns sont environ 10⁶ fois plus petits que les états — **Solution ou contournement :** virgule fixe 36 bits en forme delta, arrondi unique, accumulateurs 76 bits.
- **Problème :** erreur de compilation VHDL « no declaration for fs » — **Cause :** la constante `FS` entre en conflit avec l'unité de temps `fs` (femtoseconde) — **Solution ou contournement :** constantes renommées `F_X`, `F_CA`, `F_CC`.
- **Problème :** la version du modèle du buck calculée en un seul cycle échoue au timing (WNS −6,384 ns) alors que la simulation est parfaite — **Cause :** la simulation suppose des calculs instantanés ; le pas complet forme un chemin de 16,4 ns pour 10 ns disponibles — **Solution ou contournement :** registres entre les étages de chaque produit scalaire (versions parallèle et pipeline).
- **Problème :** formats incompatibles entre la partie 1 et la partie 2 (rapport cyclique de 0 à 5 000 au lieu de 0 à 250, flottants 32 bits au lieu de Q16.16) — **Cause :** interface définie séparément par chaque partie — **Solution ou contournement :** conversions dans le code C des deux cœurs, sans modifier le bloc `sync_core` ; documentées dans `INTEGRATION/MODIFICATIONS_INTEGRATION.md`.
- **Problème :** caractères accentués mal affichés dans Vivado, puis caractère « œ » refusé — **Cause :** Vivado lit les sources en Latin-1 ; « œ » n'existe pas dans cet encodage — **Solution ou contournement :** sources VHDL enregistrées en Latin-1, « œ » remplacé par « oe ».
- **Problème :** `sim_core` ne peut pas être ajouté tel quel au *block design*, et sa base de temps n'est pas alignée sur celle de `sync_core` — **Cause :** ports `signed`/`unsigned`, reset actif à 1, deux compteurs de 10 µs indépendants — **Solution ou contournement :** enveloppe `sim_core_bd.vhd` : conversions de types et de reset, démarrage aligné sur le 5ᵉ `step_tick`, réalignement après chaque arrêt de la base de temps.
- **Problème :** à l'ouverture du projet Vivado de la partie 2, le PS est verrouillé et l'interruption du FPGA disparaît — **Cause :** carte du projet (`BoardPart`) non définie, et IRQ0 désactivée dans le `.xci` du PS — **Solution ou contournement :** installation des fichiers de la carte ZUBoard 1.2, définition du `board_part`, IRQ0 réactivée et reliée à `sync_core`.
- **Problème :** premier bitstream sans le modèle du buck (0 DSP, 8 981 cellules supprimées) — **Cause :** l'interconnexion AXI était revenue à un seul port maître ; `sync_core`, déconnecté du PS, était entièrement optimisé — **Solution ou contournement :** `NUM_MI = 2` et liaison `M01_AXI → sync_core` refaite ; 82 DSP retrouvés.
- **Problème :** le R5 s'arrête dans `Xil_DataAbortHandler` après le premier pas — **Cause :** l'ECC des mémoires TCM n'est pas initialisé par le chargement JTAG — **Solution ou contournement :** mise à zéro des TCM par XSCT, puis rechargement du R5 (script `lancer_r5.tcl`).
- **Problème :** après un rechargement du R5, plus aucune interruption n'arrive au R5 — **Cause :** le R5 a été arrêté au milieu de sa routine d'interruption ; l'IRQ 121 est restée « active » dans son GIC — **Solution ou contournement :** le script ne recharge le R5 que s'il est bloqué (compteur de pas figé).
- **Problème :** une remise à zéro des statistiques par le débogueur fait manquer 337 pas à l'A53 — **Cause :** les écritures passaient par la cible A53 et le perturbaient — **Solution ou contournement :** écritures par la cible `PSU`.
- **Problème :** Vivado échoue à l'implémentation (opt_design, `dbg_hub`) — **Cause :** chemin du projet trop long sous Windows pour générer le module de débogage de l'ILA de l'exemple — **Solution ou contournement :** ILA supprimée, elle ne servait qu'à observer le compteur de l'exemple.
- **Problème :** risque d'écraser des programmes en DDR — **Cause :** le R5 n° 0 (exemple lwIP) occupe la DDR à partir de 0x100000 et l'A53 démarre à 0x0 — **Solution ou contournement :** contrôle placé entièrement dans les TCM du R5 n° 1 ; programme de l'A53 déplacé à 0x10000000.
- **Problème :** le R5 n° 1 s'arrête sur une *data abort* après le premier pas — **Cause :** les TCM ont un code correcteur d'erreurs (ECC) que le chargement par JTAG n'initialise pas ; la première écriture d'un octet dans la pile (`xil_printf`) déclenche l'erreur — **Solution ou contournement :** remise à zéro des deux TCM par XSCT (`mwr`) avant le chargement du programme.
- **Problème :** Vitis refuse de lancer le R5 dans une deuxième session (erreur « can't read map ») — **Cause :** limitation de Vitis 2022.2 sans réinitialisation de la carte — **Solution ou contournement :** une seule configuration de lancement charge l'A53 et le R5 n° 1 en même temps ; le code gère l'ordre de démarrage.
- **Problème :** maximums de latence faussés — **Cause :** le lancement par le débogueur suspend les cœurs au démarrage — **Solution ou contournement :** statistiques remises à zéro en cours de fonctionnement, base de temps arrêtée pendant l'opération.
- **Problème :** deux R5 en mode split partagent le même contrôleur d'interruptions (GIC) — **Cause :** l'initialisation du GIC par un cœur peut effacer la configuration de l'autre — **Solution ou contournement :** ordre de lancement fixe (R5 n° 0, puis A53, puis R5 n° 1) ; option `USE_AMP=1` sur le R5 n° 1 si nécessaire.
- **Problème :** dérive temporelle rapide et saturation du tampon en mode test FreeRTOS — **Cause :** `configTICK_RATE_HZ` vaut 100 Hz (1 tick = 10 ms) dans le BSP par défaut, donc `pdMS_TO_TICKS(1)` et `pdMS_TO_TICKS(5)` s'évaluaient à 0 tick (`vTaskDelay(0)` en boucle active) — **Solution ou contournement :** macro de délai minimal d'au moins 1 tick (`MS_TO_TICKS_SAFE`) et cadencement par `vTaskDelayUntil` (10 échantillons par tick de 10 ms en mode test ; vidange OCM toutes les 10 ms en mode intégré).
- **Problème :** lien Ethernet oscillant en boucle (`Ethernet Link up` / `Ethernet Link down`) puis désaccord 1000M/100M sur le PHY Microchip KSZ9131RNXC — **Cause :** avec `CONFIG_LINKSPEED100`, la tâche `link_detect_thread` (`tskIDLE_PRIORITY`) rappelle `configure_IEEE_phy_speed()`, qui déclenche un reset logiciel (`0x8000`) réactivant l'annonce 1000 Mbps par *strap* matériel alors que le GEM2 reste à 100 Mbps — **Solution ou contournement :** dans `main.c`, désactivation du polling périodique (`eth_link_status = ETH_LINK_UNDEFINED`) et renégociation 100 Mbps Full Duplex sans reset logiciel (`configure_phy_100m_fd()`), sans modifier le BSP.
- **Problème :** incompatibilité initiale entre l'exemple DMA (`0x07000000`) et la mémoire partagée OCM (`0xFFFC0000`) ainsi que double décimation — **Cause :** réutilisation initiale de `transfertDMA` et décimation présente à la fois dans `handoff_partie3.c` et dans l'insertion tampon — **Solution ou contournement :** retrait des appels DMA dans `main.c`, migration complète vers `sync_shared.h` (`Xil_SetMPURegion`, `ring_pop`, `cmd_write`) et décimation unique 1:100 dans `handoff_task`.
- **Problème :** gel d'Ethernet et de FreeRTOS sur le R5 n° 0 dès le lancement conjoint avec le R5 n° 1 — **Cause :** `XScuGic_CfgInitialize()` sur le R5 n° 1 appelait `XScuGic_Stop()` sans `USE_AMP=1`, désactivant les interruptions dans le GIC partagé — **Solution ou contournement :** ajout de `-DUSE_AMP=1` dans `extra_compiler_flags` du BSP de `Platform_R5_1` ; les trois cœurs fonctionnent ensuite ensemble avec 0 pas manqué et 0 débordement sur plus de 40 millions de pas.
- **Problème :** la carte ne répond pas au ping (« Destination host unreachable ») alors que le lien est à 100 Mbps des deux côtés — **Cause :** la puce Ethernet KSZ9131 démarre avec son délai interne d'émission RGMII désactivé (MMD 2, registre 77 = 0x16D1) ; la carte reçoit les requêtes ARP, mais ses trames arrivent corrompues au PC — **Solution ou contournement :** diagnostic par les compteurs du contrôleur Ethernet de la carte, lus par XSCT ; `configure_phy_100m_fd()` active les délais RX et TX avant de relancer l'autonégociation.
- **Problème :** temps aberrants et milliards d'échantillons « perdus » dans l'interface — **Cause :** un simulateur resté ouvert sur le PC envoyait lui aussi des paquets sur le port 5006 — **Solution ou contournement :** l'interface ignore tout paquet qui ne vient pas de l'adresse de la carte.
- **Problème :** temps du CSV arrondi à la même valeur pour plusieurs échantillons — **Cause :** export avec six chiffres significatifs, insuffisant après environ 2 000 s de fonctionnement — **Solution ou contournement :** temps écrit au 0,1 ms près.
- **Problème :** l'interface ne se lance pas avec Anaconda (`DLL load failed while importing QtCore`), puis ne répond plus à la saisie avec une fenêtre d'affichage de 25 s ou plus — **Cause :** PySide6 récent incompatible avec les bibliothèques C++ d'Anaconda ; tracé des courbes avec un trait de 1,5 pixel, beaucoup plus lent — **Solution ou contournement :** repli automatique sur PyQt5 ; trait de 1 pixel.
- **Problème :** Vitis ne se pilote pas facilement pour relancer les trois cœurs à chaque essai — **Cause :** lancement manuel en plusieurs étapes (configuration de lancement, puis script XSCT pour le R5) — **Solution ou contournement :** scripts XSCT (`vitis/scripts/`) qui créent l'espace de travail, compilent et lancent les trois cœurs dans le bon ordre, puis vérifient le réseau.
-->

Les trois modèles fonctionnent ensemble en boucle fermée sur la ZUBoard, synchronisés sur la base de temps de 10 µs de `sync_core`. Le FPGA respecte son horloge de 100 MHz avec une marge de 5,25 ns. Aucun pas n'a été manqué ni dépassé pendant un essai d'endurance d'environ 16 h, soit environ 5,7 milliards de pas. Au pire cas, un pas de 10 µs occupe 40 % du temps de l'A53 et 62 % de celui du R5 n° 1. Les réponses aux échelons de vitesse et de couple concordent avec la co-simulation : un temps de montée à 90 % de 0,45 s pour 0,47 s attendu, et un pic de vitesse de 106,7 rad/s pour 108,0 rad/s. Le R5 n° 0 a ensuite été intégré : les trois cœurs fonctionnent ensemble, sans pas manqué ni débordement sur plus de 40 millions de pas, et la vidange de la file en OCM n'occupe que 4,6 % de sa période de 10 ms. Du côté du PC, l'interface affiche les mesures en temps réel, envoie les consignes et exporte les données pour la validation. L'essai de bout en bout a été réussi : les échelons envoyés depuis l'interface ont été appliqués par la carte, sans aucun échantillon perdu. La validation a ensuite été reprise à 1 kHz avec cette chaîne complète : l'échelon de couple se superpose à la co-simulation (creux de 89,0 rad/s à 0,28 s dans les deux cas), et le courant $i_a$ reste dans la même enveloppe, avec une moyenne et un écart-type à 2 % près. L'échelon de vitesse dépend de l'état des intégrateurs au départ : la carte se situe entre la co-simulation partie au repos et celle partie en équilibre.

Les principaux problèmes sont venus de la précision et du timing du modèle du buck sur le FPGA. En virgule flottante de 32 bits, les incréments d'état calculés à chaque pas de 200 ns étaient environ un million de fois plus petits que les états eux-mêmes, et se perdaient dans l'arrondi. Le modèle a donc été réécrit en virgule fixe de 36 bits sous forme d'incréments, avec un seul arrondi et des accumulateurs de 76 bits. La première version, qui calculait tout le pas en un seul cycle, était parfaite en simulation mais échouait au timing (WNS de −6,384 ns), car la simulation comportementale suppose des calculs instantanés. Des registres ajoutés entre les étages des produits scalaires ont réglé le problème. Pour la référence, le modèle Simulink fourni, lancé à 20 kHz au pas de 10 µs, ne comptait que 5 pas par période de MLI et surestimait le pic de courant (280 A). Il a été relancé au pas de 1 µs. Le seuil de 0,1 V de la diode du modèle fourni laisse passer un courant inverse dans $i_L$. Il a été conservé pour que le modèle reste comparable à la référence, et cette limite est documentée. D'autres obstacles étaient plus simples : une boîte à outils manquante (Simscape Electrical), une variable mal nommée dans `Matrix_mec.m`, une constante VHDL `FS` en conflit avec l'unité `fs`, et des sources lues en Latin-1 par Vivado.

L'intégration a montré que la plupart des difficultés se trouvaient aux interfaces entre les parties. Chaque partie avait défini ses propres formats : un rapport cyclique de 0 à 5 000 au lieu de 0 à 250, et des valeurs en flottant au lieu de Q16.16. Des conversions ont été ajoutées dans le code C des deux cœurs, sans modifier `sync_core`. De même, la partie 3 reprenait au départ l'exemple DMA du cours, à une autre adresse que la mémoire partagée en OCM, et décimait les échantillons une seconde fois. Elle a été migrée vers l'interface commune `sync_shared.h`, avec une seule décimation. Le bloc `sim_core` a dû être enveloppé pour entrer dans le *block design* et pour aligner sa base de temps sur celle de `sync_core`. Plusieurs réglages se perdaient à l'ouverture des projets : la carte du projet Vivado, l'interruption du PS, et une liaison AXI dont l'absence faisait disparaître tout le modèle du buck du bitstream (0 DSP au lieu de 82). Pour éviter les chevauchements en DDR avec l'application lwIP du R5 n° 0, le contrôle a été placé dans les TCM du R5 n° 1, et le programme de l'A53 déplacé à 0x10000000. L'ILA de l'exemple, qui faisait échouer l'implémentation à cause d'un chemin trop long sous Windows, a été retirée. Du côté du PC, le format des paquets de la partie 3 différait de celui proposé au départ. L'interface a été adaptée à ce format : les pertes y sont détectées par le temps des échantillons, et les consignes sont datées dans le temps de la carte par une estimation de son horloge.

Le lancement et le débogage sur la carte ont aussi demandé des solutions particulières. Le R5 s'arrêtait sur une erreur de données dès le premier pas, parce que le chargement par JTAG n'initialise pas le code correcteur d'erreurs des TCM : elles sont maintenant remises à zéro par XSCT avant le chargement. Un rechargement du R5 au milieu de sa routine d'interruption laissait l'interruption active dans le GIC, et plus aucune n'arrivait. Le script de lancement ne recharge donc le R5 que s'il est bloqué. Les écritures du débogueur faites par l'A53 faisaient manquer des pas (337 lors d'une remise à zéro) : elles passent maintenant par la cible `PSU`. Vitis 2022.2 refusait de relancer le R5 dans une deuxième session de débogage : une seule configuration de lancement charge donc l'A53 et le R5 n° 1 ensemble. Comme les deux R5 en mode séparé partagent le même contrôleur d'interruptions (GIC), l'ordre de lancement a été fixé. Ce n'était pas suffisant : en s'initialisant, le R5 n° 1 désactivait les interruptions du GIC et figeait FreeRTOS et Ethernet sur le R5 n° 0. L'option `USE_AMP=1`, ajoutée au BSP du R5 n° 1, a réglé le problème. Enfin, les statistiques sont remises à zéro après le démarrage, car la suspension des cœurs par le débogueur faussait les maximums de latence.

Sur le R5 n° 0, deux problèmes venaient de la configuration par défaut. Avec un tick FreeRTOS de 10 ms, les délais de 1 ms et de 5 ms valaient 0 tick et transformaient l'attente en boucle active, ce qui faisait dériver la cadence et saturer le tampon. Une macro impose maintenant un délai d'au moins un tick, et la tâche est cadencée par `vTaskDelayUntil`. Le lien Ethernet oscillait aussi entre connecté et déconnecté : la vérification périodique du lien réinitialisait le PHY, qui annonçait de nouveau 1000 Mbps alors que le contrôleur restait à 100 Mbps. Cette vérification a été désactivée, et le PHY est configuré une seule fois à 100 Mbps en duplex intégral, sans modifier le BSP.

L'essai de bout en bout entre la carte et l'interface a révélé quatre derniers problèmes. D'abord, la carte ne répondait pas au ping, alors que le lien était établi à 100 Mbps des deux côtés. Les compteurs du contrôleur Ethernet de la carte, lus par le débogueur, ont montré qu'elle recevait bien les requêtes du PC, mais que ses réponses n'arrivaient jamais : la puce Ethernet KSZ9131 démarre avec son délai interne d'émission RGMII désactivé, ce qui corrompt les trames émises. Ce délai est maintenant activé à l'initialisation du réseau. Ensuite, l'interface affichait des temps aberrants : un simulateur resté ouvert sur le PC envoyait lui aussi des paquets sur le même port, et l'interface ignore maintenant tout paquet qui ne vient pas de la carte. Le temps exporté dans le CSV perdait aussi sa précision après environ 2 000 s, parce qu'il était écrit avec six chiffres significatifs. Enfin, avec Anaconda, PySide6 ne se chargeait pas, et l'interface utilise maintenant PyQt5 dans ce cas. Pour rendre ces essais répétables, des scripts XSCT créent l'espace de travail Vitis, compilent et lancent les trois cœurs dans le bon ordre, puis vérifient le réseau.

Ce projet montre qu'un système temps réel réparti se valide à plusieurs niveaux : chaque modèle contre sa référence, puis le timing du matériel, puis le pire cas mesuré sur la carte pendant une longue durée. Il montre aussi que les interfaces entre les unités de calcul, et entre les membres de l'équipe, doivent être définies tôt, dans un fichier commun, plutôt que découvertes à l'intégration.

# Annexes

<!--
Liste des codes et des configurations remis en pièce jointe
(nom du fichier ou du dossier + une ligne de description).
-->

- `Env Claude/0_PARTIE 1/1_1_ElecPuissance/Parallele - RETENUE/` (**version retenue**) : `sim_buck_pkg.vhd` (matrices et coefficients), `buck_model.vhd` (modèle du buck, architecture parallèle), `sim_core.vhd` (base de temps, top de 10 µs, échanges);
- `Env Claude/0_PARTIE 1/sim_core_bd.vhd` : enveloppe de `sim_core` pour le *block design* (alignement sur `sync_core`);
- `Env Claude/0_PARTIE 1/1_1_ElecPuissance/PIPELINE/` et `Non_opti/` : architectures de comparaison (pipeline et calcul en un cycle), avec l'analyse du timing de la seconde;
- `Env Claude/0_PARTIE 1/1_1_ElecPuissance/PIPELINE/Matrix_GEN.m`, `BUCK_200ns.mat`, `Buck_SPS.slx` : génération des matrices du buck au pas de 200 ns;
- `Env Claude/0_PARTIE 1/1_3_ModeleControle/pwm_gen.vhd` : MLI à 20 kHz;
- `Env Claude/0_PARTIE 1/1_2_ModeleMec/` : `Matrix_mec_3etats.m`, `MEC_3etats.mat`, `a53/mech_model.c` (modèle mécanique, MISRA-C:2012) et `a53/main.c` (application A53 intégrée);
- `Env Claude/0_PARTIE 1/1_3_ModeleControle/r5/` : `control.c` (contrôle en cascade, MISRA-C:2012) et `main.c` (application R5 intégrée);
- `Env Claude/INTEGRATION/` : projet Vivado du système complet, `MODIFICATIONS_INTEGRATION.md` (modifications et justifications), `lancer_r5.tcl` (lancement et mesures par XSCT), `validation/` (mesures sur la carte);
- `Env Claude/Mesures_integration_carte.md` : timing, budget temporel, endurance et mesures physiques sur la carte;
- `Env Claude/outils_partie1/` : génération des coefficients, référence de validation, étude de la virgule fixe, bancs d'essai VHDL, tests sur PC et co-simulation (`vitis_partie1/tests/`);
- `Zuboard_exemple_comm/Zuboard_Vivado/Zuboard_Vivado.srcs/sources_1/new/sync_core.v` : bloc de synchronisation (base de temps 10 µs, registres d'échange, compteur de mesure, mode TEST);
- `Zuboard_exemple_comm/Zuboard_Vivado/Zuboard_Vivado.srcs/sim_1/new/tb_sync_core.v` : banc d'essai de `sync_core`;
- `vitis/a53_meca/` : application de l'A53 (interruption de pas, appel du modèle mécanique, mesures et affichage du budget temporel);
- `vitis/r5_ctrl/` : application du R5 n° 1 (démarrage, interruption de pas, appel du contrôle, envoi des échantillons), dans les TCM;
- `vitis/partie2_pour_partie3/` : interface pour le R5 n° 0 (lecture des échantillons, écriture des consignes) et `sync_shared.h`;
- `vitis/README_partie2.md` : intégration dans Vivado et Vitis, procédure de lancement et de mesure sur la carte;
- `python/` : interface graphique (`interface.py`), format des paquets (`protocole.py`, `PROTOCOLE.md`), tampon circulaire (`tampon.py`), datation des consignes (`synchro.py`), simulateur de la carte (`simulateur_carte.py`) et tests automatisés (`tests.py`);
- `vitis/App_r5/` : application du R5 n° 0 sous FreeRTOS et lwIP (`main.c` : initialisation réseau, configuration 100 Mbps Full Duplex et délais RGMII du PHY KSZ9131 ; `echo.c` : acquisition OCM avec décimation 1:100, tampon circulaire SPSC de 1 024 entrées, serveur UDP temps réel sur le port 5005 et mesures PMU ; `sync_shared.h` : interface OCM commune ; `lscript.ld` : script d'édition de liens DDR à `0x00100000`);
- `vitis/scripts/` : scripts XSCT pour créer l'espace de travail Vitis, compiler, lancer les trois cœurs et diagnostiquer le réseau (voir `vitis/README.md`);
- `python/validation/` : mesures exportées par l'interface (essai avec le simulateur et essai avec la carte);
- `Env Claude/INTEGRATION/validation/analyse_validation.py` : comparaison à 1 kHz entre la carte et la co-simulation (critères, écart RMS et figure).
