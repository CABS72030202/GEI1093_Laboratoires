#### GEI - Laboratoire 2 : Cortex-A53 (ZUBoard 1CG) ####

Compilation optimisee (-O1 ou plus)



=== Chronometrage Cortex-A53 ===

Niveau d'exception courant : EL3

Compteur generique (CNTPCT) : actif, CNTFRQ = 100000000 Hz (resolution 10.00 ns)

Compteur de cycles (PMCCNTR) : actif

Frequence CPU mesuree : 1200.00 MHz (12.00 cycles CPU par tick generique)

Surcout d'une mesure vide : 10 cycles, 3 ticks (soustrait)

Colonnes : cycles CPU (PMCCNTR, surcout soustrait) ; ns(cyc) = cycles/f_CPU ; ns(cnt) = ticks CNTPCT x periode.

[chaud] = caches chauds, [froid] = caches vides avant chaque mesure, [sans$] = caches desactives



--- 1) Algorithme sequentiel : Fibonacci ---

Verification : OK  (F(20)=6765, F(69)=117669030460994, F(69) sur 48 bits=117669030460994)

mesure                          N   cyc_min   cyc_moy   cyc_max  cyc_std |    ns(cyc)    ns(cnt)

fib_iter n=10 [chaud]        1000        49      49.6       319      8.7 |       41.3       40.3

fib_iter n=10 [froid]          50        53      55.9        70      4.0 |       46.6      491.8

fib_iter n=10 [sans$]          50      3226    3599.6      4072    275.0 |     2999.7     3621.0

fib_series n=10 [chaud]      1000        58      58.6       333      8.8 |       48.8       47.9

fib_series n=10 [froid]        50        99     331.7       375     35.1 |      276.4      490.4

fib_series n=10 [sans$]        50      3234    3716.7      4494    306.4 |     3097.3     3987.0

fib_iter n=20 [chaud]        1000        79      80.5       344      9.3 |       67.1       66.3

fib_iter n=20 [froid]          50        83      88.4       107      7.2 |       73.7      517.8

fib_iter n=20 [sans$]          50      6277    6401.8      6628    111.2 |     5334.8     5950.6

fib_series n=20 [chaud]      1000        98      99.8       637     17.5 |       83.2       83.2

fib_series n=20 [froid]        50       348     382.9       681     88.5 |      319.1      543.4

fib_series n=20 [sans$]        50      6299    6464.8      6969    154.1 |     5387.3     6284.6

fib_iter n=40 [chaud]        1000       139     140.5       389      8.8 |      117.1      116.4

fib_iter n=40 [froid]          50       143     148.0       160      6.8 |      123.3      574.4

fib_iter n=40 [sans$]          50     11344   11484.7     11731    108.8 |     9570.6    10196.8

fib_series n=40 [chaud]      1000       178     179.6       474     10.1 |      149.6      147.5

fib_series n=40 [froid]        50       474     487.9       582     14.8 |      406.6      631.6

fib_series n=40 [sans$]        50     11357   11622.2     12279    178.2 |     9685.2    10559.0

fib_iter n=69 [chaud]        1000       226     227.5       479      8.9 |      189.6      187.5

fib_iter n=69 [froid]          50       230     233.4       247      6.0 |      194.5      640.8

fib_iter n=69 [sans$]          50     18823   18919.3     19183    117.6 |    15766.1    16391.6

fib_series n=69 [chaud]      1000       294     295.6       578      9.8 |      246.3      246.3

fib_series n=69 [froid]        50       546     558.3       699     29.7 |      465.2      693.2

fib_series n=69 [sans$]        50     18858   19036.1     19434    130.4 |    15863.5    16732.6

fib_rec n=20 [chaud]         1000    202786  202799.7    206068    104.0 |   169000.1   169003.1

fib_rec n=20 [froid]           50    204330  204745.3    204983    167.9 |   170621.4   170853.8

fib_rec n=20 [sans$]           50  14335231 14341845.6  14351030   3631.1 | 11951560.9 11952244.4



--- 2) Algorithme recursif : division Q16.16 Newton-Raphson ---

