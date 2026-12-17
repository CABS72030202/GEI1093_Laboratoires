-- =============================================================================
-- sim_axi_lite.vhd : enveloppe AXI4-Lite (esclave 32 bits) du coeur sim_core.
-- Permet au R5 et à l'A53 de lire ia/iL/vC et d'écrire le rapport cyclique et wm
-- par simples accès mémoire (Xil_In32 / Xil_Out32). À brancher sur
-- ps8_0_axi_periph (M01_AXI) dans le block design ; adresse à choisir dans
-- l'Address Editor (ex. 0xA001_0000). Proposition d'interface pour la partie 2,
-- qui peut aussi utiliser directement sim_core avec ses propres flux DMA.
--
-- Registres (voir vitis/partie1/commun/sim_interface.h) :
--  0x00 CTRL      RW  b0 marche, b1 remise à zéro des états (à l'arrêt)
--  0x04 STATUS    R   b0 S, b1 D (au dernier top)
--  0x08 DUTY      RW  rapport cyclique 0..250 pas de 200 ns
--  0x0C OMEGA_M   RW  wm, Q16.16 rad/s
--  0x10 IA        R   ia, Q16.16 A
--  0x14 IL        R   iL, Q16.16 A
--  0x18 VC        R   vC, Q16.16 V
--  0x1C TICK_CNT  R   nombre de tops de 10 us
--  0x20 VERSION   R   0x50310001
--  0x24 TICK_FLAG R/W1C b0 = top survenu ; la sortie irq suit ce bit
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sim_axi_lite is
  port (
    s_axi_aclk    : in  std_logic;
    s_axi_aresetn : in  std_logic;
    s_axi_awaddr  : in  std_logic_vector(5 downto 0);
    s_axi_awprot  : in  std_logic_vector(2 downto 0);
    s_axi_awvalid : in  std_logic;
    s_axi_awready : out std_logic;
    s_axi_wdata   : in  std_logic_vector(31 downto 0);
    s_axi_wstrb   : in  std_logic_vector(3 downto 0);
    s_axi_wvalid  : in  std_logic;
    s_axi_wready  : out std_logic;
    s_axi_bresp   : out std_logic_vector(1 downto 0);
    s_axi_bvalid  : out std_logic;
    s_axi_bready  : in  std_logic;
    s_axi_araddr  : in  std_logic_vector(5 downto 0);
    s_axi_arprot  : in  std_logic_vector(2 downto 0);
    s_axi_arvalid : in  std_logic;
    s_axi_arready : out std_logic;
    s_axi_rdata   : out std_logic_vector(31 downto 0);
    s_axi_rresp   : out std_logic_vector(1 downto 0);
    s_axi_rvalid  : out std_logic;
    s_axi_rready  : in  std_logic;
    irq           : out std_logic;   -- niveau haut tant que TICK_FLAG n'est pas effacé
    tick          : out std_logic;   -- impulsion de 10 ns toutes les 10 us
    gate          : out std_logic    -- commande du MOSFET simulé (broche ou ILA)
  );
end entity sim_axi_lite;

architecture rtl of sim_axi_lite is
  constant VERSION : std_logic_vector(31 downto 0) := x"50310001";
  signal rst       : std_logic;
  signal reg_ctrl  : std_logic_vector(1 downto 0) := "00";
  signal reg_duty  : unsigned(15 downto 0) := (others => '0');
  signal reg_omega : signed(31 downto 0) := (others => '0');
  signal tick_flag : std_logic := '0';
  signal ia, il, vc : signed(31 downto 0);
  signal s_t, d_t, tick_i : std_logic;
  signal tcnt      : unsigned(31 downto 0);

  signal awready, wready, bvalid, arready, rvalid : std_logic := '0';
  signal awaddr_l  : std_logic_vector(5 downto 0) := (others => '0');
  signal aw_ok, w_ok : std_logic := '0';
  signal wdata_l   : std_logic_vector(31 downto 0) := (others => '0');
  signal rdata     : std_logic_vector(31 downto 0) := (others => '0');
begin
  rst <= not s_axi_aresetn;

  u_core : entity work.sim_core
    port map (clk => s_axi_aclk, rst => rst, run => reg_ctrl(0), clear => reg_ctrl(1),
              duty_in => reg_duty, omega_in => reg_omega, ia_q16 => ia, il_q16 => il,
              vc_q16 => vc, s_tick => s_t, d_tick => d_t, tick => tick_i,
              tick_cnt => tcnt, gate => gate);

  -- ---------------- écriture : adresse et donnée acceptées indépendamment ----
  ecriture : process (s_axi_aclk)
    variable adr : natural range 0 to 15;
  begin
    if rising_edge(s_axi_aclk) then
      awready <= '0';
      wready  <= '0';
      if aw_ok = '0' and s_axi_awvalid = '1' and awready = '0' then
        awready  <= '1';
        awaddr_l <= s_axi_awaddr;
        aw_ok    <= '1';
      end if;
      if w_ok = '0' and s_axi_wvalid = '1' and wready = '0' then
        wready  <= '1';
        wdata_l <= s_axi_wdata;
        w_ok    <= '1';
      end if;
      if tick_i = '1' then
        tick_flag <= '1';
      end if;
      if aw_ok = '1' and w_ok = '1' and bvalid = '0' then
        adr := to_integer(unsigned(awaddr_l(5 downto 2)));
        case adr is
          when 0 => reg_ctrl  <= wdata_l(1 downto 0);
          when 2 => reg_duty  <= unsigned(wdata_l(15 downto 0));
          when 3 => reg_omega <= signed(wdata_l);
          when 9 => if wdata_l(0) = '1' then tick_flag <= '0'; end if;
          when others => null;
        end case;
        bvalid <= '1';
        aw_ok  <= '0';
        w_ok   <= '0';
      end if;
      if bvalid = '1' and s_axi_bready = '1' then
        bvalid <= '0';
      end if;
      if rst = '1' then
        awready <= '0'; wready <= '0'; bvalid <= '0'; aw_ok <= '0'; w_ok <= '0';
        reg_ctrl <= "00"; reg_duty <= (others => '0'); reg_omega <= (others => '0');
        tick_flag <= '0';
      end if;
    end if;
  end process;

  -- ---------------- lecture -----------------------------------------------------
  lecture : process (s_axi_aclk)
    variable adr : natural range 0 to 15;
  begin
    if rising_edge(s_axi_aclk) then
      arready <= '0';
      if s_axi_arvalid = '1' and arready = '0' and rvalid = '0' then
        arready <= '1';
        adr := to_integer(unsigned(s_axi_araddr(5 downto 2)));
        case adr is
          when 0  => rdata <= (31 downto 2 => '0') & reg_ctrl;
          when 1  => rdata <= (31 downto 2 => '0') & d_t & s_t;
          when 2  => rdata <= x"0000" & std_logic_vector(reg_duty);
          when 3  => rdata <= std_logic_vector(reg_omega);
          when 4  => rdata <= std_logic_vector(ia);
          when 5  => rdata <= std_logic_vector(il);
          when 6  => rdata <= std_logic_vector(vc);
          when 7  => rdata <= std_logic_vector(tcnt);
          when 8  => rdata <= VERSION;
          when 9  => rdata <= (31 downto 1 => '0') & tick_flag;
          when others => rdata <= (others => '0');
        end case;
        rvalid <= '1';
      end if;
      if rvalid = '1' and s_axi_rready = '1' then
        rvalid <= '0';
      end if;
      if rst = '1' then
        arready <= '0'; rvalid <= '0';
      end if;
    end if;
  end process;

  s_axi_awready <= awready;
  s_axi_wready  <= wready;
  s_axi_bresp   <= "00";
  s_axi_bvalid  <= bvalid;
  s_axi_arready <= arready;
  s_axi_rdata   <= rdata;
  s_axi_rresp   <= "00";
  s_axi_rvalid  <= rvalid;
  irq           <= tick_flag;
  tick          <= tick_i;
end architecture rtl;
