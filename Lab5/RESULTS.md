
# Résultats - Lab 5
Ce document regroupe les mesures et relevés demandés dans l'énoncé du laboratoire 5 (bus CAN, ECU bare-metal et FreeRTOS). Les cases « à mesurer » restent à compléter au banc.

## Étape 1 : montage et mise en service du bus

### 1.1 Résistance entre CAN H et CAN L (alimentation coupée)
| Terminaisons à ON                | Attendu         | Mesuré   |
|----------------                  |:---------------:|:--------:|
| ECU + BMS (montage normal)       | ≈ 60 Ω          | 64 Ω     |
| Une seule                        | ≈ 120 Ω         | 126,8 Ω  |
| Aucune                           | plusieurs kΩ    | 13,72 kΩ |

### 1.2 Réglage du CAN (identique sur les trois cartes)
| Paramètre      | Valeur |
|----------------|:------:|
| HCLK = APB1    | 80 MHz |
| Prescaler      | 10 (Tq = 125 ns) |
| BS1 / BS2 / SJW| 13 / 2 / 1 Tq (16 Tq par bit) |
| Débit          | 500 kbit/s |
| Point d'échantillonnage | (1 + 13) / 16 = 87,5 % |

### 1.4 ECU seule
| Mode                         | TEC | REC | LEC | Remarques |
|----------------              |:---:|:---:|:---:|-----------|
| Silent Loopback              | 0   | 0   | 0 (ok) | tx = 13 520 en 135 s (≈ 100 trames/s), rejets 0 ; rx = 0 car la trame 0x0C0 n'est pas dans les filtres et le bus externe n'est pas entendu |
| Normal (ECU isolée du bus)   | 128 | 0   | 3 (ACK) | error passive ; TEC bloqué à 128 ; tx 3 (les 3 boîtes d'émission restent pleines), file pleine (fmax 16), rejets en hausse |

Pourquoi TEC cesse de monter à 128 : un nœud en error passive qui ne reçoit pas d'ACK (et ne voit aucune erreur dominante) n'incrémente plus son TEC (exception ISO 11898-1). Sans cette règle, un nœud seul sur le bus passerait en bus-off.

Dépannage : au premier essai en mode Normal, LEC = erreur de bit dominant et TEC dépassait 128 (cycles de bus-off). Un test des broches (PB9 forcé à 0, relecture de PB8) a montré que le transceiver de l'ECU ne renvoyait jamais le bit dominant : SLNT du module CAN Pal de l'ECU n'était pas relié à GND (mode silencieux). Corrigé en reliant SLNT à GND.

### 1.5 Trois cartes sur le bus
| Carte  | TEC | REC | LEC | État affiché |
|--------|:---:|:---:|:---:|--------------|
| ECU    | à mesurer | à mesurer | à mesurer | |
| Drive  | à mesurer | à mesurer | à mesurer | |
| BMS    | à mesurer | à mesurer | à mesurer | |

## Étape 2 : charge du bus (calcul, tableau A.1)
| Émetteur | Trames                         | Trames/s |
|----------|--------------------------------|:--------:|
| Drive    | 5 × 10 ms + 2 × 100 ms         | 520      |
| BMS      | 2 × 100 ms                     | 20       |
| ECU      | 1 × 10 ms                      | 100      |
| **Total**|                                | **640**  |

Charge : 640 × 125 bits = 80 kbit/s, soit **16 %** de 500 kbit/s. L'ECU doit recevoir 540 trames/s (toutes sauf la sienne) ; mesuré : à mesurer.

## Tableau 1. Bilan de validation de l'ECU
| Mesure                                         | Attendu                 | Bare-metal | FreeRTOS |
|----------------                                |:-----------------------:|:----------:|:--------:|
| Résistance entre CAN H et CAN L                | ≈ 60 Ω                  | 64 Ω       | 64 Ω     |
| Charge du bus (trames/s et %)                  | 640 trames/s, 16 %      | à mesurer  | à mesurer |
| Messages reçus sur les 9 attendus              | 9                       | à mesurer  | à mesurer |
| Détection de la perte du drive (ms)            | ≤ 100                   | à mesurer  | à mesurer |
| Détection de la perte du BMS (ms)              | ≤ 500                   | à mesurer  | à mesurer |
| Retour en PRÊT après une faute avec B1 maintenu| au relâchement de B1    | à mesurer  | à mesurer |
| Cycles de 10 ms manqués après 10 min           | 0                       | à mesurer  | à mesurer |
| Débordements de la file de réception           | 0                       | à mesurer  | à mesurer |
| Marge de pile minimale par tâche (mots)        | —                       | sans objet | à mesurer |
| Avertissements du compilateur                  | 0                       | 0          | 0        |

## Configuration des cartes (flashage)
| Carte          | Projet          | ST-Link S/N               | Port GDB |
|----------------|-----------------|---------------------------|:--------:|
| NUCLEO-L476RG  | ECU_BareMetal   | 066DFF515782664867141514  | 61234    |
| NUCLEO-L432KC  | Onduleur_L432   | 066DFF535767864967033324  | 61244    |
| NUCLEO-L432KC  | BMS_L432        | 066EFF515776525067232237  | 61254    |

Tests unitaires (test_ecu.c) : 12/12 réussis.
