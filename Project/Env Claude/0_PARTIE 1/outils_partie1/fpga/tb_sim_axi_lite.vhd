-- =============================================================================
-- tb_sim_axi_lite.vhd : banc d'essai de l'enveloppe AXI4-Lite.
-- Écrit DUTY et OMEGA_M, lance la simulation, attend des tops (irq), relit
-- TICK_CNT, IA et VERSION, efface TICK_FLAG. Vérifie le protocole AXI4-Lite.
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_sim_axi_lite is
end entity tb_sim_axi_lite;

architecture sim of tb_sim_axi_lite is
  signal clk : std_logic := '0';
  signal rstn : std_logic := '0';
  signal awaddr, araddr : std_logic_vector(5 downto 0) := (others => '0');
  signal awvalid, wvalid, bready, arvalid, rready : std_logic := '0';
  signal awready, wready, bvalid, arready, rvalid : std_logic;
  signal wdata, rdata : std_logic_vector(31 downto 0) := (others => '0');
  signal bresp, rresp : std_logic_vector(1 downto 0);
  signal irq, tick, gate : std_logic;
  signal fini : boolean := false;
begin
  clk <= not clk after 5 ns when not fini;

  dut : entity work.sim_axi_lite
    port map (s_axi_aclk => clk, s_axi_aresetn => rstn,
              s_axi_awaddr => awaddr, s_axi_awprot => "000", s_axi_awvalid => awvalid,
              s_axi_awready => awready, s_axi_wdata => wdata, s_axi_wstrb => "1111",
              s_axi_wvalid => wvalid, s_axi_wready => wready, s_axi_bresp => bresp,
              s_axi_bvalid => bvalid, s_axi_bready => bready, s_axi_araddr => araddr,
              s_axi_arprot => "000", s_axi_arvalid => arvalid, s_axi_arready => arready,
              s_axi_rdata => rdata, s_axi_rresp => rresp, s_axi_rvalid => rvalid,
              s_axi_rready => rready, irq => irq, tick => tick, gate => gate);

  process
    procedure ecrire(a : natural; d : std_logic_vector(31 downto 0)) is
    begin
      awaddr <= std_logic_vector(to_unsigned(a, 6)); wdata <= d;
      awvalid <= '1'; wvalid <= '1'; bready <= '1';
      wait until rising_edge(clk) and awready = '1';
      awvalid <= '0';
      if wready = '0' then wait until rising_edge(clk) and wready = '1'; end if;
      wvalid <= '0';
      wait until rising_edge(clk) and bvalid = '1';
      bready <= '0';
    end procedure;
    procedure lire(a : natural; d : out std_logic_vector(31 downto 0)) is
    begin
      araddr <= std_logic_vector(to_unsigned(a, 6)); arvalid <= '1'; rready <= '1';
      loop
        wait until rising_edge(clk);
        if arready = '1' then arvalid <= '0'; end if;
        exit when rvalid = '1';
      end loop;
      d := rdata; arvalid <= '0'; rready <= '0';
      wait until rising_edge(clk);
    end procedure;
    variable v : std_logic_vector(31 downto 0);
  begin
    wait for 50 ns; rstn <= '1'; wait until rising_edge(clk);
    lire(16#20#, v);
    assert v = x"50310001" report "VERSION incorrecte" severity failure;
    ecrire(16#08#, x"0000004B");                 -- rapport cyclique 75/250
    ecrire(16#0C#, std_logic_vector(to_signed(100 * 65536, 32)));  -- wm = 100 rad/s
    lire(16#08#, v); assert unsigned(v) = 75 report "DUTY relu incorrect" severity failure;
    ecrire(16#00#, x"00000001");                 -- marche
    for i in 1 to 5 loop
      wait until rising_edge(clk) and irq = '1';
      ecrire(16#24#, x"00000001");               -- efface TICK_FLAG
      assert irq = '0' report "irq non effacee" severity failure;
    end loop;
    lire(16#1C#, v);
    report "TICK_CNT = " & integer'image(to_integer(unsigned(v)));
    assert unsigned(v) = 5 report "TICK_CNT incorrect" severity failure;
    lire(16#18#, v);
    report "VC (Q16.16) = " & integer'image(to_integer(signed(v)));
    assert signed(v) > 0 report "vC devrait etre positive apres 40 us avec S ferme" severity failure;
    ecrire(16#00#, x"00000000");                 -- arrêt
    ecrire(16#00#, x"00000002");                 -- remise à zéro
    ecrire(16#00#, x"00000000");
    lire(16#1C#, v); assert unsigned(v) = 0 report "remise a zero inefficace" severity failure;
    report "SUCCES : enveloppe AXI4-Lite conforme";
    fini <= true; wait;
  end process;
end architecture sim;
