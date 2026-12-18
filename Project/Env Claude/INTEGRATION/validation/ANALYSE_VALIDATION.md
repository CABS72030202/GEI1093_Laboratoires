# Validation sur la carte : échelons de vitesse et de couple

Essais du 17 décembre 2026. Comparaison entre le SoC (parties 1 et 2 intégrées) et la co-simulation de la partie 1.

**Fichiers de ce dossier :**
- `carte_echelons_2026-12-17.csv` : mesures de la carte ;
- `validation_echelons.png` : figure de comparaison.

La co-simulation est `outils_partie1/vitis_partie1/tests/cosim.c`, et son résultat d'intégration est `integ.csv`. Elle exécute le code embarqué réel :
- le modèle du buck, bit pour bit identique au VHDL ;
- `mech_model.c` ;
- `control.c`.

Elle a été validée contre la reproduction du modèle Simulink du professeur (`outils_partie1/ref_prof.py`).

---

## 1. Conditions

| Élément | Carte | Co-simulation |
|:--|:--|:--|
| Matériel | ZUBoard 1CG ; bitstream avec `sim_core_bd` à surveillance de `step_tick` (WNS +5,25 ns) | PC |
| Départ | Lancement neuf (*Run* de Vitis avec *Reset entire system*), R5 non rechargé, intégrateurs à zéro (`ctrl_init`) | Repos, intégrateurs à zéro |
| Échelon de vitesse | `wref 100` à t = 0, T = 5 N·m, environ 3 s après le lancement (ωL ≈ −0,56 rad/s au départ) | ω_ref = 100 rad/s à t = 0, T = 5 N·m |
| Échelon de couple | `tload 10` à t = 0, environ 5 s après l'échelon de vitesse (ωL ≈ 100 rad/s) | T = 10 N·m à t = 3 s |
| Pas | FPGA 200 ns, A53 10 µs, R5 : courant 50 µs, vitesse 100 µs | mêmes pas |
| Acquisition | Lecture des registres de `sync_core` par XSCT (cible `PSU`) : environ 16 lectures/s, temps donné par l'horloge du PC | toutes les 100 µs |

---

## 2. Résultats

### Échelon de vitesse (0 → 100 rad/s)

| Critère | Carte | Co-simulation | Écart |
|:--|:--:|:--:|:--:|
| t₉₀ (ωL ≥ 90 rad/s) | 0,45 s | 0,47 s | −0,02 s |
| Pic de ωL | 106,7 rad/s à 0,81 s | 108,0 rad/s à 0,85 s | −1,3 rad/s (−1,2 %) |
| ia moyen en régime permanent (3,5 à 5 s) | 16,1 A | 16,5 A (2,0 à 2,9 s) | théorie T/kt = 16,7 A |

| t (s) | 0,07 | 0,25 | 0,50 | 0,63 | 0,81 | 1,00 | 1,50 | 2,00 | 3,00 |
|:--|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| ωL carte (rad/s) | 11,4 | 56,9 | 95,4 | 103,2 | 106,7 | 105,8 | 102,8 | 102,6 | 101,8 |
| ωL co-simulation (rad/s) | 7,7 | 49,3 | 93,1 | 103,3 | 107,9 | 107,0 | 102,8 | 102,2 | 101,4 |

### Échelon de couple (5 → 10 N·m)

| Critère | Carte | Co-simulation | Théorie |
|:--|:--:|:--:|:--:|
| Creux de ωL | 89,0 rad/s à 0,25 s | 90,0 rad/s à 0,28 s | — |
| ia moyen après l'échelon | 32,9 A (0,5 à 5 s) | 33,6 A (0,5 à 2 s) | T/kt = 33,3 A |
| ωL 5 s après l'échelon | 99,4 rad/s | — (co-simulation arrêtée 2 s après l'échelon) | consigne : 100 |

Pour comparaison, le rapport cite pour la référence du professeur un creux de 88,7 rad/s et un ia moyen de 34,1 A.

---

## 3. Analyse des écarts

1. **Dynamique mécanique (ωL).** La carte suit la co-simulation à quelques rad/s près sur les deux échelons. Les écarts sur le pic (−1,2 %) et sur le creux (−1 rad/s) sont de l'ordre de la précision de la mesure : avec environ 16 lectures par seconde, le vrai maximum ou le vrai minimum peut tomber entre deux lectures.
2. **Décalage temporel au début.** Au début de l'échelon de vitesse, la carte paraît légèrement en avance (11,4 contre 7,7 rad/s à 0,07 s). La première lecture XSCT arrive quelques dizaines de millisecondes après la consigne, et l'axe de temps vient de l'horloge du PC (environ ±10 ms par lecture). Le décalage s'annule à partir de 0,6 s.
3. **Courant ia.** ia oscille d'environ ±20 à 30 A, à cause de la résonance du filtre LC (environ 290 Hz) entretenue par le PI de courant. La co-simulation présente le même phénomène. Les instantanés de la carte tombent dans l'enveloppe de la co-simulation, et les **moyennes** concordent à 3 % près avec la co-simulation et la théorie (T/kt). Une comparaison point par point de ia(t) demande une acquisition à au moins 1 kHz (chaîne des parties 3 et 4) ou à 100 kHz (file d'échantillons en OCM).
4. **Retour lent vers 100 rad/s après l'échelon de couple.** Il vient du gain intégral de vitesse faible (Ki = 0,3), identique dans la co-simulation et dans le modèle du professeur.

---

## 4. Essai écarté et leçon : état initial des intégrateurs

Un premier essai (même jour, vers 12 h 45) avait donné un échelon de vitesse **sans dépassement**, avec t₉₀ ≈ 1,05 s. Il commençait par `wref 0` pendant 5 s, alors que la charge tournait à 100 rad/s. Pendant la décélération, qui a duré environ 1,3 s avec une erreur moyenne d'environ −50 rad/s, l'intégrateur du PI de vitesse (`int_w`) a perdu environ 0,3 × 50 × 1,3 ≈ 20 N·m. Au moment de l'échelon, la consigne de couple était donc d'environ 35 N·m au lieu de 50 N·m, et l'intégrateur a dû regagner ces 20 N·m avant d'atteindre la consigne.

**Ce n'était pas un défaut des modèles, mais une condition initiale différente.** Dans le même essai, l'échelon de couple, qui part d'un régime permanent, était identique à celui retenu : creux de 89,0 rad/s et ia moyen d'environ 33,5 A. Pour la validation, chaque essai part donc d'un lancement neuf.

---

## 5. Limites

- **Acquisition par le débogueur** : environ 16 Hz, et temps donné par le PC. C'est suffisant pour ωL et les moyennes, mais pas pour la forme d'onde de ia.
- **Référence** : la co-simulation et sa référence reproduisent la structure du modèle Simulink fourni (même fonction du buck, mêmes PI, mêmes retards), réécrite en C et en Python. MATLAB n'était pas disponible pour exécuter le `.slx` directement.
- **À refaire avec la chaîne des parties 3 et 4** (1 kHz et export CSV), pour superposer ia(t) en détail.
