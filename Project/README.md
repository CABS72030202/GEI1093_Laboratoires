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

Les quatre parties sont fusionnées dans `main`. Pour une modification, créez une nouvelle branche à partir de `main`, puis faites une pull request. Les responsables des sections du rapport sont indiqués dans `rapport/rapport-contenu.md`.

## Tester le projet sur la carte

Cette procédure lance les quatre parties ensemble : le modèle du buck et la MLI sur le FPGA, la mécanique sur l'A53, le contrôle sur le R5 n° 1, l'acquisition et l'Ethernet sur le R5 n° 0, et l'interface sur le PC.

### 1. Préparer le PC (une seule fois)

1. Installez Vivado et Vitis 2022.2, puis copiez le dossier `Zuboard_exemple_comm/zub1cg/` dans `…\Vivado\2022.2\data\boards\board_files`;
2. Donnez une adresse fixe à la carte réseau du PC reliée à la ZUBoard : `192.168.1.100`, masque `255.255.255.0`;
3. Installez l'interface : `cd Project/python`, puis `pip install -r requirements.txt`.

### 2. Préparer Vitis (une seule fois)

Le matériel est déjà prêt : `Env Claude/INTEGRATION/Zuboard_Vivado/design_1_wrapper.xsa` contient le bitstream intégré. Il n'est pas nécessaire d'ouvrir Vivado.

1. Créez l'espace de travail et `App_r5` (R5 n° 0, FreeRTOS et lwIP) en suivant les étapes 1 à 3 de `vitis/README.md`;
2. Sur `Platform_A53` et `Platform_R5`, faites *Update Hardware Specification* avec le `.xsa` d'intégration;
3. Créez une plateforme `Platform_R5_1` (psu_cortexr5_1, standalone) à partir du même `.xsa`;
4. Appliquez les réglages de BSP de la section « Réglage de BSP modifié » de `vitis/README.md`, en particulier `CONFIG_LINKSPEED100` sur `Platform_R5` et `-DUSE_AMP=1` sur `Platform_R5_1`. Sans eux, le réseau ne démarre pas ou le R5 n° 0 se fige;
5. Créez `a53_meca` (*Empty Application (C)* sur `Platform_A53`) et copiez dans son `src` les fichiers de `Env Claude/0_PARTIE 1/1_2_ModeleMec/a53/`, puis `sync_shared.h` et `lscript.ld` de `vitis/a53_meca/src/`;
6. Créez `r5_ctrl` (*Empty Application (C)* sur `Platform_R5_1`) et copiez dans son `src` les fichiers de `Env Claude/0_PARTIE 1/1_3_ModeleControle/r5/`, puis `sync_shared.h` et `lscript.ld` de `vitis/r5_ctrl/src/`;
7. Dans le `sync_shared.h` de `a53_meca` **et** de `r5_ctrl`, mettez `#define SYNC_TEST_MODE 0` : la valeur 1 lance le mode de test de la partie 2, sans les modèles;
8. Faites *Build* des trois plateformes, puis des trois applications.

Le détail et les justifications de ces choix sont dans `Env Claude/INTEGRATION/MODIFICATIONS_INTEGRATION.md`, section 4.

Plus simple : `vitis/scripts/creer_espace.bat` fait toutes ces étapes sans ouvrir Vitis (voir `vitis/README.md`).

### 3. Lancer la carte

1. Reliez la ZUBoard au PC par le câble USB (JTAG et console) et par le câble Ethernet, puis mettez-la sous tension;
2. Dans Vitis, ouvrez *Run > Run Configurations > Single Application Debug*. Dans *Target Setup*, cochez *Reset entire system*, *Program FPGA*, *Run psu_init* et *Enable RPU Split Mode*;
3. Dans *Applications*, cochez les trois applications avec leur processeur, dans cet ordre : `App_r5.elf` sur psu_cortexr5_0, `a53_meca.elf` sur psu_cortexa53_0, puis `r5_ctrl.elf` sur psu_cortexr5_1. Décochez *Stop at 'main'*, puis cliquez sur *Run*. Vitis ne peut pas lancer le R5 n° 1 dans une deuxième session : les trois doivent partir ensemble;
4. Dans *Xilinx > XSCT Console*, corrigez la variable `ELF_R5` au début de `Env Claude/INTEGRATION/lancer_r5.tcl` selon votre espace de travail, puis lancez `source <repo>/Project/Env Claude/INTEGRATION/lancer_r5.tcl`. Après la mise sous tension, le R5 n° 1 s'arrête sur une erreur des TCM : le script les initialise et le relance seulement s'il est bloqué;
5. Vérifiez les consoles : l'A53 affiche une fois par seconde `manques 0` et `depass. 0`, et le R5 n° 0 affiche `[Partie 3] OCM prete !`.

