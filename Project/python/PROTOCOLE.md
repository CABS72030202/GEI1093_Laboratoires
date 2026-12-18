# Protocole UDP carte ↔ PC

Il reprend le code de la partie 3 (`echo.c`, `transfertDMA.h`). Tout est en float32 little-endian. Référence Python : `protocole.py`.

| Sens | Destination | Contenu |
|:--|:--|:--|
| PC → carte | Port 5005 de la carte (192.168.1.10) | `Command_t` : {w_ref [rad/s], T_load [N·m]}, 8 octets |
| Carte → PC | Adresse et port **source de la dernière commande** | N × `Sample_t` : {t [s], ia [A], wm [rad/s], wL [rad/s]}, sans en-tête (N = 50, 800 octets) |

- La carte n'envoie rien avant la première commande, qui lui donne l'adresse du PC.
- Il n'y a pas de numéro de paquet : l'interface détecte les pertes par un saut de `t`, et un redémarrage de la carte par un `t` qui recule.
- La carte n'envoie pas la consigne en vigueur. L'interface date donc les consignes qu'elle envoie dans le temps de la carte (`synchro.py`) pour l'export CSV.
