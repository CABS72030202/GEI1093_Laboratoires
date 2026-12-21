"""Interface graphique : affichage en temps réel et envoi des consignes.

Utilisation :
    python interface.py -c      # avec la carte (192.168.1.10)
    python interface.py -p      # avec le simulateur sur ce PC (127.0.0.1)
Pour tester sans la carte, lancez d'abord simulateur_carte.py.
"""

from __future__ import annotations

import argparse
import math
import os
import socket
import sys
import time

import numpy as np

# Qt : PySide6 de préférence ; PyQt5 si PySide6 ne se charge pas (par exemple avec
# Anaconda, dont les bibliothèques C++ sont trop anciennes pour PySide6 récent).
try:
    from PySide6 import QtCore, QtWidgets
except ImportError:
    os.environ["PYQTGRAPH_QT_LIB"] = "PyQt5"
    from PyQt5 import QtCore, QtWidgets
import pyqtgraph as pg

import protocole as p
from synchro import HorlogeCarte, JournalConsignes
from tampon import Tampon

DUREE_TAMPON = 120.0                # secondes conservées (pour l'export CSV)
CAPACITE = int(DUREE_TAMPON * 1000) # 1 échantillon par ms
RADS_VERS_TRMIN = 60 / (2 * math.pi)
COULEURS = {"ia": "#1f77b4", "wm": "#2ca02c", "wL": "#d62728"}
NOMS = {"ia": "i_a", "wm": "ω_m", "wL": "ω_L"}


def nombre_entier(valeur: int) -> QtWidgets.QSpinBox:
    champ = QtWidgets.QSpinBox()
    champ.setRange(0, 65535)
    champ.setValue(valeur)
    return champ


def nombre_reel(mini: float, maxi: float, valeur: float, pas: float) -> QtWidgets.QDoubleSpinBox:
    champ = QtWidgets.QDoubleSpinBox()
    champ.setDecimals(1)
    champ.setRange(mini, maxi)
    champ.setSingleStep(pas)
    champ.setValue(valeur)
    return champ


