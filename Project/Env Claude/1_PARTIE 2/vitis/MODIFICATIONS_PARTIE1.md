# Intégration de la Partie 1 dans le code de la Partie 2

Auteur : Yohan Lefebvre (Partie 1), le 14 décembre 2026.
Base : le dossier `vitis` de la Partie 2 (Sokhna), tel que reçu le 14 décembre (pull request n° 1, `partie-2` → `main`).

**Mise à jour du 16 décembre 2026 :** réponses de `sync_core.v` aux questions de l'écart 4 (section 3), et nouveaux noms des ports de `sim_core` pour le branchement (section 4) : la partie 1 retient désormais l'architecture **parallèle** du modèle du buck, dont les fichiers utilisent des noms explicites. Le code C de ce dossier n'a pas changé.

Ce document liste **chaque fichier modifié ou ajouté**, ce qui a changé et pourquoi. Le but est de brancher les vrais modèles de la Partie 1 (`mech_step()` sur l'A53, `ctrl_step()` sur le R5) sur le mécanisme de synchronisation de la Partie 2, **sans changer ce mécanisme**.

---

## 1. Résumé

| Fichier | Action | Raison principale |
|:--|:--|:--|
| `a53_meca/src/main.c` | modifié | Retire le `mech_step()` provisoire et appelle le vrai modèle. IA est lu en Q16.16 et WM écrit en Q16.16. |
| `a53_meca/src/mech_model.c`, `.h` | ajoutés | Modèle mécanique de la Partie 1 : 3 états, Tustin à 10 µs |
| `a53_meca/src/mech_coeffs.h` | ajouté | Matrices Ad, Bd, Cd, Dd générées par `Matrix_mec_3etats.m` |
| `a53_meca/src/sim_interface.h` | ajouté | Types `float64_t`, constantes de temps, conversions Q16.16 ↔ registre |
| `r5_ctrl/src/main.c` | modifié | Retire le `ctrl_step()` provisoire et appelle le vrai contrôle. DUTY est écrit en pas de 200 ns (0 à 250), et `ts` et `speed_div` sont adaptés à l'appel toutes les 50 µs. |
| `r5_ctrl/src/control.c`, `.h` | ajoutés | Contrôle en cascade de la Partie 1 (PI vitesse et PI courant) |
| `r5_ctrl/src/sim_interface.h` | ajouté | Identique à celui de l'A53 |
| `test_integration_partie1/` | ajouté | Banc d'essai sur PC qui exécute les vraies routines d'interruption modifiées (section 5) |
| `_originaux_partie2/` | ajouté | Les deux `main.c` d'origine, déplacés tels quels, pour comparaison |

**Aucun fichier n'a été changé** parmi les suivants :
- `sync_shared.h` (3 copies identiques) ;
- `lscript.ld` ;
- `README_partie2.md` ;
- `partie2_pour_partie3/` ;
- `App_a53/` et `App_r5/` ;
- le block design et les fichiers Vivado.

Le mode TEST (`SYNC_TEST_MODE 1`) fonctionne exactement comme avant : seules les branches `#else` (mode normal) ont changé.

---

## 2. Les écarts corrigés et leur justification

### Écart 1 : unité du rapport cyclique (DUTY)

| | Partie 2 (avant) | Partie 1 (`pwm_gen.vhd`) |
|:--|:--|:--|
| Unité | cycles de 10 ns | pas de 200 ns du modèle du buck |
| Plage | 0 à 5 000 | 0 à 250 |

**Le problème.** `pwm_gen.vhd` sature toute valeur supérieure à 250 à 250, c'est-à-dire à 100 %. Avec l'ancien code, un rapport de 50 % aurait été écrit comme 2 500, et le MOSFET serait resté **fermé en permanence** : Vs = 100 V directement sur le moteur.

**La correction.** `ctrl_step()` (Partie 1) retourne déjà un nombre de pas de 200 ns, de 0 à 250. Le R5 l'écrit tel quel dans DUTY :

```c
n_duty = ctrl_step(&ctrl_etat, &ctrl_par, (float64_t)w_ref, (float64_t)wl, ia);
sync_wr(SYNC_DUTY, n_duty);             /* 0..250 pas de 200 ns (pwm_gen) */
```

**Justification.** Le modèle du buck ne voit l'état du MOSFET qu'une fois par pas de 200 ns. Une résolution de 10 ns ne serait donc pas utilisée. La résolution réelle est de 1/250 = 0,4 % de rapport cyclique.

**Confirmé en lisant `sync_core.v`** (branche `partie-2`) : `duty_out` est une copie directe du registre DUTY (`assign duty_out = duty_reg;`), sans mise à l'échelle. Ses 16 bits bas vont à l'entrée `rapport_cyclique_in` de `sim_core`. Le README de la Partie 2 (section 3, « 0 à 5000 ») et le commentaire de `sync_shared.h` (`PWM_PERIOD_CYC`, « pleine échelle de DUTY ») ne sont plus exacts. `PWM_PERIOD_CYC` n'est plus utilisé par `r5_ctrl`.

### Écart 2 : format des grandeurs (float32 ou Q16.16)

La Partie 2 avait prévu ce cas (README_partie2, section 3) : « *Si la Partie 1 travaille en virgule fixe, on adapte la conversion dans le code C, pas dans le bloc.* »

| Registre | Écrit par | Lu par | Format retenu | Pourquoi |
|:--|:--|:--|:--|:--|
| IA (0x20) | FPGA (`sim_core.ia_q16`) | A53, R5 | **Q16.16** | Sortie de `sim_core` ; une conversion en flottant dans le FPGA coûterait de la logique pour rien |
| IL (0x24), VC (0x28) | FPGA | (Partie 3, affichage) | **Q16.16** | Même raison |
| WM (0x30) | A53 | FPGA (`sim_core.omega_in`), R5 | **Q16.16** | `sim_core` calcule e = ke·ωm en virgule fixe (KE_Q en Q1.30) |
| WL (0x34) | A53 | R5 seulement | **float32** (inchangé) | Aucun bloc FPGA ne le lit |

Les conversions sont dans `sim_interface.h` :

- `sim_reg_vers_reel(uint32_t brut)` : 32 bits bruts lus par `Xil_In32` → réel. Le complément à deux est fait **en arithmétique flottante** (on soustrait 2³² si le bit de signe vaut 1). En effet, la conversion `(int32_t)` d'une valeur supérieure à 0x7FFF_FFFF dépend du compilateur (C99 6.3.1.3), ce que MISRA-C:2012 déconseille.
- `sim_reel_vers_reg(float64_t v)` : réel → 32 bits à écrire. L'arrondi se fait au plus proche, avec saturation à ±32 768 (`sim_to_q16`). La conversion `int32_t` → `uint32_t` est, elle, définie par la norme (modulo 2³²).

La résolution est de 1/65 536, soit environ 15 µA ou 15 µrad/s, ce qui est largement suffisant.

### Écart 3 : signatures de `mech_step()` et `ctrl_step()`

| | Provisoire (Partie 2) | Partie 1 (conservée) |
|:--|:--|:--|
| Mécanique | `void mech_step(float ia, float T_load, float *wm, float *wl)` | `void mech_step(mech_state_t *s, float64_t ia, float64_t tl, mech_out_t *out)` |
| Contrôle | `float ctrl_step(float w_ref, float wl, float ia)` → 0 à 1 | `uint32_t ctrl_step(ctrl_state_t *s, const ctrl_params_t *p, float64_t w_ref, float64_t w_l, float64_t ia)` → 0 à 250 |

**Choix retenu : garder les signatures de la Partie 1 et adapter les `main.c`.** Raisons :
1. **L'état est explicite.** Il est dans une structure (`meca`, `ctrl_etat`) plutôt que dans des variables `static` cachées dans la fonction. On peut donc le réinitialiser (`mech_init`, `ctrl_init`) et le tester.
2. **Double précision** : c'est le format des tests unitaires et de la co-simulation. L'A53 et le R5F (VFPv3-D16) calculent le double en matériel.
3. **Code déjà vérifié** : 14 tests unitaires (comparaison avec `lsim`), conforme MISRA-C:2012.
4. **Le contrôle retourne directement l'unité de la MLI** (voir l'écart 1).

