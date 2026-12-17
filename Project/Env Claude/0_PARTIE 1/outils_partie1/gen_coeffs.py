#!/usr/bin/env python3
"""Génère les coefficients du FPGA (VHDL + C de référence) et de l'A53 (C).

Entrées : modeles.py (mêmes équations que Matrix_GEN.m / Matrix_mec_3etats.m).
Le script vérifie d'abord que les matrices recalculées sont identiques à celles
de BUCK_200ns.mat (généré par MATLAB) si ce fichier est présent.

Sorties :
  ../Zuboard_exemple_comm/Zuboard_Vivado/Zuboard_Vivado.srcs/sources_1/new/sim_buck_pkg.vhd
  ../vitis/partie1/tests/buck_fx_coeffs.h   (modèle C bit-exact du FPGA, tests hôte)
  ../vitis/partie1/a53/mech_coeffs.h        (modèle mécanique, A53)

Formats virgule fixe (voir rapport, section Modèle d'électronique de puissance) :
  état x, entrée e      : signé 36 bits, 24 bits fractionnaires  (FS)
  coeff. lignes d'état  : signé 36 bits, 33 bits fractionnaires  (FCA), forme delta (Ad - I)
  coeff. lignes mesure  : signé 36 bits, 25 bits fractionnaires  (FCC)
  constantes (x Vs)     : signé 76 bits, à l'échelle du produit
"""
import os
import numpy as np
from modeles import buck_discret, tustin, meca3_continu, VDC, KE, TL_BASE
from ecrit_pkg_lisible import ecrit_vhdl_lisible

TS_FPGA, TS_MECA = 200e-9, 10e-6
FS, FCA, FCC = 24, 33, 25
WC, WX, WACC = 36, 36, 76
Y_SEUIL = 0.1            # seuil de la diode (V), identique au modèle du prof
KE_FRAC = 30             # ke en Q1.30

ICI = os.path.dirname(os.path.abspath(__file__))
RACINE = os.path.dirname(ICI)


def q(v, f, w):
    n = int(round(v * 2.0 ** f))
    lim = 2 ** (w - 1)
    if not -lim <= n < lim:
        raise ValueError(f'débordement : {v} en {w} bits / {f} frac')
    return n


def hexs(n, w):
    return format(n & ((1 << w) - 1), f'0{w // 4}X')


def coefficients_buck():
    aj, bj, cj, dj = buck_discret(TS_FPGA)
    c = {k: [] for k in ('DA', 'KV', 'BE', 'C1', 'K1', 'E1', 'C3', 'K3', 'E3')}
    for m in range(4):
        r = slice(3 * m, 3 * m + 3)
        da = aj[r] - np.eye(3)
        c['DA'].append([[q(da[i, j], FCA, WC) for j in range(3)] for i in range(3)])
        c['KV'].append([q(bj[r][i, 0] * VDC, FCA + FS, WACC) for i in range(3)])
        c['BE'].append([q(bj[r][i, 1], FCA, WC) for i in range(3)])
        c['C1'].append([q(cj[3 * m, j], FCC, WC) for j in range(3)])
        c['K1'].append(q(dj[3 * m, 0] * VDC, FCC + FS, WACC))
        c['E1'].append(q(dj[3 * m, 1], FCC, WC))
        c['C3'].append([q(cj[3 * m + 2, j], FCC, WC) for j in range(3)])
        c['K3'].append(q(dj[3 * m + 2, 0] * VDC, FCC + FS, WACC))
        c['E3'].append(q(dj[3 * m + 2, 1], FCC, WC))
    return c


def verifie_mat():
    import scipy.io as sio
    for nom in (os.path.join(RACINE, 'fichiers matlab', 'Buck matrice', 'BUCK_200ns.mat'),
                os.path.join(ICI, 'BUCK_200ns.mat')):
        if os.path.exists(nom):
            m = sio.loadmat(nom)
            mine = buck_discret(TS_FPGA)
            err = max(np.max(np.abs(a - m[k + 'j'])) for a, k in zip(mine, 'ABCD'))
            print(f'Vérification contre {os.path.basename(nom)} : écart max = {err:.3e}')
            assert err < 1e-9
            return
    print('BUCK_200ns.mat absent : vérification sautée')


