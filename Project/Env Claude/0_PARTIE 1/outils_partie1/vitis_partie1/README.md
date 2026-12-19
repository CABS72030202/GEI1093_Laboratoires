# Partie 1 — logiciel embarqué (A53 et R5) et outils de test

Responsable : Yohan Lefebvre. Voir aussi `../../README_partie1.md` pour la vue d'ensemble
(VHDL, scripts, validation).

## Contenu

| Dossier / fichier | Rôle | Cible |
|:--|:--|:--|
| `commun/sim_interface.h` | Contrat des données échangées : formats Q16.16, constantes de temps, carte de registres du FPGA, zone partagée proposée | A53 et R5 (copie identique dans `a53/` et `r5_ctrl/`) |
| `a53/mech_model.c/.h` | Modèle mécanique à 2 masses, 3 états, Tustin à 10 µs | A53, bare-metal |
| `a53/mech_coeffs.h` | Coefficients Ad, Bd, Cd, Dd (généré par `outils_partie1/gen_coeffs.py`) | A53 |
| `a53/main_mech.c` | Boucle temps réel : top de 10 µs → ia → pas mécanique → wm, wL | A53, bare-metal |
| `r5_ctrl/control.c/.h` | Contrôle en cascade : PI vitesse (100 µs), PI courant (10 µs), saturations | R5 n°0 (mode split), bare-metal |
| `r5_ctrl/main_ctrl.c` | Boucle temps réel : top de 10 µs → ia, wL → contrôle → rapport cyclique | R5 n°0 |
| `tests/` | Tests sur PC : tests unitaires, modèle C bit-exact du FPGA, co-simulation, vecteurs du banc d'essai VHDL | PC (gcc) |

## Intégration dans Vitis 2022.2

1. Les deux applications utilisent la carte de registres de `sim_axi_lite.vhd`. Il faut d'abord
   ajouter ce bloc dans Vivado et exporter le `.xsa` (voir `README_partie1.md`).
2. **A53** : dans l'application A53 (template *Empty Application*), ajouter les fichiers de `a53/`.
   Si l'application de démonstration `vitis/App_a53/Main.c` est encore présente, la retirer
   (un seul `main()` par application).
3. **R5 contrôle** : créer une application *Empty Application* sur `psu_cortexr5_0`
   (ou le cœur R5 que l'équipe réserve au contrôle ; l'autre exécute FreeRTOS + lwIP, partie 3),
   système d'exploitation *standalone*, et y ajouter les fichiers de `r5_ctrl/`.
   Les deux R5 doivent être en mode **split** (énoncé, section 1.3).
4. Vérifier l'adresse `SIM_BASE_ADDR` (0xA001_0000 par défaut) dans l'Address Editor de Vivado.
5. Compiler avec `-O2`. Le R5F du Zynq US+ a une FPU double précision : garder `-mfloat-abi=hard`.

## Tests sur PC

```bash
cd tests
make -f build.mk test     # tests unitaires + co-simulation de 5 s (crée cosim.csv)
./cosim fichier.csv 5.0 1 1     # boucle de vitesse à 10 us au lieu de 100 us
./cosim fichier.csv 5.0 10 5    # boucle de courant à 50 us (une fois par période MLI)
./vecteurs ferme vect_ferme.txt 2000            # vecteurs du banc d'essai VHDL
./vecteurs ouvert vect_ouvert.txt 1500 75 99.9  # boucle ouverte, D = 0,3, e = 29,97 V
./trace trace.csv 2.5 4         # formes d'onde à 200 ns (4 périodes MLI)
```

`buck_fx_ref.c` reproduit le VHDL bit pour bit (vérifié par `tb_sim_core.vhd` sur 3 500 tops,
175 000 pas, 0 écart). Il utilise `__int128` (gcc) : c'est un outil de test, pas du code embarqué.

## MISRA-C:2012

Vérification : `cppcheck --addon=misra --std=c99 --enable=style,warning,portability -I a53 -I tests/stubs a53/*.c`
(et de même pour `r5_ctrl`). Aucune violation de règle **requise** ou **obligatoire**. Écarts
restants, tous sur des règles **consultatives** (advisory), justifiés :

| Règle | Où | Justification |
|:--|:--|:--|
| 11.4 (conversion entier → pointeur) | `main_mech.c`, `main_ctrl.c` (`SHM`) | Accès à une adresse physique de mémoire partagée ; inévitable en bare-metal |
| 2.5 (macro non utilisée) | `sim_interface.h` | En-tête d'interface commun : chaque application n'utilise qu'une partie des registres |
| 2.3 (type non utilisé) | `sim_interface.h` (`float32_t`) | Type fourni pour les autres parties |
| 8.9 (objet à portée de bloc) | `mech_coeffs.h` | Tables de coefficients générées, gardées dans un en-tête séparé pour pouvoir les régénérer |

Les fichiers `tests/` ne sont pas du code embarqué et ne sont pas soumis à MISRA.
