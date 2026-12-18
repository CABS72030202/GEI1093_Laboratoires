"""Écrit sim_buck_pkg.vhd sous forme lisible : les matrices de BUCK_200ns.mat en
nombres décimaux, et la conversion en virgule fixe faite par le VHDL lui-même."""
import numpy as np
from modeles import buck_discret

ENTETE = r'''-- =============================================================================
-- sim_buck_pkg.vhd : coefficients du modèle du buck pour le FPGA (partie 1.1)
--
-- 1) Les matrices discrètes (Tustin, pas de 200 ns) sont recopiées telles que
--    Matrix_GEN.m les produit dans BUCK_200ns.mat : un jeu par mode.
--        mode = 2*S + D
--        0 : S ouvert, D bloquée   (conduction discontinue)
--        1 : S ouvert, D passante  (roue libre)
--        2 : S fermé,  D bloquée   (alimentation)
--        3 : S fermé,  D passante  (impossible en pratique, généré quand même)
--    Etat x = [-iL ; vC ; ia] (convention de Simulink), entrées u = [Vs ; e]
--    Mesures utilisées : ligne 1 de C et D (tension de la diode)
--                        ligne 3 de C et D (courant ia)
--
-- 2) Le bas du fichier convertit ces nombres en entiers (virgule fixe) au moment
--    de la compilation : rien n'est à convertir à la main.
--
-- Fichier écrit par outils_partie1/gen_coeffs.py à partir de BUCK_200ns.mat.
-- Pour changer de pas de calcul : relancer Matrix_GEN.m, puis le script.
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

package sim_buck_pkg is

  -- ---------------------------------------------------------------------------
  -- Paramètres physiques
  -- ---------------------------------------------------------------------------
  constant VS          : real := 100.0;  -- tension de la source (V)
  constant KE          : real := 0.3;    -- constante du moteur : e = KE * wm
  constant SEUIL_DIODE : real := 0.1;    -- la diode conduit si sa tension <= 0,1 V

  -- ---------------------------------------------------------------------------
  -- Temps (horloge du FPGA : 100 MHz, soit 10 ns par cycle)
  -- ---------------------------------------------------------------------------
  constant STEP_CYCLES      : natural := 20;   -- un pas de 200 ns = 20 cycles
  constant TICK_STEPS       : natural := 50;   -- top commun : 50 pas = 10 us
  constant PWM_PERIOD_STEPS : natural := 250;  -- MLI : 250 pas = 50 us (20 kHz)

  -- ---------------------------------------------------------------------------
  -- Matrices de BUCK_200ns.mat (nombres réels)
  -- ---------------------------------------------------------------------------
  type vec2_r  is array (0 to 1) of real;
  type vec3_r  is array (0 to 2) of real;
  type mat33_r is array (0 to 2) of vec3_r;          -- 3 lignes x 3 colonnes
  type mat32_r is array (0 to 2) of vec2_r;          -- 3 lignes x 2 colonnes
  type mode_mat33_r is array (0 to 3) of mat33_r;    -- un jeu par mode
  type mode_mat32_r is array (0 to 3) of mat32_r;
  type mode_vec3_r  is array (0 to 3) of vec3_r;
  type mode_vec2_r  is array (0 to 3) of vec2_r;
'''

