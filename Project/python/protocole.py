"""Format des paquets UDP échangés entre la carte (ARM-R5 n° 0, partie 3) et le PC.

Il reprend celui du code de la partie 3 (echo.c et transfertDMA.h) :
- un seul port UDP, PORT_CARTE, sur lequel la carte reçoit les commandes;
- la carte envoie ses mesures à l'adresse et au port d'où vient la dernière commande;
- un paquet de mesures est un simple tableau de N échantillons {t, ia, wm, wL},
  sans en-tête (N = 50 sur la carte, soit 800 octets);
- tout est en float32 little-endian (ordre natif de l'ARM et du PC).
"""

from __future__ import annotations

import struct
from dataclasses import dataclass

import numpy as np

IP_CARTE = "192.168.1.10"   # adresse de l'exemple lwIP fourni
PORT_CARTE = 5005           # UDP_PORT dans echo.c (partie 3)
PORT_PC = 5006              # port local du PC (la carte répond à l'adresse source)

# Sample_t : t [s], ia [A], wm [rad/s], wL [rad/s]
CHAMPS = ("t", "ia", "wm", "wL")
ECHANTILLON = np.dtype([(c, "<f4") for c in CHAMPS])
NB_ECH_MAX = 1472 // ECHANTILLON.itemsize   # 92 : un paquet tient dans une trame Ethernet

# Command_t : consigne de vitesse de la charge [rad/s], couple résistif [N·m]
COMMANDE = struct.Struct("<ff")


@dataclass
class Commande:
    consigne_wL: float = 0.0     # rad/s
    couple_res: float = 5.0      # N·m


def encoder_mesures(echantillons: np.ndarray) -> bytes:
    """Construit un paquet de mesures (utilisé par le simulateur)."""
    if not 0 < len(echantillons) <= NB_ECH_MAX:
        raise ValueError(f"de 1 à {NB_ECH_MAX} échantillons par paquet")
    return np.asarray(echantillons, dtype=ECHANTILLON).tobytes()


def decoder_mesures(paquet: bytes) -> np.ndarray:
    """Retourne le tableau structuré des échantillons du paquet."""
    if len(paquet) == 0 or len(paquet) % ECHANTILLON.itemsize:
        raise ValueError(f"taille de {len(paquet)} octets, multiple de {ECHANTILLON.itemsize} attendu")
    return np.frombuffer(paquet, dtype=ECHANTILLON)


def encoder_commande(cmd: Commande) -> bytes:
    return COMMANDE.pack(cmd.consigne_wL, cmd.couple_res)


def decoder_commande(paquet: bytes) -> Commande:
    if len(paquet) != COMMANDE.size:
        raise ValueError(f"commande de {len(paquet)} octets, {COMMANDE.size} attendus")
    return Commande(*COMMANDE.unpack(paquet))