Les fonctions provisoires ont été **supprimées**. Une fonction `static` et une fonction externe du même nom ne peuvent pas coexister dans le même fichier.

**Mécanique (`a53_meca/src/main.c`).**
- `static mech_state_t meca;`, initialisé par `mech_init(&meca)` dans `main()`, avant l'activation de l'interruption.
- `T_load` (mémoire partagée, 5 N·m par défaut) est passé comme couple résistif **sur la charge**, comme l'exige l'énoncé (1.2).

**Contrôle (`r5_ctrl/src/main.c`).** Les paramètres par défaut de `ctrl_default_params()` (gains du modèle Simulink fourni : vitesse 0,5 / 0,3, courant 0,1 / 1,35, i_max = 200 A) sont conservés, avec deux changements :

| Paramètre | Défaut | Intégré | Justification |
|:--|:--|:--|:--|
| `ts` | 10 µs | **50 µs** (`CTRL_DIV × SIM_TICK_S`) | La Partie 2 appelle le contrôle 1 pas sur 5, synchronisé sur la MLI. Le PI est en Euler avant : `ts` multiplie le gain intégral. Laisser 10 µs rendrait l'intégrateur **5 fois trop lent**. |
| `speed_div` | 10 | **2** | Garde la boucle de vitesse à 2 × 50 µs = **100 µs**, comme dans la co-simulation validée. |

