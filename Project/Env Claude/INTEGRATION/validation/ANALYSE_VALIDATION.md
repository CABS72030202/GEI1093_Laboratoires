# Validation sur la carte : échelons de vitesse et de couple

Essais du 17 décembre 2026. Comparaison entre le SoC (parties 1 et 2 intégrées) et la co-simulation de la partie 1.

**Fichiers de ce dossier :**
- `carte_echelons_2026-12-17.csv` : mesures de la carte ;
- `validation_echelons.png` : figure de comparaison ;
- `carte_echelons_1kHz_2026-12-20.csv`, `validation_1kHz_2026-12-20.png` et `analyse_validation.py` : reprise à 1 kHz avec la chaîne des parties 3 et 4 (section 6).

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
- ~~À refaire avec la chaîne des parties 3 et 4 (1 kHz et export CSV), pour superposer ia(t) en détail.~~ Fait le 20 décembre : voir la section 6.

---

## 6. Reprise à 1 kHz avec les parties 3 et 4 (20 décembre)

### Conditions

| Élément | Carte | Co-simulation |
|:--|:--|:--|
| Départ | Lancement neuf (`vitis/scripts/lancer_essai.bat`), consigne nulle pendant environ 135 s : ωL = −0,56 rad/s et ia = 16,67 A au moment de l'échelon | Deux variantes : au repos (intégrateurs et courant à zéro, comme `integ.csv`) ; en équilibre (consigne nulle pendant 60 s : ωL = −0,56 rad/s, ia = 16,67 A, comme la carte) |
| Échelons | 0 → 100 rad/s à t = 0, puis 5 → 10 N·m à t = 7,863 s, envoyés par l'interface | mêmes instants |
| Pas | FPGA 200 ns, A53 10 µs, R5 : courant 50 µs, vitesse 100 µs | `cosim … 2 5` (mêmes pas) |
| Acquisition | Interface : 1 kHz (1 échantillon sur 100 de la file OCM), 18 600 échantillons après l'échelon, aucun perdu | toutes les 100 µs |
| Origine des temps | Première variation de ia (le journal des consignes de l'interface la date 8 ms trop tôt) | consigne |

Commandes, depuis `outils_partie1/vitis_partie1/tests` (l'argument 9 de `cosim.c`, `t_v`, a été ajouté pour le départ en équilibre ; sans lui, le comportement est inchangé) :

```
./cosim cosim_repos.csv 18.6 2 5 7.863 10
./cosim cosim_eq.csv 78.6 2 5 67.863 10 "" 0 60
python analyse_validation.py carte_echelons_1kHz_2026-12-20.csv cosim_eq.csv validation_1kHz_2026-12-20.png 60
```

### Résultats

| Critère | Carte (1 kHz) | Co-sim. en équilibre | Co-sim. au repos |
|:--|:--:|:--:|:--:|
| t₉₀ (ωL ≥ 90 rad/s) | 0,424 s | 0,404 s | 0,474 s |
| Pic de ωL | 109,9 rad/s à 0,81 s | 112,8 rad/s à 0,79 s | 108,0 rad/s à 0,85 s |
| ia moyen à 5 N·m | 16,62 A | 16,61 A | 16,65 A |
| Creux de ωL après l'échelon de couple | 89,0 rad/s à 0,28 s | 89,0 rad/s à 0,28 s | 89,0 rad/s à 0,28 s |
| ia moyen à 10 N·m (0,5 à 2 s) | 33,71 A | 33,71 A | 33,71 A |
| ωL 5 s après l'échelon de couple | 99,48 rad/s | 99,47 rad/s | 99,48 rad/s |
| Écart RMS de ωL (18,6 s) | — | 0,75 rad/s | — |
| ia après l'échelon de vitesse : moyenne / écart-type | 17,38 / 6,15 A | 17,31 / 6,26 A | 17,51 / 6,54 A |
| ia après l'échelon de couple : moyenne / écart-type | 33,48 / 7,65 A | 33,48 / 7,72 A | 33,48 / 7,73 A |

![Carte à 1 kHz contre co-simulation en équilibre](validation_1kHz_2026-12-20.png)

### Analyse

1. **Échelon de couple : concordance complète.** Il part d'un régime permanent identique dans les trois cas : le creux (89,0 rad/s à 0,28 s), le courant moyen (33,71 A) et la remontée de ωL se superposent à la co-simulation, l'écart restant de l'ordre de 0,1 rad/s.
2. **Courant ia : même enveloppe.** À 1 kHz, la carte ne voit qu'un échantillon de l'oscillation du filtre LC (environ 290 Hz) tous les 100 pas, mais sa moyenne et son écart-type concordent avec la co-simulation à 2 % près. Les échantillons de la carte restent dans l'enveloppe de la co-simulation pendant les deux échelons (figure).
3. **Échelon de vitesse : la carte est entre les deux conditions initiales.** Elle part du même état que la co-simulation en équilibre (ωL = −0,56 rad/s, ia = 16,67 A), mais son pic est 2,8 rad/s plus bas (−2,5 %) et son t₉₀ 21 ms plus long. Par rapport à la co-simulation au repos, elle est en avance de 50 ms et son pic est 1,9 rad/s plus haut. La réponse à l'échelon de vitesse dépend donc nettement de l'état des intégrateurs au départ. L'écart résiduel avec la co-simulation en équilibre reste à expliquer : état interne du PI de vitesse (saturation ou anti-emballement) différent après 135 s, ou différence de précision (float / double) entre le R5 et le PC.
4. **Essai du 17 décembre.** Son pic de 106,7 rad/s, mesuré environ 3 s après le lancement, se situe lui aussi entre les deux conditions initiales, ce qui confirme le point 3.