FIN = r'''
  -- ---------------------------------------------------------------------------
  -- Formats en virgule fixe (choisis par l'étude outils_partie1/etude_virgule_fixe)
  --   un entier N représente N / 2^F
  -- ---------------------------------------------------------------------------
  constant F_X     : natural := 24;  -- bits après la virgule : états et e
  constant F_CA    : natural := 33;  -- bits après la virgule : coefficients d'état
  constant F_CC    : natural := 25;  -- bits après la virgule : coefficients de mesure
  constant KE_FRAC : natural := 30;  -- bits après la virgule : KE
  constant WX      : natural := 36;  -- largeur d'un état (bits, avec le signe)
  constant WC      : natural := 36;  -- largeur d'un coefficient
  constant WACC    : natural := 76;  -- largeur d'une somme de produits

  subtype etat_t is signed(WX - 1 downto 0);
  subtype coef_t is signed(WC - 1 downto 0);
  subtype acc_t  is signed(WACC - 1 downto 0);
  type coef3_t        is array (0 to 2) of coef_t;
  type coef33_t       is array (0 to 2) of coef3_t;
  type acc3_t         is array (0 to 2) of acc_t;
  type mode_coef_t    is array (0 to 3) of coef_t;
  type mode_coef3_t   is array (0 to 3) of coef3_t;
  type mode_coef33_t  is array (0 to 3) of coef33_t;
  type mode_acc_t     is array (0 to 3) of acc_t;
  type mode_acc3_t    is array (0 to 3) of acc3_t;

  -- Convertit un réel en entier signé : arrondi de x * 2^frac, sur largeur bits
  function vers_fixe(x : real; frac : natural; largeur : natural) return signed;

  -- Coefficients utilisés par buck_model.vhd (calculés dans le corps du package)
  constant DA : mode_coef33_t;  -- Ad - I         (forme delta), échelle 2^-F_CA
  constant BE : mode_coef3_t;   -- Bd(:,2)        coefficient de e, 2^-F_CA
  constant KV : mode_acc3_t;    -- Bd(:,1) * VS   constante,  2^-(F_CA+F_X)
  constant C1 : mode_coef3_t;   -- C(1,:)         tension de la diode, 2^-F_CC
  constant E1 : mode_coef_t;    -- D(1,2)         coefficient de e, 2^-F_CC
  constant K1 : mode_acc_t;     -- D(1,1) * VS    constante, 2^-(F_CC+F_X)
  constant C3 : mode_coef3_t;   -- C(3,:)         courant ia, 2^-F_CC
  constant E3 : mode_coef_t;    -- D(3,2)         coefficient de e, 2^-F_CC
  constant K3 : mode_acc_t;     -- D(3,1) * VS    constante, 2^-(F_CC+F_X)
  constant KE_Q    : signed(31 downto 0);   -- KE, échelle 2^-KE_FRAC
  constant Y_SEUIL : acc_t;                 -- SEUIL_DIODE, échelle 2^-(F_CC+F_X)
  constant X_MAX   : etat_t;                -- plus grand état : +2048
  constant X_MIN   : etat_t;                -- plus petit état : -2048

end package sim_buck_pkg;


package body sim_buck_pkg is

  -- Arrondi au plus proche de x * 2^frac. Le résultat peut dépasser 32 bits :
  -- on le construit en trois morceaux de 24 bits (les entiers VHDL sont sur 32 bits).
  function vers_fixe(x : real; frac : natural; largeur : natural) return signed is
    constant B24 : real := 2.0 ** 24;
    constant B48 : real := 2.0 ** 48;
    variable s, reste, haut, milieu, bas : real;
  begin
    s      := round(x * 2.0 ** frac);
    haut   := floor(s / B48);
    reste  := s - haut * B48;
    milieu := floor(reste / B24);
    bas    := reste - milieu * B24;
    return shift_left(to_signed(integer(haut), largeur), 48)
         + shift_left(to_signed(integer(milieu), largeur), 24)
         + to_signed(integer(bas), largeur);
  end function;

  function calc_da return mode_coef33_t is
    variable r : mode_coef33_t;
    variable a : real;
  begin
    for m in 0 to 3 loop
      for i in 0 to 2 loop
        for j in 0 to 2 loop
          a := AD(m)(i)(j);
          if i = j then
            a := a - 1.0;                      -- forme delta : Ad - I
          end if;
          r(m)(i)(j) := vers_fixe(a, F_CA, WC);
        end loop;
      end loop;
    end loop;
    return r;
  end function;

  function calc_be return mode_coef3_t is
    variable r : mode_coef3_t;
  begin
    for m in 0 to 3 loop
      for i in 0 to 2 loop
        r(m)(i) := vers_fixe(BD(m)(i)(1), F_CA, WC);
      end loop;
    end loop;
    return r;
  end function;

  function calc_kv return mode_acc3_t is
    variable r : mode_acc3_t;
  begin
    for m in 0 to 3 loop
      for i in 0 to 2 loop
        r(m)(i) := vers_fixe(BD(m)(i)(0) * VS, F_CA + F_X, WACC);
      end loop;
    end loop;
    return r;
  end function;

  function calc_c(c : mode_vec3_r) return mode_coef3_t is
    variable r : mode_coef3_t;
  begin
    for m in 0 to 3 loop
      for j in 0 to 2 loop
        r(m)(j) := vers_fixe(c(m)(j), F_CC, WC);
      end loop;
    end loop;
    return r;
  end function;

  function calc_e(d : mode_vec2_r) return mode_coef_t is
    variable r : mode_coef_t;
  begin
    for m in 0 to 3 loop
      r(m) := vers_fixe(d(m)(1), F_CC, WC);
    end loop;
    return r;
  end function;

  function calc_k(d : mode_vec2_r) return mode_acc_t is
    variable r : mode_acc_t;
  begin
    for m in 0 to 3 loop
      r(m) := vers_fixe(d(m)(0) * VS, F_CC + F_X, WACC);
    end loop;
    return r;
  end function;

  constant DA : mode_coef33_t := calc_da;
  constant BE : mode_coef3_t  := calc_be;
  constant KV : mode_acc3_t   := calc_kv;
  constant C1 : mode_coef3_t  := calc_c(C_DIODE);
  constant E1 : mode_coef_t   := calc_e(D_DIODE);
  constant K1 : mode_acc_t    := calc_k(D_DIODE);
  constant C3 : mode_coef3_t  := calc_c(C_IA);
  constant E3 : mode_coef_t   := calc_e(D_IA);
  constant K3 : mode_acc_t    := calc_k(D_IA);
  constant KE_Q    : signed(31 downto 0) := vers_fixe(KE, KE_FRAC, 32);
  constant Y_SEUIL : acc_t  := vers_fixe(SEUIL_DIODE, F_CC + F_X, WACC);
  constant X_MAX   : etat_t := (WX - 1 => '0', others => '1');
  constant X_MIN   : etat_t := (WX - 1 => '1', others => '0');

end package body sim_buck_pkg;
'''


