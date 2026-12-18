# Intégration des parties 1 et 2 : modifications apportées

Auteur : Yohan Lefebvre (partie 1). Intégration faite les 15 et 16 décembre 2026, enveloppe corrigée et validation le 17 décembre.

Point de départ :
- **Partie 2 (Sokhna)** : projet Vivado `Zuboard_Vivado` et dossier `vitis` de `main` (pull request n° 1), copiés dans `Env Claude/1_PARTIE 2`.
- **Partie 1 (Yohan)** : modèle du buck en version parallèle (`0_PARTIE 1/1_1_ElecPuissance/Parallele - RETENUE`), `pwm_gen.vhd`, modèle mécanique (`1_2_ModeleMec/a53`) et contrôle (`1_3_ModeleControle/r5`).

Résultat : le projet de ce dossier (`INTEGRATION/Zuboard_Vivado`), qui fait tourner les trois modèles en boucle fermée sur la carte. Les mesures sont dans `Env Claude/Mesures_integration_carte.md`.

Ce document liste **tout ce qui a été ajouté ou modifié** pour obtenir ce résultat, avec la raison de chaque changement. Il couvre :
- les sources VHDL ;
- le projet et le block design Vivado ;
- le logiciel Vitis ;
- la procédure de lancement.

---

## 1. Résumé

| Niveau | Élément | Action | Raison |
|:--|:--|:--|:--|
| VHDL | `sim_core_bd.vhd` | **ajouté** (corrigé le 17 décembre) | Enveloppe de `sim_core` pour le block design : types des ports, reset, alignement des bases de temps avec réalignement après chaque arrêt |
| VHDL | `sim_buck_pkg.vhd`, `buck_model.vhd`, `sim_core.vhd`, `pwm_gen.vhd` | ajoutés **sans modification** | Modèles de la partie 1 |
| VHDL | `sync_core.v` (partie 2) | **inchangé** | — |
| Projet Vivado | carte du projet (`board_part`) | **définie** | Le PS était verrouillé |
| Projet Vivado | synthèse incrémentale | **désactivée** | Fichier `.dcp` absent du dépôt |
| Projet Vivado | wrapper HDL `design_1_wrapper` | **recréé**, géré par Vivado | La copie figée importée par la partie 2 ne suivait pas |
| Block design | bloc `sim_core_bd_0` | **ajouté** et câblé à `sync_core_0` | Brancher le modèle du buck |
| Block design | bloc Constant `zero32` et son fil | **supprimés** | Remplacés par les sorties du modèle |
| Block design | IRQ0 du PS (`pl_ps_irq0`) | **réactivée** et reliée à `sync_core_0/irq` | Perdue à l'ouverture |
| Block design | `ps8_0_axi_periph` : `NUM_MI` | **remis à 2**, `M01_AXI → sync_core_0/s_axi` | `sync_core` était déconnecté du bus AXI |
| Vitis | `a53_meca/src/main.c` | **modifié** (version d'intégration) | Appelle le vrai `mech_step()` ; IA et WM en Q16.16 |
| Vitis | `r5_ctrl/src/main.c` | **modifié** (version d'intégration) | Appelle le vrai `ctrl_step()` ; DUTY de 0 à 250 ; `ts` et `speed_div` adaptés |
| Vitis | `mech_model.c/.h`, `mech_coeffs.h`, `control.c/.h` | **ajoutés** | Modèles de la partie 1 |
| Vitis | `sim_interface.h` (version d'intégration) | **ajouté** dans les deux applications | Types et conversions Q16.16 ↔ registre |
| Vitis | `sync_shared.h` | **une seule ligne changée** : `SYNC_TEST_MODE` | 1 pour le test de la partie 2, 0 pour les vrais modèles |
| Vitis | `lscript.ld` (partie 2) | **réutilisés sans modification** | R5 n° 1 en TCM, A53 à partir de 0x1000_0000 |
| Lancement | statistiques remises à zéro par la cible XSCT `PSU` | **changé** | L'accès par la cible A53 perturbait l'A53 |
| Lancement | script `lancer_r5.tcl` | **ajouté** | Ne recharge le R5 que s'il est bloqué ; commandes de lecture et de consigne |

---

## 2. Sources VHDL

### 2.1 Nouveau fichier : `sim_core_bd.vhd`

**Emplacement** : `Env Claude/0_PARTIE 1/sim_core_bd.vhd`. Le projet Vivado d'intégration lit ce fichier directement. Vérifié en simulation (GHDL 4.1, VHDL-93) :
- avec le banc `tb_sim_core_bd.vhd` : un seul démarrage, 40 pas, comparaison avec un `sim_core` seul, 0 erreur ;
- avec 4 démarrages successifs (arrêts de EN de 160, 5 123 et 124 cycles) : 27 comparaisons, 0 erreur.

Cette enveloppe contient `sim_core` sans le modifier. Elle règle quatre problèmes.

**a) Types des ports.** Un *module reference* du block design n'accepte que `std_logic` et `std_logic_vector`. Or `sim_core` utilise `signed` et `unsigned`. L'enveloppe fait les conversions de type, qui ne coûtent aucun matériel :

| Port de `sim_core_bd` | Type | Vers `sim_core` |
|:--|:--|:--|
| `duty_in[31:0]` | `std_logic_vector` | `rapport_cyclique_in` = `unsigned(duty_in(15 downto 0))` |
| `wm_in[31:0]` | `std_logic_vector` | `vitesse_rotor_in` = `signed(wm_in)` |
| `ia_out`, `il_out`, `vc_out` [31:0] | `std_logic_vector` | depuis `ia_q16_out`, `il_q16_out`, `vc_q16_out` |

**b) Polarité du reset.** Le block design fournit `peripheral_aresetn`, actif à 0. `sim_core` attend `reinit`, actif à 1. L'enveloppe fait `reinit <= not resetn`. `effacer_etats` est relié à `not en_marche` (voir d).

Des attributs `X_INTERFACE_INFO` et `X_INTERFACE_PARAMETER` déclarent `clk` comme horloge et `resetn` comme reset actif à 0, pour que le block design les reconnaisse.

**c) Alignement des deux bases de temps.** `sync_core` et `sim_core` ont chacun un compteur de 1 000 cycles (10 µs). L'enveloppe garde `sim_core` arrêté (`en_marche = 0`) jusqu'au 5ᵉ `step_tick`, puis le démarre `DELAI_DEPART = 994` cycles plus tard. Résultat, vérifié en simulation :
- le top de `sim_core` (ia, iL et vC figés) arrive **2 cycles avant** la capture de `sync_core`, à chaque pas ;
- la MLI prend un nouveau rapport cyclique avant les pas 6, 11, 16, etc., juste après les calculs du R5 aux pas 5, 10, 15 (`step % 5 == 0`).

