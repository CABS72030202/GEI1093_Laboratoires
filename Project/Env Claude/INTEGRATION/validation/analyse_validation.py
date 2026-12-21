"""Validation 1 kHz : carte (interface, parties 3 et 4) contre la co-simulation de la partie 1.

Utilisation : python analyse_validation.py carte.csv cosim.csv [figure.png] [t_v]
- carte.csv : export CSV de l'interface (t, ia, wm, wL, w_ref, T_load) ;
- cosim.csv : sortie de cosim.c avec les pas de la carte (courant 50 us, vitesse 100 us) :
    ./cosim cosim.csv <durée> 2 5 <t_tl> 10 "" 0 <t_v>
  t_v : instant de l'échelon de vitesse dans la co-simulation (0 : départ au repos,
  60 : consigne nulle pendant 60 s, donc départ en équilibre comme la carte) ;
  t_tl = t_v + délai entre les deux échelons mesuré sur la carte (affiché par ce script).
L'instant de l'échelon de vitesse sur la carte est pris à la première variation nette de ia
(le journal des consignes de l'interface n'est précis qu'à quelques ms) ; l'échelon de couple
est décalé du même écart que celui mesuré entre le journal et ia pour la vitesse.
"""
import sys
import numpy as np

carte_csv, cosim_csv = sys.argv[1], sys.argv[2]
fig_png = sys.argv[3] if len(sys.argv) > 3 and sys.argv[3] else None
t_v = float(sys.argv[4]) if len(sys.argv) > 4 else 0.0

d = np.genfromtxt(carte_csv, delimiter=",", skip_header=2)
t, ia, wm, wl, wr, tl = d.T
iv = int(np.argmax(wr > 50)); ic = int(np.argmax(tl > 7))
k = int(np.argmax(np.abs(ia - ia[:max(iv - 200, 10)].mean()) > 2.0))
t0 = t[k] - 0.001                       # dernier échantillon avant la réaction du courant
decal = t0 - t[iv]
tc = t[ic] + decal - t0                 # échelon de couple, relatif à l'échelon de vitesse
tc_ = t - t0                            # temps de la carte relatif à l'échelon de vitesse

c = np.genfromtxt(cosim_csv, delimiter=",", names=True)
cs_t, cs_wl, cs_wm, cs_ia = c["t"] - t_v, c["wL"], c["wm"], c["ia"]
keep = cs_t >= -1.0
cs_t, cs_wl, cs_wm, cs_ia = cs_t[keep], cs_wl[keep], cs_wm[keep], cs_ia[keep]

def crit(tt, w, i, tcpl):
    r = {}
    m = (tt >= 0) & (tt < tcpl)
    r["t90"] = tt[m][np.argmax(w[m] >= 90)]
    j = np.argmax(np.where(m, w, -1e9)); r["pic"] = (w[j], tt[j])
    mm = (tt >= tcpl - 2.5) & (tt < tcpl - 0.5); r["ia5"] = i[mm].mean()
    m2 = (tt >= tcpl) & (tt < tcpl + 2)
    j2 = np.argmin(np.where(m2, w, 1e9)); r["creux"] = (w[j2], tt[j2] - tcpl)
    m3 = (tt >= tcpl + 0.5) & (tt < tcpl + 2.0); r["ia10"] = i[m3].mean()
    m4 = (tt >= tcpl + 4.9) & (tt <= tcpl + 5.1); r["w5"] = w[m4].mean() if m4.any() else np.nan
    return r

rc = crit(tc_, wl, ia, tc)
rs = crit(cs_t, cs_wl, cs_ia, tc)

