# outils_partie1 : fichiers complémentaires de la partie 1

Ce dossier regroupe tout ce qui a été produit pour la partie 1 **sans être exigé par l'énoncé** : outils de génération, références, études, bancs d'essai, tests sur PC et propositions qui n'ont pas été retenues. Les livrables exigés sont dans `0_PARTIE 1` (1.1, 1.2 et 1.3).

Dossier restauré le 14 décembre 2026 à partir de la copie de travail de Claude, après la perte des originaux.

## Contenu

### Outils Python (génération et référence)

| Fichier | Rôle |
|:--|:--|
| `modeles.py` | Modèles continus du buck et de la mécanique, écrits à la main à partir des schémas. Ils servent à vérifier les matrices de MATLAB (écart de 2e-13 avec `BUCK_200ns.mat`). |
| `gen_coeffs.py` | Génère `sim_buck_pkg.vhd`, `buck_fx_coeffs.h` (modèle C bit-exact) et `mech_coeffs.h` (A53) |
| `ecrit_pkg_lisible.py` | Écrit la version lisible de `sim_buck_pkg.vhd` (matrices en réels, conversion en virgule fixe dans le corps du package) |
| `ref_prof.py` | Reproduit le modèle Simulink du prof (système « ss » à 4 états), qui sert de référence de validation |
| `run_refs.py` | Lance les simulations de référence et produit les fichiers `.npy` |
| `figures.py` | Trace les figures du rapport (`rapport/fig/`) |
| `ref_prof_5k.npy`, `ref_20k_*.npy` | Résultats des simulations de référence (MLI à 5 kHz et 20 kHz, couple sur la charge ou sur le rotor, pas de 10 µs) |
| `BUCK_10us.mat`, `BUCK_200ns.mat`, `MEC.mat` | Copies des matrices de MATLAB utilisées pour les vérifications |

### `etude_virgule_fixe/`

C'est l'étude qui a fixé les formats du FPGA : états sur 36 bits avec 24 bits fractionnaires, coefficients avec 33 et 25 bits fractionnaires, accumulateurs de 76 bits.
- `study.c` : simulation pour plusieurs largeurs ;
- `coef_d.h` : coefficients en double ;
- `resultats.txt` : résultats. Par exemple, à 20 bits fractionnaires, la diode prend 532 mauvaises décisions au démarrage, et à 24 bits l'erreur est de 6,4e-4 A.

### `fpga/`

| Fichier | Rôle |
|:--|:--|
| `tb_sim_core.vhd` | Banc d'essai de `sim_core` : compare le VHDL au modèle C sur les vecteurs `vect_*.txt` et mesure le nombre de cycles par pas. Résultat : 0 écart sur 3 500 tops, 17 cycles par pas. |
| `sim_axi_lite.vhd` | **Proposition non retenue** de registres AXI4-Lite pour l'accès des processeurs. Le bloc `sync_core` de la partie 2 la remplace. |
| `tb_sim_axi_lite.vhd` | Banc d'essai de `sim_axi_lite` |
| `horloge.xdc` | Contrainte d'horloge de 100 MHz pour la synthèse hors contexte de `sim_core` (DSP, LUT et WNS du rapport) |

### `vitis_partie1/`

C'est l'ancien `vitis/partie1`, dont l'arborescence est conservée pour que les tests se compilent.

| Dossier | Contenu |
|:--|:--|
| `a53/`, `r5_ctrl/`, `commun/` | Code embarqué, avec les programmes autonomes `main_mech.c` et `main_ctrl.c`. **Non retenus** : ils utilisaient `sim_axi_lite`, et les `main.c` de la partie 2 les remplacent. `commun/sim_interface.h` est la version complète, avec la carte des registres proposée et la mémoire partagée à 0x0700_0100. |
| `a53_test/test_mech_a53.c` | Test du modèle mécanique seul sur l'A53 (ia = 10 A, TL = 0, 2 s) : pire temps d'exécution et pas en retard. **Reconstruit** le 14 décembre ; il donne sur PC les valeurs attendues (ωL = 93 568, ωm = 94 399, torsion = 7 159, en milli-unités). |
| `tests/` | Tests sur PC : `test_unitaires.c` (14 tests, dont la comparaison avec la solution exacte `lsim`), `buck_fx_ref.c` (modèle C bit-exact du VHDL), `cosim.c` (co-simulation de toute la boucle), `vecteurs.c` (vecteurs du banc VHDL), `trace.c`, `stubs/` (bouchons Xilinx). Les résultats sont dans `cosim.csv` et `resultats_ghdl.txt`. |
| `README.md` | Ancien guide de la partie 1 pour Vitis |

```
cd vitis_partie1/tests
make -f build.mk test      # tests unitaires puis co-simulation (Linux/WSL, gcc)
```

Vérifié après la restauration : `TOUS LES TESTS PASSENT (0 échec(s))`.

### `README_partie1.md`

C'est l'ancien guide général de la partie 1, rédigé avant la partie 2. Les étapes Vivado et Vitis qu'il décrit (ajout de `sim_axi_lite`, adresse 0xA001_0000) sont **dépassées**. Voir plutôt `1_PARTIE 2/vitis/MODIFICATIONS_PARTIE1.md`.

## Attention aux chemins

Les scripts Python utilisent encore l'**ancienne** arborescence de `Env Claude` :
- `gen_coeffs.py` écrit dans `../Zuboard_exemple_comm/.../sources_1/new/`, `../vitis/partie1/tests/` et `../vitis/partie1/a53/` ;
- `figures.py` lit `../vitis/partie1/tests/cosim.csv` et écrit dans `../rapport/fig/`.

Si tu les relances, recopie ensuite les fichiers générés aux bons endroits : `0_PARTIE 1` pour `sim_buck_pkg.vhd` et `mech_coeffs.h`, et `vitis_partie1/tests` pour `buck_fx_coeffs.h`.

## Non restauré

- **`golden_fpga.m`** (`fichiers matlab/Buck matrice/`) : ce script MATLAB avait été écrit directement dans ton dossier, et il n'en reste pas de copie. Ses résultats sont dans le rapport (vC = 29,985 V, ia = 14,885 A, ondulation de iL de 12,3 A). Cherche-le dans la corbeille de OneDrive.
- **`a53_test`, version d'origine** : si l'application `test_mech_a53` existe encore dans ton espace de travail Vitis (hors OneDrive), son `src/` contient l'original.