**d) Réalignement après chaque arrêt de la base de temps (correction du 17 décembre).** La première version supposait que le bit EN de `sync_core` n'était mis à 1 qu'une seule fois après le reset. Or la procédure de lancement l'arrête et le redémarre plusieurs fois : premier lancement du R5, puis `CTRL = 0` et `CTRL = EN` à chaque rechargement par `dow`. Après un redémarrage, `sync_core` repartait avec une nouvelle phase, alors que le modèle gardait l'ancienne.

Correction : une **surveillance de `step_tick`**. En fonctionnement normal, un tick arrive exactement toutes les 1 000 cycles. Si plus de `SILENCE_MAX = 1000` cycles passent sans tick, la base de temps a été arrêtée, et l'enveloppe :
1. arrête le modèle (`en_marche = 0`) ;
2. garde `effacer_etats = not en_marche` actif pendant tout l'arrêt. Une impulsion d'un cycle ne suffisait pas : le buck n'accepte l'effacement qu'à l'étape 0, et une impulsion pouvait tomber au milieu d'un pas ;
3. recompte 5 ticks, puis 994 cycles, exactement comme au premier démarrage.

Comme `sync_core` remet son compteur à zéro quand EN revient à 1, l'intervalle entre deux ticks dépasse 1 000 cycles à **chaque** arrêt, même très court : tout arrêt est détecté. Coût : environ 53 LUT et 11 registres.

**Hypothèse restante** : `PERIOD = 1000`, la valeur par défaut de `sync_core`. `SILENCE_MAX` et `DELAI_DEPART` supposent un pas de 1 000 cycles.

### 2.2 Fichiers ajoutés au projet sans modification

