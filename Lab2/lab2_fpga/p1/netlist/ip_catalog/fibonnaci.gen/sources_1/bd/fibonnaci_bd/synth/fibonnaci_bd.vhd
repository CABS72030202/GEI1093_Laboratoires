--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 13:55:30 2026
--Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
--Command     : generate_target fibonnaci_bd.bd
--Design      : fibonnaci_bd
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd is
  port (
    clk : in STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    n : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of fibonnaci_bd : entity is "fibonnaci_bd,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=fibonnaci_bd,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=1,numReposBlks=1,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=1,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=SYSGEN,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of fibonnaci_bd : entity is "fibonnaci_bd.hwdef";
end fibonnaci_bd;

architecture STRUCTURE of fibonnaci_bd is
  component fibonnaci_bd_fibonnaci_1_0 is
  port (
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );
  end component fibonnaci_bd_fibonnaci_1_0;
  signal clk_1 : STD_LOGIC;
  signal en_1 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal fibonnaci_1_fibonnaci_output : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal n_1 : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 CLK.CLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME CLK.CLK, CLK_DOMAIN fibonnaci_bd_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of en : signal is "xilinx.com:signal:data:1.0 DATA.EN DATA";
  attribute X_INTERFACE_PARAMETER of en : signal is "XIL_INTERFACENAME DATA.EN, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of fibonnaci_output : signal is "xilinx.com:signal:data:1.0 DATA.FIBONNACI_OUTPUT DATA";
  attribute X_INTERFACE_PARAMETER of fibonnaci_output : signal is "XIL_INTERFACENAME DATA.FIBONNACI_OUTPUT, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of n : signal is "xilinx.com:signal:data:1.0 DATA.N DATA";
  attribute X_INTERFACE_PARAMETER of n : signal is "XIL_INTERFACENAME DATA.N, LAYERED_METADATA undef";
begin
  clk_1 <= clk;
  en_1(0) <= en(0);
  fibonnaci_output(47 downto 0) <= fibonnaci_1_fibonnaci_output(47 downto 0);
  n_1(7 downto 0) <= n(7 downto 0);
fibonnaci_1: component fibonnaci_bd_fibonnaci_1_0
     port map (
      clk => clk_1,
      en(0) => en_1(0),
      fibonnaci_output(47 downto 0) => fibonnaci_1_fibonnaci_output(47 downto 0),
      n(7 downto 0) => n_1(7 downto 0)
    );
end STRUCTURE;
