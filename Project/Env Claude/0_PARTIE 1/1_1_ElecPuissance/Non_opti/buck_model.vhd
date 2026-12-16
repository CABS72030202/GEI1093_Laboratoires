-- =============================================================================
-- buck_model.vhd : modèle du convertisseur abaisseur (partie 1.1)
-- VERSION SANS OPTIMISATION, NOMS EXPLICITES (version d'étude)
--
-- But : comprendre l'algorithme de base avant les versions optimisées.
-- Tout le pas de 200 ns est calculé en UN SEUL cycle d'horloge, dans l'ordre
-- de la MATLAB Function du modèle Simulink fourni. Les ports et les variables
-- portent des noms physiques. Va avec Non_opti/sim_buck_pkg.vhd et
-- Non_opti/sim_core.vhd (noms explicites eux aussi).
--
-- Rappel du modèle (encadrés bleu + rouge du schéma de l'énoncé) :
--   état       = [ -iL ; vC ; ia ]   (iL est stocké avec un signe moins)
--   entrées    = [ Vs ; e ]          (Vs = 100 V est intégré aux constantes)
--   interrupteurs : MOSFET (commandé par la MLI) et diode (décidée ici)
--   mode       = 2 x MOSFET + diode  (0 à 3 : un jeu de matrices par mode)
--
-- Algorithme d'un pas :
--   1) passe d'essai : tension de la diode avec son ANCIEN état
--   2) décision      : la diode conduit si sa tension <= 0,1 V
--   3) avec le BON mode :
--        nouvel état = état + (Ad - I).état + Bd1.Vs + Bd2.e   (forme delta)
--        ia mesuré   = C3.état + D31.Vs + D32.e
--
-- Chaque calcul est un produit scalaire de 4 termes :
--   c_mIL.(-iL) + c_vC.vC + c_ia.ia + c_e.e + constante
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.sim_buck_pkg.all;