| Fichier | Provenance |
|:--|:--|
| `sim_buck_pkg.vhd`, `buck_model.vhd`, `sim_core.vhd` | `0_PARTIE 1/1_1_ElecPuissance/Parallele - RETENUE/` |
| `pwm_gen.vhd` | `0_PARTIE 1/1_3_ModeleControle/` |

`sync_core.v` (partie 2) n'a pas été modifié. Son commentaire indique que IA, IL et VC sont en « float32 » : dans l'intégration, ils sont en **Q16.16** (section 4.2).

---

## 3. Projet et block design Vivado

Le projet de la partie 2 a été copié dans un chemin sans espaces (`C:\Xilinx\tempReel\Projet\integration\…`), puis dans ce dossier.

### 3.1 Réglages du projet

| Modification | Commande ou action | Cause |
|:--|:--|:--|
| Retrait de l'attribut lecture seule | `attrib -R "<dossier>\*" /S /D` | Les fichiers copiés étaient en lecture seule. Tous les runs échouaient (`Common 17-1293 … .cache/wt … is not writable`) |
| Installation de la carte | Copie de `Zuboard_exemple_comm/zub1cg` dans `C:\Xilinx\Vivado\2022.2\data\boards\board_files\` | Vivado ne trouvait que `avnet.com:zuboard_1cg:part0:1.0`, alors que le PS avait été configuré avec la version 1.2 |
| Définition de la carte du projet | `set_property board_part avnet-tria:zuboard_1cg:part0:1.2 [current_project]` | `BoardPart` était vide dans le `.xpr` de la partie 2. Le PS était donc **verrouillé** (`BD 41-541`) et ne pouvait pas prendre la configuration du block design |
| Wrapper HDL | *Remove File* sur la copie importée, puis *Create HDL Wrapper* (*Let Vivado manage*) et *Set as Top* | La partie 2 utilisait une copie figée (`sources_1/imports/design_1_wrapper.v`), venant d'un ancien projet, qui ne suit pas les modifications du block design |
| Synthèse incrémentale désactivée | `set_property AUTO_INCREMENTAL_CHECKPOINT 0 [get_runs synth_1]` et `set_property INCREMENTAL_CHECKPOINT "" [get_runs synth_1]` | Le fichier `utils_1/imports/synth_1/design_1_wrapper.dcp` n'est pas dans le dépôt (`Vivado 12-3280`) |

### 3.2 Corrections du block design de la partie 2

Ces défauts existaient dans le projet de `main`, ou apparaissaient à son ouverture. Ils ne sont pas liés à la partie 1, mais il fallait les corriger pour que le système fonctionne.

**a) IRQ0 du PS.** Dans le dépôt, le `.bd` indique `PSU__USE__IRQ0 = 1`, mais le `.xci` du PS indique **0** : c'est le seul paramètre qui diffère sur 1 092. Comme le PS était verrouillé (3.1), il a été reconfiguré d'après le `.xci`, sans la broche `pl_ps_irq0`, et le fil `sync_core_0/irq → pl_ps_irq0` a été perdu (`BD 41-2162`). Une fois la carte définie, l'IRQ0 a été réactivée et le fil refait :
```tcl
set_property CONFIG.PSU__USE__IRQ0 {1} [get_bd_cells zynq_ultra_ps_e_0]
connect_bd_net [get_bd_pins sync_core_0/irq] [get_bd_pins zynq_ultra_ps_e_0/pl_ps_irq0]
```

**b) Interconnexion AXI.** `ps8_0_axi_periph` est revenu à `NUM_MI = 1` (2 dans le projet de la partie 2). Le port `M01_AXI` avait donc disparu, et `sync_core_0/s_axi` n'était plus relié au PS. Conséquence au premier bitstream : toutes les entrées AXI de `sync_core` étaient forcées à 0. L'optimisation a alors supprimé 8 981 cellules, dont **tout le modèle du buck** (0 DSP au lieu de 82). Correction :
```tcl
set_property CONFIG.NUM_MI {2} [get_bd_cells ps8_0_axi_periph]
connect_bd_intf_net [get_bd_intf_pins ps8_0_axi_periph/M01_AXI] [get_bd_intf_pins sync_core_0/s_axi]
```
`M01_ACLK` et `M01_ARESETN` étaient déjà reliés. L'adresse `SEG_sync_core_0_reg0` est restée à **0xA001_0000**.

### 3.3 Ajout du modèle de la partie 1

1. *Add Module* `sim_core_bd` → instance `sim_core_bd_0`.
2. Suppression du bloc Constant `zero32` (`delete_bd_objs [get_bd_cells zero32]`). Ce bloc alimentait `ia_in`, `il_in` et `vc_in` **par un seul fil** (`zero32_dout`). Le fil orphelin restait branché et a dû être supprimé :
   ```tcl
   delete_bd_objs [get_bd_nets -of_objects [get_bd_pins sync_core_0/il_in]]
   ```
3. Câblage :
   ```tcl
   connect_bd_net [get_bd_pins sim_core_bd_0/clk]       [get_bd_pins sync_core_0/clk]
   connect_bd_net [get_bd_pins sim_core_bd_0/resetn]    [get_bd_pins sync_core_0/resetn]
   connect_bd_net [get_bd_pins sim_core_bd_0/step_tick] [get_bd_pins sync_core_0/step_tick]
   connect_bd_net [get_bd_pins sim_core_bd_0/duty_in]   [get_bd_pins sync_core_0/duty_out]
   connect_bd_net [get_bd_pins sim_core_bd_0/wm_in]     [get_bd_pins sync_core_0/wm_out]
   connect_bd_net [get_bd_pins sim_core_bd_0/ia_out]    [get_bd_pins sync_core_0/ia_in]
   connect_bd_net [get_bd_pins sim_core_bd_0/il_out]    [get_bd_pins sync_core_0/il_in]
   connect_bd_net [get_bd_pins sim_core_bd_0/vc_out]    [get_bd_pins sync_core_0/vc_in]
   ```
   `clk` et `resetn` suivent ceux de `sync_core`, c'est-à-dire `pl_clk0` et `rst_ps8_0_99M/peripheral_aresetn`. Les ports `en_marche_out`, `top_out` et `mosfet_out` (observation) et `sync_core_0/wl_out` restent non connectés.

Après `validate_bd_design`, il ne reste que les avertissements `BD 41-237` sur `AWUSER_WIDTH` et `ARUSER_WIDTH` (adaptation automatique) et des messages d'information sur le DMA de l'exemple.

### 3.4 Résultat de l'implémentation

Avec l'enveloppe corrigée (17 décembre) : WNS de **+5,250 ns**, WHS de +0,010 ns, 0 chemin en échec sur 28 212. **82 DSP**, 6 714 LUT, 9 285 registres, 2 BRAM. Pire chemin : `modele_buck/resultats_lignes_reg → etat_reg`.

Première version (16 décembre) : WNS de +5,008 ns, 0 échec sur 28 182, 82 DSP, 6 661 LUT, 9 274 registres. Le matériel est exporté avec le bitstream dans `design_1_wrapper.xsa`. Le détail est dans `Mesures_integration_carte.md`, section 1.

---

## 4. Logiciel (Vitis 2022.2)

### 4.1 Organisation

| Plateforme | Processeur | Application | OS |
|:--|:--|:--|:--|
| `Platform_A53` | psu_cortexa53_0 | `a53_meca` | standalone (avec FSBL) |
| `Platform_R5_1` | psu_cortexr5_1 | `r5_ctrl` | standalone |

Les deux plateformes sont créées depuis le `design_1_wrapper.xsa` d'intégration. Les applications partent du modèle *Empty Application (C)*.

| Application | Fichiers de la partie 1 | Fichiers de la partie 2 |
|:--|:--|:--|
| `a53_meca/src` | `main.c` (intégration), `mech_model.c`, `mech_model.h`, `mech_coeffs.h`, `sim_interface.h` (intégration), depuis `0_PARTIE 1/1_2_ModeleMec/a53/` | `sync_shared.h`, `lscript.ld` |
| `r5_ctrl/src` | `main.c` (intégration), `control.c`, `control.h`, `sim_interface.h` (intégration), depuis `0_PARTIE 1/1_3_ModeleControle/r5/` | `sync_shared.h`, `lscript.ld` |

Les `main.c` d'origine de la partie 2 n'ont **pas** été importés : ils contiennent des fonctions provisoires du même nom.

### 4.2 Modifications des `main.c` de la partie 2

Les `main.c` appartiennent à la partie 2. Ils ont été adaptés **seulement là où ils appellent les modèles**, c'est-à-dire dans la branche du mode normal. Le mode TEST, l'initialisation du GIC, les mesures de latence et la file d'échantillons sont inchangés. Le détail complet et les justifications sont dans `MODIFICATIONS_PARTIE1.md`. Ce fichier n'est plus dans `1_PARTIE 2/vitis` depuis que ce dossier a été remplacé par la copie de la partie 2, mais il existe au commit `e673218` : `git show e673218:"Project/Env Claude/1_PARTIE 2/vitis/MODIFICATIONS_PARTIE1.md"`.

| Écart | Avant (fonctions provisoires) | Après (intégration) | Raison |
|:--|:--|:--|:--|
| Modèle mécanique | `mech_step(ia, T_load, &wm, &wl)`, état `static` caché | `mech_step(&meca, ia, T_load, &sortie)` ; `mech_init(&meca)` dans `main()` | État explicite, double précision, code déjà testé (14 tests unitaires, MISRA-C:2012) |
| Contrôle | `ctrl_step(w_ref, wl, ia)` → 0 à 1 | `ctrl_step(&ctrl_etat, &ctrl_par, w_ref, wl, ia)` → **0 à 250** | `pwm_gen` compte en pas de 200 ns. Une valeur de 0 à 5 000 aurait saturé la MLI à 100 % |
| Format de IA | float32 | **Q16.16**, lu avec `sim_reg_vers_reel()` | Sortie directe de `sim_core`, sans convertisseur flottant dans le FPGA |
| Format de WM | float32 | **Q16.16**, écrit avec `sim_reel_vers_reg()` | `sim_core` calcule e = ke·ωm en virgule fixe à partir de ce registre |
| Période du PI de courant | — | `ts = CTRL_DIV × 10 µs = 50 µs` | Calcul 1 pas sur 5, synchronisé sur la MLI à 20 kHz. Avec `ts` = 10 µs, l'intégrateur aurait été 5 fois trop lent |
| Division de la boucle de vitesse | `speed_div` = 10 | **2** | Garde la boucle de vitesse à 100 µs, comme dans la co-simulation |

WL reste en float32 : seul le R5 le lit.

### 4.3 `sim_interface.h` (version d'intégration)

La version de `0_PARTIE 1` utilisée dans les deux applications contient les conversions `sim_reg_vers_reel()` et `sim_reel_vers_reg()`. Le complément à deux y est calculé en arithmétique flottante, sans transtypage `(int32_t)` dépendant du compilateur, conformément à MISRA-C:2012. La version réduite d'origine ne les contenait pas, et les `main.c` d'intégration ne compilaient pas avec elle.

### 4.4 `sync_shared.h`

Une seule ligne est changée, selon le test :
```c
#define SYNC_TEST_MODE 1   /* test de la partie 2 (échos)  */
#define SYNC_TEST_MODE 0   /* vrais modèles de la partie 1 */
```
À changer dans **les deux** applications, puis recompiler.

### 4.5 Scripts d'édition de liens

Les `lscript.ld` préparés par la partie 2 sont utilisés tels quels :
- **R5 n° 1** : code en `psu_r5_1_atcm_MEM_0` (0x0) ; données, pile et tas en `psu_r5_1_btcm_MEM_0` (0x20000) ;
- **A53** : `psu_ddr_0_MEM_0` à partir de **0x1000_0000**, pour ne pas chevaucher le R5 n° 0 (partie 3).

---

## 5. Procédure de lancement

### 5.1 Procédure actuelle (17 décembre)

1. **Vitis, *Run*** (Single Application Debug). Dans *Target Setup* : *Reset entire system*, *Program FPGA*, *Run psu_init*, *Enable RPU Split Mode*. Dans *Applications* : `a53_meca.elf` sur psu_cortexa53_0 et `r5_ctrl.elf` sur psu_cortexr5_1.
2. **XSCT** : `source C:/Users/yoyol/workspace/lancer_r5.tcl` (copie dans `INTEGRATION/lancer_r5.tcl`. Adapter la variable `ELF_R5` à son propre espace de travail).

Le script :
- **vérifie si le R5 traite ses interruptions**, en lisant deux fois à 100 ms d'intervalle le compteur `steps` des statistiques du R5, à l'adresse 0xFFFC0040 ;
  - s'il avance, le R5 fonctionne déjà, et il n'est **pas rechargé** ;
  - s'il est figé, le R5 est bloqué sur la *data abort* des TCM. Le script initialise alors les TCM (`mwr 0x0` et `mwr 0x20000`, 16 Ko de zéros chacun), recharge `r5_ctrl.elf` et revérifie ;
- remet les statistiques à zéro **par la cible `PSU`** ;
- définit les commandes suivantes :

| Commande | Effet |
|:--|:--|
| `etat` | Un instantané : ia, iL, vC, ωm (Q16.16) et ωL (float), lus dans `sync_core` |
| `stats n` | Moyenne, minimum et maximum sur n lectures espacées de 20 ms |
| `suivi n` | n lectures espacées d'environ 50 ms, avec le temps écoulé (horloge du PC) |
| `wref w` | Consigne de vitesse w (rad/s), écrite en float à 0xFFFC0008 |
| `tload t` | Couple résistif t (N·m), écrit en float à 0xFFFC000C |

3. **Pour un essai de validation** : `wref 100; suivi 80` **tout de suite** après le script, puis `tload 10; suivi 80` une dizaine de secondes plus tard.

### 5.2 Pourquoi ne pas recharger le R5 à chaque fois

L'ECC des TCM n'est pas initialisé par le chargement JTAG. Au premier lancement après la mise sous tension, le R5 s'arrête donc dans `Xil_DataAbortHandler` dès le premier pas, et il faut l'initialiser puis le recharger. Mais **tant que la carte reste sous tension, les TCM restent initialisées**, et le R5 fonctionne dès le *Run*.

Le 17 décembre, un rechargement systématique a arrêté le R5 **au milieu de sa routine d'interruption** (`Xil_In32`, appelée par `sync_rd`), avant la fin de l'interruption dans le GIC. Après le `rst -processor`, l'IRQ 121 est restée « active » dans le GIC du R5, qui ne la redélivrait plus. Le R5 tournait (`wfi`), mais son compteur de pas restait à 0. Le rapport cyclique était donc figé, et le système s'est stabilisé dans un équilibre en boucle ouverte qui ne réagissait plus aux consignes. Le script évite maintenant ce cas.

### 5.3 Précaution pour les essais de validation

Partir d'un **lancement neuf**, avec des intégrateurs à zéro par `ctrl_init`. Un essai qui commençait par `wref 0` pendant 5 s, la charge tournant à 100 rad/s, a fait perdre environ 20 N·m à l'intégrateur du PI de vitesse. L'échelon suivant était alors plus lent (t₉₀ ≈ 1,05 s au lieu de 0,47 s) et sans dépassement. Détails : `INTEGRATION/validation/ANALYSE_VALIDATION.md`, section 4.

### 5.4 Procédure d'origine (16 décembre), pour mémoire

1. *Run* de Vitis, avec la même configuration qu'en 5.1.

2. **XSCT : initialiser les TCM du R5 n° 1 et le recharger** (procédure de la partie 2). Sans cette étape, le R5 s'arrête dans `Xil_DataAbortHandler` après le premier pas, parce que l'ECC des TCM n'est pas initialisé par le chargement JTAG.
   ```tcl
   connect
   targets -set -filter {name =~ "Cortex-R5 #1"}
   catch {stop}
   rst -processor
   mwr -force 0x0 0 0x4000
   mwr -force 0x20000 0 0x4000
   dow C:/Users/yoyol/workspace/r5_ctrl/Debug/r5_ctrl.elf
   con
   ```

3. **XSCT : remettre les statistiques à zéro, par la cible `PSU`** (modification de la procédure de la partie 2). La procédure d'origine passait par la cible `Cortex-A53 #0` et arrêtait la base de temps (`mwr 0xA0010000 0`, puis `3`). Les accès par la cible A53 l'ont perturbé : **337 pas manqués, 1 dépassement et 2 erreurs d'écho**, en un seul événement. Par la cible `PSU`, sans toucher à EN, il n'y a aucune perturbation :
   ```tcl
   after 2000
   targets -set -filter {name =~ "PSU"}
   mwr -force 0xFFFC0010 {0 0 0 0 0xFFFFFFFF 0 0}
   mwr -force 0xFFFC0030 {0 0 0 0}
   mwr -force 0xFFFC0040 {0 0 0 0 0xFFFFFFFF 0 0}
   mwr -force 0xFFFC0060 {0 0 0 0}
   ```

