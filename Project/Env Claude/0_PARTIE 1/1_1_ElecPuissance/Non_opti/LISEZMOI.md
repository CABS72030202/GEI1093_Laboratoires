# Non_opti : modèle du buck sans optimisation

Cette version est la **transcription directe** de l'algorithme de la MATLAB Function du modèle Simulink fourni. **Tout le pas est calculé en un seul cycle d'horloge**, sans aucun registre intermédiaire :

```
start → y1 (4 multiplications) → décision de la diode → 4 lignes (16 multiplications)
      → arrondi, saturation → nouveaux états          (une seule chaîne de logique)
```

C'est la version la plus simple à lire (154 lignes, sans machine à états ni compteur), mais elle n'est **pas utilisable sur la carte** : cette chaîne de logique est beaucoup plus longue que la période de 10 ns de l'horloge à 100 MHz. Elle sert de **point de comparaison** pour justifier le pipeline dans le rapport.

## Version d'étude : noms explicites

Ce dossier forme un **ensemble cohérent de fichiers d'étude**, tous avec des noms physiques :

| Fichier | Contenu |
|:--|:--|
| `sim_buck_pkg.vhd` | Matrices de MATLAB et coefficients en virgule fixe : `COEF_ETAT_TENSION_DIODE` (C1), `COEF_ETAT_VARIATION` (Ad − I), `COEF_ETAT_IA` (C3), `BITS_FRAC_ETAT` (F_X), `LARGEUR_SOMME` (WACC), `etat_fixe_t`, etc. |
| `buck_model.vhd` | Le pas complet en un cycle, avec les ports `mosfet_in`, `fcem_in`, `moins_il_out`, `ia_mesure_out`, `debut_pas`, `fin_pas`, etc. |
| `sim_core.vhd` | Base de temps et échanges : `nouveau_pas`, `pas_dans_top`, `fcem_courante`, `ia_fige`, ports `rapport_cyclique_in`, `vitesse_rotor_in`, `ia_q16_out`, `top_10us`, etc. |
| `tb_sim_core.vhd` | Copie du banc d'essai, adaptée aux nouveaux noms (lit `vect_ferme.txt` ou `vect_ouvert.txt`, dans `outils_partie1/vitis_partie1/tests`) |

`pwm_gen.vhd` n'est pas modifié : il est réutilisé tel quel depuis `1_3_ModeleControle`. Le package garde pour lui l'ancien nom `PWM_PERIOD_STEPS`.

**Attention :** ces fichiers ne se combinent **pas** avec ceux de `PIPELINE` ou de `Parallele`, qui utilisent les anciens noms. Dans un projet Vivado, n'ajoute qu'un seul ensemble à la fois. Les deux packages portent le même nom, `sim_buck_pkg`. Tous les fichiers sont encodés en Latin-1.

## Vérifications (GHDL, le 15 décembre 2026)

| Vérification | Résultat |
|:--|:--|
| `tb_sim_core`, `vect_ferme.txt`, 2 000 tops (boucle fermée, démarrage) | 0 écart, 1 cycle par pas, **SUCCES** |
| `tb_sim_core`, `vect_ouvert.txt`, 1 500 tops (boucle ouverte) | 0 écart, 1 cycle par pas, **SUCCES** |
| Ensemble à noms explicites (`sim_buck_pkg` + `sim_core` + `buck_model` + `tb_sim_core`), 3 500 tops | 0 écart, **SUCCES** ; VHDL-93 et synthèse GHDL OK |
| Analyse en VHDL-93 | OK |
| Synthèse GHDL | OK |

La simulation est **identique bit pour bit** au pipeline. C'est normal : GHDL suppose que la logique combinatoire est instantanée. C'est justement la limite de la simulation : elle ne voit pas les problèmes de timing. Seule l'analyse de timing de Vivado peut les révéler.

## Ce qu'on attend dans Vivado

- **WNS négatif** (contrainte de 10 ns non respectée). La chaîne contient deux multiplications 36 × 36 en série (y₁, puis les lignes), une comparaison, un multiplexeur de coefficients et plusieurs additions de 76 bits.
- Environ **80 DSP**, comme la version parallèle (20 multiplicateurs), mais **sans les registres internes des DSP**.

Une fois la synthèse et l'implémentation faites, compléter le tableau du rapport :

| Architecture | Cycles par pas | DSP | WNS |
|:--|:--:|:--:|:--:|
| Sans optimisation (ce dossier) | 1 | à mesurer | à mesurer (négatif attendu) |
| Parallèle (`../Parallele`) | 11 | 82 | +5,041 ns |
| Pipeline (`../PIPELINE`, retenu) | 17 | 20 | +5,357 ns |

## Ce que cette comparaison démontre

Les trois versions donnent exactement le même résultat numérique. Elles diffèrent uniquement par l'**architecture matérielle** :
- **sans optimisation** : le plus simple, mais le timing échoue ;
- **parallèle** : des registres découpent la chaîne et le timing passe, mais avec 4 fois plus de DSP ;
- **pipeline** : il réutilise 4 multiplicateurs ; le timing passe avec le moins de ressources, et le pas tient en 17 cycles sur les 20 disponibles.
