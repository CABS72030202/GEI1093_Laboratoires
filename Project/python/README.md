# Interface Python (partie 4)

Les commandes se lancent depuis le dossier `Project/python`.

## Installation (une seule fois)

```
pip install -r requirements.txt
```

## Essayer sans la carte

Le simulateur imite la carte sur le réseau. Il faut deux terminaux :

```
python simulateur_carte.py      # terminal 1 : attend les commandes sur le port 5005
python interface.py -p          # terminal 2 : IP 127.0.0.1 déjà saisie
```

Dans l'interface, cliquez sur *Connecter*. Le simulateur ne démarre qu'à la réception de la première commande.

## Utiliser la carte

1. Configurez la carte réseau du PC avec une adresse fixe sur le même réseau que la carte, par exemple `192.168.1.100`, masque `255.255.255.0`;
2. Lancez l'application de la partie 3 sur la carte, puis `python interface.py -c` (IP 192.168.1.10 déjà saisie);
3. Cliquez sur *Connecter*.

## Exporter les mesures pour la validation

Cliquez sur *Enregistrer en CSV…*. Le fichier contient les 120 dernières secondes : `t, ia, wm, wL, w_ref, T_load`.

## Vérifier le code

```
python tests.py
```

Le protocole est décrit dans `PROTOCOLE.md`.

`validation/mesures_simulateur.csv` : export de l'interface avec le simulateur, utilisé pour la figure `rapport/fig/python-validation-simulateur.png`.

`validation/essai_carte_100rads_10Nm.csv` : essai avec la carte du 20 décembre (0 → 100 rad/s, puis 5 → 10 N·m), utilisé pour la figure `rapport/fig/python-carte-echelons.png`. `capture_fenetre.ps1` enregistre une image de la fenêtre de l'interface pour le rapport.
