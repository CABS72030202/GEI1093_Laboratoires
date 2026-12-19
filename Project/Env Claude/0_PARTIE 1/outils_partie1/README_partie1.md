# Partie 1 — Répartition des modèles et fréquences de calcul

Responsable : Yohan Lefebvre. Ce document décrit où se trouve chaque élément de la partie 1
et comment le reprendre. Le raisonnement complet est dans `rapport/rapport-contenu.md`
(sections Modèle d'électronique de puissance, Modèle mécanique, Modèle de contrôle, Validation).

## Ce qui est fait

| Élément | Fichiers | État |
|:--|:--|:--|
| Modèle du buck, FPGA, 200 ns, virgule fixe | `Zuboard_exemple_comm/.../sources_1/new/buck_model.vhd`, `sim_buck_pkg.vhd` (généré) | Simulé (GHDL) : identique bit pour bit au modèle C sur 175 000 pas ; pas complet en 17 cycles sur 20 |
| MLI 20 kHz, FPGA | `pwm_gen.vhd` | Simulée |
| Base de temps 200 ns / top 10 µs, échanges cohérents | `sim_core.vhd` | Simulé |
| Accès processeur (proposition pour la partie 2) | `sim_axi_lite.vhd` | Simulé (protocole AXI4-Lite) |
| Modèle mécanique, A53, 10 µs | `vitis/partie1/a53/` | Testé sur PC contre la solution exacte du modèle continu |
| Contrôle en cascade, R5 | `vitis/partie1/r5_ctrl/` | Testé sur PC ; MISRA vérifié (cppcheck) |
| Coefficients | `outils_partie1/gen_coeffs.py`, `fichiers matlab/Matrix_mec_3etats.m` | Vérifiés contre `BUCK_200ns.mat` (écart 2e-13) |
| Validation hors carte | `outils_partie1/` (référence), `vitis/partie1/tests/cosim.c` | Co-simulation de toute la boucle avec le code embarqué |

## Ce qui reste à faire sur la carte (nécessite Vivado, Vitis et la ZUBoard)

1. **Vivado** : ajouter les 5 fichiers VHDL de `sources_1/new/` (`sim_buck_pkg.vhd` en premier),
   ajouter `sim_axi_lite` au block design (*Add Module*), le relier à `ps8_0_axi_periph`
   (passer *Number of Master Interfaces* à 2, M01_AXI → `S_AXI`), horloge `pl_clk0`,
   reset `peripheral_aresetn`. Optionnel : `irq` → `pl_ps_irq0` (activer l'interruption PL→PS
   dans le PS) ; `gate` et `tick` → ILA. Fixer l'adresse (0xA001_0000) dans l'Address Editor.
2. Lancer la synthèse et l'implémentation ; relever DSP, LUT, registres et le *WNS* (timing à 100 MHz)
   pour le rapport (tableau Budget temporel).
3. Exporter le `.xsa` avec le bitstream, mettre à jour les plateformes Vitis (voir `vitis/README.md`).
4. Créer les applications A53 et R5 contrôle (voir `vitis/partie1/README.md`).
5. Mesurer sur la carte : temps d'exécution pire cas (`wcet_mech_ns`, `wcet_ctrl_ns` dans la zone
   partagée), tops manqués (`overruns_*`), latence de communication.
6. Validation finale : comparer les courbes de la carte au modèle Simulink lancé avec `fsw = 20e3`
   et un pas plus fin (voir rapport, section Validation).

## Régénérer les coefficients

```bash
cd outils_partie1
python3 gen_coeffs.py      # numpy, scipy ; vérifie contre fichiers matlab/Buck matrice/BUCK_200ns.mat
```

## Rejouer les simulations VHDL (GHDL)

```bash
S=Zuboard_exemple_comm/Zuboard_Vivado/Zuboard_Vivado.srcs
ghdl -a --std=08 $S/sources_1/new/{sim_buck_pkg,buck_model,pwm_gen,sim_core,sim_axi_lite}.vhd \
     $S/sim_1/new/tb_sim_core.vhd $S/sim_1/new/tb_sim_axi_lite.vhd
ghdl -e --std=08 tb_sim_core && ghdl -r --std=08 tb_sim_core -gFICHIER=vitis/partie1/tests/vect_ferme.txt -gNB_TOPS=2000
ghdl -e --std=08 tb_sim_axi_lite && ghdl -r --std=08 tb_sim_axi_lite
```
Dans Vivado : ajouter les deux bancs d'essai comme *Simulation Sources* (type VHDL 2008),
copier le fichier de vecteurs dans le dossier de simulation, puis *Run Behavioral Simulation*.

## Outils (dossier `outils_partie1/`)

| Fichier | Rôle |
|:--|:--|
| `modeles.py` | Équations continues du buck et de la mécanique ; reproduit `Matrix_GEN.m` sans MATLAB |
| `gen_coeffs.py` | Génère `sim_buck_pkg.vhd`, `buck_fx_coeffs.h`, `mech_coeffs.h` |
| `ref_prof.py` | Reproduction du système « ss » du modèle Simulink fourni (référence de validation) |
| `run_refs.py` | Lance les références à 20 kHz |
| `figures.py` | Figures du rapport |
| `etude_virgule_fixe/` | Étude du nombre de bits (C) |
