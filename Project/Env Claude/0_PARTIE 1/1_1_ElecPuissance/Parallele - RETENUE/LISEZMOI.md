# Parallele : version parallèle de buck_model.vhd (noms explicites)

Cette version fait **le même calcul** que le pipeline (`../PIPELINE/buck_model.vhd`) et que la version sans optimisation (`../Non_opti`). La différence : les 4 calculs qui suivent la décision de la diode sont faits **en même temps**, avec 16 multiplicateurs, au lieu de passer un par un dans 4 multiplicateurs réutilisés. Des registres découpent chaque calcul en étapes, pour tenir 10 ns par cycle.

## Noms explicites : va avec `Non_opti`

Depuis le 15 décembre, ce fichier utilise les **mêmes noms** que l'ensemble d'étude de `../Non_opti` :
- **ports** : `debut_pas`, `mosfet_in`, `fcem_in`, `moins_il_out`, `vc_out`, `ia_etat_out`, `moins_il_debut_out`, `vc_debut_out`, `ia_mesure_out`, `diode_out`, `fin_pas`, `reinit`, `effacer_etats` ;
- **package** : `COEF_ETAT_TENSION_DIODE`, `COEF_ETAT_VARIATION`, `COEF_ETAT_IA`, `etat_fixe_t`, `somme_fixe_t`, `LARGEUR_SOMME`, `SEUIL_DIODE_FIXE`, etc. ;
- **variables** : `tension_diode`, `diode_nouvelle`, `operandes`, `coefs_lignes`, `produits_lignes`, `resultats_lignes`, etc.

**Pour l'utiliser,** il faut prendre `sim_buck_pkg.vhd`, `sim_core.vhd` et `tb_sim_core.vhd` du dossier `../Non_opti`, avec `pwm_gen.vhd` (non modifié), et **remplacer** `Non_opti/buck_model.vhd` par celui-ci. Les ports étant identiques, rien d'autre ne change. Ce fichier ne se combine **pas** avec le package de `PIPELINE`, qui utilise les anciens noms. Il est encodé en Latin-1.

## Comparaison des trois architectures (mesures Vivado, `sim_core` hors contexte)

| | Sans optimisation | **Parallèle (ce dossier)** | Pipeline (retenu) |
|:--|:--:|:--:|:--:|
| Multiplicateurs 36 × 36 | 20 (en série dans un cycle) | 20 (4 pour la diode, 16 pour les lignes) | 4 (réutilisés 5 fois) |
| Cycles par pas | 1 | **11** | 17 |
| WNS | −6,384 ns | **+5,041 ns** | +5,357 ns |
| DSP | 49 | **82 (38 %)** | 20 (9,3 %) |
| LUT | 3 243 | 3 034 | 1 421 |
| Registres | 833 | 3 882 | 1 627 |

## Déroulement d'un pas

Chaque produit scalaire prend 4 cycles : multiplication, 2e registre (dans les DSP), 2 sommes partielles, somme.

| `etape` | Phase 1 : tension de la diode | Phase 2 : 3 variations d'état + ia |
|:--:|:--|:--|
| 0 | `debut_pas` : `operandes` et `coefs_diode` mémorisés (ancien état de la diode) | |
| 1 à 4 | `produits_diode`, `produits_diode_2`, sommes partielles, `tension_diode` | |
| 5 | **décision de la diode** ; `coefs_lignes` et `csts_lignes` du bon mode mémorisés | |
| 6 à 9 | | `produits_lignes` (16 en parallèle), `produits_lignes_2`, sommes partielles, `resultats_lignes` |
| 10 | | mise à jour de `etat`, `ia_mesure`, `diode_conduit` ; `fin_pas` |

## Vérifications (GHDL, le 15 décembre 2026)

| Vérification | Résultat |
|:--|:--|
| Avec `Non_opti/sim_buck_pkg.vhd` + `Non_opti/sim_core.vhd` + `Non_opti/tb_sim_core.vhd`, `vect_ferme.txt`, 300 tops | 0 écart, 11 cycles par pas, **SUCCES** |
| Idem, `vect_ouvert.txt`, 300 tops | 0 écart, 11 cycles par pas, **SUCCES** |
| Analyse en VHDL-93 | OK |

Les mesures Vivado du tableau ont été faites avec la version précédente de ce fichier (anciens noms). Le calcul et les registres étant identiques, les résultats ne devraient pas changer ; relance la synthèse pour le confirmer.
