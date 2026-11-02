--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 14:01:23 2026
--Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
--Command     : generate_target Newton_Rhapson_bd.bd
--Design      : Newton_Rhapson_bd
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity Newton_Rhapson_bd is
  port (
    clk : in STD_LOGIC;
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 );
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of Newton_Rhapson_bd : entity is "Newton_Rhapson_bd,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=Newton_Rhapson_bd,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=1,numReposBlks=1,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=1,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=SYSGEN,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of Newton_Rhapson_bd : entity is "Newton_Rhapson_bd.hwdef";
end Newton_Rhapson_bd;

architecture STRUCTURE of Newton_Rhapson_bd is
  component Newton_Rhapson_bd_Newton_Rhapson_1_0 is
  port (
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 )
  );
  end component Newton_Rhapson_bd_Newton_Rhapson_1_0;
  signal Newton_Rhapson_1_gateway_out : STD_LOGIC_VECTOR ( 32 downto 0 );
  signal clk_1 : STD_LOGIC;
  signal i_a_1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal i_b_1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal i_en_1 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal nbite_1 : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 CLK.CLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME CLK.CLK, CLK_DOMAIN Newton_Rhapson_bd_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of gateway_out : signal is "xilinx.com:signal:data:1.0 DATA.GATEWAY_OUT DATA";
  attribute X_INTERFACE_PARAMETER of gateway_out : signal is "XIL_INTERFACENAME DATA.GATEWAY_OUT, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 33} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of i_a : signal is "xilinx.com:signal:data:1.0 DATA.I_A DATA";
  attribute X_INTERFACE_PARAMETER of i_a : signal is "XIL_INTERFACENAME DATA.I_A, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of i_b : signal is "xilinx.com:signal:data:1.0 DATA.I_B DATA";
  attribute X_INTERFACE_PARAMETER of i_b : signal is "XIL_INTERFACENAME DATA.I_B, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of i_en : signal is "xilinx.com:signal:data:1.0 DATA.I_EN DATA";
  attribute X_INTERFACE_PARAMETER of i_en : signal is "XIL_INTERFACENAME DATA.I_EN, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of nbite : signal is "xilinx.com:signal:data:1.0 DATA.NBITE DATA";
  attribute X_INTERFACE_PARAMETER of nbite : signal is "XIL_INTERFACENAME DATA.NBITE, LAYERED_METADATA undef";
begin
  clk_1 <= clk;
  gateway_out(32 downto 0) <= Newton_Rhapson_1_gateway_out(32 downto 0);
  i_a_1(31 downto 0) <= i_a(31 downto 0);
  i_b_1(31 downto 0) <= i_b(31 downto 0);
  i_en_1(0) <= i_en(0);
  nbite_1(7 downto 0) <= nbite(7 downto 0);
Newton_Rhapson_1: component Newton_Rhapson_bd_Newton_Rhapson_1_0
     port map (
      clk => clk_1,
      gateway_out(32 downto 0) => Newton_Rhapson_1_gateway_out(32 downto 0),
      i_a(31 downto 0) => i_a_1(31 downto 0),
      i_b(31 downto 0) => i_b_1(31 downto 0),
      i_en(0) => i_en_1(0),
      nbite(7 downto 0) => nbite_1(7 downto 0)
    );
end STRUCTURE;