entity buck_model is
  port (
    clk                 : in  std_logic;  -- horloge 100 MHz
    reinit              : in  std_logic;  -- réinitialisation synchrone (actif à 1)
    effacer_etats       : in  std_logic;  -- remet le circuit à zéro (hors calcul)
    debut_pas           : in  std_logic;  -- impulsion : calculer un pas de 200 ns
    mosfet_in           : in  std_logic;  -- état du MOSFET pour ce pas (1 = fermé, MLI)
    fcem_in             : in  etat_fixe_t;     -- f.c.é.m. e = ke.wm, échelle 2^-24
    moins_il_out        : out etat_fixe_t;     -- -iL après le pas
    vc_out              : out etat_fixe_t;     -- vC  après le pas
    ia_etat_out         : out etat_fixe_t;     -- ia  après le pas (variable d'état)
    moins_il_debut_out  : out etat_fixe_t;     -- -iL au début du pas (cohérent avec ia mesuré)
    vc_debut_out        : out etat_fixe_t;     -- vC  au début du pas
    ia_mesure_out       : out somme_fixe_t;      -- ia mesuré (C3.x + D3.u), échelle 2^-49
    diode_out           : out std_logic;  -- état de la diode (1 = conduit)
    fin_pas             : out std_logic   -- impulsion : le pas est terminé
  );
end entity buck_model;

architecture rtl of buck_model is

  -- position de chaque grandeur dans le vecteur d'état et les opérandes
  constant I_MOINS_IL : natural := 0;
  constant I_VC       : natural := 1;
  constant I_IA       : natural := 2;
  constant I_FCEM     : natural := 3;   -- 4e opérande : la f.c.é.m. e

  type vecteur_etat_t is array (0 to 2) of etat_fixe_t;   -- [ -iL ; vC ; ia ]
  type operandes_t    is array (0 to 3) of etat_fixe_t;   -- [ -iL ; vC ; ia ; e ]
  type coefs_t        is array (0 to 3) of coef_fixe_t;   -- un coefficient par opérande

  -- mémoire du circuit (conservée d'un pas à l'autre)
  signal etat           : vecteur_etat_t := (others => (others => '0'));
  signal etat_debut     : vecteur_etat_t := (others => (others => '0'));
  signal diode_conduit  : std_logic := '0';
  signal ia_mesure      : somme_fixe_t := (others => '0');
  signal fin_pas_i      : std_logic := '0';

  -- ---------------------------------------------------------------------------
  -- Produit scalaire : somme des coef(i) x operande(i), plus la constante.
  -- Les produits sont exacts (72 bits) et la somme se fait sur 76 bits.
  -- ---------------------------------------------------------------------------
  function produit_scalaire(coef : coefs_t; operande : operandes_t;
                            constante : somme_fixe_t) return somme_fixe_t is
    variable somme : somme_fixe_t := constante;
  begin
    for i in 0 to 3 loop
      somme := somme + resize(coef(i) * operande(i), LARGEUR_SOMME);
    end loop;
    return somme;
  end function;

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

begin

  calcul_du_pas : process (clk)
    variable operandes          : operandes_t;
    variable mode               : natural range 0 to 3;
    variable tension_diode      : somme_fixe_t;       -- tension de la diode (passe d'essai)
    variable diode_nouvelle     : std_logic;   -- état décidé pour ce pas
    variable variation_etat     : somme_fixe_t;       -- (Ad - I).x + Bd.u pour une ligne
  begin
    if rising_edge(clk) then
      fin_pas_i <= '0';

      if debut_pas = '1' then
        -- les 4 opérandes du pas : l'état actuel et la f.c.é.m.
        operandes := (etat(I_MOINS_IL), etat(I_VC), etat(I_IA), fcem_in);

        -- 1) PASSE D'ESSAI : on suppose que la diode garde son ancien état
        mode := numero_mode(mosfet_in, diode_conduit);
        tension_diode := produit_scalaire(
            (COEF_ETAT_TENSION_DIODE(mode)(I_MOINS_IL),
             COEF_ETAT_TENSION_DIODE(mode)(I_VC),
             COEF_ETAT_TENSION_DIODE(mode)(I_IA),
             COEF_FCEM_TENSION_DIODE(mode)),
            operandes, CST_TENSION_DIODE(mode));

        -- 2) DÉCISION : la diode conduit si sa tension est sous 0,1 V
        if tension_diode <= SEUIL_DIODE_FIXE then
          diode_nouvelle := '1';
        else
          diode_nouvelle := '0';
        end if;
        mode := numero_mode(mosfet_in, diode_nouvelle);   -- le bon mode

        -- 3a) MISE À JOUR DES 3 ÉTATS (-iL, vC, ia) avec le bon mode
        for ligne in 0 to 2 loop
          variation_etat := produit_scalaire(
              (COEF_ETAT_VARIATION(mode)(ligne)(I_MOINS_IL),
               COEF_ETAT_VARIATION(mode)(ligne)(I_VC),
               COEF_ETAT_VARIATION(mode)(ligne)(I_IA),
               COEF_FCEM_VARIATION(mode)(ligne)),
              operandes, CST_VARIATION(mode)(ligne));
          etat(ligne) <= nouvel_etat_sature(etat(ligne), variation_etat);
        end loop;

        -- 3b) MESURE DE ia (avec l'état du début du pas, comme y = C.x + D.u)
        ia_mesure <= produit_scalaire(
            (COEF_ETAT_IA(mode)(I_MOINS_IL),
             COEF_ETAT_IA(mode)(I_VC),
             COEF_ETAT_IA(mode)(I_IA),
             COEF_FCEM_IA(mode)),
            operandes, CST_IA(mode));

        etat_debut    <= etat;             -- état utilisé pendant ce pas
        diode_conduit <= diode_nouvelle;   -- la diode garde son nouvel état
        fin_pas_i     <= '1';

      elsif effacer_etats = '1' then
        etat          <= (others => (others => '0'));
        etat_debut    <= (others => (others => '0'));
        diode_conduit <= '0';
        ia_mesure     <= (others => '0');
      end if;

      if reinit = '1' then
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