4. **Consignes**, dans la mémoire partagée en OCM, également par la cible `PSU` :
   - `mwr -force 0xFFFC0008 0x42C80000` : w_ref = 100 rad/s ;
   - `mwr -force 0xFFFC000C 0x41200000` : T_load = 10 N·m (`0x40A00000` pour 5 N·m).

5. **Lecture de l'état** : la fonction Tcl `etat`, qui lit IA, IL, VC et WM en Q16.16 et WL en float à partir de 0xA0010020 et 0xA0010030. Son code est dans `Mesures_integration_carte.md`, section 4.

---

## 6. Vérifications

| Vérification | Résultat |
|:--|:--|
| Simulation de `sim_core_bd` (GHDL, VHDL-93, 40 pas) | Marge de 2 cycles avant chaque capture ; premier top avant le pas 6 ; valeurs identiques à un `sim_core` seul, top pour top ; **0 erreur** |
| Implémentation du système complet | WNS de +5,008 ns, WHS de +0,010 ns, 0 échec ; 82 DSP |
| Compilation Vitis des deux applications | OK |
| Carte, mode TEST | A53 et R5 : 0 pas manqué, 0 dépassement, 0 erreur d'écho |
| Carte, mode normal (vrais modèles) | 0 pas manqué et 0 dépassement. Pires cas : A53 3,95 µs (40 % du pas), R5 6,21 µs (62 %) |
| Endurance, environ 15,8 h (≈ 5,7 × 10⁹ pas) | 0 pas manqué, 0 dépassement |
| Valeurs physiques, régime permanent à 100 rad/s et 5 N·m | ia ≈ 16,7 A, vC ≈ 30,6 V, ωL = 100,0 rad/s : concordent avec la co-simulation |
| Simulation de l'enveloppe corrigée (4 démarrages) | Réalignement à chaque démarrage, valeurs identiques au premier démarrage ; **0 erreur sur 27 comparaisons** |
| Implémentation avec l'enveloppe corrigée | WNS de +5,250 ns, 0 échec ; 82 DSP |
| Validation des échelons (17 décembre) | Vitesse : t₉₀ de 0,45 s (co-simulation : 0,47 s), pic de 106,7 rad/s (108,0) ; couple : creux de 89,0 rad/s (90,0), ia moyen de 32,9 A (33,6). Voir `INTEGRATION/validation/` |

