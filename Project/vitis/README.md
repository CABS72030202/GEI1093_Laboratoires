# Vitis : mise en place (une seule fois)

L'espace de travail Vitis n'est pas dans Git : seules les sources de `App_r5/` et `App_a53/` sont partagées.

1. Dans Vitis 2022.2, ouvrez un espace de travail **hors du repo** (ex. `C:\vitis_ws`).
2. *File > Import > Vitis exported project archive* : importez l'archive Vitis du projet (OneDrive du cours).
3. Dans `App_r5` et `App_a53` : supprimez `src`, puis *New > Folder > Advanced > Link to alternate location*, nommé `src`, vers `<repo>\Project\vitis\App_r5` (ou `App_a53`).
4. *Build* des deux plateformes, puis des applications.

**Le FPGA a changé ?** Le responsable Vivado exporte le matériel avec le bitstream dans `Zuboard_exemple_comm/Zuboard_Vivado/design_1_wrapper.xsa` et le commite. Chacun fait ensuite, sur chaque plateforme, *Update Hardware Specification*, puis *Build*.

**Réglage de BSP modifié (lwIP, FreeRTOS…) ?** Notez-le ici :

- **Platform_R5 > BSP > lwip211 > temac_adapter_options > `phy_link_speed`** : passer de `CONFIG_LINKSPEED_AUTODETECT` à `CONFIG_LINKSPEED100` (ou `CONFIG_LINKSPEED1000` selon le PC) — indispensable sur la ZUBoard 1CG sinon l'autonégociation retourne `0 Mbps` et le réseau ne démarre pas.
- **App_r5 > C/C++ Build Settings > ARM R5 gcc linker > Libraries** : ajouter `m` (`-lm`) pour utiliser `sinf()` / `cosf()` (requis uniquement quand `MODE_TEST_SINUS == 1`).
