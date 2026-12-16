-- =============================================================================
-- sim_buck_pkg.vhd : coefficients du modèle du buck pour le FPGA (partie 1.1)
-- VERSION D'ÉTUDE, NOMS EXPLICITES (va avec Non_opti/buck_model.vhd et
-- Non_opti/sim_core.vhd ; ne se combine pas avec les fichiers de PIPELINE)
--
-- 1) Les matrices discrètes (Tustin, pas de 200 ns) sont recopiées telles que
--    Matrix_GEN.m les produit dans BUCK_200ns.mat : un jeu par mode.
--        mode = 2 x MOSFET + diode
--        0 : MOSFET ouvert, diode bloquée   (conduction discontinue)
--        1 : MOSFET ouvert, diode passante  (roue libre)
--        2 : MOSFET fermé,  diode bloquée   (alimentation)
--        3 : MOSFET fermé,  diode passante  (impossible en pratique, généré quand même)
--    État x = [-iL ; vC ; ia] (convention de Simulink), entrées u = [Vs ; e]
--    Mesures utilisées : ligne 1 de C et D (tension de la diode)
--                        ligne 3 de C et D (courant ia)
--
-- 2) Le bas du fichier convertit ces nombres en entiers (virgule fixe) au moment
--    de la compilation : rien n'est à convertir à la main.
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

