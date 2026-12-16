# Analyse du rapport de timing : version sans optimisation

Implémentation Vivado du 15 décembre 2026, `sim_core` hors contexte (*out-of-context*) avec `Non_opti/buck_model.vhd`, et une contrainte d'horloge de 10 ns (100 MHz, `horloge.xdc`).

## Résultats

| Indicateur | Valeur | Lecture |
|:--|:--:|:--|
| **WNS** (pire marge, temps d'établissement) | **−6,384 ns** | Le pire chemin dépasse la période de 6,4 ns |
| **TNS** (somme des marges négatives) | −2 902,8 ns | Le problème touche beaucoup de chemins, pas un seul |
| Chemins en échec | **484 sur 1 783** | Environ 27 % des destinations |
| WHS (temps de maintien) | +0,038 ns | Pas de problème de maintien |
| Verdict de Vivado | « Timing constraints are not met » | **Conception inutilisable à 100 MHz** |

## Le pire chemin

| | |
|:--|:--|
| Source | `u_pwm/s_i_reg` : l'état du MOSFET (S) donné par la MLI |
| Destination | `u_buck/x_reg[2][7]` : un bit de l'état ia |
| Durée | **16,365 ns** pour 10 ns disponibles (54 % logique, 46 % routage) |
| Niveaux de logique | **46** : 17 `CARRY8`, 12 étages de DSP, 13 LUT |

Ce chemin traverse **tout le pas en un seul cycle**. S choisit le mode, donc les coefficients de y₁. Viennent ensuite la première multiplication 36 × 36, la somme et la comparaison au seuil de 0,1 V (décision de la diode). La diode choisit à son tour les coefficients des lignes, puis viennent la deuxième multiplication 36 × 36, les additions sur 76 bits, l'arrondi et la saturation, jusqu'au registre de l'état.

La dépendance à la diode impose **deux multiplications en série** : c'est ce qui rend le chemin si long. Les deux tiers environ du temps viennent de la cascade de DSP et des chaînes de retenue (`CARRY8`) des additions sur 76 bits.

## Fréquence maximale

f_max ≈ 1 / (10 ns + 6,384 ns) = 1 / 16,4 ns ≈ **61 MHz**

On ne peut pas simplement baisser l'horloge : `sync_core` (partie 2), la MLI et toute la logique programmable partagent la même horloge de 100 MHz, et le pas de 200 ns est imposé par l'énoncé.

## Ressources, et pourquoi elles sont différentes

| | Sans optimisation | Parallèle | Pipeline (retenu) |
|:--|:--:|:--:|:--:|
| Cycles par pas | 1 | 11 | 17 |
| WNS | **−6,384 ns** | +5,041 ns | +5,357 ns |
| DSP | 49 | 82 | 20 |
| LUT | 3 243 | 3 034 | 1 421 |
| Registres | **833** | 3 882 | 1 627 |

Cette version a **très peu de registres**, puisque rien ne découpe la chaîne de calcul. C'est justement la cause de l'échec. Ses DSP sont utilisés **sans leurs registres internes** (MREG, PREG), qui sont ce qui leur permet d'atteindre de hautes fréquences.

## Conclusion

La simulation (GHDL) donnait **0 écart bit pour bit**, car elle suppose des calculs instantanés : une conception peut être **fonctionnellement juste et matériellement inutilisable**. Seule l'analyse de timing de Vivado le révèle.

Pour respecter 10 ns par cycle, il faut **découper la chaîne par des registres** :
- la version **parallèle** le fait avec 20 multiplicateurs (+5,04 ns, mais 82 DSP) ;
- le **pipeline** le fait en réutilisant 4 multiplicateurs (+5,36 ns, 20 DSP, 17 cycles sur 20).

Le pipeline est donc le meilleur compromis : le timing est respecté, le pas tient dans les 20 cycles disponibles, et il utilise 4 fois moins de DSP que la version parallèle.
