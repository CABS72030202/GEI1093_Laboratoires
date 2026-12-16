-- =============================================================================
-- buck_model.vhd : modèle du convertisseur abaisseur (partie 1.1)
-- VERSION PARALLÈLE, NOMS EXPLICITES
-- Va avec Non_opti/sim_buck_pkg.vhd et Non_opti/sim_core.vhd (mêmes noms).
--
-- Même algorithme que la version sans optimisation (Non_opti), mais découpé
-- en étapes séparées par des registres pour tenir 10 ns par cycle :
--   phase 1 : tension de la diode avec son ANCIEN état (4 multiplicateurs)
--             la diode conduit si cette tension <= 0,1 V
--   phase 2 : avec le BON mode, les 4 calculs EN MÊME TEMPS (16 multiplicateurs)
--             variations des 3 états (forme delta) et ia mesuré
--
-- Chaque produit scalaire prend 4 cycles :
--   multiplication -> 2e registre (dans les DSP) -> 2 sommes partielles -> somme
--
--   etape  0  attente de debut_pas ; opérandes et coefficients de la diode mémorisés
--          1  phase 1 : produits
--          2  phase 1 : produits, 2e registre
--          3  phase 1 : sommes partielles
--          4  phase 1 : tension de la diode
--          5  décision de la diode, coefficients des 4 lignes mémorisés
--          6  phase 2 : produits (16 en parallèle)
--          7  phase 2 : produits, 2e registre
--          8  phase 2 : sommes partielles
--          9  phase 2 : résultats des 4 lignes
--         10  mise à jour des états, fin du pas
-- Le pas dure 11 cycles sur les 20 disponibles (200 ns à 100 MHz).
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.sim_buck_pkg.all;