def ecrit_vhdl(c, chemin):
    L = []
    a = L.append
    a('-- =====================================================================')
    a('-- sim_buck_pkg.vhd : FICHIER GÉNÉRÉ par outils_partie1/gen_coeffs.py')
    a('-- Ne pas modifier à la main : relancer le script.')
    a('-- Coefficients du modèle du buck discrétisé (Tustin, 200 ns), 4 modes')
    a('-- mode = 2*S + D : 0=(S ouvert,D bloquée) 1=(S ouvert,D passante)')
    a('--                  2=(S fermé,D bloquée)  3=(S fermé,D passante)')
    a('-- État x = [-iL ; vC ; ia] (convention SPS), entrées u = [Vs ; e]')
    a('-- =====================================================================')
    a('library ieee;')
    a('use ieee.std_logic_1164.all;')
    a('use ieee.numeric_std.all;')
    a('')
    a('package sim_buck_pkg is')
    a(f'  constant F_X   : natural := {FS};   -- bits fractionnaires de l\'état et de e')
    a(f'  constant F_CA  : natural := {FCA};   -- bits fractionnaires des coeff. d\'état (Ad - I, Be)')
    a(f'  constant F_CC  : natural := {FCC};   -- bits fractionnaires des coeff. de mesure (C, D)')
    a(f'  constant WX    : natural := {WX};   -- largeur de l\'état')
    a(f'  constant WC    : natural := {WC};   -- largeur des coefficients')
    a(f'  constant WACC  : natural := {WACC};   -- largeur des accumulateurs')
    a(f'  constant KE_FRAC : natural := {KE_FRAC};')
    a('  constant PWM_PERIOD_STEPS : natural := 250;  -- 50 us / 200 ns')
    a('  constant TICK_STEPS       : natural := 50;   -- 10 us / 200 ns')
    a('  constant STEP_CYCLES      : natural := 20;   -- 200 ns / 10 ns (PL a 100 MHz)')
    a('')
    a('  subtype coef_t  is signed(WC-1 downto 0);')
    a('  subtype etat_t  is signed(WX-1 downto 0);')
    a('  subtype acc_t   is signed(WACC-1 downto 0);')
    a('  type coef3_t    is array (0 to 2) of coef_t;')
    a('  type coef33_t   is array (0 to 2) of coef3_t;')
    a('  type acc3_t     is array (0 to 2) of acc_t;')
    a('  type mode_coef33_t is array (0 to 3) of coef33_t;')
    a('  type mode_coef3_t  is array (0 to 3) of coef3_t;')
    a('  type mode_acc3_t   is array (0 to 3) of acc3_t;')
    a('  type mode_coef_t   is array (0 to 3) of coef_t;')
    a('  type mode_acc_t    is array (0 to 3) of acc_t;')
    a('')
    a(f'  constant KE_Q : signed(31 downto 0) := signed\'(x"{hexs(q(KE, KE_FRAC, 32), 32)}");  -- ke = {KE}')
    a(f'  constant Y_SEUIL : acc_t := signed\'(x"{hexs(q(Y_SEUIL, FCC + FS, WACC), WACC)}");  -- {Y_SEUIL} V')
    a(f'  constant X_MAX : etat_t := signed\'(x"{hexs(2 ** (WX - 1) - 1, WX)}");')
    a(f'  constant X_MIN : etat_t := signed\'(x"{hexs(-2 ** (WX - 1), WX)}");')
    a('')

    def c36(n):
        return f'signed\'(x"{hexs(n, WC)}")'

    def c76(n):
        return f'signed\'(x"{hexs(n, WACC)}")'

    a('  -- Ad - I (ligne i, colonne j), échelle 2^-F_CA')
    a('  constant DA : mode_coef33_t := (')
    for m in range(4):
        rows = ',\n'.join('      (' + ', '.join(c36(v) for v in row) + ')' for row in c['DA'][m])
        a(f'    {m} => (\n{rows})' + (',' if m < 3 else ''))
    a('  );')
    for nom, w in (('BE', 'c36'), ('C1', 'c36'), ('C3', 'c36')):
        desc = {'BE': 'Bd(:,2), coefficient de e, échelle 2^-F_CA',
                'C1': 'Cd(1,:), mesure v_diode, échelle 2^-F_CC',
                'C3': 'Cd(3,:), mesure ia, échelle 2^-F_CC'}[nom]
        a(f'  -- {desc}')
        a(f'  constant {nom} : mode_coef3_t := (')
        for m in range(4):
            a(f'    {m} => (' + ', '.join(c36(v) for v in c[nom][m]) + ')' + (',' if m < 3 else ''))
        a('  );')
    a('  -- Bd(:,1)*Vs, constante ajoutée aux lignes d\'état, échelle 2^-(F_CA+F_X)')
    a('  constant KV : mode_acc3_t := (')
    for m in range(4):
        a(f'    {m} => (' + ', '.join(c76(v) for v in c['KV'][m]) + ')' + (',' if m < 3 else ''))
    a('  );')
    for nom, fn, desc in (('E1', c36, 'Dd(1,2), coefficient de e pour v_diode'),
                          ('E3', c36, 'Dd(3,2), coefficient de e pour ia'),
                          ('K1', c76, 'Dd(1,1)*Vs, échelle 2^-(F_CC+F_X)'),
                          ('K3', c76, 'Dd(3,1)*Vs, échelle 2^-(F_CC+F_X)')):
        a(f'  -- {desc}')
        a(f'  constant {nom} : mode_{"coef" if fn is c36 else "acc"}_t := (' +
          ', '.join(fn(v) for v in c[nom]) + ');')
    a('end package sim_buck_pkg;')
    open(chemin, 'w', encoding='utf-8').write('\n'.join(L) + '\n')


