-- ============================================================================
-- sim_core_bd.vhd  -  GEI-1093 Projet de session - Partie 1 (integration)
-- Enveloppe de sim_core pour le block design (module reference)
--
-- Role :
--   * expose des ports std_logic_vector (le block design n'accepte pas
--     signed/unsigned sur un module reference) ;
--   * relie sim_core aux signaux de sync_core (Partie 2) :
--       duty_in   <- sync_core.duty_out   (on garde les bits 15..0)
--       wm_in     <- sync_core.wm_out     (wm en Q16.16, ecrit par l'A53)
--       ia_out    -> sync_core.ia_in      (Q16.16)
--       il_out    -> sync_core.il_in      (Q16.16)
--       vc_out    -> sync_core.vc_in      (Q16.16)
--       step_tick <- sync_core.step_tick
--       resetn    <- proc_sys_reset.peripheral_aresetn (actif a 0)
--   * aligne la base de temps de sim_core sur celle de sync_core.
--
-- Alignement des bases de temps
--   sync_core et sim_core comptent chacun 1000 cycles (10 us). Pour que
--   les deux tops tombent toujours au meme endroit, sim_core reste arrete
--   (en_marche = 0) jusqu'au TOP_DEPART-ieme step_tick, puis demarre
--   DELAI_DEPART cycles plus tard. Avec les valeurs par defaut :
--     - le top de sim_core (ia, iL, vC figes) arrive 2 cycles AVANT la
--       capture de sync_core : l'A53 et le R5 lisent au pas k la valeur
--       calculee a la fin du pas k-1 (aucun retard d'un pas complet) ;
--     - la MLI de sim_core prend son nouveau rapport cyclique au top qui
--       precede les pas 6, 11, 16, ... : le R5, qui calcule aux pas
--       5, 10, 15, ... (step % 5 == 0), a donc ecrit DUTY juste avant.
--       Aucune modification du main.c du R5 n'est necessaire.
--
-- Verifie avec tb_sim_core_bd.vhd (GHDL, VHDL-93).
-- ============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sim_core_bd is
  generic (
    TOP_DEPART   : natural := 5;    -- step_tick apres lequel sim_core demarre
    DELAI_DEPART : natural := 994;  -- cycles entre ce step_tick et en_marche
    SILENCE_MAX  : natural := 1000  -- plus de 1000 cycles sans step_tick => base de temps arretee
  );
  port (
    clk             : in  std_logic;                      -- pl_clk0, 100 MHz
    resetn          : in  std_logic;                      -- actif a 0
    step_tick       : in  std_logic;                      -- de sync_core
    duty_in         : in  std_logic_vector(31 downto 0);  -- de sync_core (0..250)
    wm_in           : in  std_logic_vector(31 downto 0);  -- de sync_core (Q16.16)
    ia_out          : out std_logic_vector(31 downto 0);  -- vers sync_core (Q16.16)
    il_out          : out std_logic_vector(31 downto 0);  -- vers sync_core (Q16.16)
    vc_out          : out std_logic_vector(31 downto 0);  -- vers sync_core (Q16.16)
    en_marche_out   : out std_logic;                      -- observation (DEL / ILA)
    top_out         : out std_logic;                      -- observation
    mosfet_out      : out std_logic                       -- observation
  );
  -- interfaces reconnues par le block design (horloge, reset actif a 0)
  attribute X_INTERFACE_INFO      : string;
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_INFO      of clk    : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER of clk    : signal is "ASSOCIATED_RESET resetn";
  attribute X_INTERFACE_INFO      of resetn : signal is "xilinx.com:signal:reset:1.0 resetn RST";
  attribute X_INTERFACE_PARAMETER of resetn : signal is "POLARITY ACTIVE_LOW";
end entity sim_core_bd;

architecture rtl of sim_core_bd is

  signal reinit        : std_logic;
  signal nb_ticks      : natural range 0 to TOP_DEPART := 0;
  signal attente       : std_logic := '0';
  signal compte_delai  : natural range 0 to DELAI_DEPART := 0;
  signal en_marche     : std_logic := '0';
  signal compte_silence: natural range 0 to SILENCE_MAX := 0;
  signal arret         : std_logic;

  signal ia_s, il_s, vc_s : signed(31 downto 0);

begin
  reinit <= not resetn;
  arret  <= not en_marche;

  -- --------------------------------------------------------------------------
  -- Demarrage aligne : compte les step_tick, puis attend DELAI_DEPART cycles
  -- --------------------------------------------------------------------------
  demarrage : process (clk)
  begin
    if rising_edge(clk) then
      -- surveillance : temps ecoule depuis le dernier step_tick
      if step_tick = '1' then
        compte_silence <= 0;
      elsif compte_silence < SILENCE_MAX then
        compte_silence <= compte_silence + 1;
      end if;

      if compte_silence = SILENCE_MAX and
         (en_marche = '1' or attente = '1' or nb_ticks /= 0) then
        -- plus de step_tick : sync_core a ete arrete (EN = 0).
        -- On arrete le modele, on efface ses etats et on recommence
        -- a compter les step_tick pour le prochain demarrage.
        en_marche    <= '0';
        attente      <= '0';
        compte_delai <= 0;
        if step_tick = '1' then
          nb_ticks <= 1;        -- ce tick est le premier du nouveau depart
        else
          nb_ticks <= 0;
        end if;
      elsif en_marche = '0' then
        if attente = '1' then
          if compte_delai = DELAI_DEPART then
            en_marche <= '1';
            attente   <= '0';
          else
            compte_delai <= compte_delai + 1;
          end if;
        elsif step_tick = '1' then
          if nb_ticks = TOP_DEPART - 1 then
            attente      <= '1';
            compte_delai <= 0;
          end if;
          nb_ticks <= nb_ticks + 1;
        end if;
      end if;

      if reinit = '1' then
        nb_ticks       <= 0;
        attente        <= '0';
        compte_delai   <= 0;
        en_marche      <= '0';
        compte_silence <= 0;
      end if;
    end if;
  end process;

  coeur : entity work.sim_core
    port map (
      clk                 => clk,
      reinit              => reinit,
      en_marche           => en_marche,
      effacer_etats       => arret,
      rapport_cyclique_in => unsigned(duty_in(15 downto 0)),
      vitesse_rotor_in    => signed(wm_in),
      ia_q16_out          => ia_s,
      il_q16_out          => il_s,
      vc_q16_out          => vc_s,
      mosfet_au_top       => open,
      diode_au_top        => open,
      top_10us            => top_out,
      nombre_tops         => open,
      commande_mosfet     => mosfet_out);

  ia_out        <= std_logic_vector(ia_s);
  il_out        <= std_logic_vector(il_s);
  vc_out        <= std_logic_vector(vc_s);
  en_marche_out <= en_marche;

end architecture rtl;