print(f"Échelon de vitesse sur la carte : journal {t[iv]:.3f} s, réaction de ia {t0:.3f} s (écart {decal*1e3:+.0f} ms)")
print(f"Échelon de couple : {tc:.3f} s après l'échelon de vitesse")
print()
print("| Critère | Carte (1 kHz) | Co-simulation | Écart |")
print("|:--|:--:|:--:|:--:|")
print(f"| t90 (ωL ≥ 90 rad/s) | {rc['t90']:.3f} s | {rs['t90']:.3f} s | {(rc['t90']-rs['t90'])*1e3:+.0f} ms |")
print(f"| Pic de ωL | {rc['pic'][0]:.1f} rad/s à {rc['pic'][1]:.2f} s | {rs['pic'][0]:.1f} rad/s à {rs['pic'][1]:.2f} s | {rc['pic'][0]-rs['pic'][0]:+.1f} rad/s |")
print(f"| ia moyen à 5 N·m (2 s avant le couple) | {rc['ia5']:.2f} A | {rs['ia5']:.2f} A | T/kt = 16,67 A |")
print(f"| Creux de ωL après le couple | {rc['creux'][0]:.1f} rad/s à {rc['creux'][1]:.2f} s | {rs['creux'][0]:.1f} rad/s à {rs['creux'][1]:.2f} s | {rc['creux'][0]-rs['creux'][0]:+.1f} rad/s |")
print(f"| ia moyen à 10 N·m (0,5 à 2 s) | {rc['ia10']:.2f} A | {rs['ia10']:.2f} A | T/kt = 33,33 A |")
print(f"| ωL 5 s après le couple | {rc['w5']:.2f} rad/s | {rs['w5']:.2f} rad/s | consigne : 100 |")

# Écart point par point (cosim interpolée aux instants de la carte)
m = (tc_ >= 0) & (tc_ <= cs_t[-1])
e_wl = wl[m] - np.interp(tc_[m], cs_t, cs_wl)
print()
print(f"ωL : écart RMS {np.sqrt(np.mean(e_wl**2)):.2f} rad/s, écart max {np.max(np.abs(e_wl)):.2f} rad/s (sur {m.sum()} échantillons)")
for a, b, lab in [(0, tc, "après l'échelon de vitesse"), (tc, cs_t[-1], "après l'échelon de couple")]:
    mm = (tc_ >= a + 0.3) & (tc_ < b)
    mc = (cs_t >= a + 0.3) & (cs_t < b)
    print(f"ia {lab} (hors 0,3 s de transitoire) : carte moy. {ia[mm].mean():.2f} A, écart-type {ia[mm].std():.2f} A ; "
          f"co-simulation moy. {cs_ia[mc].mean():.2f} A, écart-type {cs_ia[mc].std():.2f} A")
for tt in (0.07, 0.25, 0.50, 0.63, 0.81, 1.00, 1.50, 2.00, 3.00):
    print(f"  t = {tt:.2f} s : ωL carte {np.interp(tt, tc_, wl):6.1f}  co-sim {np.interp(tt, cs_t, cs_wl):6.1f}")

if fig_png:
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    fig, ax = plt.subplots(2, 2, figsize=(12, 7), sharex="col")
    for col, (a, b) in enumerate([(-0.5, 4.0), (tc - 0.5, tc + 4.0)]):
        mc_ = (tc_ >= a) & (tc_ <= b); ms_ = (cs_t >= a) & (cs_t <= b)
        ax[0, col].plot(cs_t[ms_], cs_wl[ms_], color="#888888", lw=2.2, label="ωL co-simulation")
        ax[0, col].plot(tc_[mc_], wl[mc_], color="#d62728", lw=1.0, label="ωL carte (1 kHz)")
        ax[0, col].set_ylabel("Vitesse (rad/s)"); ax[0, col].grid(alpha=.3); ax[0, col].legend(loc="lower right")
        ax[1, col].plot(cs_t[ms_], cs_ia[ms_], color="#888888", lw=0.6, label="ia co-simulation (10 kHz)")
        ax[1, col].plot(tc_[mc_], ia[mc_], ".", color="#1f77b4", ms=1.5, label="ia carte (1 kHz)")
        ax[1, col].set_ylabel("Courant (A)"); ax[1, col].set_xlabel("Temps depuis l'échelon de vitesse (s)")
        ax[1, col].grid(alpha=.3); ax[1, col].legend(loc="upper right", markerscale=6)
    ax[0, 0].set_title("Échelon de vitesse 0 → 100 rad/s (T = 5 N·m)")
    ax[0, 1].set_title("Échelon de couple 5 → 10 N·m (ω_ref = 100 rad/s)")
    fig.tight_layout(); fig.savefig(fig_png, dpi=130)
    print("Figure :", fig_png)