package sim_buck_pkg is

  -- ---------------------------------------------------------------------------
  -- Paramètres physiques
  -- ---------------------------------------------------------------------------
  constant TENSION_SOURCE_V : real := 100.0;  -- Vs (V)
  constant CONSTANTE_FCEM   : real := 0.3;    -- ke : e = ke * wm (V.s/rad)
  constant SEUIL_DIODE_V    : real := 0.1;    -- la diode conduit si sa tension <= 0,1 V

  -- ---------------------------------------------------------------------------
  -- Temps (horloge du FPGA : 100 MHz, soit 10 ns par cycle)
  -- ---------------------------------------------------------------------------
  constant CYCLES_PAR_PAS      : natural := 20;   -- un pas de 200 ns = 20 cycles
  constant PAS_PAR_TOP         : natural := 50;   -- top commun : 50 pas = 10 us
  constant PAS_PAR_PERIODE_MLI : natural := 250;  -- MLI : 250 pas = 50 us (20 kHz)
  -- ancien nom, gardé parce que pwm_gen.vhd (non modifié) l'utilise
  constant PWM_PERIOD_STEPS    : natural := PAS_PAR_PERIODE_MLI;

  -- ---------------------------------------------------------------------------
  -- Matrices de BUCK_200ns.mat (nombres réels)
  -- ---------------------------------------------------------------------------
  type vec2_reel_t      is array (0 to 1) of real;
  type vec3_reel_t      is array (0 to 2) of real;
  type mat33_reel_t     is array (0 to 2) of vec3_reel_t;    -- 3 lignes x 3 colonnes
  type mat32_reel_t     is array (0 to 2) of vec2_reel_t;    -- 3 lignes x 2 colonnes
  type mat33_par_mode_t is array (0 to 3) of mat33_reel_t;   -- un jeu par mode
  type mat32_par_mode_t is array (0 to 3) of mat32_reel_t;
  type vec3_par_mode_t  is array (0 to 3) of vec3_reel_t;
  type vec2_par_mode_t  is array (0 to 3) of vec2_reel_t;

  -- Ad : matrice d'état discrète (lignes 3m+1 à 3m+3 de Aj)
  constant AD_REEL : mat33_par_mode_t := (
    0 => ((-0.9960079840322017, 3.99201593611567e-6, -1.3306691019253554e-10), (-1.3306719787052258e-7, 0.9999999839939513, -6.666652200646032e-5), (-3.168259766488947e-11, 0.000476189442903288, 0.9999956603268769)),   -- S ouvert, D bloquée
    1 => ((0.9999979333354714, 0.0019999979174625065, -6.666645312222775e-8), (-6.666659724875021e-5, 0.9999999174604219, -6.666651978868081e-5), (-1.5872965029101843e-8, 0.00047618942706200573, 0.9999956603268774)),   -- S ouvert, D passante
    2 => ((0.9999979333354714, 0.0019999979174625065, -6.666645312222775e-8), (-6.666659724875021e-5, 0.9999999174604219, -6.666651978868081e-5), (-1.5872965029101843e-8, 0.00047618942706200573, 0.9999956603268774)),   -- S fermé, D bloquée
    3 => ((0.9999989333339028, 0.00199999891746093, -6.666648645543645e-8), (-6.666663058203097e-5, 0.9999999174603884, -6.666651978867968e-5), (-1.5872972965580105e-8, 0.0004761894270619978, 0.9999956603268774))   -- S fermé, D passante
  );

  -- Bd : matrice d'entrée discrète, colonne 0 = Vs, colonne 1 = e (lignes de Bj)
  constant BD_REEL : mat32_par_mode_t := (
    0 => ((-1.9960079838991342e-6, 3.168259766488941e-14), (6.653359893526118e-11, 1.5872981430109596e-8), (1.5841298832444708e-14, -0.0004761894429349706)),   -- S ouvert, D bloquée
    1 => ((-1.9999979313354732e-12, 1.587296502910184e-11), (6.666659718208361e-17, 1.5872980902066854e-8), (1.5872965013228878e-20, -0.00047618944293497073)),   -- S ouvert, D passante
    2 => ((-0.0019999979313354735, 1.587296502910184e-11), (6.666659718208361e-8, 1.5872980902066854e-8), (1.5872965013228878e-11, -0.00047618944293497073)),   -- S fermé, D bloquée
    3 => ((-0.0009999994666669513, 1.5872972965580103e-11), (3.333331529101548e-8, 1.5872980902066586e-8), (7.936486482790053e-12, -0.00047618944293497073))   -- S fermé, D passante
  );

  -- C, ligne 1 : tension de la diode (Cj), colonnes -iL, vC, ia
  constant C_TENSION_DIODE_REEL : vec3_par_mode_t := (
    0 => (998.0039919495672, 0.9980039840289175, -3.3266727548133884e-5),   -- S ouvert, D bloquée
    1 => (0.0009999989656677367, 9.999989577312544e-7, -3.3333226527780655e-11),   -- S ouvert, D passante
    2 => (0.0009999989656677367, 9.999989577312544e-7, -3.3333226527780655e-11),   -- S fermé, D bloquée
    3 => (0.0004999997333334756, 4.999997293652323e-7, -1.666662161385911e-11)   -- S fermé, D passante
  );

  -- D, ligne 1 : tension de la diode (Dj), colonnes Vs et e
  constant D_TENSION_DIODE_REEL : vec2_par_mode_t := (
    0 => (0.0009980040252164368, 7.920649416222353e-9),   -- S ouvert, D bloquée
    1 => (9.999989990010354e-10, 7.936482506614439e-15),   -- S ouvert, D passante
    2 => (0.9999989990010354, 7.936482506614439e-15),   -- S fermé, D bloquée
    3 => (0.49999975000013336, 3.968243241395026e-15)   -- S fermé, D passante
  );

  -- C, ligne 3 : courant ia (Cj), colonnes -iL, vC, ia
  constant C_IA_REEL : vec3_par_mode_t := (
    0 => (-1.584129883244471e-11, 0.000238094721451644, 0.9999978301634385),   -- S ouvert, D bloquée
    1 => (-7.93648251455092e-9, 0.00023809471353100287, 0.9999978301634387),   -- S ouvert, D passante
    2 => (-7.93648251455092e-9, 0.00023809471353100287, 0.9999978301634387),   -- S fermé, D bloquée
    3 => (-7.936486482790051e-9, 0.00023809471353099885, 0.9999978301634387)   -- S fermé, D passante
  );

  -- D, ligne 3 : courant ia (Dj), colonnes Vs et e
  constant D_IA_REEL : vec2_par_mode_t := (
    0 => (7.920649416222354e-15, -0.0002380947214674853),   -- S ouvert, D bloquée
    1 => (7.936482506614439e-21, -0.00023809472146748536),   -- S ouvert, D passante
    2 => (7.936482506614439e-12, -0.00023809472146748536),   -- S fermé, D bloquée
    3 => (3.968243241395027e-12, -0.00023809472146748536)   -- S fermé, D passante
  );

  -- ---------------------------------------------------------------------------
  -- Formats en virgule fixe (choisis par l'étude outils_partie1/etude_virgule_fixe)
  --   un entier N représente N / 2^(bits après la virgule)
  -- ---------------------------------------------------------------------------
  constant BITS_FRAC_ETAT        : natural := 24;  -- états et e
  constant BITS_FRAC_COEF_ETAT   : natural := 33;  -- coefficients de mise à jour des états
  constant BITS_FRAC_COEF_MESURE : natural := 25;  -- coefficients de mesure (diode, ia)
  constant BITS_FRAC_KE          : natural := 30;  -- constante ke
  constant LARGEUR_ETAT          : natural := 36;  -- bits d'un état (avec le signe)
  constant LARGEUR_COEF          : natural := 36;  -- bits d'un coefficient
  constant LARGEUR_SOMME         : natural := 76;  -- bits d'une somme de produits

  subtype etat_fixe_t  is signed(LARGEUR_ETAT - 1 downto 0);
  subtype coef_fixe_t  is signed(LARGEUR_COEF - 1 downto 0);
  subtype somme_fixe_t is signed(LARGEUR_SOMME - 1 downto 0);
  type coefs3_t             is array (0 to 2) of coef_fixe_t;   -- une ligne de 3 coefficients
  type coefs33_t            is array (0 to 2) of coefs3_t;      -- une matrice 3 x 3
  type sommes3_t            is array (0 to 2) of somme_fixe_t;
  type coef_par_mode_t      is array (0 to 3) of coef_fixe_t;   -- tableau(mode)
  type coefs3_par_mode_t    is array (0 to 3) of coefs3_t;
  type coefs33_par_mode_t   is array (0 to 3) of coefs33_t;
  type somme_par_mode_t     is array (0 to 3) of somme_fixe_t;
  type sommes3_par_mode_t   is array (0 to 3) of sommes3_t;

  -- Convertit un réel en entier signé : arrondi de x * 2^bits_frac, sur largeur bits
  function vers_fixe(x : real; bits_frac : natural; largeur : natural) return signed;

  -- Coefficients utilisés par buck_model.vhd (calculés dans le corps du package)
  --   passe d'essai : tension de la diode = C(1,:).x + D(1,1).Vs + D(1,2).e
  constant COEF_ETAT_TENSION_DIODE : coefs3_par_mode_t;   -- C(1,:),      2^-25
  constant COEF_FCEM_TENSION_DIODE : coef_par_mode_t;     -- D(1,2),      2^-25
  constant CST_TENSION_DIODE       : somme_par_mode_t;    -- D(1,1) x Vs, 2^-49
  --   mise à jour des états (forme delta) : variation = (Ad - I).x + Bd(:,1).Vs + Bd(:,2).e
  constant COEF_ETAT_VARIATION     : coefs33_par_mode_t;  -- Ad - I,       2^-33
  constant COEF_FCEM_VARIATION     : coefs3_par_mode_t;   -- Bd(:,2),      2^-33
  constant CST_VARIATION           : sommes3_par_mode_t;  -- Bd(:,1) x Vs, 2^-57
  --   mesure : ia = C(3,:).x + D(3,1).Vs + D(3,2).e
  constant COEF_ETAT_IA            : coefs3_par_mode_t;   -- C(3,:),      2^-25
  constant COEF_FCEM_IA            : coef_par_mode_t;     -- D(3,2),      2^-25
  constant CST_IA                  : somme_par_mode_t;    -- D(3,1) x Vs, 2^-49
  --   divers
  constant CONSTANTE_FCEM_FIXE     : signed(31 downto 0); -- ke,          2^-30
  constant SEUIL_DIODE_FIXE        : somme_fixe_t;        -- 0,1 V,       2^-49
  constant ETAT_MAX                : etat_fixe_t;         -- plus grand état : +2048
  constant ETAT_MIN                : etat_fixe_t;         -- plus petit état : -2048

end package sim_buck_pkg;


package body sim_buck_pkg is

  -- Arrondi au plus proche de x * 2^bits_frac. Le résultat peut dépasser 32 bits :
  -- on le construit en trois morceaux de 24 bits (les entiers VHDL sont sur 32 bits).
  function vers_fixe(x : real; bits_frac : natural; largeur : natural) return signed is
    constant DEUX_PUISS_24 : real := 2.0 ** 24;
    constant DEUX_PUISS_48 : real := 2.0 ** 48;
    variable entier, reste, haut, milieu, bas : real;
  begin
    entier := round(x * 2.0 ** bits_frac);
    haut   := floor(entier / DEUX_PUISS_48);
    reste  := entier - haut * DEUX_PUISS_48;
    milieu := floor(reste / DEUX_PUISS_24);
    bas    := reste - milieu * DEUX_PUISS_24;
    return shift_left(to_signed(integer(haut), largeur), 48)
         + shift_left(to_signed(integer(milieu), largeur), 24)
         + to_signed(integer(bas), largeur);
  end function;

  -- Ad - I en virgule fixe (forme delta : on retire 1 sur la diagonale)
  function calc_coef_etat_variation return coefs33_par_mode_t is
    variable resultat : coefs33_par_mode_t;
    variable valeur   : real;
  begin
    for mode in 0 to 3 loop
      for ligne in 0 to 2 loop
        for colonne in 0 to 2 loop
          valeur := AD_REEL(mode)(ligne)(colonne);
          if ligne = colonne then
            valeur := valeur - 1.0;
          end if;
          resultat(mode)(ligne)(colonne) := vers_fixe(valeur, BITS_FRAC_COEF_ETAT, LARGEUR_COEF);
        end loop;
      end loop;
    end loop;
    return resultat;
  end function;

  -- Bd(:,2) : coefficient de e dans chaque ligne d'état
  function calc_coef_fcem_variation return coefs3_par_mode_t is
    variable resultat : coefs3_par_mode_t;
  begin
    for mode in 0 to 3 loop
      for ligne in 0 to 2 loop
        resultat(mode)(ligne) := vers_fixe(BD_REEL(mode)(ligne)(1), BITS_FRAC_COEF_ETAT, LARGEUR_COEF);
      end loop;
    end loop;
    return resultat;
  end function;

  -- Bd(:,1) x Vs : Vs est constant, donc son terme devient une constante
  function calc_cst_variation return sommes3_par_mode_t is
    variable resultat : sommes3_par_mode_t;
  begin
    for mode in 0 to 3 loop
      for ligne in 0 to 2 loop
        resultat(mode)(ligne) := vers_fixe(BD_REEL(mode)(ligne)(0) * TENSION_SOURCE_V,
                                           BITS_FRAC_COEF_ETAT + BITS_FRAC_ETAT, LARGEUR_SOMME);
      end loop;
    end loop;
    return resultat;
  end function;

  -- une ligne de C (coefficients des 3 états) en virgule fixe
  function calc_coef_etat_mesure(c : vec3_par_mode_t) return coefs3_par_mode_t is
    variable resultat : coefs3_par_mode_t;
  begin
    for mode in 0 to 3 loop
      for colonne in 0 to 2 loop
        resultat(mode)(colonne) := vers_fixe(c(mode)(colonne), BITS_FRAC_COEF_MESURE, LARGEUR_COEF);
      end loop;
    end loop;
    return resultat;
  end function;

  -- D(:,2) : coefficient de e dans une mesure
  function calc_coef_fcem_mesure(d : vec2_par_mode_t) return coef_par_mode_t is
    variable resultat : coef_par_mode_t;
  begin
    for mode in 0 to 3 loop
      resultat(mode) := vers_fixe(d(mode)(1), BITS_FRAC_COEF_MESURE, LARGEUR_COEF);
    end loop;
    return resultat;
  end function;

  -- D(:,1) x Vs : constante d'une mesure
  function calc_cst_mesure(d : vec2_par_mode_t) return somme_par_mode_t is
    variable resultat : somme_par_mode_t;
  begin
    for mode in 0 to 3 loop
      resultat(mode) := vers_fixe(d(mode)(0) * TENSION_SOURCE_V,
                                  BITS_FRAC_COEF_MESURE + BITS_FRAC_ETAT, LARGEUR_SOMME);
    end loop;
    return resultat;
  end function;

  constant COEF_ETAT_TENSION_DIODE : coefs3_par_mode_t  := calc_coef_etat_mesure(C_TENSION_DIODE_REEL);
  constant COEF_FCEM_TENSION_DIODE : coef_par_mode_t    := calc_coef_fcem_mesure(D_TENSION_DIODE_REEL);
  constant CST_TENSION_DIODE       : somme_par_mode_t   := calc_cst_mesure(D_TENSION_DIODE_REEL);
  constant COEF_ETAT_VARIATION     : coefs33_par_mode_t := calc_coef_etat_variation;
  constant COEF_FCEM_VARIATION     : coefs3_par_mode_t  := calc_coef_fcem_variation;
  constant CST_VARIATION           : sommes3_par_mode_t := calc_cst_variation;
  constant COEF_ETAT_IA            : coefs3_par_mode_t  := calc_coef_etat_mesure(C_IA_REEL);
  constant COEF_FCEM_IA            : coef_par_mode_t    := calc_coef_fcem_mesure(D_IA_REEL);
  constant CST_IA                  : somme_par_mode_t   := calc_cst_mesure(D_IA_REEL);
  constant CONSTANTE_FCEM_FIXE     : signed(31 downto 0) := vers_fixe(CONSTANTE_FCEM, BITS_FRAC_KE, 32);
  constant SEUIL_DIODE_FIXE        : somme_fixe_t := vers_fixe(SEUIL_DIODE_V,
                                       BITS_FRAC_COEF_MESURE + BITS_FRAC_ETAT, LARGEUR_SOMME);
  constant ETAT_MAX                : etat_fixe_t := (LARGEUR_ETAT - 1 => '0', others => '1');
  constant ETAT_MIN                : etat_fixe_t := (LARGEUR_ETAT - 1 => '1', others => '0');

end package body sim_buck_pkg;
