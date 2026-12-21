# Vitis : mise en place (une seule fois)

L'espace de travail Vitis n'est pas dans Git : seules les sources de `App_r5/` et `App_a53/` sont partagées.

1. Dans Vitis 2022.2, ouvrez un espace de travail **hors du repo** (ex. `C:\vitis_ws`).
2. *File > Import > Vitis exported project archive* : importez l'archive Vitis du projet (OneDrive du cours).
3. Dans `App_r5` et `App_a53` : supprimez `src`, puis *New > Folder > Advanced > Link to alternate location*, nommé `src`, vers `<repo>\Project\vitis\App_r5` (ou `App_a53`).
4. *Build* des deux plateformes, puis des applications.

**Le FPGA a changé ?** Le responsable Vivado exporte le matériel avec le bitstream dans `Zuboard_exemple_comm/Zuboard_Vivado/design_1_wrapper.xsa` et le commite. Chacun fait ensuite, sur chaque plateforme, *Update Hardware Specification*, puis *Build*.

**Réglage de BSP modifié (lwIP, FreeRTOS…) ?** Notez-le ici :

- **Platform_R5 > BSP > lwip211 > temac_adapter_options > `phy_link_speed`** : passer de `CONFIG_LINKSPEED_AUTODETECT` à `CONFIG_LINKSPEED100` — indispensable sur la ZUBoard 1CG sinon l'autonégociation retourne `0 Mbps` et le réseau ne démarre pas (`main.c` renégocie ensuite proprement 100 Mbps Full Duplex avec tout PC en *Auto Negotiation*).
- **Platform_R5_1 > BSP > standalone > `extra_compiler_flags`** : ajouter `-DUSE_AMP=1` — indispensable en mode RPU split pour que `r5_ctrl` (R5 n° 1) ne désactive pas le distributeur d'interruptions GIC utilisé par FreeRTOS et lwIP sur `App_r5` (R5 n° 0).
- **App_r5 > C/C++ Build Settings > ARM R5 gcc linker > Libraries** : ajouter `m` (`-lm`), nécessaire si `MODE_TEST_SINUS == 1` (`sinf()` / `cosf()`) et sans effet sinon. `creer_espace.tcl` l'ajoute toujours.
- **App_r5 > C/C++ Build Settings > Include paths** : ajouter `…/Platform_R5/export/Platform_R5/sw/Platform_R5/freertos10_xilinx_domain/bspinclude/include/lwip`, car `main.c` inclut `netif/xemacpsif.h`, qui a besoin de `debug.h`.

## Scripts : créer, compiler et lancer sans l'interface de Vitis

Le dossier `scripts/` fait tout avec XSCT. Il suffit de double-cliquer sur un `.bat` : chacun écrit son journal dans le `.log` du même nom. L'espace de travail est créé dans `C:\vitis_ws_essai` ; changez la variable `WS` au début des `.tcl` pour en utiliser un autre.

| Script | Rôle |
|:--|:--|
| `creer_espace.bat` | Crée les trois plateformes et les trois applications à partir du `.xsa` d'intégration, avec tous les réglages de BSP ci-dessus, puis compile (une seule fois, environ 10 min) |
| `compiler.bat` | Recompile les trois applications et affiche les erreurs du compilateur en cas d'échec |
| `lancer_essai.bat` | Programme le FPGA, lance `App_r5`, `a53_meca` et `r5_ctrl` dans le bon ordre (TCM initialisées), affiche 15 s de console (COM15), compte les pas pendant 1 s et pingue la carte |
| `diagnostic_reseau.bat` | État et vitesse de la carte réseau du PC (celle en 192.168.1.x, ou `CARTE_PC`), ping, table ARP et routes |
| `stats_ethernet.bat` | Compteurs du contrôleur Ethernet de la carte et de la carte réseau du PC pendant un ping, sans réinitialiser la carte |
| `lire_phy.bat` | État de la puce Ethernet de la carte (lien, délais RGMII) et ping, sans rien modifier |

Les sources de `App_r5` sont copiées dans l'espace de travail par `creer_espace.tcl` : après une modification dans `vitis/App_r5/`, recopiez le fichier dans `C:\vitis_ws_essai\App_r5\src\`, puis lancez `compiler.bat`. Le numéro du port série (`COM15`) est au début de `lancer_essai.tcl`.

`lancer_essai.tcl` n'appelle pas `psu_protection`, comme un lancement Vitis par défaut.

## Ethernet de la ZUBoard : délai RGMII

Au démarrage, la puce Ethernet KSZ9131 a son délai interne d'émission RGMII désactivé (MMD 2, registre 77 = `0x16D1`). La carte reçoit alors les trames du PC, mais les siennes arrivent corrompues : le ping répond « Destination host unreachable » alors que le lien est à 100 Mbps des deux côtés. `configure_phy_100m_fd()` (`App_r5/main.c`) active les délais d'émission et de réception (bit 12 des registres 76 et 77 à 0) avant de relancer l'autonégociation. `lire_phy.bat` doit afficher `RXDLL=06d1 TXDLL=06d1`.
