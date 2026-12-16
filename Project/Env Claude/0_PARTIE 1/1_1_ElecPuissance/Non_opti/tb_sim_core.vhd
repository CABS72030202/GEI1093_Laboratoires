-- =============================================================================
-- tb_sim_core.vhd : banc d'essai bit-exact du coeur FPGA.
-- Lit un fichier de vecteurs produit par vitis/partie1/tests/vecteurs.c :
--   ia_q16 il_q16 vc_q16 s d duty omega_q16   (une ligne par top de 10 us)
-- À chaque top : compare les sorties figées aux valeurs attendues du modèle C,
-- puis applique le rapport cyclique et wm de la ligne (comme le ferait le
-- processeur juste après le top). Vérifie aussi que chaque pas finit en moins
-- de 20 cycles.
-- Usage GHDL : ghdl -r tb_sim_core -gFICHIER=vect_ferme.txt -gNB_TOPS=2000
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use work.sim_buck_pkg.all;

entity tb_sim_core is
  generic (FICHIER : string := "vect_ferme.txt"; NB_TOPS : natural := 2000);
end entity tb_sim_core;

architecture sim of tb_sim_core is
  signal clk   : std_logic := '0';
  signal rst   : std_logic := '1';
  signal run   : std_logic := '0';
  signal duty  : unsigned(15 downto 0) := (others => '0');
  signal omega : signed(31 downto 0) := (others => '0');
  signal ia, il, vc : signed(31 downto 0);
  signal s_t, d_t, tick, gate : std_logic;
  signal tcnt  : unsigned(31 downto 0);
  signal fini  : boolean := false;
  signal cyc_max : natural := 0;
begin
  clk <= not clk after 5 ns when not fini;   -- 100 MHz

  dut : entity work.sim_core
    port map (clk => clk, reinit => rst, en_marche => run, effacer_etats => '0', rapport_cyclique_in => duty,
              vitesse_rotor_in => omega, ia_q16_out => ia, il_q16_out => il, vc_q16_out => vc,
              mosfet_au_top => s_t, diode_au_top => d_t, top_10us => tick, nombre_tops => tcnt, commande_mosfet => gate);

  -- mesure de la durée d'un pas : de start au done du modèle
  latence : process (clk)
    variable n : natural := 0;
    variable actif : boolean := false;
  begin
    if rising_edge(clk) then
      if << signal dut.debut_pas_buck : std_logic >> = '1' then
        n := 0; actif := true;
      elsif actif then
        n := n + 1;
        if << signal dut.fin_pas_buck : std_logic >> = '1' then
          actif := false;
          if n > cyc_max then cyc_max <= n; end if;
        end if;
      end if;
    end if;
  end process;

  stim : process
    file f : text;
    variable l : line;
    variable v_ia, v_il, v_vc, v_s, v_d, v_duty, v_om : integer;
    variable n, err : natural := 0;
  begin
    file_open(f, FICHIER, read_mode);
    wait for 100 ns;
    wait until rising_edge(clk);
    rst <= '0';
    wait until rising_edge(clk);
    run <= '1';
    while n < NB_TOPS and not endfile(f) loop
      wait until rising_edge(clk) and tick = '1';
      wait until rising_edge(clk);      -- sorties figées visibles
      readline(f, l);
      read(l, v_ia); read(l, v_il); read(l, v_vc); read(l, v_s); read(l, v_d);
      read(l, v_duty); read(l, v_om);
      if to_integer(ia) /= v_ia or to_integer(il) /= v_il or to_integer(vc) /= v_vc
         or (s_t = '1') /= (v_s = 1) or (d_t = '1') /= (v_d = 1) then
        if err < 10 then
          report "Ecart au top " & integer'image(n) & " : ia=" & integer'image(to_integer(ia)) &
                 " attendu " & integer'image(v_ia) & " ; iL=" & integer'image(to_integer(il)) &
                 " attendu " & integer'image(v_il) & " ; vC=" & integer'image(to_integer(vc)) &
                 " attendu " & integer'image(v_vc) severity warning;
        end if;
        err := err + 1;
      end if;
      duty  <= to_unsigned(v_duty, 16);
      omega <= to_signed(v_om, 32);
      n := n + 1;
    end loop;
    file_close(f);
    report "FIN : " & integer'image(n) & " tops compares, " & integer'image(err) &
           " ecart(s), duree max d'un pas = " & integer'image(cyc_max) & " cycles (limite 20)";
    assert err = 0 report "ECHEC : sorties differentes du modele C" severity failure;
    assert cyc_max < CYCLES_PAR_PAS report "ECHEC : pas trop long" severity failure;
    report "SUCCES : FPGA identique bit pour bit au modele de reference" severity note;
    fini <= true;
    wait;
  end process;
end architecture sim;