entity buck_model is
  port (
    clk                 : in  std_logic;     -- horloge 100 MHz
    reinit              : in  std_logic;     -- réinitialisation synchrone (actif à 1)
    effacer_etats       : in  std_logic;     -- remet le circuit à zéro (hors calcul)
    debut_pas           : in  std_logic;     -- impulsion : calculer un pas de 200 ns
    mosfet_in           : in  std_logic;     -- état du MOSFET pour ce pas (1 = fermé, MLI)
    fcem_in             : in  etat_fixe_t;   -- f.c.é.m. e = ke.wm, échelle 2^-24
    moins_il_out        : out etat_fixe_t;   -- -iL après le pas
    vc_out              : out etat_fixe_t;   -- vC  après le pas
    ia_etat_out         : out etat_fixe_t;   -- ia  après le pas (variable d'état)
    moins_il_debut_out  : out etat_fixe_t;   -- -iL au début du pas (cohérent avec ia mesuré)
    vc_debut_out        : out etat_fixe_t;   -- vC  au début du pas
    ia_mesure_out       : out somme_fixe_t;  -- ia mesuré (C3.x + D3.u), échelle 2^-49
    diode_out           : out std_logic;     -- état de la diode (1 = conduit)
    fin_pas             : out std_logic      -- impulsion : le pas est terminé
  );
end entity buck_model;

architecture rtl of buck_model is

  -- position de chaque grandeur dans le vecteur d'état et les opérandes
  constant I_MOINS_IL : natural := 0;
  constant I_VC       : natural := 1;
  constant I_IA       : natural := 2;
  constant I_FCEM     : natural := 3;   -- 4e opérande : la f.c.é.m. e
  -- numéro des lignes de la phase 2 : 0 à 2 = variations des états, 3 = ia
  constant LIGNE_IA   : natural := 3;

  type vecteur_etat_t is array (0 to 2) of etat_fixe_t;   -- [ -iL ; vC ; ia ]
  type operandes_t    is array (0 to 3) of etat_fixe_t;   -- [ -iL ; vC ; ia ; e ]
  type coefs_t        is array (0 to 3) of coef_fixe_t;   -- un coefficient par opérande
  type produits_t     is array (0 to 3) of signed(2*LARGEUR_ETAT - 1 downto 0);
  type coefs_lignes_t    is array (0 to 3) of coefs_t;       -- 4 lignes
  type produits_lignes_t is array (0 to 3) of produits_t;
  type sommes_lignes_t   is array (0 to 3) of somme_fixe_t;

  -- mémoire du circuit (conservée d'un pas à l'autre)
  signal etat           : vecteur_etat_t := (others => (others => '0'));
  signal etat_debut     : vecteur_etat_t := (others => (others => '0'));
  signal diode_conduit  : std_logic := '0';
  signal ia_mesure      : somme_fixe_t := (others => '0');

  -- déroulement d'un pas
  signal etape          : natural range 0 to 10 := 0;
  signal mosfet_pas     : std_logic := '0';     -- MOSFET figé pour ce pas
  signal diode_nouvelle : std_logic := '0';     -- état de la diode décidé pendant ce pas
  signal operandes      : operandes_t := (others => (others => '0'));
  signal fin_pas_i      : std_logic := '0';

  -- phase 1 : tension de la diode (4 multiplicateurs)
  signal coefs_diode          : coefs_t      := (others => (others => '0'));
  signal cst_diode            : somme_fixe_t := (others => '0');
  signal produits_diode       : produits_t   := (others => (others => '0'));
  signal produits_diode_2     : produits_t   := (others => (others => '0'));
  signal somme_diode_01       : somme_fixe_t := (others => '0');   -- termes 0 et 1
  signal somme_diode_23       : somme_fixe_t := (others => '0');   -- termes 2, 3 et constante
  signal tension_diode        : somme_fixe_t := (others => '0');

  -- phase 2 : 3 lignes d'état + ia (16 multiplicateurs)
  signal coefs_lignes         : coefs_lignes_t    := (others => (others => (others => '0')));
  signal csts_lignes          : sommes_lignes_t   := (others => (others => '0'));
  signal produits_lignes      : produits_lignes_t := (others => (others => (others => '0')));
  signal produits_lignes_2    : produits_lignes_t := (others => (others => (others => '0')));
  signal sommes_lignes_01     : sommes_lignes_t   := (others => (others => '0'));
  signal sommes_lignes_23     : sommes_lignes_t   := (others => (others => '0'));
  signal resultats_lignes     : sommes_lignes_t   := (others => (others => '0'));

  -- division par 2^nb_bits, arrondie au plus proche : (a + 2^(nb_bits-1)) >> nb_bits
  function arrondi(valeur : somme_fixe_t; nb_bits : natural) return somme_fixe_t is
  begin
    return shift_right(valeur + shift_left(to_signed(1, LARGEUR_SOMME), nb_bits - 1), nb_bits);
  end function;

  -- nouvel état = état + variation (ramenée de 2^-57 à 2^-24), borné à +/-2048
  function nouvel_etat_sature(ancien : etat_fixe_t; variation : somme_fixe_t) return etat_fixe_t is
    variable resultat : somme_fixe_t;
  begin
    resultat := resize(ancien, LARGEUR_SOMME) + arrondi(variation, BITS_FRAC_COEF_ETAT);
    if resultat > resize(ETAT_MAX, LARGEUR_SOMME) then
      return ETAT_MAX;
    elsif resultat < resize(ETAT_MIN, LARGEUR_SOMME) then
      return ETAT_MIN;
    else
      return resize(resultat, LARGEUR_ETAT);
    end if;
  end function;

  -- numéro du mode : 2 x MOSFET + diode (0 à 3)
  function numero_mode(mosfet, diode : std_logic) return natural is
    variable mode : natural range 0 to 3 := 0;
  begin
    if mosfet = '1' then mode := 2; end if;
    if diode  = '1' then mode := mode + 1; end if;
    return mode;
  end function;

  -- coefficients de la ligne demandée (0..2 : variations des états, 3 : ia)
  function coefs_ligne(mode : natural; ligne : natural) return coefs_t is
  begin
    if ligne < LIGNE_IA then
      return (COEF_ETAT_VARIATION(mode)(ligne)(I_MOINS_IL),
              COEF_ETAT_VARIATION(mode)(ligne)(I_VC),
              COEF_ETAT_VARIATION(mode)(ligne)(I_IA),
              COEF_FCEM_VARIATION(mode)(ligne));
    else
      return (COEF_ETAT_IA(mode)(I_MOINS_IL),
              COEF_ETAT_IA(mode)(I_VC),
              COEF_ETAT_IA(mode)(I_IA),
              COEF_FCEM_IA(mode));
    end if;
  end function;

  -- constante de la ligne demandée
  function cst_ligne(mode : natural; ligne : natural) return somme_fixe_t is
  begin
    if ligne < LIGNE_IA then
      return CST_VARIATION(mode)(ligne);
    else
      return CST_IA(mode);
    end if;
  end function;

begin

  calcul_du_pas : process (clk)
    variable mode         : natural range 0 to 3;
    variable diode_decide : std_logic;
  begin
    if rising_edge(clk) then
      fin_pas_i <= '0';

      -- ---- phase 1 : tension de la diode (les registres avancent à chaque cycle) ----
      for i in 0 to 3 loop
        produits_diode(i)   <= coefs_diode(i) * operandes(i);
        produits_diode_2(i) <= produits_diode(i);
      end loop;
      somme_diode_01 <= resize(produits_diode_2(0), LARGEUR_SOMME)
                      + resize(produits_diode_2(1), LARGEUR_SOMME);
      somme_diode_23 <= resize(produits_diode_2(2), LARGEUR_SOMME)
                      + resize(produits_diode_2(3), LARGEUR_SOMME) + cst_diode;
      tension_diode  <= somme_diode_01 + somme_diode_23;

      -- ---- phase 2 : les 4 lignes en parallèle ----
      for ligne in 0 to 3 loop
        for i in 0 to 3 loop
          produits_lignes(ligne)(i)   <= coefs_lignes(ligne)(i) * operandes(i);
          produits_lignes_2(ligne)(i) <= produits_lignes(ligne)(i);
        end loop;
        sommes_lignes_01(ligne) <= resize(produits_lignes_2(ligne)(0), LARGEUR_SOMME)
                                 + resize(produits_lignes_2(ligne)(1), LARGEUR_SOMME);
        sommes_lignes_23(ligne) <= resize(produits_lignes_2(ligne)(2), LARGEUR_SOMME)
                                 + resize(produits_lignes_2(ligne)(3), LARGEUR_SOMME)
                                 + csts_lignes(ligne);
        resultats_lignes(ligne) <= sommes_lignes_01(ligne) + sommes_lignes_23(ligne);
      end loop;

      -- ---- déroulement du pas : une étape par cycle ----
      if etape /= 0 and etape /= 10 then
        etape <= etape + 1;
      end if;

      case etape is
        when 0 =>                                   -- attente d'un nouveau pas
          if debut_pas = '1' then
            mosfet_pas <= mosfet_in;
            operandes  <= (etat(I_MOINS_IL), etat(I_VC), etat(I_IA), fcem_in);
            -- passe d'essai : mode avec l'ANCIEN état de la diode
            mode        := numero_mode(mosfet_in, diode_conduit);
            coefs_diode <= (COEF_ETAT_TENSION_DIODE(mode)(I_MOINS_IL),
                            COEF_ETAT_TENSION_DIODE(mode)(I_VC),
                            COEF_ETAT_TENSION_DIODE(mode)(I_IA),
                            COEF_FCEM_TENSION_DIODE(mode));
            cst_diode   <= CST_TENSION_DIODE(mode);
            etape       <= 1;
          elsif effacer_etats = '1' then
            etat          <= (others => (others => '0'));
            etat_debut    <= (others => (others => '0'));
            diode_conduit <= '0';
            ia_mesure     <= (others => '0');
          end if;

        when 5 =>                                   -- tension de la diode disponible
          if tension_diode <= SEUIL_DIODE_FIXE then
            diode_decide := '1';
          else
            diode_decide := '0';
          end if;
          diode_nouvelle <= diode_decide;
          mode := numero_mode(mosfet_pas, diode_decide);   -- le bon mode
          for ligne in 0 to 3 loop
            coefs_lignes(ligne) <= coefs_ligne(mode, ligne);
            csts_lignes(ligne)  <= cst_ligne(mode, ligne);
          end loop;

        when 10 =>                                  -- résultats disponibles
          ia_mesure  <= resultats_lignes(LIGNE_IA);
          etat_debut <= etat;
          for i in 0 to 2 loop
            etat(i) <= nouvel_etat_sature(etat(i), resultats_lignes(i));
          end loop;
          diode_conduit <= diode_nouvelle;
          fin_pas_i     <= '1';
          etape         <= 0;

        when others =>
          null;
      end case;

      if reinit = '1' then
        etape         <= 0;
        etat          <= (others => (others => '0'));
        etat_debut    <= (others => (others => '0'));
        diode_conduit <= '0';
        ia_mesure     <= (others => '0');
        fin_pas_i     <= '0';
      end if;
    end if;
  end process;

  moins_il_out       <= etat(I_MOINS_IL);
  vc_out             <= etat(I_VC);
  ia_etat_out        <= etat(I_IA);
  
  moins_il_debut_out <= etat_debut(I_MOINS_IL);
  vc_debut_out       <= etat_debut(I_VC);
  ia_mesure_out      <= ia_mesure;
  diode_out          <= diode_conduit;
  fin_pas            <= fin_pas_i;

end architecture rtl;