**Choix d'une boucle de courant à 50 µs.** L'énoncé (1.3) demande « de l'ordre de 10 µs » et permet de « justifier le pas retenu […] en synchronisant la boucle de courant sur la MLI ». Le rapport cyclique n'étant appliqué qu'une fois par période de 50 µs, le calculer plus souvent ne change rien à la commande. La co-simulation de la Partie 1 montrait déjà que 10 µs ou 50 µs changent ωL de moins de 0,05 rad/s.

---

## 3. Écart 4, non corrigé ici : alignement des deux bases de temps dans le FPGA

**Pourquoi ce n'est pas corrigé.** Ça touche le VHDL et le block design, que la Partie 2 demande de ne pas modifier avant la fusion.

**Le problème.**
- `sync_core` (Partie 2) a son propre compteur de 10 µs (`PERIOD` = 1 000 cycles). Il génère l'interruption et fige IA, IL et VC.
- `sim_core` (Partie 1) a aussi son compteur de 10 µs (50 pas de 200 ns = 1 000 cycles) et fige déjà ia, iL et vC à son propre top.

Les deux comptent 1 000 cycles de la même horloge : ils ne dérivent pas. Mais leur **déphasage** dépend du cycle où chacun démarre :
1. **Âge de ia.** Si `sim_core` démarre au premier `step_tick`, il fige ia environ 2 cycles **après** la capture de `sync_core` : celui-ci capture donc chaque fois la valeur figée environ 997 cycles plus tôt, soit **10 µs de retard en plus**. Le retard est constant, donc déterministe, mais inutile.
2. **Phase de la MLI.** Le R5 calcule au pas où `STEP_CNT % 5 == 0`, et `pwm_gen` n'applique DUTY qu'au début de sa période de 50 µs. Selon la phase, la nouvelle valeur (écrite environ 3,4 µs après le top) attend **10 à 50 µs**.

**Réponses trouvées dans `sync_core.v`** (commit `10dbb41`, branche `partie-2`) :

