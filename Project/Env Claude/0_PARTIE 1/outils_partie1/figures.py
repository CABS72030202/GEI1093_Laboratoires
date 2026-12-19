"""Figures du rapport (partie 1) à partir des résultats de co-simulation."""
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

BLEU, ORANGE = '#257de0', '#f47230'
TXT, TXT2, GRILLE = '#1a1a1a', '#6b6b6b', '#e6e6e6'
plt.rcParams.update({'font.size': 10, 'axes.edgecolor': GRILLE, 'axes.labelcolor': TXT2,
                     'xtick.color': TXT2, 'ytick.color': TXT2, 'axes.grid': True,
                     'grid.color': GRILLE, 'grid.linewidth': 0.6, 'axes.spines.top': False,
                     'axes.spines.right': False, 'legend.frameon': False, 'figure.dpi': 150})
OUT = '../rapport/fig/'

cs = np.genfromtxt('../vitis/partie1/tests/cosim.csv', delimiter=',', names=True)
ref = np.load('ref_20k_tlcharge.npy')   # t, wref, wL, wm, ia, iL, vC, d


def moy(x, n):
    return np.convolve(x, np.ones(n) / n, mode='same')


def figure_echelon(t0, t1, nom, titre_ev):
    fig, ax = plt.subplots(2, 1, figsize=(7.2, 5.2), sharex=True)
    s = (cs['t'] >= t0) & (cs['t'] <= t1)
    r = (ref[:, 0] >= t0) & (ref[:, 0] <= t1)
    ax[0].plot(ref[r, 0], ref[r, 2], color=ORANGE, lw=2, label='Référence (structure du modèle Simulink)')
    ax[0].plot(cs['t'][s], cs['wL'][s], color=BLEU, lw=2, label='Code embarqué (co-simulation)')
    ax[0].plot(cs['t'][s], cs['wref'][s], color=TXT2, lw=1, ls='--', label='Consigne')
    ax[0].set_ylabel('ωL (rad/s)')
    ax[0].legend(loc='lower right')
    # ia : valeurs à 100 us (pâles) et moyenne glissante sur 5 ms (foncées)
    ax[1].plot(ref[r, 0], ref[r, 4], color=ORANGE, lw=0.6, alpha=0.25)
    ax[1].plot(cs['t'][s], cs['ia'][s], color=BLEU, lw=0.6, alpha=0.25)
    ax[1].plot(ref[r, 0], moy(ref[:, 4], 50)[r], color=ORANGE, lw=2, label='Référence, moyenne 5 ms')
    ax[1].plot(cs['t'][s], moy(cs['ia'], 50)[s], color=BLEU, lw=2, label='Code embarqué, moyenne 5 ms')
    ax[1].set_ylabel('ia (A)')
    ax[1].set_xlabel('t (s)')
    ax[1].legend(loc='upper right')
    fig.suptitle(titre_ev, color=TXT, fontsize=11, x=0.02, ha='left')
    fig.tight_layout()
    fig.savefig(OUT + nom)
    plt.close(fig)


figure_echelon(0.0, 2.9, 'validation-echelon-vitesse.png',
               'Échelon de consigne de vitesse 0 → 100 rad/s, TL = 5 N·m, MLI 20 kHz')
figure_echelon(2.8, 5.0, 'validation-echelon-couple.png',
               'Échelon de couple résistif 5 → 10 N·m à t = 3 s, consigne 100 rad/s')

# --- formes d'onde du buck à 200 ns (modèle FPGA bit-exact)
tr = np.genfromtxt('../vitis/partie1/tests/trace.csv', delimiter=',', names=True)
fig, ax = plt.subplots(3, 1, figsize=(7.2, 5.6), sharex=True,
                       gridspec_kw={'height_ratios': [1, 2, 2]})
ax[0].step(tr['t_us'], tr['S'] + 1.4, where='post', color=BLEU, lw=1.5)
ax[0].step(tr['t_us'], tr['D'], where='post', color=ORANGE, lw=1.5)
ax[0].set_yticks([0.5, 1.9]); ax[0].set_yticklabels(['diode D', 'MOSFET S'])
ax[0].set_ylim(-0.2, 2.6); ax[0].grid(False)
ax[1].plot(tr['t_us'], tr['iL'], color=BLEU, lw=2, label='iL (filtre)')
ax[1].plot(tr['t_us'], tr['ia'], color=ORANGE, lw=2, label='ia (induit)')
ax[1].set_ylabel('courant (A)'); ax[1].legend(loc='upper right', ncol=2)
ax[2].plot(tr['t_us'], tr['vC'], color=BLEU, lw=2)
ax[2].set_ylabel('vC (V)'); ax[2].set_xlabel('t (µs) — 4 périodes MLI de 50 µs, pas de 200 ns')
fig.suptitle('Modèle FPGA (virgule fixe) en régime établi : commutation S/D et ondulation',
             color=TXT, fontsize=11, x=0.02, ha='left')
fig.tight_layout(); fig.savefig(OUT + 'buck-formes-onde.png'); plt.close(fig)
print('figures écrites')
