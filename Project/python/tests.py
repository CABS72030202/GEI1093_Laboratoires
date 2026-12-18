"""Tests de la partie 4 (sans interface graphique).

Utilisation : python tests.py   (ou python -m pytest tests.py)
"""

import re
import socket
import subprocess
import sys
import time
from pathlib import Path

import numpy as np

import protocole as p
import simulateur_carte as sim
from synchro import HorlogeCarte, JournalConsignes
from tampon import Tampon

DOSSIER = Path(__file__).parent


def echantillons(debut, fin):
    e = np.zeros(fin - debut, dtype=p.ECHANTILLON)
    e["t"] = np.arange(debut, fin)
    return e


def test_commande_aller_retour():
    cmd = p.Commande(123.5, 7.25)
    assert p.decoder_commande(p.encoder_commande(cmd)) == cmd


def test_mesures_format_partie3():
    paquet = p.encoder_mesures(echantillons(0, 50))
    assert len(paquet) == 800                      # 50 x Sample_t de 16 octets (echo.c)
    assert np.array_equal(p.decoder_mesures(paquet)["t"], np.arange(50))


def test_paquet_max_tient_dans_une_trame():
    assert len(p.encoder_mesures(echantillons(0, p.NB_ECH_MAX))) <= 1472


def test_paquets_invalides_rejetes():
    paquet = p.encoder_mesures(echantillons(0, 10))
    for mauvais in (paquet[:-1], paquet + b"\0", b""):
        try:
            p.decoder_mesures(mauvais)
        except ValueError:
            continue
        raise AssertionError("paquet invalide accepté")


def test_tampon_ordre_et_debordement():
    t = Tampon(7)
    t.ajouter(echantillons(0, 5))
    assert list(t.derniers()["t"]) == [0, 1, 2, 3, 4]
    t.ajouter(echantillons(5, 9))                  # dépasse la fin du tableau
    assert list(t.derniers()["t"]) == [2, 3, 4, 5, 6, 7, 8]
    assert list(t.derniers(3)["t"]) == [6, 7, 8]
    t.ajouter(echantillons(9, 25))                 # un seul ajout plus grand que la capacité
    assert list(t.derniers()["t"]) == list(range(18, 25))


def test_tampon_fenetre():
    t = Tampon(1000)
    e = echantillons(0, 3000)
    e["t"] = e["t"] * 1e-3                         # un échantillon par ms
    t.ajouter(e)
    f = t.fenetre(0.5)
    assert len(f) == 501 and f["t"][0] >= 2.999 - 0.5 - 1e-6
    assert len(t.fenetre(10.0)) == 1000             # plus long que le tampon : tout le tampon


def test_horloge_filtre_minimum():
    h = HorlogeCarte(fenetre=10.0)
    decalage = 1000.0                              # horloge PC = horloge carte + 1000 s
    retards = [0.030, 0.012, 0.045, 0.001, 0.020]  # envoi + réseau + attente de la minuterie
    for i, r in enumerate(retards):
        t_carte = 0.05 * (i + 1)
        h.mise_a_jour(t_carte, t_carte + decalage + r)
    assert abs(h.maintenant(decalage + 1.0) - (1.0 - 0.001)) < 1e-9   # le plus petit retard l'emporte


def test_journal_consignes():
    j = JournalConsignes()
    j.ajouter(None, 0.0, 5.0)                      # première commande : temps de la carte inconnu
    j.ajouter(2.0, 100.0, 5.0)
    j.ajouter(5.0, 100.0, 15.0)
    w, c = j.valeurs(np.array([0.0, 1.999, 2.0, 4.0, 6.0]))
    assert list(w) == [0, 0, 100, 100, 100] and list(c) == [5, 5, 5, 5, 15]
    j.garder_derniere()                            # redémarrage de la carte
    w, c = j.valeurs(np.array([0.0]))
    assert w[0] == 100 and c[0] == 15


def test_simulateur_suit_la_consigne():
    m = sim.ModeleMoteur()
    while m.t < 6:
        m.pas(100.0, 5.0)
    assert abs(m.wL - 100) < 2
    while m.t < 12:                                # échelon de couple
        m.pas(100.0, 15.0)
    assert abs(m.wL - 100) < 3


def test_bout_en_bout():
    """Débit, continuité de t et datation des consignes contre le simulateur."""
    port = 5099
    proc = subprocess.Popen([sys.executable, "-u", str(DOSSIER / "simulateur_carte.py"), "--port", str(port)],
                            stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True)
    try:
        time.sleep(1.0)
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        sock.bind(("127.0.0.1", 0))
        sock.settimeout(2.0)
        horloge = HorlogeCarte()
        sock.sendto(p.encoder_commande(p.Commande(0.0, 5.0)), ("127.0.0.1", port))
        t_ech, estimation = [], None
        debut = time.monotonic()
        while time.monotonic() - debut < 3.0:
            ech = p.decoder_mesures(sock.recv(2048))
            horloge.mise_a_jour(float(ech["t"][-1]), time.monotonic())
            t_ech.extend(ech["t"])
            if estimation is None and time.monotonic() - debut > 1.5:
                sock.sendto(p.encoder_commande(p.Commande(100.0, 5.0)), ("127.0.0.1", port))
                estimation = horloge.maintenant(time.monotonic())
        ecarts = np.diff(np.array(t_ech, dtype=float))
        assert np.all(np.abs(ecarts - 1e-3) < 1e-4)                 # aucun échantillon perdu
        assert 2600 <= len(t_ech) <= 3100                           # environ 1000 échantillons/s
    finally:
        proc.terminate()
        sortie, _ = proc.communicate()
    t_applique = [float(x) for x in re.findall(r"t = ([0-9.]+) s : consigne 100", sortie)]
    assert t_applique and abs(t_applique[0] - estimation) < 0.010   # consigne datée à 10 ms près


if __name__ == "__main__":
    tests = [f for nom, f in sorted(globals().items()) if nom.startswith("test_")]
    for test in tests:
        test()
        print("ok  ", test.__name__)
    print(f"{len(tests)} tests réussis")
