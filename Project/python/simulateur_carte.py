"""Simulateur de la carte ZUBoard pour tester l'interface sans le matériel.

Il se comporte comme le code de la partie 3 (echo.c) vu du réseau :
- il attend les commandes du PC sur le port PORT_CARTE (5005);
- dès la première commande, il envoie les mesures à l'adresse qui l'a envoyée;
- un échantillon {t, ia, wm, wL} par milliseconde (décimation de 100 sur le pas
  de 10 µs), NB_ECH échantillons par paquet, sans en-tête.

Le modèle reprend les paramètres du modèle Simulink fourni : convertisseur
abaisseur moyenné (sans commutation), moteur CC, modèle mécanique à deux masses
et contrôle en cascade avec les gains PI de Simulink.

Utilisation : python simulateur_carte.py   (puis IP de la carte = 127.0.0.1 dans l'interface)
"""

import argparse
import socket
import time

import numpy as np

import protocole as p

# --- Paramètres du modèle Simulink (Model Properties et scripts Matrix_*.m) ---
R, L, KE = 0.00908, 420e-6, 0.3              # induit et constante du moteur (kt = ke)
LB, CB, RON, VDC = 1e-4, 30e-4, 1e-3, 100.0  # convertisseur abaisseur
JM, JL, BML, KS = 0.014, 0.05, 0.25, 0.3     # rotor, charge, amortissement et raideur de l'arbre
KP_W, KI_W = 0.5, 0.3                        # PI de vitesse (sortie : couple de référence)
KP_I, KI_I = 0.1, 1.35                       # PI de courant (sortie : tension, intégrateur >= 0)

TS = 50e-6          # pas du simulateur (une période MLI; le vrai système tourne à 10 µs)
T_ECH = 1e-3        # un échantillon envoyé par ms
NB_ECH = 50         # échantillons par paquet -> 20 paquets par seconde


class ModeleMoteur:
    def __init__(self):
        self.t = 0.0
        self.iL = self.vC = self.ia = 0.0     # électrique
        self.wm = self.wL = self.ths = 0.0    # mécanique (ths : torsion de l'arbre)
        self.xw = self.xi = 0.0               # intégrateurs des PI

    def pas(self, consigne_wL: float, couple_res: float) -> None:
        # Contrôle en cascade (Euler avant, comme les blocs PID de Simulink)
        e_w = consigne_wL - self.wL
        ia_ref = (KP_W * e_w + self.xw) / KE
        self.xw += KI_W * TS * e_w
        e_i = ia_ref - self.ia
        v = KP_I * e_i + self.xi
        self.xi = max(0.0, self.xi + KI_I * TS * e_i)
        d = min(max(v / VDC, 0.0), 1.0)

        # Convertisseur et induit (Euler semi-implicite, stable pour le circuit LC)
        self.iL = max(0.0, self.iL + TS * (d * VDC - RON * self.iL - self.vC) / LB)  # la diode bloque iL < 0
        self.vC += TS * (self.iL - self.ia) / CB
        self.ia += TS * (self.vC - R * self.ia - KE * self.wm) / L

        # Mécanique à deux masses
        couple_arbre = KS * self.ths + BML * (self.wm - self.wL)
        self.wm += TS * (KE * self.ia - couple_arbre) / JM
        self.wL += TS * (couple_arbre - couple_res) / JL
        self.ths += TS * (self.wm - self.wL)
        self.t += TS


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--port", type=int, default=p.PORT_CARTE, help="port d'écoute des commandes")
    args = parser.parse_args()

    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.bind(("0.0.0.0", args.port))
    sock.setblocking(False)
    print(f"Simulateur en attente de commandes sur le port {args.port}...")

    modele = ModeleMoteur()
    cmd = p.Commande()
    adresse_pc = None
    pas_par_ech = round(T_ECH / TS)
    tampon = []
    nb_pas = 0
    debut = 0.0

    while True:
        # Lire toutes les commandes en attente
        while True:
            try:
                donnees, adresse = sock.recvfrom(64)
            except BlockingIOError:
                break
            except OSError:                 # Windows : erreur ICMP d'un envoi précédent
                break
            try:
                cmd = p.decoder_commande(donnees)
            except ValueError as err:
                print("Commande ignorée :", err)
                continue
            if adresse_pc is None:          # la simulation démarre à la première commande
                debut = time.perf_counter()
            if adresse != adresse_pc:
                print(f"Envoi des mesures vers {adresse[0]}:{adresse[1]}")
            adresse_pc = adresse
            print(f"t = {modele.t:.4f} s : consigne {cmd.consigne_wL:.1f} rad/s, "
                  f"couple {cmd.couple_res:.1f} N·m", flush=True)

        if adresse_pc is None:
            time.sleep(0.05)
            continue

        # Calculer « juste à temps » : le temps simulé suit le temps réel. Une consigne
        # reçue est ainsi appliquée en quelques ms, comme sur la carte.
        cible = int((time.perf_counter() - debut) / TS)
        if cible - nb_pas > 0.5 / TS:       # trop en retard (ordinateur occupé) : on resynchronise
            debut += (cible - nb_pas) * TS
            cible = nb_pas
        while nb_pas < cible:
            modele.pas(cmd.consigne_wL, cmd.couple_res)
            nb_pas += 1
            if nb_pas % pas_par_ech == 0:
                m = modele
                tampon.append((m.t, m.ia, m.wm, m.wL))
                if len(tampon) == NB_ECH:
                    sock.sendto(p.encoder_mesures(np.array(tampon, dtype=p.ECHANTILLON)), adresse_pc)
                    tampon.clear()
        time.sleep(0.002)


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
