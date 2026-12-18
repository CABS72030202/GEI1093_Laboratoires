# Partie 2 – Communication et synchronisation

GEI-1093, projet de session. Kit de départ : bloc FPGA, code pour l'A53 et le R5, et méthode de mesure pour le budget temporel.

## 1. Votre rôle en une phrase

Le FPGA sert d'**horloge commune**. Toutes les 10 µs, il donne le signal de départ d'un nouveau pas. L'A53 (mécanique) et le R5 (contrôle) répondent à ce signal, lisent les mêmes valeurs figées, calculent, puis écrivent leurs résultats. Vous mesurez aussi le temps que prend chaque étape.

```
          FPGA (sync_core)                      toutes les 10 µs
   ┌──────────────────────────┐
   │ compteur ──► début de pas ├──IRQ 121──►  A53 : lit ia ─► mech_step ─► écrit wm, wL
   │ fige ia, iL, vC           │──IRQ 121──►  R5  : lit ia, wL ─► ctrl_step (1 pas sur 5) ─► écrit DUTY
   │ registres wm, wL, DUTY ───┼──► modèle électrique et MLI (Partie 1)
   └──────────────────────────┘
   OCM partagée : consignes (w_ref, T_load), statistiques, file d'échantillons ─► R5 lwIP (Partie 3)
```

## 2. Contenu du dossier

| Fichier | Rôle |
|---|---|
| `hw/sync_core.v` | Bloc FPGA : base de temps 10 µs, interruption, registres AXI-Lite, compteur 64 bits, mode TEST |
| `hw/tb_sync_core.v` | Banc d'essai (vérifié : `SUCCES : tous les tests passent`) |
| `sw/common/sync_shared.h` | Carte des registres, mémoire partagée, consignes, file d'échantillons, statistiques |
| `sw/a53_meca/main.c` | A53 : interruption, appel du modèle mécanique, mesures, affichage du budget temporel |
| `sw/r5_ctrl/main.c` | R5 n° 1 : maître du démarrage, interruption, appel du contrôle, envoi des échantillons |
| `sw/r5_lwip_partie3/handoff_partie3.c` | Exemple à donner à la Partie 3 : lire les échantillons et écrire les consignes |

Les fonctions `mech_step()` (A53) et `ctrl_step()` (R5) sont **provisoires**. La Partie 1 les remplace par son code en gardant la même signature.

## 3. Carte des registres (`sync_core`)

| Offset | Nom | Accès | Contenu |
|---|---|---|---|
| 0x00 | CTRL | RW | bit 0 = EN (démarre les pas), bit 1 = TEST |
| 0x04 | PERIOD | RW | cycles par pas (1000 à 100 MHz = 10 µs) |
| 0x08 | STEP_CNT | RO | numéro du pas courant |
| 0x0C / 0x10 | TIME_LO / TIME_HI | RO | compteur libre 64 bits (10 ns par cycle) |
| 0x14 | TICK_TIME | RO | valeur du compteur au début du pas |
| 0x18 | VERSION | RO | 0x53594E43 (« SYNC ») |
| 0x20 / 0x24 / 0x28 | IA / IL / VC | RO | valeurs **figées** au début du pas (float32) |
| 0x30 / 0x34 | WM / WL | RW | vitesses écrites par l'A53 (float32) |
| 0x38 | DUTY | RW | rapport cyclique écrit par le R5 (entier 0 à 5000 = 0 à 100 % de 50 µs) |

**Format à confirmer avec la Partie 1** : float32 pour `ia_in`, `il_in`, `vc_in`, `wm_out` et `wl_out`, et un entier pour `duty_out` (plus simple à comparer avec le compteur de la MLI). Si la Partie 1 travaille en virgule fixe, on adapte la conversion dans le code C, pas dans le bloc.

## 4. Intégration dans le projet Vivado du cours (`Zuboard_exemple_comm`)

