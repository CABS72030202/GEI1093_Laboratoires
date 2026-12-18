# Glossaire des variables — Partie 1

| Abréviation | Signification | Unité | Valeur |
|:--|:--|:--|:--|
| **Buck (FPGA)** | | | |
| Vs | Tension de la source | V | 100 |
| S | État du MOSFET (1 = fermé) | – | MLI |
| D | État de la diode (1 = conduit) | – | calculé |
| D (rapport cyclique) | Fraction de la période où S est fermé | – | 0 à 1 (0 à 250 pas) |
| Ron, Roff | Résistance d'un interrupteur fermé ou ouvert | Ω | 1 mΩ, 1 MΩ |
| Lb | Inductance du buck | H | 100 µH |
| Cb | Condensateur du buck | F | 3 mF |
| iL | Courant dans l'inductance | A | état (on stocke −iL) |
| vC | Tension du condensateur (appliquée au moteur) | V | état |
| y₁ | Tension de la diode (passe d'essai) | V | seuil de 0,1 V |
| **Moteur** | | | |
| ia | Courant d'induit (rotor) | A | état |
| R, L | Résistance et inductance de l'induit | Ω, H | 9,08 mΩ, 420 µH |
| e | Force contre-électromotrice | V | e = ke·ωm |
| ke | Constante de f.c.é.m. | V·s/rad | 0,3 |
| kt | Constante de couple | N·m/A | 0,3 (= ke) |
| Te | Couple électromagnétique | N·m | Te = kt·ia |
| **Mécanique (A53)** | | | |
| ωm | Vitesse du rotor | rad/s | état |
| ωL | Vitesse de la charge | rad/s | état |
| θs | Torsion de l'arbre (angle entre rotor et charge) | rad | état |
| TL | Couple résistif de la charge | N·m | 5, puis 10 |
| Jm, JL | Inertie du rotor et de la charge | kg·m² | 0,014 ; 0,05 |
| ks | Raideur de l'arbre | N·m/rad | 0,3 |
| B | Amortissement de l'arbre | N·m·s/rad | 0,25 |
| **Contrôle (R5)** | | | |
| ω_ref (`w_ref`) | Consigne de vitesse | rad/s | ex. 100 |
| tref | Couple demandé par la boucle de vitesse | N·m | calculé |
| iref | Courant demandé (tref / kt) | A | ≤ i_max = 200 |
| v_ref | Tension demandée par la boucle de courant | V | 0 à Vs |
| Kp, Ki | Gains proportionnel et intégral | – | vitesse : 0,5 / 0,3 ; courant : 0,1 / 1,35 |
| `int_w`, `int_i` | Intégrateurs des PI de vitesse et de courant | N·m, V | bornés |
| **Discrétisation et formats** | | | |
| Ts, T | Pas de calcul, période MLI | s | 200 ns, 10 µs, 50 µs |
| Ad, Bd, Cd, Dd | Matrices discrètes (état, entrée, sortie, transmission directe) | – | Tustin |
| x, u, y | Vecteur d'état, d'entrées, de sorties | – | buck : x = [−iL ; vC ; ia], u = [Vs ; e] |
| Q16.16 | Virgule fixe : 16 bits entiers, 16 bits fractionnaires | – | 1 LSB = 1/65 536 |
| F_X, F_CA, F_CC | Bits fractionnaires des états, des coefficients d'état et des coefficients de mesure | bits | 24, 33, 25 |