class FenetrePrincipale(QtWidgets.QMainWindow):
    def __init__(self, ip_carte: str = p.IP_CARTE):
        super().__init__()
        self.ip_carte = ip_carte
        self.setWindowTitle("GEI1093 – Simulation temps réel du moteur CC")
        self.resize(1200, 700)

        self.sock: socket.socket | None = None
        self.tampon = Tampon(CAPACITE)
        self.horloge = HorlogeCarte()
        self.journal = JournalConsignes()
        self.dernier_t: float | None = None
        self.nb_paquets = self.nb_perdus = self.nb_rejetes = self.nb_ignores = 0
        self.ip_source = ip_carte
        self.derniere_reception = 0.0
        self.unite_trmin = False

        self._creer_graphiques()
        self._creer_panneau()

        separateur = QtWidgets.QSplitter()
        separateur.addWidget(self.graphiques)
        separateur.addWidget(self.panneau)
        separateur.setStretchFactor(0, 1)
        self.setCentralWidget(separateur)

        self.minuterie = QtCore.QTimer(self)
        self.minuterie.timeout.connect(self._rafraichir)
        self.minuterie.start(33)            # environ 30 images par seconde

    # ----- Construction de l'interface -----

    def _creer_graphiques(self):
        self.graphiques = pg.GraphicsLayoutWidget()
        self.graph_i = self.graphiques.addPlot(row=0, col=0, title="Courant d'induit")
        self.graph_w = self.graphiques.addPlot(row=1, col=0, title="Vitesses")
        self.graph_w.setXLink(self.graph_i)
        self.graph_i.setLabel("left", "Courant", "A")
        self.graph_w.setLabel("bottom", "Temps", "s")
        self.courbes = {}
        for graph, champs in ((self.graph_i, ("ia",)), (self.graph_w, ("wm", "wL"))):
            graph.showGrid(x=True, y=True, alpha=0.3)
            graph.addLegend(offset=(10, 10))
            graph.setClipToView(True)
            graph.setDownsampling(auto=True, mode="peak")
            for c in champs:
                # Trait de 1 pixel : avec un trait plus épais, Qt trace beaucoup plus lentement
                # et, avec une fenêtre de 25 s ou plus, l'interface ne répondait plus à la saisie.
                self.courbes[c] = graph.plot(pen=pg.mkPen(COULEURS[c], width=1), name=NOMS[c])
        self.ligne_consigne = pg.InfiniteLine(
            angle=0, pen=pg.mkPen("#888888", width=1, style=QtCore.Qt.PenStyle.DashLine))
        self.graph_w.addItem(self.ligne_consigne)
        self._maj_etiquette_vitesse()

    def _creer_panneau(self):
        self.panneau = QtWidgets.QWidget()
        disposition = QtWidgets.QVBoxLayout(self.panneau)

        # Connexion
        boite = QtWidgets.QGroupBox("Connexion")
        f = QtWidgets.QFormLayout(boite)
        self.champ_ip = QtWidgets.QLineEdit(self.ip_carte)
        self.champ_port_carte = nombre_entier(p.PORT_CARTE)
        self.champ_port_pc = nombre_entier(p.PORT_PC)
        self.bouton_connexion = QtWidgets.QPushButton("Connecter")
        self.bouton_connexion.clicked.connect(self._basculer_connexion)
        f.addRow("IP de la carte", self.champ_ip)
        f.addRow("Port de la carte", self.champ_port_carte)
        f.addRow("Port du PC", self.champ_port_pc)
        f.addRow(self.bouton_connexion)
        disposition.addWidget(boite)

        # Consignes
        boite = QtWidgets.QGroupBox("Consignes")
        f = QtWidgets.QFormLayout(boite)
        self.champ_vitesse = nombre_reel(0.0, 300.0, 0.0, 10.0)
        self.champ_unite = QtWidgets.QComboBox()
        self.champ_unite.addItems(["rad/s", "tr/min"])
        self.champ_unite.currentIndexChanged.connect(self._changer_unite)
        self.champ_couple = nombre_reel(0.0, 50.0, 5.0, 1.0)
        self.champ_couple.setSuffix(" N·m")
        ligne = QtWidgets.QHBoxLayout()
        ligne.addWidget(self.champ_vitesse)
        ligne.addWidget(self.champ_unite)
        self.bouton_envoyer = QtWidgets.QPushButton("Envoyer")
        self.bouton_envoyer.setEnabled(False)
        self.bouton_envoyer.clicked.connect(self._envoyer_commande)
        f.addRow("Vitesse de la charge", ligne)
        f.addRow("Couple résistif", self.champ_couple)
        f.addRow(self.bouton_envoyer)
        disposition.addWidget(boite)

        # Affichage
        boite = QtWidgets.QGroupBox("Affichage")
        f = QtWidgets.QFormLayout(boite)
        self.champ_fenetre = nombre_reel(0.5, DUREE_TAMPON, 10.0, 1.0)
        self.champ_fenetre.setSuffix(" s")
        self.case_pause = QtWidgets.QCheckBox("Figer l'affichage")
        bouton_csv = QtWidgets.QPushButton("Enregistrer en CSV…")
        bouton_csv.clicked.connect(self._enregistrer_csv)
        bouton_vider = QtWidgets.QPushButton("Effacer")
        bouton_vider.clicked.connect(self._vider)
        f.addRow("Fenêtre de temps", self.champ_fenetre)
        f.addRow(self.case_pause)
        f.addRow(bouton_csv)
        f.addRow(bouton_vider)
        disposition.addWidget(boite)

        # État
        boite = QtWidgets.QGroupBox("État")
        f = QtWidgets.QFormLayout(boite)
        self.etat = {nom: QtWidgets.QLabel("–") for nom in ("liaison", "paquets", "perdus", "ia", "wL")}
        f.addRow("Liaison", self.etat["liaison"])
        f.addRow("Paquets reçus", self.etat["paquets"])
        f.addRow("Échantillons perdus", self.etat["perdus"])
        f.addRow("i_a", self.etat["ia"])
        f.addRow("ω_L", self.etat["wL"])
        disposition.addWidget(boite)
        disposition.addStretch()

    # ----- Connexion et commandes -----

    def _basculer_connexion(self):
        if self.sock is not None:
            self.sock.close()
            self.sock = None
            self.bouton_connexion.setText("Connecter")
            self.bouton_envoyer.setEnabled(False)
            self._verrouiller_connexion(False)
            return
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
            sock.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 1 << 20)
            sock.bind(("0.0.0.0", self.champ_port_pc.value()))
            sock.setblocking(False)
            if hasattr(socket, "SIO_UDP_CONNRESET"):    # Windows : ignorer les erreurs ICMP
                sock.ioctl(socket.SIO_UDP_CONNRESET, False)
        except OSError as err:
            QtWidgets.QMessageBox.critical(self, "Connexion", f"Impossible d'ouvrir le port : {err}")
            return
        self.sock = sock
        self.ip_source = self.champ_ip.text().strip()
        self.dernier_t = None
        self.horloge.reinitialiser()
        self.derniere_reception = time.monotonic()
        self.bouton_connexion.setText("Déconnecter")
        self.bouton_envoyer.setEnabled(True)
        self._verrouiller_connexion(True)
        self._envoyer_commande()            # la carte apprend ainsi l'adresse du PC

    def _verrouiller_connexion(self, connecte: bool):
        """Les paramètres de connexion ne servent qu'au clic sur Connecter : on les fige pendant la connexion."""
        for champ in (self.champ_ip, self.champ_port_carte, self.champ_port_pc):
            champ.setEnabled(not connecte)

    def _consigne_rads(self) -> float:
        """Consigne toujours convertie en rad/s pour l'envoi."""
        v = self.champ_vitesse.value()
        return v / RADS_VERS_TRMIN if self.unite_trmin else v

    def _envoyer_commande(self):
        if self.sock is None:
            return
        cmd = p.Commande(self._consigne_rads(), self.champ_couple.value())
        try:
            self.sock.sendto(p.encoder_commande(cmd),
                             (self.champ_ip.text().strip(), self.champ_port_carte.value()))
        except OSError as err:
            self.statusBar().showMessage(f"Envoi impossible : {err}", 5000)
            return
        self.journal.ajouter(self.horloge.maintenant(time.monotonic()), cmd.consigne_wL, cmd.couple_res)
        self.ligne_consigne.setValue(self.champ_vitesse.value())
        self.statusBar().showMessage(
            f"Envoyé à {self.champ_ip.text().strip()}:{self.champ_port_carte.value()} : "
            f"{cmd.consigne_wL:.1f} rad/s, {cmd.couple_res:.1f} N·m", 5000)

    def _changer_unite(self, index: int):
        rads = self._consigne_rads()
        self.unite_trmin = index == 1
        facteur = RADS_VERS_TRMIN if self.unite_trmin else 1.0
        self.champ_vitesse.setMaximum(300.0 * facteur)
        self.champ_vitesse.setSingleStep(10.0 * facteur)
        self.champ_vitesse.setValue(rads * facteur)
        self.ligne_consigne.setValue(self.ligne_consigne.value() * (RADS_VERS_TRMIN if self.unite_trmin else 1 / RADS_VERS_TRMIN))
        self._maj_etiquette_vitesse()

    def _maj_etiquette_vitesse(self):
        self.graph_w.setLabel("left", "Vitesse", "tr/min" if self.unite_trmin else "rad/s")

    # ----- Réception et affichage -----

    def _recevoir(self):
        while self.sock is not None:
            try:
                paquet, (ip_source, _port) = self.sock.recvfrom(2048)
            except BlockingIOError:
                return
            except OSError:
                return
            if ip_source != self.ip_source:
                # Ignorer tout autre émetteur (par exemple le simulateur resté ouvert
                # sur le PC, qui envoie lui aussi sur le port du PC)
                self.nb_ignores += 1
                continue
            try:
                ech = p.decoder_mesures(paquet)
            except ValueError:
                self.nb_rejetes += 1
                continue
            maintenant = time.monotonic()
            t0, t_fin = float(ech["t"][0]), float(ech["t"][-1])
            if self.dernier_t is not None:
                periode = float(ech["t"][1] - t0) if len(ech) > 1 else 1e-3
                ecart = t0 - self.dernier_t
                if ecart < -1.0:            # le temps recule : la carte a redémarré
                    self.tampon.vider()
                    self.horloge.reinitialiser()
                    self.journal.garder_derniere()
                elif periode > 0:
                    self.nb_perdus += max(0, round(ecart / periode) - 1)
            self.dernier_t = t_fin
            self.horloge.mise_a_jour(t_fin, maintenant)
            self.nb_paquets += 1
            self.derniere_reception = maintenant
            self.tampon.ajouter(ech)

    def _rafraichir(self):
        self._recevoir()
        self._maj_etat()
        if self.case_pause.isChecked() or self.tampon.n == 0:
            return
        d = self.tampon.fenetre(self.champ_fenetre.value())
        facteur = RADS_VERS_TRMIN if self.unite_trmin else 1.0
        for c, courbe in self.courbes.items():
            y = d[c] * facteur if c in ("wm", "wL") else d[c]
            courbe.setData(d["t"], y)

    def _maj_etat(self):
        if self.sock is None:
            self.etat["liaison"].setText("déconnecté")
        elif time.monotonic() - self.derniere_reception > 1.0:
            self.etat["liaison"].setText("<span style='color:#d62728'>aucune donnée</span>")
        else:
            self.etat["liaison"].setText("<span style='color:#2ca02c'>active</span>")
        self.etat["paquets"].setText(str(self.nb_paquets))
        perdus = f"{self.nb_perdus}"
        if self.nb_rejetes:
            perdus += f" (+{self.nb_rejetes} paquets invalides)"
        self.etat["perdus"].setText(perdus)
        if self.tampon.n:
            dernier = self.tampon.derniers(1)[0]
            facteur = RADS_VERS_TRMIN if self.unite_trmin else 1.0
            unite = "tr/min" if self.unite_trmin else "rad/s"
            self.etat["ia"].setText(f"{dernier['ia']:.2f} A")
            self.etat["wL"].setText(f"{dernier['wL'] * facteur:.1f} {unite}")

    # ----- Outils -----

    def _enregistrer_csv(self):
        if self.tampon.n == 0:
            QtWidgets.QMessageBox.information(self, "Enregistrer", "Aucune donnée à enregistrer.")
            return
        chemin, _ = QtWidgets.QFileDialog.getSaveFileName(
            self, "Enregistrer les mesures", "mesures.csv", "CSV (*.csv)")
        if chemin:
            n = exporter_csv(chemin, self.tampon.derniers(), self.journal)
            self.statusBar().showMessage(f"{n} échantillons enregistrés dans {chemin}", 5000)

    def _vider(self):
        self.tampon.vider()
        for courbe in self.courbes.values():
            courbe.clear()


