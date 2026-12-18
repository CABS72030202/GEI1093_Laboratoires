-- =============================================================================
-- sim_core.vhd : coeur de simulation temps réel du FPGA (partie 1)
-- VERSION D'ÉTUDE, NOMS EXPLICITES (va avec Non_opti/buck_model.vhd et
-- Non_opti/sim_buck_pkg.vhd)
--
-- Rôle : cadencer le modèle du buck et préparer les échanges avec les coeurs.
--   - base de temps : un nouveau pas de 200 ns tous les 20 cycles (100 MHz)
--   - top commun de 10 us (tous les 50 pas) pour l'A53 et le R5 (partie 2)
--   - MLI à 20 kHz (pwm_gen) qui commande le MOSFET du modèle
--
-- Échanges cohérents au top de 10 us :
--   * ia, iL, vC sont figés au top (valeurs du dernier pas), en Q16.16
--   * wm (Q16.16, écrit par l'A53) est converti en f.c.é.m. e = ke.wm,
--     prise en compte au top
--   * le rapport cyclique (écrit par le R5) est pris en compte par la MLI
--     au début de sa période
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.sim_buck_pkg.all;

entity sim_core is
  port (
    clk                 : in  std_logic;              -- horloge 100 MHz (pl_clk0)
    reinit              : in  std_logic;              -- réinitialisation synchrone (actif à 1)
    en_marche           : in  std_logic;              -- 1 = la simulation avance
    effacer_etats       : in  std_logic;              -- remise à zéro du circuit (à l'arrêt)
    rapport_cyclique_in : in  unsigned(15 downto 0);  -- 0 à 250 pas de 200 ns (du R5)
    vitesse_rotor_in    : in  signed(31 downto 0);    -- wm en Q16.16, rad/s (de l'A53)
    ia_q16_out          : out signed(31 downto 0);    -- ia figé au dernier top, Q16.16 (A)
    il_q16_out          : out signed(31 downto 0);    -- iL figé au dernier top, Q16.16 (A)
    vc_q16_out          : out signed(31 downto 0);    -- vC figé au dernier top, Q16.16 (V)
    mosfet_au_top       : out std_logic;              -- état du MOSFET au dernier top
    diode_au_top        : out std_logic;              -- état de la diode au dernier top
    top_10us            : out std_logic;              -- impulsion d'un cycle toutes les 10 us
    nombre_tops         : out unsigned(31 downto 0);  -- tops depuis la remise à zéro
    commande_mosfet     : out std_logic               -- commande du MOSFET (observable)
  );
end entity sim_core;

architecture rtl of sim_core is

  -- base de temps
  signal cycle_dans_pas   : natural range 0 to CYCLES_PAR_PAS - 1 := 0;  -- 0 à 19
  signal nouveau_pas      : std_logic := '0';    -- impulsion au début de chaque pas
  signal pas_dans_top     : natural range 0 to PAS_PAR_TOP - 1 := 0;     -- 0 à 49
  signal top_i            : std_logic := '0';
  signal compteur_tops    : unsigned(31 downto 0) := (others => '0');

  -- MOSFET (MLI)
  signal mosfet_mli        : std_logic;          -- sortie de pwm_gen
  signal mosfet_dernier_pas: std_logic := '0';   -- MOSFET du dernier pas calculé

  -- f.c.é.m. : e = ke . wm
  signal produit_fcem     : signed(63 downto 0) := (others => '0');      -- wm x ke, 2^-46
  signal fcem_prochaine   : etat_fixe_t := (others => '0');  -- e calculée en continu
  signal fcem_courante    : etat_fixe_t := (others => '0');  -- e utilisée par le modèle

  -- modèle du buck
  signal debut_pas_buck   : std_logic := '0';
  signal fin_pas_buck     : std_logic;
  signal moins_il, vc, ia_etat           : etat_fixe_t;   -- états après le pas
  signal moins_il_debut, vc_debut        : etat_fixe_t;   -- états au début du pas
  signal ia_mesure        : somme_fixe_t;
  signal diode            : std_logic;

  -- valeurs figées au top (Q16.16)
  signal ia_fige, il_fige, vc_fige : signed(31 downto 0) := (others => '0');
  signal mosfet_fige, diode_fige   : std_logic := '0';
  signal effacer          : std_logic;

  -- ramène une somme sur 32 bits, bornée à la plage du Q16.16
  function sature_32_bits(valeur : somme_fixe_t) return signed is
  begin
    if valeur > to_signed(2147483647, LARGEUR_SOMME) then
      return to_signed(2147483647, 32);
    elsif valeur < to_signed(-2147483647, LARGEUR_SOMME) - 1 then
      return signed'(x"80000000");
    else
      return resize(valeur, 32);
    end if;
  end function;

  -- division par 2^nb_bits, arrondie au plus proche
  function arrondi(valeur : somme_fixe_t; nb_bits : natural) return somme_fixe_t is
  begin
    return shift_right(valeur + shift_left(to_signed(1, LARGEUR_SOMME), nb_bits - 1), nb_bits);
  end function;

begin
  effacer <= effacer_etats and not en_marche;   -- on n'efface qu'à l'arrêt

  -- --------------------------------------------------------------------------
  -- Base de temps : « nouveau_pas » au premier cycle de chaque pas de 200 ns
  -- --------------------------------------------------------------------------
  base_de_temps : process (clk)
  begin
    if rising_edge(clk) then
      nouveau_pas <= '0';
      if en_marche = '1' then
        if cycle_dans_pas = 0 then
          nouveau_pas <= '1';
        end if;
        if cycle_dans_pas = CYCLES_PAR_PAS - 1 then
          cycle_dans_pas <= 0;
        else
          cycle_dans_pas <= cycle_dans_pas + 1;
        end if;
      end if;
      if reinit = '1' or effacer = '1' then
        cycle_dans_pas <= 0;
        nouveau_pas    <= '0';
      end if;
    end if;
  end process;

  -- --------------------------------------------------------------------------
  -- f.c.é.m. e = ke . wm : calculée en continu (2 registres),
  -- utilisée par le modèle seulement à partir du top suivant
  --   wm (Q16.16, 2^-16) x ke (2^-30) = 2^-46  ->  ramené à 2^-24
  -- --------------------------------------------------------------------------
  calcul_fcem : process (clk)
    variable fcem : somme_fixe_t;
  begin
    if rising_edge(clk) then
      produit_fcem <= vitesse_rotor_in * CONSTANTE_FCEM_FIXE;
      fcem := arrondi(resize(produit_fcem, LARGEUR_SOMME), 16 + BITS_FRAC_KE - BITS_FRAC_ETAT);
      if fcem > resize(ETAT_MAX, LARGEUR_SOMME) then
        fcem_prochaine <= ETAT_MAX;
      elsif fcem < resize(ETAT_MIN, LARGEUR_SOMME) then
        fcem_prochaine <= ETAT_MIN;
      else
        fcem_prochaine <= resize(fcem, LARGEUR_ETAT);
      end if;
    end if;
  end process;

  -- --------------------------------------------------------------------------
  -- Top de 10 us : on fige les sorties et on prend la nouvelle f.c.é.m.
  --   ia : 2^-49 -> Q16.16 (décalage de 49 - 16 = 33 bits)
  --   iL, vC : 2^-24 -> Q16.16 (décalage de 24 - 16 = 8 bits) ; iL = -(-iL)
  -- --------------------------------------------------------------------------
  top_et_echanges : process (clk)
  begin
    if rising_edge(clk) then
      top_i          <= '0';
      debut_pas_buck <= '0';
      if nouveau_pas = '1' then
        if pas_dans_top = 0 then
          top_i         <= '1';
          compteur_tops <= compteur_tops + 1;
          ia_fige       <= sature_32_bits(arrondi(ia_mesure,
                             BITS_FRAC_COEF_MESURE + BITS_FRAC_ETAT - 16));
          il_fige       <= sature_32_bits(arrondi(-resize(moins_il_debut, LARGEUR_SOMME),
                             BITS_FRAC_ETAT - 16));
          vc_fige       <= sature_32_bits(arrondi(resize(vc_debut, LARGEUR_SOMME),
                             BITS_FRAC_ETAT - 16));
          mosfet_fige   <= mosfet_dernier_pas;
          diode_fige    <= diode;
          fcem_courante <= fcem_prochaine;
        end if;
        if pas_dans_top = PAS_PAR_TOP - 1 then
          pas_dans_top <= 0;
        else
          pas_dans_top <= pas_dans_top + 1;
        end if;
        debut_pas_buck <= '1';      -- le modèle démarre au cycle suivant (MLI à jour)
      end if;
      if fin_pas_buck = '1' then
        mosfet_dernier_pas <= mosfet_mli;
      end if;
      if reinit = '1' or effacer = '1' then
        pas_dans_top       <= 0;
        compteur_tops      <= (others => '0');
        top_i              <= '0';
        debut_pas_buck     <= '0';
        ia_fige            <= (others => '0');
        il_fige            <= (others => '0');
        vc_fige            <= (others => '0');
        mosfet_fige        <= '0';
        diode_fige         <= '0';
        mosfet_dernier_pas <= '0';
        fcem_courante      <= (others => '0');
      end if;
    end if;
  end process;

  -- MLI à 20 kHz (fichier non modifié, anciens noms de ports)
  mli : entity work.pwm_gen
    port map (clk => clk, rst => reinit, clear => effacer, step => nouveau_pas,
              duty_in => rapport_cyclique_in, s_out => mosfet_mli, period_beg => open);

  -- modèle du buck (version d'étude, noms explicites)
  modele_buck : entity work.buck_model
    port map (clk                => clk,
              reinit             => reinit,
              effacer_etats      => effacer,
              debut_pas          => debut_pas_buck,
              mosfet_in          => mosfet_mli,
              fcem_in            => fcem_courante,
              moins_il_out       => moins_il,
              vc_out             => vc,
              ia_etat_out        => ia_etat,
              moins_il_debut_out => moins_il_debut,
              vc_debut_out       => vc_debut,
              ia_mesure_out      => ia_mesure,
              diode_out          => diode,
              fin_pas            => fin_pas_buck);

  ia_q16_out      <= ia_fige;
  il_q16_out      <= il_fige;
  vc_q16_out      <= vc_fige;
  mosfet_au_top   <= mosfet_fige;
  diode_au_top    <= diode_fige;
  top_10us        <= top_i;
  nombre_tops     <= compteur_tops;
  commande_mosfet <= mosfet_mli;

end architecture rtl;