| Question | Réponse |
|:--|:--|
| `duty_out` est-il une copie du registre DUTY ? | **Oui**, 32 bits, sans mise à l'échelle |
| `step_tick` est-il une impulsion d'un cycle ? | **Oui**, issue d'un registre, au même front que la capture de `ia_in`, `il_in`, `vc_in` et l'incrément de `STEP_CNT`. Le premier top arrive 1 000 cycles après la mise à 1 de EN. |
| Le bit EN de CTRL est-il un port ? | **Non**, il reste interne. Le premier `step_tick` indique que la base de temps a démarré. |
| Autre point | `STEP_CNT` n'est remis à zéro que par le reset matériel, pas quand EN repasse à 0 : le numéro du premier pas n'est pas toujours 1. |

**Solution proposée, à décider avec Sokhna après la fusion :**
1. **Une petite enveloppe VHDL** (`sim_core_bd.vhd`, nouveau fichier, `sim_core` inchangé) : ports `std_logic_vector(31 downto 0)` acceptés par *Add Module*, seulement les bits 15 à 0 de `duty_out`, et `en_marche` mis à 1 après un délai fixe compté depuis le premier `step_tick`, pour que `sim_core` fige ia **juste avant** la capture de `sync_core` (retard de moins de 200 ns au lieu de 10 µs).
2. **Une ligne dans le R5** : calculer au pas où `(step − premier_pas) % 5 == 0`, pour que DUTY soit appliqué au début de période suivant, environ 10 µs après la mesure.

On vérifiera le tout en simulation avec le vrai `sync_core.v` avant de l'intégrer.

## 4. Branchement prévu dans le block design (après la fusion de `partie-2`)

Fichiers de la Partie 1 à utiliser (**architecture parallèle retenue**, noms explicites) : `0_PARTIE 1/1_1_ElecPuissance/Parallele/` (`sim_buck_pkg.vhd`, `buck_model.vhd`, `sim_core.vhd`) et `0_PARTIE 1/1_3_ModeleControle/pwm_gen.vhd`.

