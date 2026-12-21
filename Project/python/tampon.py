"""Tampon circulaire des échantillons reçus par l'interface."""

from __future__ import annotations

import numpy as np

import protocole as p


class Tampon:
    """Tampon circulaire des échantillons reçus."""

    def __init__(self, capacite: int):
        self.donnees = np.zeros(capacite, dtype=p.ECHANTILLON)
        self.n = 0                          # nombre total d'échantillons écrits

    def ajouter(self, ech: np.ndarray) -> None:
        cap = len(self.donnees)
        for debut in range(0, len(ech), cap):
            bloc = ech[debut:debut + cap]
            i = self.n % cap
            fin = min(len(bloc), cap - i)
            self.donnees[i:i + fin] = bloc[:fin]
            self.donnees[:len(bloc) - fin] = bloc[fin:]
            self.n += len(bloc)

    def derniers(self, nombre: int | None = None) -> np.ndarray:
        """Échantillons en ordre chronologique (les `nombre` plus récents)."""
        cap = len(self.donnees)
        dispo = min(self.n, cap)
        nombre = dispo if nombre is None else min(nombre, dispo)
        idx = (self.n - nombre + np.arange(nombre)) % cap
        return self.donnees[idx]

    def fenetre(self, duree: float) -> np.ndarray:
        """Échantillons des `duree` dernières secondes.

        On estime d'abord le nombre d'échantillons à partir de la période entre les
        deux derniers, pour ne copier que la fenêtre et non tout le tampon.
        """
        if self.n < 2:
            return self.derniers()
        # Période moyenne sur les 50 derniers échantillons : avec t en float32, deux
        # échantillons voisins peuvent avoir le même temps après quelques heures.
        recents = self.derniers(min(self.n, 50))["t"]
        periode = max(float(recents[-1] - recents[0]) / (len(recents) - 1), 1e-6)
        d = self.derniers(int(duree / periode * 1.1) + 2)
        return d[np.searchsorted(d["t"], d["t"][-1] - duree):]

    def vider(self) -> None:
        self.n = 0
