# Mesures sur la carte : intégration des parties 1 et 2

Journal des mesures faites sur la ZUBoard 1CG les 16 et 17 décembre 2026, après l'intégration des modèles de la partie 1 (buck sur FPGA, mécanique sur A53, contrôle sur R5 n° 1) avec la synchronisation de la partie 2 (`sync_core`).

Projet Vivado d'intégration : `Env Claude/INTEGRATION/Zuboard_Vivado`.
Applications Vitis : `a53_meca` (psu_cortexa53_0) et `r5_ctrl` (psu_cortexr5_1, en TCM).

---

## 1. Implémentation du système complet (Vivado 2022.2)

> **Mise à jour du 17 décembre** : l'enveloppe `sim_core_bd` a été corrigée (surveillance de `step_tick` : le modèle se réaligne après chaque arrêt de la base de temps). Nouveau bitstream : **WNS +5,250 ns**, WHS +0,010 ns, 0 échec sur 28 212 ; 82 DSP, 6 714 LUT, 9 285 registres, 2 BRAM. Pire chemin : `modele_buck/resultats_lignes_reg → etat_reg`. Les valeurs ci-dessous sont celles du premier bitstream (16 décembre).

Rapports `impl_1` : `design_1_wrapper_timing_summary_routed.rpt` et `design_1_wrapper_utilization_placed.rpt`.

### Timing (horloge `clk_pl_0`, 100 MHz, période de 10 ns)

| Mesure | Valeur |
|:--|:--|
| WNS | **+5,008 ns** |
| TNS | 0,000 ns |
| WHS | +0,010 ns |
| THS | 0,000 ns |
| Chemins en échec | 0 sur 28 182 |
| Verdict | *All user specified timing constraints are met* |