def r(v):
    s = repr(float(v))                    # 17 chiffres : relu exactement à l'identique
    if 'e' in s or 'E' in s:
        mant, exp = s.lower().split('e')
        if '.' not in mant:
            mant += '.0'
        s = f'{mant}e{int(exp)}'
    elif '.' not in s:
        s += '.0'
    return s


def ecrit_vhdl_lisible(chemin, ts=200e-9):
    aj, bj, cj, dj = buck_discret(ts)
    L = [ENTETE]
    a = L.append
    noms = ['S ouvert, D bloquée', 'S ouvert, D passante', 'S fermé, D bloquée', 'S fermé, D passante']

    def bloc(titre, nom, typ, rows, fmt):
        a(f'  -- {titre}')
        a(f'  constant {nom} : {typ} := (')
        for m in range(4):
            fin = ',' if m < 3 else ''
            a(f'    {m} => {fmt(rows(m))}{fin}   -- {noms[m]}')
        a('  );')
        a('')

    mat = lambda M: '(' + ', '.join('(' + ', '.join(r(v) for v in row) + ')' for row in M) + ')'
    vec = lambda v: '(' + ', '.join(r(x) for x in v) + ')'
    bloc('Ad : lignes 3m+1 à 3m+3 de Aj', 'AD', 'mode_mat33_r', lambda m: aj[3*m:3*m+3], mat)
    bloc('Bd : colonne 0 = Vs, colonne 1 = e (lignes de Bj)', 'BD', 'mode_mat32_r', lambda m: bj[3*m:3*m+3], mat)
    bloc('C, ligne 1 : tension de la diode (Cj)', 'C_DIODE', 'mode_vec3_r', lambda m: cj[3*m], vec)
    bloc('D, ligne 1 : tension de la diode (Dj), colonnes Vs et e', 'D_DIODE', 'mode_vec2_r', lambda m: dj[3*m], vec)
    bloc('C, ligne 3 : courant ia (Cj)', 'C_IA', 'mode_vec3_r', lambda m: cj[3*m+2], vec)
    bloc('D, ligne 3 : courant ia (Dj), colonnes Vs et e', 'D_IA', 'mode_vec2_r', lambda m: dj[3*m+2], vec)
    L.append(FIN)
    open(chemin, 'w', encoding='latin-1').write('\n'.join(L))