def ecrit_c_buck(c, chemin):
    L = ['/* buck_fx_coeffs.h : FICHIER GÉNÉRÉ par outils_partie1/gen_coeffs.py */',
         '#ifndef BUCK_FX_COEFFS_H', '#define BUCK_FX_COEFFS_H', '#include <stdint.h>',
         f'#define BFX_FS {FS}', f'#define BFX_FCA {FCA}', f'#define BFX_FCC {FCC}',
         f'#define BFX_WX {WX}', f'#define BFX_KE_FRAC {KE_FRAC}',
         f'#define BFX_KE_Q ({q(KE, KE_FRAC, 32)}LL)',
         f'#define BFX_Y_SEUIL ({q(Y_SEUIL, FCC + FS, WACC)}LL)']

    def arr(nom, data, dims):
        L.append(f'static const int64_t {nom}{dims} = ' + str(data).replace('[', '{').replace(']', '}') + ';')
    arr('BFX_DA', c['DA'], '[4][3][3]')
    for k in ('BE', 'C1', 'C3', 'KV'):
        arr('BFX_' + k, c[k], '[4][3]')
    for k in ('E1', 'E3', 'K1', 'K3'):
        arr('BFX_' + k, c[k], '[4]')
    L.append('#endif')
    open(chemin, 'w', encoding='utf-8').write('\n'.join(L) + '\n')


def ecrit_c_meca(chemin):
    ad, bd, cd, dd = tustin(*meca3_continu(), TS_MECA)

    def m2c(M):
        return '{' + ', '.join('{' + ', '.join(f'{v:.17e}' for v in row) + '}' for row in M) + '}'
    L = ['/* mech_coeffs.h : FICHIER GÉNÉRÉ par outils_partie1/gen_coeffs.py',
         ' * Modèle mécanique à 3 états discrétisé par Tustin (c2d), pas de 10 us.',
         ' * x = [wm ; wL ; theta_s], u = [Te ; TL], y = [wm ; wL ; theta_s]',
         ' * x[k+1] = Ad x[k] + Bd u[k] ;  y[k] = Cd x[k] + Dd u[k]', ' */',
         '#ifndef MECH_COEFFS_H', '#define MECH_COEFFS_H', '#include "sim_interface.h"',
         f'#define MECH_TS_S ({TS_MECA:.6e})',
         f'#define MECH_KT ({KE:.6f})            /* N.m/A, Te = kt * ia */',
         f'#define MECH_TL_BASE ({TL_BASE:.6f})   /* N.m, couple résistif de base */',
         f'static const float64_t MECH_AD[3][3] = {m2c(ad)};',
         f'static const float64_t MECH_BD[3][2] = {m2c(bd)};',
         f'static const float64_t MECH_CD[3][3] = {m2c(cd)};',
         f'static const float64_t MECH_DD[3][2] = {m2c(dd)};',
         '#endif']
    open(chemin, 'w', encoding='utf-8').write('\n'.join(L) + '\n')


if __name__ == '__main__':
    verifie_mat()
    c = coefficients_buck()
    vhd = os.path.join(RACINE, 'Zuboard_exemple_comm', 'Zuboard_Vivado', 'Zuboard_Vivado.srcs',
                       'sources_1', 'new', 'sim_buck_pkg.vhd')
    os.makedirs(os.path.dirname(vhd), exist_ok=True)
    ecrit_vhdl_lisible(vhd, TS_FPGA)   # version lisible : matrices en réels, conversion faite en VHDL
    ecrit_c_buck(c, os.path.join(RACINE, 'vitis', 'partie1', 'tests', 'buck_fx_coeffs.h'))
    ecrit_c_meca(os.path.join(RACINE, 'vitis', 'partie1', 'a53', 'mech_coeffs.h'))
    print('Fichiers générés.')
