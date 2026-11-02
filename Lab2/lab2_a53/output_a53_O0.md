#### GEI - Laboratoire 2 : Cortex-A53 (ZUBoard 1CG) ####

Compilation sans optimisation (-O0)



=== Chronometrage Cortex-A53 ===

Niveau d'exception courant : EL3

Compteur generique (CNTPCT) : actif, CNTFRQ = 100000000 Hz (resolution 10.00 ns)

Compteur de cycles (PMCCNTR) : actif

Frequence CPU mesuree : 1199.99 MHz (12.00 cycles CPU par tick generique)

Surcout d'une mesure vide : 20 cycles, 6 ticks (soustrait)

Colonnes : cycles CPU (PMCCNTR, surcout soustrait) ; ns(cyc) = cycles/f_CPU ; ns(cnt) = ticks CNTPCT x periode.

[chaud] = caches chauds, [froid] = caches vides avant chaque mesure, [sans$] = caches desactives



--- 1) Algorithme sequentiel : Fibonacci ---

Verification : OK  (F(20)=6765, F(69)=117669030460994, F(69) sur 48 bits=117669030460994)

mesure                          N   cyc_min   cyc_moy   cyc_max  cyc_std |    ns(cyc)    ns(cnt)

fib_iter n=10 [chaud]        1000       188     190.0       210      6.3 |      158.3      161.0

fib_iter n=10 [froid]          50       556     586.4       844     75.1 |      488.7      727.8

fib_iter n=10 [sans$]          50      7617    8505.8      9794    475.6 |     7088.2     9025.4

fib_series n=10 [chaud]      1000       278     279.8       298      5.8 |      233.2      243.3

fib_series n=10 [froid]        50       796     813.3       994     33.5 |      677.8      957.8

fib_series n=10 [sans$]        50     14187   15220.7     16427    537.4 |    12683.9    14282.0

fib_iter n=20 [chaud]        1000       348     350.0       388      6.4 |      291.7      294.1

fib_iter n=20 [froid]          50       716     729.7      1004     41.0 |      608.1      912.8

fib_iter n=20 [sans$]          50     13444   14398.6     16072    556.6 |    11998.9    13925.8

fib_series n=20 [chaud]      1000       528     529.8       548      5.8 |      441.5      450.7

fib_series n=20 [froid]        50      1046    1057.3      1073     13.5 |      881.1     1158.0

fib_series n=20 [sans$]        50     24271   26688.1     28177   1161.0 |    22240.2    23951.6

fib_iter n=40 [chaud]        1000       668     670.0       690      6.4 |      558.4      561.2

fib_iter n=40 [froid]          50      1036    1065.3      1324     75.5 |      887.8     1113.8

fib_iter n=40 [sans$]          50     24707   25691.7     27286    455.3 |    21409.9    23214.4

fib_series n=40 [chaud]      1000      1028    1030.1      1268      9.5 |      858.4      866.1

fib_series n=40 [froid]        50      1546    1607.1      1849    100.1 |     1339.3     1615.6

fib_series n=40 [sans$]        50     48301   50398.8     53886   1173.3 |    41999.2    43785.8

fib_iter n=69 [chaud]        1000      1132    1134.0      1154      6.4 |      945.0      947.6

fib_iter n=69 [froid]          50      1500    1583.0      1788    121.0 |     1319.2     1549.6

fib_iter n=69 [sans$]          50     41645   42588.4     43904    586.8 |    35490.5    37511.8

fib_series n=69 [chaud]      1000      1753    1754.8      1773      5.8 |     1462.4     1471.5

fib_series n=69 [froid]        50      2271    2327.6      2582    101.1 |     1939.7     2242.2

fib_series n=69 [sans$]        50     80229   82637.4     85016   1100.5 |    68864.8    70360.0

fib_rec n=20 [chaud]         1000    418503  418503.8    418668      9.9 |   348754.7   348762.5

fib_rec n=20 [froid]           50    419477  419607.6    419743     40.3 |   349674.6   350135.4

fib_rec n=20 [sans$]           50  27263333 27280193.4  27299293   8272.4 | 22733594.9 22735297.8



--- 2) Algorithme recursif : division Q16.16 Newton-Raphson ---

