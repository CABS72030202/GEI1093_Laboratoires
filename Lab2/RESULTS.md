
# Résultats - Lab 2
Ce document présente les résultats obtenus sous la forme des tableaux demandés dans l'énoncé de l'implémentation des différents algorithmes sur la plateforme FPGA et le processeur Cortex-A53.

### Tableau 2. Fibonacci : latence FPGA et Cortex-A53
| Implémentation           | Conditions | f (MHz) | Cycles min | Cycles moy. | Cycles max | Temps moy. (ns) |
|----------------          |:----------:|:-------:|:----------:|:-----------:|:----------:|:---------------:|
| FPGA - DSP48E2, n = 20   | -          | 100     | 24 | 24 | 24 | 240 |
| FPGA - DSP48E2, n = 69   | -          | 100     | 73 | 73 | 73 | 730 |
| A53 - fib_iter, n = 20   | -O0, chaud | 1200    | 348        | 350,0       | 388        | 291,7           |
| A53 - fib_iter, n = 20   | -O2, chaud | 1200    | 79         | 80,5        | 344        | 67,1            |
| A53 - fib_iter, n = 20   | -O2, froid | 1200    | 83         | 88,4        | 107        | 73,7            |
| A53 - fib_iter, n = 69   | -O2, chaud | 1200    | 226        | 227,5       | 479        | 189,6           |
| A53 - fib_series, n = 69 | -O2, chaud | 1200    | 294        | 295,6       | 578        | 246,3           |
| A53 - fib_rec, n = 20    | -O2, chaud | 1200    | 202 786    | 202 799,7   | 206 068    | 169 000,1       |

FPGA : latence mesurée à l'ILA (`lab2_fpga/p1/iladata_1_n19.csv` et `iladata_1_n69.csv`), du front montant de `en` (échantillon 100) à l'apparition du résultat final ; F(20) = 6 765 à l'échantillon 124 et F(69) = 117 669 030 460 994 à l'échantillon 173. Latence = n + 4 cycles (4 cycles de démarrage, puis 1 terme par cycle). Fixe au cycle près : min = moy. = max.

### Tableau 3. Division Q16.16 : latence, débit et précision
| Implémentation             | Conditions | f (MHz) | Latence moy. (cycles) | Latence max (cycles) | Débit (div/µs) | Erreur max (LSB) |
|----------------            |:----------:|:-------:|:---------------------:|:--------------------:|:--------------:|:----------------:|
| FPGA - NR, 1 itération     | -          | 100     | | | | |
| FPGA - NR, 2 itérations    | -          | 100     | | | | |
| A53 - div_nr, 0 itération  | -O2, chaud | 1200    | 25,0                  | 517                  | —              | 981 968          |
| A53 - div_nr, 1 itération  | -O2, chaud | 1200    | 85,8                  | 890                  | —              | 240              |
| A53 - div_nr, 2 itérations | -O2, chaud | 1200    | 96,7                  | 811                  | 26,7           | 3                |
| A53 - div_nr, 2 itérations | -O2, froid | 1200    | 1 236,0               | 1 509                | —              | 3                |
| A53 - UDIV (div_hw)        | -O2, chaud | 1200    | 35,5                  | 471                  | —              | 0                |
| A53 - FDIV (div_fp32)      | -O2, chaud | 1200    | 41,2                  | 508                  | —              | —                |

### Tableau 4. Produit matrice 16 x 16 x vecteur : latence FPGA et Cortex-A53
| Implémentation                     | Conditions | f (MHz) | Cycles min | Cycles moy. | Cycles max | Temps moy. (ns) |
|----------------                    |:----------:|:-------:|:----------:|:-----------:|:----------:|:---------------:|
| FPGA - séquencement par colonnes   | -          | 100     | | | | |
| A53 - par lignes                   | -O2, chaud | 1200    | 2 063      | 2 071,9     | 2 310      | 1 726,6         |
| A53 - par colonnes                 | -O2, chaud | 1200    | 2 028      | 2 039,4     | 2 332      | 1 699,5         |
| A53 - NEON                         | -O2, chaud | 1200    | 349        | 350,5       | 607        | 292,1           |
| A53 - NEON                         | -O2, froid | 1200    | 1 723      | 2 045,5     | 2 382      | 1 704,6         |
| A53 - par colonnes                 | -O0, chaud | 1200    | 11 323     | 11 333,7    | 11 568     | 9 444,8         |

### Tableau 5. Ressources et timing de l'implémentation FPGA
| Algorithme              | LUT | FF | DSP48E2 | BRAM | WNS (ns) |
|----------------         |:---:|:--:|:-------:|:----:|:--------:|
| Fibonacci               | 1 461 | 2 605 | 1 | 1,5 | 7,410 |
| Division Newton-Raphson | | | | | |
| Matrice x vecteur       | | | | | |