---

## 7. À signaler à l'équipe

**Partie 2 (Sokhna) : défauts du projet dans `main`.** Toute personne qui ouvre le projet les rencontre, y compris pour la partie 3.
1. `BoardPart` est vide dans `Zuboard_Vivado.xpr`. Le PS est verrouillé tant que la carte `avnet-tria:zuboard_1cg:part0:1.2` n'est pas définie.
2. Le `.xci` du PS est désynchronisé du `.bd` (IRQ0 = 0 contre 1).
3. Conséquence des deux premiers points : à l'ouverture, `ps8_0_axi_periph` peut revenir à `NUM_MI = 1` et déconnecter `sync_core`.
4. Le wrapper HDL est une copie figée importée, et le fichier de synthèse incrémentale (`.dcp`) est absent du dépôt.
5. Les accumulateurs des moyennes de latence et d'exécution débordent sur les longues durées. Après environ 16 h, les moyennes sont plus grandes que les maximums. Il faudrait des accumulateurs sur 64 bits.
6. Les `main.c` ont été modifiés pour appeler les modèles de la partie 1 : à faire valider avant la pull request.

**Toute l'équipe.** Dans le block design, IA, IL, VC et WM sont en **Q16.16**, et non en float32 comme l'indique le commentaire de `sync_core.v`. La partie 3 doit en tenir compte si elle lit ces registres. Les échantillons de la file en OCM sont déjà convertis en float par le R5.
