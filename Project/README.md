# Projet de session GEI1093

- `fichiers matlab/` : modèles Simulink et scripts de discrétisation fournis.
- `Zuboard_exemple_comm/` : projet Vivado et fichiers de carte fournis.
- `vitis/` : sources des applications R5 et A53 (mise en place : `vitis/README.md`).
- `python/` : interface graphique, simulateur de la carte et protocole UDP (`python/PROTOCOLE.md`).
- `rapport/` : remplissez **seulement** `rapport-contenu.md` (consignes en haut du fichier), images dans `rapport/fig/`.

Les fichiers générés par Vivado ne sont pas dans Git : ils se régénèrent à l'ouverture du projet. Le dossier `zub1cg/` doit être copié dans `…\Vivado\2022.2\data\boards\board_files`.

## Répartition

| Partie | Responsable | Branche |
|:--|:--|:--|
| 1. Modèles de simulation (FPGA, A53, R5, MLI) | Yohan Lefebvre | `partie-1` |
| 2. Communication et synchronisation | Sokhna Falo Lo | `partie-2` |
| 3. Acquisition et Ethernet (FreeRTOS, lwIP) | Walid Ben Yahia | `partie-3` |
| 4. Interface graphique Python | Sébastien Cabana | `partie-4` |

Travaillez seulement dans votre branche, y compris pour vos sections du rapport (responsables indiqués dans `rapport/rapport-contenu.md`). Quand votre partie fonctionne, faites une pull request vers `main`.