iter | err_max (LSB) | err_rel_max (Q>=1) | saturees

  0  |        981968 |         2.517e-04 | 498

  1  |           240 |         8.926e-07 | 498

  2  |             3 |         1.159e-07 | 498

  3  |             3 |         2.860e-07 | 498

Verification (2 iterations, <= 4 LSB) : OK

mesure                          N   cyc_min   cyc_moy   cyc_max  cyc_std |    ns(cyc)    ns(cnt)

div_nr it=0 [chaud]          1000        85      89.0       145      8.8 |       74.2       83.6

div_nr it=0 [froid]            50      1263    1795.3      2063    134.0 |     1496.1     1754.8

div_nr it=0 [sans$]            50      3382    3687.0      4547    187.3 |     3072.5     4842.2

div_nr it=1 [chaud]          1000       115     188.7       900    151.6 |      157.2      166.7

div_nr it=1 [froid]            50      1690    1791.4      2153    127.1 |     1492.8     1742.2

div_nr it=1 [sans$]            50      4399    4774.0      6433    345.3 |     3978.3     5687.6

div_nr it=2 [chaud]          1000       145     212.9      1107    152.7 |      177.4      186.7

div_nr it=2 [froid]            50      1771    1871.6      2113    125.2 |     1559.7     1842.8

div_nr it=2 [sans$]            50      5074    5574.0      7657    478.9 |     4645.0     6201.0

div_nr it=3 [chaud]          1000       182     249.1      1079    154.5 |      207.6      217.1

div_nr it=3 [froid]            50      1762    1896.1      2131    134.2 |     1580.1     1858.2

div_nr it=3 [sans$]            50      6928    7329.8      8584    233.4 |     6108.2     7745.6

div_hw (UDIV) [chaud]        1000        43      81.9       776    125.2 |       68.3       78.6

div_hw (UDIV) [froid]          50       842     877.4      1161     87.5 |      731.2      978.6

div_hw (UDIV) [sans$]          50      3040    3413.0      4178    273.8 |     2844.1     4684.0

div_fp32 (FDIV) [chaud]      1000        45      80.4       790    137.1 |       67.0       75.9

div_fp32 (FDIV) [froid]        50       952    1038.8      1286    102.8 |      865.7      879.4

div_fp32 (FDIV) [sans$]        50      2068    2333.3      2721    208.7 |     1944.4     3498.4

Debit div_nr it=2 : 152.58 cycles/division (moyenne sur 1024 divisions)



--- 3) Algorithme parallele : produit matrice 16x16 x vecteur ---

x = 256 : y = [1592576 3123712 4824576 6066688 7365888 9154304 11971072 13830656 13405440 15540224 18683648 18663936 20480256 23660288 23081728 25710592]

x = 804 : y = [5001684 9810408 15152184 19053192 23133492 28750236 37596648 43436904 42101460 48806016 58678332 58616424 64320804 74308092 72491052 80747328]

Verification (3 variantes identiques) : OK

mesure                          N   cyc_min   cyc_moy   cyc_max  cyc_std |    ns(cyc)    ns(cnt)

mv ligne (pas de 16) [chaud]   1000      9738    9746.2      9758      7.7 |     8121.9     8132.0

mv ligne (pas de 16) [froid]     50     11288   11379.0     11580     89.9 |     9482.5     9935.2

mv ligne (pas de 16) [sans$]     50    537041  540694.6    544674   1725.7 |   450580.9   452228.6

mv colonne (contigu) [chaud]   1000     11323   11333.7     11568     12.9 |     9444.8     9454.9

mv colonne (contigu) [froid]     50     12628   12998.0     13232    125.9 |    10831.7    11118.0

mv colonne (contigu) [sans$]     50    615472  623502.4    631901   3458.3 |   519587.6   521251.4

mv NEON (SIMD) [chaud]       1000      4187    4189.0      4717     17.3 |     3490.8     3501.9

mv NEON (SIMD) [froid]         50      7673    7867.6      8075     70.7 |     6556.4     6787.8

mv NEON (SIMD) [sans$]         50    190492  196820.9    202413   2488.2 |   164018.1   165526.2



#### Fin : toutes les verifications OK ####