Plus simple : `vitis/scripts/lancer_essai.bat` fait les étapes 2 à 5 et vérifie le ping. Le journal est dans `lancer_essai.log`.

### 4. Lancer l'interface

1. Lancez `python interface.py -c` dans `Project/python`, puis cliquez sur *Connecter*. Au premier lancement, Windows demande d'autoriser Python dans le pare-feu : acceptez pour les réseaux privés;
2. Entrez une consigne de 100 rad/s, puis cliquez sur *Envoyer*. Une dizaine de secondes plus tard, entrez un couple de 10 N·m, puis cliquez de nouveau sur *Envoyer*;
3. Vérifiez que la liaison est « active », que le nombre d'échantillons perdus reste à 0, et que la réponse ressemble à celle de la validation du 20 décembre (`Env Claude/INTEGRATION/validation/ANALYSE_VALIDATION.md`, section 6) : $\omega_L$ atteint 90 rad/s en environ 0,42 s avec un pic d'environ 110 rad/s, puis descend à 89 rad/s lors de l'échelon de couple;
4. Cliquez sur *Enregistrer en CSV…* pour garder les mesures.

Pour une validation, partez d'un lancement neuf (*Run* avec *Reset entire system*) : un essai précédent laisse les intégrateurs des PI chargés, et la réponse est alors plus lente.

### 5. En cas de problème

| Symptôme | Cause probable | Solution |
|:--|:--|:--|
| L'interface reste à « aucune donnée » | Adresse du PC, pare-feu ou câble | `ping 192.168.1.10` doit répondre ; autorisez Python dans le pare-feu Windows ; vérifiez l'adresse fixe du PC |
| La console du R5 n° 0 n'affiche pas de lien Ethernet, ou à 0 Mbps | Réglage `phy_link_speed` absent | Mettez `CONFIG_LINKSPEED100` dans le BSP de `Platform_R5`, puis recompilez |
| Le R5 n° 0 se fige au lancement des trois cœurs | `USE_AMP` absent sur le R5 n° 1 | Ajoutez `-DUSE_AMP=1` au BSP de `Platform_R5_1`, puis recompilez |
| Le compteur de pas du R5 n° 1 reste figé | Erreur des TCM après la mise sous tension | Relancez `lancer_r5.tcl` |
| Les vitesses restent à 0, mais les consoles défilent | `SYNC_TEST_MODE` encore à 1 | Mettez 0 dans les deux `sync_shared.h`, puis recompilez |
| Le ping répond « Destination host unreachable », alors que le lien est actif | Délai d'émission RGMII désactivé sur la puce Ethernet | Vérifiez que `App_r5` contient la correction de `configure_phy_100m_fd()` ; `vitis/scripts/lire_phy.bat` doit afficher `TXDLL=06d1` |
| Temps aberrants ou milliards d'échantillons perdus | Un autre programme (simulateur) envoie aussi sur le port 5006 | L'interface ignore les paquets qui ne viennent pas de l'IP de la carte ; fermez le simulateur |
| `ImportError: DLL load failed while importing QtCore` avec Anaconda | PySide6 trop récent pour les bibliothèques d'Anaconda | L'interface utilise alors PyQt5 (fourni avec Anaconda) |
| Les champs de l'interface réagissent lentement | Fenêtre de temps très longue : le tracé occupe l'interface (corrigé en partie : trait de 1 pixel) | Gardez une fenêtre de 10 s, ou cochez *Figer l'affichage* le temps de saisir la consigne |
