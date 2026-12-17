# Rythmes de calcul et MLI : d'où viennent les 250 pas

## Les cinq rythmes du système

Le pas de 10 µs est le rythme des **échanges**, mais tout ne calcule pas à ce rythme.

| Rythme | Qui | Ce qui se passe |
|:--|:--|:--|
| **200 ns** | FPGA : buck **et** MLI | Le jumeau du buck avance d'un pas ; le compteur de la MLI aussi (250 pas = une période de 50 µs) |
| **10 µs** | `sync_core`, A53, interruption du R5 | Top commun : ia, iL et vC sont figés ; l'A53 calcule la mécanique ; le R5 lit les mesures et dépose un échantillon dans la file |
| **50 µs** | R5 : PI de courant | Calculé 1 top sur 5, synchronisé sur la période MLI (20 kHz) |
| **100 µs** | R5 : PI de vitesse | Calculé 1 appel sur 2 du PI de courant |
| **≈ 1 ms** | R5 n° 0 et PC | Affichage : 1 échantillon sur 100, envoyé par Ethernet |

- **Pourquoi le PI de courant ne tourne pas à 10 µs** : le rapport cyclique n'est appliqué qu'une fois par période MLI (toutes les 50 µs). Le recalculer 5 fois par période ne changerait rien, seule la dernière valeur serait utilisée. L'énoncé (1.3) le permet s'il est justifié par la synchronisation sur la MLI.
- **Pourquoi le PI de vitesse est plus lent** : la mécanique évolue beaucoup plus lentement que le courant (bande passante de vitesse d'environ 7,8 rad/s, contre environ 240 rad/s pour le courant). 100 µs reste très largement assez rapide.
- **À retenir** : chaque modèle tourne au rythme de **son phénomène physique**. Le top de 10 µs est le **point de rendez-vous** où tout le monde échange ses valeurs.

## D'où viennent les 250 pas

Ils viennent de deux exigences de l'énoncé, combinées :

- la MLI est à **20 kHz**, donc sa période vaut T = 1 / 20 000 Hz = **50 µs** ;
- le buck est simulé au pas de **200 ns** sur le FPGA.

Le nombre de pas de simulation dans une période MLI est donc :

> **50 µs / 200 ns = 250 pas**

Le compteur de `pwm_gen.vhd` avance d'une unité à chaque pas de 200 ns et compte de 0 à 249, puis recommence. Le MOSFET est fermé tant que le compteur est inférieur à n, le rapport cyclique envoyé par le R5 :

| n | MOSFET | Rapport cyclique | Tension moyenne vC ≈ D·Vs |
|:--:|:--|:--:|:--:|
| 0 | toujours ouvert | 0 % | 0 V |
| 75 | fermé 75 × 200 ns = 15 µs sur 50 µs | 30 % | ≈ 30 V |
| 250 | toujours fermé | 100 % | ≈ 100 V |

**Résolution.** Le rapport cyclique ne peut changer que par sauts de 1/250 = **0,4 %**, soit 0,4 V sur la tension moyenne (0,4 % de 100 V). Ce n'est pas arbitraire : le jumeau du buck ne voit l'état du MOSFET qu'une fois par pas de 200 ns, donc une résolution plus fine ne servirait à rien.

**Ce que ça justifie.** C'est aussi la raison du pas de 200 ns de l'énoncé. Au pas de 10 µs de l'A53, il n'y aurait que 50 µs / 10 µs = **5 pas** par période, et le rapport cyclique ne pourrait valoir que 0, 20, 40, 60, 80 ou 100 %.
