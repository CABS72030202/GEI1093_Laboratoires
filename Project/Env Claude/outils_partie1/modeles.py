"""Modèles continus du projet (buck et mécanique) et discrétisation Tustin.

Reproduit Matrix_GEN.m (via power_analyze) et Matrix_mec.m sans MATLAB,
pour vérifier les matrices et générer les coefficients du FPGA et de l'A53.
"""
import numpy as np
from scipy.signal import cont2discrete

# Paramètres (InitFcn du modèle du prof, Matrix_GEN.m, Matrix_mec.m)
R, L = 0.00908, 420e-6          # induit du moteur
LB, CB = 1e-4, 30e-4            # filtre du buck
VDC = 100.0
RON, ROFF = 1e-3, 1e6
KE = 0.3                        # V.s/rad = N.m/A
JM, JL, BML, KS = 0.014, 0.05, 0.25, 0.3
TL_BASE = 5.0

# Table des modes (même ordre que TTs) : mode = 2*S + D
MODES = [(0, 0), (0, 1), (1, 0), (1, 1)]


def buck_continu(s, d):
    """x = [-iL, vC, ia] (convention SPS), u = [Vs, e], y = [vD, vS, ia]."""
    rs = RON if s else ROFF
    rd = RON if d else ROFF
    rp = rs * rd / (rs + rd)
    # avec z = -iL : dz/dt = -(va - vC)/Lb, va = Rp(Vs/Rs + z)
    a = np.array([[-rp / LB, 1 / LB, 0.0],
                  [-1 / CB, 0.0, -1 / CB],
                  [0.0, 1 / L, -R / L]])
    b = np.array([[-rp / (rs * LB), 0.0],
                  [0.0, 0.0],
                  [0.0, -1 / L]])
    # va = Rp*Vs/Rs + Rp*z ; vS = Vs - va
    c = np.array([[rp, 0.0, 0.0],
                  [-rp, 0.0, 0.0],
                  [0.0, 0.0, 1.0]])
    dmat = np.array([[rp / rs, 0.0],
                     [1 - rp / rs, 0.0],
                     [0.0, 0.0]])
    return a, b, c, dmat


def tustin(a, b, c, d, ts):
    ad, bd, cd, dd, _ = cont2discrete((a, b, c, d), ts, method='bilinear')
    return ad, bd, cd, dd


def buck_discret(ts):
    """Matrices empilées comme Aj, Bj, Cj, Dj (12x3, 12x2, 12x3, 12x2)."""
    out = [np.zeros((12, 3)), np.zeros((12, 2)), np.zeros((12, 3)), np.zeros((12, 2))]
    for m, (s, d) in enumerate(MODES):
        for k, mat in enumerate(tustin(*buck_continu(s, d), ts)):
            out[k][3 * m:3 * m + 3, :] = mat
    return out


def meca3_continu():
    """Modèle à 3 états de l'énoncé : x = [wm, wL, theta_s], u = [Te, TL].

    Jm dwm/dt = Te - Ks*ths - Bml*(wm - wL)
    JL dwL/dt = Ks*ths + Bml*(wm - wL) - TL     (couple résistif sur la charge)
    dths/dt   = wm - wL
    Sorties y = x (wm, wL, ths).
    """
    a = np.array([[-BML / JM, BML / JM, -KS / JM],
                  [BML / JL, -BML / JL, KS / JL],
                  [1.0, -1.0, 0.0]])
    b = np.array([[1 / JM, 0.0],
                  [0.0, -1 / JL],
                  [0.0, 0.0]])
    return a, b, np.eye(3), np.zeros((3, 2))


def meca4_prof():
    """Modèle de Matrix_mec.m (prof) : x = [thm, thL, wm, wL], u = Te - TL sur le rotor."""
    a = np.array([[0, 0, 1, 0], [0, 0, 0, 1],
                  [-KS / JM, KS / JM, -BML / JM, BML / JM],
                  [KS / JL, -KS / JL, BML / JL, -BML / JL]], dtype=float)
    b = np.array([[0], [0], [1 / JM], [0]], dtype=float)
    return a, b, np.eye(4), np.zeros((4, 1))
