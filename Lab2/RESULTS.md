
# Résultats - Lab 2
Ce document présente les résultats obtenus sous la forme des tableaux demandés dans l'énoncé de l'implémentation des différents algorithmes sur la plateforme FPGA et le processeur Cortex-A53.

### Tableau 2. Fibonacci : latence FPGA et Cortex-A53
| Implémentation           | Conditions | f (MHz) | Cycles min | Cycles moy. | Cycles max | Temps moy. (ns) |
|----------------          |:----------:|:-------:|:----------:|:-----------:|:----------:|:---------------:|
| FPGA - DSP48E2, n = 20   | -          | 100     | | | | |
| FPGA - DSP48E2, n = 69   | -          | 100     | | | | |
| A53 - fib_iter, n = 20   | -O0, chaud | | | | | |
| A53 - fib_iter, n = 20   | -O2, chaud | | | | | |
| A53 - fib_iter, n = 20   | -O2, froid | | | | | |
| A53 - fib_iter, n = 69   | -O2, chaud | | | | | |
| A53 - fib_series, n = 69 | -O2, chaud | | | | | |
| A53 - fib_rec, n = 20    | -O2, chaud | | | | | |

### Tableau 3. Division Q16.16 : latence, débit et précision
| Implémentation             | Conditions | f (MHz) | Latence moy. (cycles) | Latence max (cycles) | Débit (div/µs) | Erreur max (LSB) |
|----------------            |:----------:|:-------:|:---------------------:|:--------------------:|:--------------:|:----------------:|
| FPGA - NR, 1 itération     | -          | 100     | | | | |
| FPGA - NR, 2 itérations    | -          | 100     | | | | |
| A53 - div_nr, 0 itération  | -O2, chaud | | | | | |
| A53 - div_nr, 1 itération  | -O2, chaud | | | | | |
| A53 - div_nr, 2 itérations | -O2, chaud | | | | | |
| A53 - div_nr, 2 itérations | -O2, froid | | | | | |
| A53 - UDIV (div_hw)        | -O2, chaud | | | | | 0 |
| A53 - FDIV (div_fp32)      | -O2, chaud | | | | | |

### Tableau 4. Produit matrice 16 x 16 x vecteur : latence FPGA et Cortex-A53
| Implémentation                     | Conditions | f (MHz) | Cycles min | Cycles moy. | Cycles max | Temps moy. (ns) |
|----------------                    |:----------:|:-------:|:----------:|:-----------:|:----------:|:---------------:|
| FPGA - séquencement par colonnes   | -          | 100     | | | | |
| A53 - par lignes                   | -O2, chaud | | | | | |
| A53 - par colonnes                 | -O2, chaud | | | | | |
| A53 - NEON                         | -O2, chaud | | | | | |
| A53 - NEON                         | -O2, froid | | | | | |
| A53 - par colonnes                 | -O0, chaud | | | | | |

### Tableau 5. Ressources et timing de l'implémentation FPGA
Cible : ZUBoard 1CG (xczu1cg-sbva484-1-e), horloge `pl_clk0` = 100 MHz. Valeurs à relever dans Vivado après l'implémentation (Report Utilization, Report Timing Summary).

| Algorithme              | LUT | FF | DSP48E2 | BRAM | WNS (ns) |
|----------------         |:---:|:--:|:-------:|:----:|:--------:|
| Fibonacci               | | | | | |
| Division Newton-Raphson | | | | | |
| Matrice x vecteur       | | | | | |