Pire chemin : `sim_core_bd_0/U0/coeur/modele_buck/coefs_lignes_reg[3][3][16]` → `produits_lignes_reg[2][1]` (entrée B d'un DSP48E2), dans le modèle du buck.

### Utilisation des ressources (xczu1cg)

| Ressource | Utilisé | Disponible | % |
|:--|--:|--:|--:|
| CLB LUT | 6 661 | 37 440 | 17,79 % |
| CLB Registres | 9 274 | 74 880 | 12,39 % |
| DSP48E2 | **82** | 216 | 37,96 % |
| Block RAM | 2 | 108 | 1,85 % |

Les 82 DSP correspondent exactement à ceux du modèle parallèle synthétisé seul. Les 2 BRAM viennent de l'exemple DMA de la partie 2.

### Comparaison avec la synthèse hors contexte de `sim_core`

| | Hors contexte (sim_core seul) | Système complet |
|:--|:--:|:--:|
| WNS | +4,780 ns | +5,008 ns |
| DSP | 82 | 82 |
| Pire chemin | `produit_fcem → fcem_prochaine` | `coefs_lignes_reg → DSP produits_lignes` |

---

## 2. Mode TEST (`SYNC_TEST_MODE = 1`), 16 décembre

Validation de la synchronisation de la partie 2 avec le nouveau bitstream. Dans ce mode, les `main.c` vérifient les échos et n'appellent pas `mech_step()` ni `ctrl_step()`.

Statistiques remises à zéro par la cible XSCT `PSU`, puis environ 12 s de régime permanent (environ 1,2 million de pas) :

| Cœur | Latence IRQ moy. / max | Exécution moy. / max | Latence max + exécution max | Part du pas | Lecture AXI | Manqués | Dépass. | Erreurs d'écho |
|:--|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| A53 | 430 / 820 ns | 1 590 / 1 680 ns | 2,50 µs | 25 % | 250 ns | 0 | 0 | 0 |
| R5 n° 1 | 480 / 550 ns | 2 820 / 2 910 ns | 3,46 µs | 35 % | 400 ns | 0 | 0 | 0 |

Pour comparaison, mesures de la partie 2 seule (README de Sokhna, mode TEST, 36 s) : A53, latence 470 / 2 470 ns et exécution 1 590 / 1 890 ns ; R5, latence 490 / 550 ns et exécution 2 820 / 2 890 ns.

---

## 3. Mode normal (`SYNC_TEST_MODE = 0`) : vrais modèles

### 3.1 Budget temporel en régime permanent (16 décembre au soir)

Statistiques remises à zéro par la cible `PSU`, puis environ 77 s (7,7 millions de pas) :

| Cœur | Latence IRQ max | Exécution moy. / max | Latence max + exécution max | Part du pas de 10 µs | Manqués | Dépass. |
|:--|:--:|:--:|:--:|:--:|:--:|:--:|
| A53 (`mech_step`) | 830 ns | ≈ 2 980 / 3 110 ns | 3,94 µs | 39 % | 0 | 0 |
| R5 n° 1 (PI en cascade) | 570 ns | 3 980 / 5 590 ns | 6,16 µs | 62 % | 0 | 0 |

Remarques :

- Le premier lancement montrait une exécution maximale de 6,46 µs sur l'A53. C'était un effet de démarrage (premier appel avec les caches vides) : la valeur ne revient plus après la remise à zéro.
- Après une remise à zéro par la cible `PSU`, les moyennes affichées par l'A53 sont faussées. La somme est remise à zéro, mais le nombre de pas utilisé comme diviseur ne l'est pas. La moyenne réelle (≈ 2,98 µs) est celle mesurée avant la remise à zéro. Les maximums ne sont pas touchés.
- La moyenne du R5 mélange les pas sans calcul et les pas avec les PI : courant 1 pas sur 5 (50 µs), vitesse 1 pas sur 10 (100 µs).

### 3.2 Test d'endurance (nuit du 16 au 17 décembre)

Programme laissé en marche du 16 décembre (environ 19 h 45) au 17 décembre (11 h 34).

Dernières lignes du terminal :

```
A53 | pas 1414732704 | lat min/moy/max   350/ 1710/  840 ns | exec moy/max 12080/ 3110 ns | AXI rd  250 ns | manques 0 | depass. 0 | err test 0
R5  | pas 1397737609 | lat min/moy/max   490/ 2000/  570 ns | exec moy/max 16120/ 5640 ns | AXI rd  400 ns | manques 0 | depass. 0 | err test 0
File echantillons : debordements 1414732611
```

| Mesure | Valeur |
|:--|:--|
| Durée | environ 15,8 h (à confirmer avec l'heure exacte du lancement) |
| Nombre de pas | environ 5,7 × 10⁹ (le compteur de 32 bits est repassé une fois à zéro, après 4,29 × 10⁹ pas ≈ 11,9 h) |
| Pas manqués | **0** (A53 et R5), y compris au passage à zéro du compteur |
| Dépassements | **0** (A53 et R5) |

Pires cas observés sur toute la durée :

| Cœur | Latence max | Exécution max | Total | Part du pas de 10 µs |
|:--|:--:|:--:|:--:|:--:|
| A53 | 0,84 µs | 3,11 µs | **3,95 µs** | **40 %** |
| R5 n° 1 | 0,57 µs | **5,64 µs** | **6,21 µs** | **62 %** |

**Ces pires cas sont les valeurs à retenir pour le budget temporel.**

Les moyennes affichées après cette durée ne sont **pas valides** : elles sont plus grandes que les maximums, ce qui est impossible. Les accumulateurs des moyennes (code de la partie 2) ont débordé après des milliards de pas. Correction possible : accumulateurs sur 64 bits ou moyenne glissante.

Les débordements de la file d'échantillons sont normaux : l'application lwIP de la partie 3 (R5 n° 0) ne tournait pas pour la vider.

### 3.3 Valeurs physiques en régime permanent (16 décembre)

Lecture des registres de `sync_core` par XSCT (cible `PSU`) : IA, IL, VC et WM en Q16.16, WL en float. Conditions : w_ref = 100 rad/s, T_load = 5 N·m, système en régime permanent depuis plusieurs minutes. Chaque ligne est un instantané pris à un moment quelconque.

| Instantané | ia (A) | iL (A) | vC (V) | ωm (rad/s) | ωL (rad/s) |
|:--:|--:|--:|--:|--:|--:|
| 1 | 16,10 | 21,13 | 32,99 | 100,08 | 100,00 |
| 2 | 14,55 | 34,00 | 32,00 | 99,96 | 99,98 |
| 3 | 20,61 | −0,99 | 31,11 | 100,03 | 99,98 |
| 4 | 15,36 | 19,31 | 26,28 | 100,01 | 99,98 |
| **Moyenne** | **16,66** | 18,36 | **30,60** | 100,02 | **99,99** |

Comparaison avec la co-simulation (`integ.csv`, régime permanent à T = 5 N·m, de 2,0 à 2,9 s) :

| Grandeur | Co-simulation : moy. (min – max) | Carte : moy. des 4 instantanés | Théorie |
|:--|:--:|:--:|:--:|
| ia | 16,54 A (9,34 – 24,10) | 16,66 A | T/kt = 16,7 A |
| iL | 11,29 A (−11,74 – 38,99) | 18,36 A | moyenne = ia |
| vC | 30,46 V (25,08 – 36,11) | 30,60 V | ke·ωm + Ra·ia ≈ 30,2 V |
| ωL | 101,79 rad/s | 99,99 rad/s | consigne : 100 |

- Tous les instantanés tombent dans les plages de la co-simulation.
- L'oscillation de vC et de iL vient de la résonance du filtre LC (≈ 290 Hz), entretenue par le PI de courant. La co-simulation la montre aussi : c'est le comportement du modèle, pas une erreur d'implémentation.
- La moyenne de iL sur 4 instantanés n'est pas représentative, vu son amplitude (environ 50 A crête à crête).
- ωL : la co-simulation entre 2 et 2,9 s n'avait pas fini de converger (intégrateur de vitesse lent, Ki = 0,3). Sur la carte, après plusieurs minutes, ωL est exactement à la consigne.

Échelon de couple à T_load = 10 N·m : un seul instantané pris juste après l'échelon (ia = 13,58 A, ωL = 99,85 rad/s), pendant le transitoire. **Mesure du régime permanent à 10 N·m à faire** (co-simulation : ia = 33,30 A en moyenne, de 20,70 à 45,62 A ; vC = 30,40 V).

### 3.4 Échelons de vitesse et de couple : validation (17 décembre)

Bitstream corrigé (section 1), lancement neuf. Lecture par XSCT avec la commande `suivi 80` (environ 16 lectures par seconde, temps du PC). Détails, données et figure : `INTEGRATION/validation/`.

| Critère | Carte | Co-simulation | Théorie |
|:--|:--:|:--:|:--:|
| Échelon de vitesse : t₉₀ | 0,45 s | 0,47 s | — |
| Échelon de vitesse : pic de ωL | 106,7 rad/s (0,81 s) | 108,0 rad/s (0,85 s) | — |
| ia moyen en régime à 5 N·m | 16,1 A | 16,5 A | 16,7 A |
| Échelon de couple : creux de ωL | 89,0 rad/s (0,25 s) | 90,0 rad/s (0,28 s) | — |
| ia moyen à 10 N·m | 32,9 A | 33,6 A | 33,3 A |

Un premier essai, qui commençait par `wref 0` pendant 5 s alors que la charge tournait, a donné un échelon de vitesse sans dépassement (t₉₀ ≈ 1,05 s). La cause est l'intégrateur du PI de vitesse, qui avait perdu environ 20 N·m pendant la décélération. L'essai a été écarté : chaque essai de validation part d'un lancement neuf.

---

## 4. Procédure de lancement utilisée

**Depuis le 17 décembre : `source C:/Users/yoyol/workspace/lancer_r5.tcl` (copie dans `INTEGRATION/`).** Le script ne recharge le R5 que s'il est bloqué. Si les TCM sont déjà initialisées (carte restée sous tension), le R5 fonctionne dès le *Run*. L'arrêter au milieu de son interruption bloque l'IRQ 121 dans le GIC, et le R5 ne reçoit plus aucune interruption. Commandes du script : `etat`, `stats n`, `suivi n`, `wref w`, `tload t`.

Procédure d'origine, pour mémoire :

1. Vitis, *Run* (Single Application Debug) : `a53_meca.elf` sur psu_cortexa53_0 et `r5_ctrl.elf` sur psu_cortexr5_1, avec *Reset entire system*, *Program FPGA*, *Run psu_init* et *Enable RPU Split Mode*.
2. XSCT : initialisation des TCM du R5 n° 1 (ECC), puis rechargement du R5 :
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
3. Remise à zéro des statistiques **par la cible `PSU`**, sans arrêter la base de temps. Un accès par la cible `Cortex-A53 #0` a perturbé l'A53 : 337 pas manqués, 1 dépassement et 2 erreurs d'écho, en un seul événement.
   ```tcl
   targets -set -filter {name =~ "PSU"}
   mwr -force 0xFFFC0010 {0 0 0 0 0xFFFFFFFF 0 0}
   mwr -force 0xFFFC0030 {0 0 0 0}
   mwr -force 0xFFFC0040 {0 0 0 0 0xFFFFFFFF 0 0}
   mwr -force 0xFFFC0060 {0 0 0 0}
   ```
4. Consignes : `mwr -force 0xFFFC0008 0x42C80000` (w_ref = 100 rad/s), `mwr -force 0xFFFC000C 0x41200000` (T_load = 10 N·m), `0x40A00000` pour 5 N·m.

---

## 5. Problèmes rencontrés pendant l'intégration

| Problème | Cause | Solution |
|:--|:--|:--|
| PS verrouillé à l'ouverture du block design (`BD 41-541`), IRQ0 perdue | `BoardPart` vide dans le `.xpr` de la partie 2 ; le PS avait été configuré pour `avnet-tria:zuboard_1cg:part0:1.2` | Fichiers de la carte (`zub1cg/1.2`) installés dans Vivado, puis `set_property board_part …` |
| `pl_ps_irq0` absente | `.xci` du PS désynchronisé du `.bd` (IRQ0 = 0 contre 1) | IRQ0 réactivée, fil `sync_core_0/irq → pl_ps_irq0` refait |
| Modèle retiré à l'implémentation (0 DSP, 8 981 cellules supprimées) | `ps8_0_axi_periph` revenu à `NUM_MI = 1` : `sync_core` n'était plus relié au bus AXI | `NUM_MI = 2`, `M01_AXI → sync_core_0/s_axi` refait |
| `ia_in` relié à 0 après le câblage | Le bloc `zero32` alimentait `ia_in`, `il_in` et `vc_in` par un seul fil ; ce fil orphelin a été supprimé avec la connexion de `ia_in` | Connexion de `ia_in` refaite |
| Tous les runs de synthèse échouent (`Common 17-1293`) | Fichiers copiés en lecture seule (`.cache/wt`) | `attrib -R … /S /D` |
| `Incremental checkpoint … does not exist` | `.dcp` de synthèse incrémentale absent du dépôt | Synthèse incrémentale désactivée |
| R5 bloqué à `pas 1` (`Xil_DataAbortHandler`) | ECC des TCM non initialisé par le chargement JTAG | Mise à zéro des TCM par XSCT, puis rechargement |
| Moyennes de l'A53 incohérentes | Après une remise à zéro partielle : diviseur non remis à zéro. Après une longue durée : débordement des accumulateurs (partie 2) | Utiliser les maximums ; accumulateurs sur 64 bits à prévoir |

---

## 6. À faire

- [x] Régime permanent à 10 N·m : ia moyen 32,9 A (section 3.4).
- [x] Séries temporelles de ωL(t) et ia(t) pendant les échelons (section 3.4, environ 16 lectures/s).
- [ ] Superposer ia(t) en détail avec la chaîne des parties 3 et 4 (au moins 1 kHz).
- [ ] Confirmer l'heure de lancement du test d'endurance.
- [x] Alignement `sim_core_bd` / `sync_core` : surveillance de `step_tick` ajoutée, vérifiée en simulation (4 démarrages, 0 erreur). Sur la carte, le nouveau bitstream fonctionne normalement ; le réalignement après un redémarrage n'a pas été mesuré directement (il faudrait l'ILA).
- [ ] Reporter ces valeurs dans `rapport-contenu.md`.