| `sync_core` | ↔ | `sim_core` (Partie 1) |
|:--|:--:|:--|
| `duty_out` (16 bits bas) | → | `rapport_cyclique_in` (`unsigned(15 downto 0)`, 0 à 250) |
| `wm_out` | → | `vitesse_rotor_in` (`signed(31 downto 0)`, Q16.16) |
| `ia_in`, `il_in`, `vc_in` | ← | `ia_q16_out`, `il_q16_out`, `vc_q16_out` (Q16.16) |
| `step_tick` (premier top) | → | `en_marche` (via l'enveloppe, voir la section 3) |
| | | `effacer_etats` relié à 0, `reinit` au reset (actif à 1) ; `top_10us`, `nombre_tops`, `mosfet_au_top`, `diode_au_top` libres ; `commande_mosfet` libre ou vers une broche d'observation |

Ces liaisons remplacent le bloc *Constant* à 0 relié à `ia_in`, `il_in` et `vc_in` pour le mode TEST.

Le registre AXI de la Partie 1 (`sim_axi_lite.vhd`, prévu à 0xA001_0000) **n'est plus utilisé** : `sync_core` le remplace et occupe cette adresse.

Si *Add Module* refuse les ports `signed`/`unsigned` de `sim_core`, l'enveloppe de la section 3 les convertit en `std_logic_vector`. Les sources de la Partie 1 sont compatibles VHDL-93, comme l'exige un module de référence.

**Ressources de la Partie 1** (`sim_core` hors contexte, Vivado 2022.2) : 82 DSP sur 216 (38 %), 3 033 LUT, 3 882 registres, WNS +4,780 ns à 100 MHz. `sync_core` et l'exemple DMA n'utilisent aucun DSP.

## 5. Vérifications effectuées

| Vérification | Résultat |
|:--|:--|
| Compilation croisée A53 (`aarch64-linux-gnu-gcc -std=c99 -Wall -Wextra`), `SYNC_TEST_MODE` = 0 et 1 | 0 erreur, 0 avertissement |
| Compilation croisée R5 (`arm-none-eabi-gcc -mcpu=cortex-r5 -mfpu=vfpv3-d16 -mfloat-abi=hard -Wall -Wextra`), modes 0 et 1 | 0 erreur, 0 avertissement |
| Taille sur le R5 (`main.o` + `control.o`) | environ 1,9 Ko de code : tient largement dans l'ATCM de 64 Ko |
| `cppcheck --addon=misra` sur `sim_interface.h`, `mech_model.c`, `control.c` | aucune violation signalée |
| **Banc d'intégration** (`test_integration_partie1/`) : les **vraies** fonctions `step_isr()` des deux `main.c` modifiés, avec les registres de `sync_core` simulés et le FPGA remplacé par `buck_fx_ref.c` (modèle C bit-exact du VHDL), sur 5 s = 500 000 pas | Écart avec la co-simulation de référence de la Partie 1 (`cosim`, courant à 50 µs, vitesse à 100 µs) : **0** sur ia, iL, vC et DUTY ; 4·10⁻⁶ rad/s sur ωL (arrondi en float32 du registre WL) |

Résultats du banc (consigne de 100 rad/s ; T_load = 5 N·m, puis 10 N·m à 3 s) :

| Grandeur | Intégration | Référence |
|:--|:--:|:--:|
| Pic de ωL | 107,99 rad/s | 107,99 rad/s |
| t₉₀ (ωL ≥ 90 rad/s) | 0,474 s | 0,474 s |
| ia moyen à 5 N·m (théorie 16,7 A) | 16,57 A | 16,57 A |
| Creux de ωL après l'échelon de couple | 90,0 rad/s | 90,0 rad/s |
| ia moyen à 10 N·m (théorie 33,3 A) | 33,42 A | 33,42 A |
| DUTY maximal | 85 / 250 | 85 / 250 |

**Hypothèses du banc.** Les deux bases de temps sont alignées (voir la section 3). Le R5 lit WL **avant** que l'A53 l'écrive, donc il utilise le ωL du pas précédent, comme sur la carte. ωm écrit par l'A53 est pris en compte par le FPGA au top suivant.

**Reproduire le banc (Linux ou WSL, gcc).** Les commandes sont dans `test_integration_partie1/LISEZMOI.txt`. Ce banc a besoin de `buck_fx_ref.c`, `buck_fx_ref.h` et `buck_fx_coeffs.h` (dossier `vitis/partie1/tests` de la Partie 1).

**Ce qui reste à mesurer sur la carte, en mode normal (`SYNC_TEST_MODE 0`) :**
- `exec max` de l'A53 et du R5 avec les vrais modèles. La Partie 2 a mesuré une marge d'environ 5,6 µs sur l'A53 et 6,5 µs sur le R5.
- `manques 0` et `depass. 0`.

---

## 6. Mise en place dans Vitis

1. **`a53_meca`** : les fichiers ajoutés sont dans `a53_meca/src`, donc déjà dans l'application si `src` est lié à ce dossier. Sinon, ajoute `mech_model.c`, `mech_model.h`, `mech_coeffs.h` et `sim_interface.h`.
2. **`r5_ctrl`** : même chose avec `control.c`, `control.h` et `sim_interface.h`.
3. Mets `SYNC_TEST_MODE` à 0 (par exemple avec le symbole `SYNC_TEST_MODE=0` dans *C/C++ Build Settings → Symbols*) seulement quand le modèle FPGA est branché sur `sync_core`. Avant, garde le mode TEST.
4. *Build* des deux applications. Le script d'éditeur de liens n'a pas changé : les TCM du R5 n° 1 suffisent.

**Encodage.** Les fichiers de la Partie 1 sont en UTF-8 (accents dans les commentaires). Si Vitis affiche mal les accents : *Window → Preferences → General → Workspace → Text file encoding → UTF-8*. La compilation n'en dépend pas.