**Préparation : le fichier de la carte.** Il est inclus dans le projet du professeur : `Zuboard_exemple_comm\zub1cg\1.2`. Copiez le dossier **`zub1cg`** entier dans `C:\Xilinx\Vivado\2022.2\data\boards\board_files\`, puis relancez Vivado.

Ce que contient déjà le projet : le PS Zynq, un AXI DMA, le compteur de test, un interconnect `ps8_0_axi_periph` sur le port **M_AXI_HPM0_FPD** (le DMA est à `0xA000_0000`) et une horloge PL de **100 MHz**. Aucune interruption PL → PS n'est activée.

1. Ouvrez `Zuboard_Vivado\Zuboard_Vivado.xpr`, puis **Open Block Design**.
2. **Add Sources → Add or create design sources** → choisissez `hw\sync_core.v` (cochez *Copy sources into project*).
3. Dans le block design : clic droit dans une zone vide → **Add Module…** → `sync_core`.
4. Double-cliquez sur le bloc **Zynq UltraScale+ MPSoC** → **PS-PL Configuration → General → Interrupts → PL to PS → IRQ0[0-7]** : mettez **1**. Cliquez sur **OK**.
5. Cliquez sur **Run Connection Automation** (bandeau vert), cochez `sync_core_0/s_axi` et gardez le maître **/zynq_ultra_ps_e_0/M_AXI_HPM0_FPD**. Vivado ajoute un port à l'interconnect existant et relie l'horloge et le reset.
6. Reliez à la main la sortie **`irq`** de `sync_core_0` à l'entrée **`pl_ps_irq0`** du Zynq.
7. Entrées `ia_in`, `il_in`, `vc_in` : ajoutez un bloc **Constant** (largeur 32, valeur 0) et reliez-le aux trois. Laissez `wm_out`, `wl_out`, `duty_out` et `step_tick` non connectées. Le mode TEST n'en a pas besoin, et la Partie 1 les branchera plus tard.
8. **Address Editor** : vérifiez l'adresse de `sync_core_0`, en général **`0xA001_0000`**. Si elle est différente, changez `SYNC_BASE` dans `sync_shared.h`.
9. **Validate Design** (F6), puis clic droit sur `design_1` → **Create HDL Wrapper** (option *Let Vivado manage*), puis **Generate Bitstream**. Comptez 20 à 40 minutes.
10. **File → Export → Export Hardware → Include bitstream** → `design_1_wrapper.xsa`.

## 5. Applications Vitis

Comme dans le document `Fonctionnement_comm_SoC.pdf` du cours, créez une plateforme par processeur à partir du nouveau `.xsa` :

| Application | Plateforme / processeur | OS | Fichiers |
|---|---|---|---|
| `a53_meca` | Platform_A53 / **psu_cortexa53_0** | standalone | *Empty Application (C)* + `a53_meca/main.c` + `common/sync_shared.h` |
| `r5_ctrl` | nouvelle Platform_R5_1 / **psu_cortexr5_1** | standalone | *Empty Application (C)* + `r5_ctrl/main.c` + `common/sync_shared.h` |
| `App_r5` (Partie 3) | Platform_R5 / psu_cortexr5_0 | FreeRTOS + lwIP | l'exemple du cours, inchangé, + `handoff_partie3.c` plus tard |

**Deux modifications de mémoire obligatoires.** Sinon les programmes s'écrasent mutuellement en DDR :

- **`r5_ctrl` dans les TCM du R5 n° 1.** Le R5 n° 0 utilise déjà la DDR à partir de `0x100000`. Ouvrez `r5_ctrl/src/lscript.ld` (éditeur graphique **Linker Script**) et placez toutes les sections dans les mémoires du R5 n° 1 : le code (`.text`, `.vectors`) dans **psu_r5_1_atcm_MEM_0**, et les données, la pile et le tas dans **psu_r5_1_btcm_MEM_0**. Le programme est petit : 64 Ko + 64 Ko suffisent largement.
- **`a53_meca` plus haut en DDR.** Dans `a53_meca/src/lscript.ld`, remplacez la ligne `psu_ddr_0_MEM_0 : ORIGIN = 0x0, LENGTH = 0x1FF00000` par :
  ```
  psu_ddr_0_MEM_0 : ORIGIN = 0x10000000, LENGTH = 0x0FF00000
  ```

**Test de la Partie 2 seule (demain au labo) :** il suffit de lancer **`a53_meca` d'abord, puis `r5_ctrl`**. L'application lwIP n'est pas nécessaire pour valider la synchronisation.

**Avec la Partie 3 :** lancez `App_r5` (R5 n° 0), puis `a53_meca`, puis `r5_ctrl` en dernier.

Dans la configuration de lancement (**Run → Run Configurations → Single Application Debug**), cochez les deux applications avec le bon processeur pour chacune, ainsi que *Program FPGA* et *Run psu_init*. Le débogueur met automatiquement les R5 en mode **split** quand une application vise `psu_cortexr5_1`.

## 5 bis. Lancement sur la carte (procédure validée le 14 décembre)

1. **Une seule configuration de lancement** : Run → Run Configurations → *Single Application Debug* (celle de `a53_meca`).
   - **Target Setup** : cochez *Reset entire system*, *Program FPGA*, l'initialisation (FSBL ou psu_init) et *Enable RPU Split Mode*.
   - **Application** : cochez `psu_cortexa53_0` → `a53_meca.elf` **et** `psu_cortexr5_1` → `r5_ctrl.elf`. Décochez *Stop at 'main'*.
   - **Run**. Vitis refuse de lancer le R5 dans une deuxième session (erreur « can't read map ») : il faut donc tout lancer ensemble.
2. **Initialiser les TCM du R5 n° 1, puis le relancer** (Xilinx → XSCT Console). Les TCM ont un code correcteur d'erreurs (ECC) que le chargement par JTAG n'initialise pas. Sans cette étape, le R5 s'arrête sur une *data abort* après le premier pas.
   ```tcl
   connect
   targets -set -filter {name =~ "Cortex-R5 #1"}
   catch {stop}
   rst -processor
   mwr -force 0x0 0 0x4000
   mwr -force 0x20000 0 0x4000
   dow C:/vitis_partie2/r5_ctrl/Debug/r5_ctrl.elf
   con
   ```
3. **Remettre les statistiques à zéro** après le démarrage, pour ne mesurer que le régime permanent :
   ```tcl
   targets -set -filter {name =~ "Cortex-A53 #0"}
   mwr -force 0xA0010000 0
   after 100
   mwr -force 0xFFFC0010 {0 0 0 0 0xFFFFFFFF 0 0}
   mwr -force 0xFFFC0030 {0 0 0 0}
   mwr -force 0xFFFC0040 {0 0 0 0 0xFFFFFFFF 0 0}
   mwr -force 0xFFFC0060 {0 0 0 0}
   mwr -force 0xA0010000 3
   ```
   (Mettez `1` au lieu de `3` à la dernière ligne en mode normal, sans TEST.)

**Résultats obtenus en mode TEST** (36 s, 3,6 millions de pas) : A53 latence 470 / 2470 ns (moy. / max), exécution 1590 / 1890 ns ; R5 latence 490 / 550 ns, exécution 2820 / 2890 ns ; 0 pas manqué et 0 dépassement en régime permanent. Les débordements de la file sont normaux tant que l'application lwIP de la Partie 3 ne la vide pas.

## 6. Plan de test : à faire dans cet ordre

**Étape A – simulation du bloc (déjà validée)**
```
iverilog -g2012 -o tb hw/sync_core.v hw/tb_sync_core.v && vvp tb
```

**Étape B – mode TEST sur la carte (`SYNC_TEST_MODE 1`, valeur par défaut).** Vous n'avez besoin de personne d'autre.
- Le FPGA met le numéro du pas dans `IA`, et renvoie dans `VC` et `IL` les valeurs écrites par l'A53 et le R5 au pas précédent.
- Chaque cœur vérifie ces échos à chaque pas. La console de l'A53 affiche une fois par seconde :
  ```
  A53 | pas 100000 | lat min/moy/max .../.../... ns | exec moy/max .../... ns | AXI rd ... ns | manques 0 | depass. 0 | err test 0
  R5  | ...
  ```
- **Critère de réussite** : `manques 0`, `depass. 0`, `err test 0`, et environ 100 000 pas par seconde.

**Étape C – vrais modèles (`SYNC_TEST_MODE 0`)**, quand la Partie 1 livre `mech_step()`, `ctrl_step()` et le modèle FPGA branché sur les ports du bloc. Les compteurs doivent rester à 0.

## 7. Budget temporel : méthode de mesure (pour le rapport)

Toutes les mesures utilisent **le même compteur**, celui du FPGA : 100 MHz, soit une résolution de 10 ns, partagé par tous les cœurs.

| Mesure | Calcul | Signification |
|---|---|---|
| Latence d'interruption | `TIME_LO` à l'entrée de l'ISR − `TICK_TIME` | délai entre le début du pas et la réaction du cœur |
| Temps d'exécution | `TIME_LO` en fin d'ISR − `TIME_LO` à l'entrée | durée du calcul, pire cas = `exec max` |
| Coût d'un accès AXI | écart entre deux lectures de `TIME_LO` consécutives | latence de communication cœur ↔ FPGA |
| Pas manqués | saut de `STEP_CNT` | interruption perdue |
| Dépassements | `STEP_CNT` a changé avant la fin de l'ISR | le calcul a pris plus que 10 µs |

**Condition à vérifier** pour chaque cœur : `latence max + exec max < 10 µs`. Gardez une marge, par exemple moins de 70 % du pas.

Tableau à remplir pour le rapport :

| Unité | Pas exigé | Pas retenu | Latence IRQ max | Exéc. pire cas | Accès AXI | Marge |
|---|---|---|---|---|---|---|
| FPGA (électrique) | 200 ns | 200 ns | – | – | – | – |
| A53 (mécanique) | 10 µs | 10 µs | … | … | … | … |
| R5 (courant) | ≈ 10 µs | 50 µs (synchronisé sur la MLI) | … | … | … | … |
| R5 (vitesse) | multiple | … | | | | |

## 8. Choix de conception à expliquer à l'évaluation

1. **Le FPGA comme base de temps.** C'est l'horloge la plus précise du système (aucune gigue). Un seul signal réveille l'A53 et le R5 en même temps, ce qui rend l'ensemble déterministe. C'est aussi la recommandation de l'énoncé (section 2.1).
2. **Valeurs figées au début du pas.** `ia`, `iL` et `vC` sont copiées dans des registres au moment du signal de départ. L'A53 et le R5 lisent donc exactement la même valeur, même si le modèle électrique continue de tourner à 200 ns.
3. **Un pas de retard, connu et constant.** Le R5 utilise le `wL` calculé par l'A53 au pas précédent. Le retard (10 µs) est fixe, donc déterministe. Il est très faible devant la constante de temps mécanique : à comparer dans la validation Simulink.
4. **Contrôle synchronisé sur la MLI.** Le rapport cyclique n'est appliqué qu'une fois par période de 50 µs. Le R5 calcule donc la boucle de courant 1 pas sur 5 (`CTRL_DIV = 5`). Pour que ce soit aligné, la MLI de la Partie 1 doit redémarrer sa période sur `step_tick` quand `STEP_CNT` est un multiple de 5, ou simplement tous les 5 `step_tick`.
5. **Registres AXI-Lite plutôt que DMA pour l'échange à chaque pas.** Il n'y a que quelques valeurs de 32 bits par pas. Un accès direct coûte environ 100 à 300 ns, alors qu'une transaction DMA demande de la configuration et une interruption de fin. **Mesurez les deux** avec l'exemple DMA fourni et mettez la comparaison dans le rapport : c'est un excellent argument.
6. **OCM non cachée pour les échanges entre cœurs.** Les consignes passent par un *seqlock* (pas de valeur à moitié écrite). Les échantillons passent par une file à un seul producteur et un seul consommateur, donc sans verrou.

## 9. À régler avec l'équipe (envoyez-leur ceci)

- **Partie 1** : les ports `ia_in`, `il_in`, `vc_in` (entrées), `wm_out` (vers la force contre-électromotrice), `duty_out` (entier 0 à 5000) et `step_tick` pour synchroniser la MLI. Les signatures `mech_step(ia, T_load, &wm, &wl)` et `ctrl_step(w_ref, wl, ia)`.
- **Partie 3** : `handoff_partie3.c`. Les échantillons arrivent à 100 kHz dans une file de 2048 entrées (20 ms). Il faut la vider au moins toutes les 10 ms, puis décimer (1 sur 100 par défaut). Les consignes s'écrivent avec `cmd_write()`.
- **Les deux R5 partagent le même GIC.** Lancez `App_r5` avant `r5_ctrl`. Si l'Ethernet du R5 n° 0 cesse de répondre quand `r5_ctrl` démarre, ajoutez le symbole **`USE_AMP=1`** dans `r5_ctrl` (**C/C++ Build Settings → Symbols**), puis recompilez le BSP de Platform_R5_1. Le R5 n° 1 ne réinitialisera plus le distributeur d'interruptions déjà configuré par le R5 n° 0.
- **Remarque pour la Partie 3 :** dans l'exemple du cours, la zone partagée est à `0x0700_0000`, mais `Xil_SetTlbAttributes` est appelé sur `0x7000_0000`, une autre adresse. Ça ne marche que grâce aux flush et invalidate manuels. Notre mémoire partagée en OCM (`0xFFFC_0000`, déclarée non cachée) évite ce problème.

## 10. Plan

| Quand | Objectif |
|---|---|
| Ce soir (9 déc.) | Sections 4 et 5 : bitstream, `.xsa`, deux applications qui compilent sans erreur |
| Demain matin au labo (10 déc.) | Lancer `a53_meca` puis `r5_ctrl`, et copier la sortie de la console de l'A53 (environ 10 s) |
| Ensuite | Recopier les chiffres dans le rapport, puis envoyer le document et ce dossier à l'équipe |
