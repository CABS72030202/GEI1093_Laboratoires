"""Reproduction en Python du système « ss » du modèle Simulink du prof.

Même structure que projet_simulation_matlab.slx (blocs, retards, ordre de calcul) :
 - buck : MATLAB Function de Simulation_machine_electrique_SS_FPGA (seuil diode 0.1 V)
 - mécanique : Amd, Bmd (4 états, couple résistif appliqué au rotor, positions modulo 2pi)
 - contrôle : PI vitesse (P=0.5, I=0.3) et PI courant (P=0.1, I=1.35), Forward Euler,
   sans limites ; rapport cyclique = v/100 saturé [0,1] ; MLI : d > dent de scie.
Sert de référence hors ligne quand MATLAB n'est pas disponible.
"""
import numpy as np
from modeles import buck_discret, tustin, meca4_prof, KE, VDC


def simule(ts=10e-6, fsw=5e3, tf=2.0, w_ref=100.0, tl=5.0, dec=10,
           evenements=None, tl_sur_charge=False):
    aj, bj, cj, dj = buck_discret(ts)
    amd, bmd, _, _ = tustin(*meca4_prof(), ts)
    if tl_sur_charge:
        bmd_tl = tustin(meca4_prof()[0], np.array([[0], [0], [0], [-1 / 0.05]]),
                        np.eye(4), np.zeros((4, 1)), ts)[1]
    n = int(round(tf / ts))
    xe = np.zeros(3); sw = 0; gate_d = 0
    xm = np.zeros(4); te_d = 0.0
    iw = 0.0; ii = 0.0
    out = np.zeros((n // dec, 8))
    evenements = evenements or []
    for k in range(n):
        t = k * ts
        for (te, cle, val) in evenements:
            if abs(t - te) < ts / 2:
                if cle == 'w_ref': w_ref = val
                else: tl = val
        wm, wl = xm[2], xm[3]
        u = np.array([VDC, KE * wm])
        # --- MATLAB Function du buck (ancien sw -> mesure -> nouveau sw -> état)
        r = slice(3 * (2 * gate_d + sw), 3 * (2 * gate_d + sw) + 3)
        y = cj[r] @ xe + dj[r] @ u
        sw_n = 1 if y[0] <= 0.1 else 0
        r = slice(3 * (2 * gate_d + sw_n), 3 * (2 * gate_d + sw_n) + 3)
        xe_n = aj[r] @ xe + bj[r] @ u
        im = y[2]
        # --- contrôle en cascade (Forward Euler : sortie puis intégration)
        ew = w_ref - wl
        tref = 0.5 * ew + iw; iw += 0.3 * ts * ew
        ei = tref / KE - im
        v = 0.1 * ei + ii; ii += 1.35 * ts * ei
        d = min(max(v / 100.0, 0.0), 1.0)
        carrier = (t * fsw) % 1.0
        gate_n = 1 if d > carrier else 0
        # --- mécanique (couple retardé d'un pas)
        if tl_sur_charge:
            xm_n = amd @ xm + bmd[:, 0] * te_d + bmd_tl[:, 0] * tl
        else:
            xm_n = amd @ xm + bmd[:, 0] * (te_d - tl)
        xm_n[0] %= 2 * np.pi; xm_n[1] %= 2 * np.pi
        te_d_n = KE * im
        if k % dec == 0:
            out[k // dec] = [t, w_ref, wl, wm, im, -xe[0], xe[1], d]
        xe, sw, gate_d, xm, te_d = xe_n, sw_n, gate_n, xm_n, te_d_n
    return out  # t, wref, wL, wm, ia, iL, vC, d


if __name__ == '__main__':
    import time
    t0 = time.time()
    o = simule()
    print('durée', time.time() - t0)
    np.save('ref_prof_5k.npy', o)
    t = o[:, 0]
    for tt in [0.005, 0.02, 0.1, 0.3, 0.6, 0.9, 1.0, 1.5, 2.0 - 1e-4]:
        i = np.argmin(abs(t - tt)); print(f't={tt:.3f} wL={o[i,2]:.2f} ia={o[i,4]:.1f} vC={o[i,6]:.1f}')
    i = np.argmax(o[:, 2]); print('pic wL', o[i, 2], 'à', t[i])
    print('pic ia', o[:2000, 4].max())
    s = t > 1.8; print('moy ia fin', o[s, 4].mean(), 'moy vC fin', o[s, 6].mean())