def exporter_csv(chemin: str, d: np.ndarray, journal: JournalConsignes) -> int:
    """Écrit t, ia, wm, wL, w_ref, T_load ; w_ref et T_load viennent du journal des consignes."""
    w_ref, t_load = journal.valeurs(d["t"].astype(float))
    colonnes = np.column_stack([d["t"], d["ia"], d["wm"], d["wL"], w_ref, t_load])
    entete = ("# w_ref et T_load : consignes envoyees par l'interface, datees dans le temps de la carte "
              "(estimation de l'horloge de la carte, precision de quelques ms)\n"
              "t [s],ia [A],wm [rad/s],wL [rad/s],w_ref [rad/s],T_load [N.m]")
    np.savetxt(chemin, colonnes, delimiter=",", header=entete, comments="",
               fmt=["%.4f", "%.6g", "%.6g", "%.6g", "%.6g", "%.6g"])   # t au 0,1 ms près
    return len(d)


def main():
    parser = argparse.ArgumentParser(description="Interface de la simulation temps réel du moteur CC.")
    cible = parser.add_mutually_exclusive_group()
    cible.add_argument("-c", "--carte", action="store_const", dest="ip", const=p.IP_CARTE,
                       help=f"se connecter à la carte ({p.IP_CARTE}, par défaut)")
    cible.add_argument("-p", "--pc", action="store_const", dest="ip", const="127.0.0.1",
                       help="se connecter au simulateur lancé sur ce PC (127.0.0.1)")
    args, reste = parser.parse_known_args()

    pg.setConfigOptions(background="w", foreground="k")
    app = QtWidgets.QApplication(sys.argv[:1] + reste)
    fenetre = FenetrePrincipale(args.ip or p.IP_CARTE)
    fenetre.show()
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
