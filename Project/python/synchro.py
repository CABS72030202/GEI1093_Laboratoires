"""Alignement des consignes envoyées par le PC sur le temps de la carte.

La carte n'envoie pas la consigne en vigueur avec ses mesures. Pour l'export CSV,
l'interface garde donc un journal des consignes qu'elle envoie, daté dans le temps
de la carte grâce à une estimation du décalage entre les deux horloges.
"""

from __future__ import annotations

from collections import deque

import numpy as np


class HorlogeCarte:
    """Estime le temps courant de la carte à partir de l'horloge du PC.

    Pour chaque paquet, décalage = (heure PC à la lecture) - (t du dernier échantillon).
    Ce décalage vaut le décalage réel des horloges plus un retard variable (envoi,
    réseau, attente de la minuterie). Le minimum sur une fenêtre glissante élimine
    la partie variable, comme le filtre de minimum de NTP. La fenêtre glissante suit
    aussi la lente dérive entre les deux horloges.
    """

    def __init__(self, fenetre: float = 10.0):
        self.fenetre = fenetre
        self.mesures: deque[tuple[float, float]] = deque()   # (heure PC, décalage)

    def mise_a_jour(self, t_carte: float, t_pc: float) -> None:
        self.mesures.append((t_pc, t_pc - t_carte))
        while self.mesures[0][0] < t_pc - self.fenetre:
            self.mesures.popleft()

    def maintenant(self, t_pc: float) -> float | None:
        """Temps de la carte estimé à l'heure PC t_pc (None si aucune mesure)."""
        if not self.mesures:
            return None
        return t_pc - min(d for _, d in self.mesures)

    def reinitialiser(self) -> None:
        self.mesures.clear()


class JournalConsignes:
    """Consignes envoyées, datées dans le temps de la carte."""

    def __init__(self):
        self.t: list[float] = []
        self.consigne_wL: list[float] = []
        self.couple_res: list[float] = []

    def ajouter(self, t_carte: float | None, consigne_wL: float, couple_res: float) -> None:
        # Avant la première mesure, le temps de la carte est inconnu : la consigne
        # s'applique alors depuis le début (la carte n'envoie rien avant la première commande).
        t = -np.inf if t_carte is None else t_carte
        if self.t and t < self.t[-1]:
            t = self.t[-1]
        self.t.append(t)
        self.consigne_wL.append(consigne_wL)
        self.couple_res.append(couple_res)

    def valeurs(self, t: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
        """Consigne et couple en vigueur à chaque instant de t (NaN avant la première)."""
        idx = np.searchsorted(np.array(self.t), t, side="right") - 1
        w = np.append(np.array(self.consigne_wL, dtype=float), np.nan)[idx]
        c = np.append(np.array(self.couple_res, dtype=float), np.nan)[idx]
        return w, c

    def garder_derniere(self) -> None:
        """Après un redémarrage de la carte : seule la dernière consigne reste valide."""
        if self.t:
            self.t = [-np.inf]
            self.consigne_wL = self.consigne_wL[-1:]
            self.couple_res = self.couple_res[-1:]