iter | err_max (LSB) | err_rel_max (Q>=1) | saturees

  0  |        981968 |         2.517e-04 | 498

  1  |           240 |         8.926e-07 | 498

  2  |             3 |         1.159e-07 | 498

  3  |             3 |         2.860e-07 | 498

Verification (2 iterations, <= 4 LSB) : OK

mesure                          N   cyc_min   cyc_moy   cyc_max  cyc_std |    ns(cyc)    ns(cnt)

div_nr it=0 [chaud]          1000        23      25.0       517     16.3 |       20.9       19.9

div_nr it=0 [froid]            50      1095    1221.4      1491    141.6 |     1017.9     1251.8

div_nr it=0 [sans$]            50      1849    1983.4      2285    124.4 |     1652.9     2486.8

div_nr it=1 [chaud]          1000        36      85.8       890    112.7 |       71.5       70.9

div_nr it=1 [froid]            50      1158    1274.5      1491    134.3 |     1062.1     1294.6

div_nr it=1 [sans$]            50      2096    2246.3      2942    168.8 |     1871.9     2724.6

div_nr it=2 [chaud]          1000        47      96.7       811    115.2 |       80.6       80.2

div_nr it=2 [froid]            50      1118    1236.0      1509    143.7 |     1030.0     1269.4

div_nr it=2 [sans$]            50      2285    2487.1      3140    195.5 |     2072.6     2933.4

div_nr it=3 [chaud]          1000        58     107.1       636    111.2 |       89.3       88.9

div_nr it=3 [froid]            50      1091    1248.3      1514    138.9 |     1040.3     1270.6

div_nr it=3 [sans$]            50      2483    2699.0      3041    153.2 |     2249.2     3112.6

div_hw (UDIV) [chaud]        1000        14      35.5       471     67.2 |       29.6       28.7

div_hw (UDIV) [froid]          50       313     344.6       836     96.0 |      287.1      531.6

div_hw (UDIV) [sans$]          50       894     963.3      1264    122.3 |      802.7     1511.8

div_fp32 (FDIV) [chaud]      1000        24      41.2       508     66.9 |       34.3       34.0

div_fp32 (FDIV) [froid]        50       314     333.3       645     64.0 |      277.8      505.2

div_fp32 (FDIV) [sans$]        50       989    1064.6      1322    120.8 |      887.2     1750.2

Debit div_nr it=2 : 45.01 cycles/division (moyenne sur 1024 divisions)



--- 3) Algorithme parallele : produit matrice 16x16 x vecteur ---

x = 256 : y = [1592576 3123712 4824576 6066688 7365888 9154304 11971072 13830656 13405440 15540224 18683648 18663936 20480256 23660288 23081728 25710592]

x = 804 : y = [5001684 9810408 15152184 19053192 23133492 28750236 37596648 43436904 42101460 48806016 58678332 58616424 64320804 74308092 72491052 80747328]

Verification (3 variantes identiques) : OK

mesure                          N   cyc_min   cyc_moy   cyc_max  cyc_std |    ns(cyc)    ns(cnt)

mv ligne (pas de 16) [chaud]   1000      2063    2071.9      2310     11.1 |     1726.6     1725.9

mv ligne (pas de 16) [froid]     50      3285    3407.0      3635    141.4 |     2839.2     3300.4

mv ligne (pas de 16) [sans$]     50    145682  147334.9    149156    798.9 |   122779.3   123391.2

mv colonne (contigu) [chaud]   1000      2028    2039.4      2332     15.8 |     1699.5     1699.5

mv colonne (contigu) [froid]     50      2839    3136.6      3428    130.3 |     2613.9     2865.4

mv colonne (contigu) [sans$]     50    150191  151985.6    153944    861.3 |   126654.9   127289.6

mv NEON (SIMD) [chaud]       1000       349     350.5       607      9.1 |      292.1      291.3

mv NEON (SIMD) [froid]         50      1723    2045.5      2382    171.4 |     1704.6     1966.6

mv NEON (SIMD) [sans$]         50     13467   13774.0     14268    175.4 |    11478.4    12339.0



#### Fin : toutes les verifications OK ####