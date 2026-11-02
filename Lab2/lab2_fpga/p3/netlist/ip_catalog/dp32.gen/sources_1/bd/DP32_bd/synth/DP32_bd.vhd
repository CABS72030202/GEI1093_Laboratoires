--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 14:03:23 2026
--Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
--Command     : generate_target DP32_bd.bd
--Design      : DP32_bd
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity DP32_bd is
  port (
    clk : in STD_LOGIC;
    en_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    in_x : in STD_LOGIC_VECTOR ( 0 to 0 );
    o_x1 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x10 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x11 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x12 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x13 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x14 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x15 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x16 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x2 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x3 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x4 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x5 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x6 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x7 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x8 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x9 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    rst_in : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of DP32_bd : entity is "DP32_bd,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=DP32_bd,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=1,numReposBlks=1,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=1,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=SYSGEN,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of DP32_bd : entity is "DP32_bd.hwdef";
end DP32_bd;

architecture STRUCTURE of DP32_bd is
  component DP32_bd_DP32_1_0 is
  port (
    en_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    in_x : in STD_LOGIC_VECTOR ( 0 to 0 );
    rst_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    o_x1 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x10 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x11 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x12 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x13 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x14 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x15 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x16 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x2 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x3 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x4 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x5 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x6 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x7 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x8 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    o_x9 : out STD_LOGIC_VECTOR ( 35 downto 0 )
  );
  end component DP32_bd_DP32_1_0;
  signal DP32_1_o_x1 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x10 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x11 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x12 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x13 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x14 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x15 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x16 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x2 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x3 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x4 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x5 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x6 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x7 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x8 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_1_o_x9 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal clk_1 : STD_LOGIC;
  signal en_in_1 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal in_x_1 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal rst_in_1 : STD_LOGIC_VECTOR ( 0 to 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 CLK.CLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME CLK.CLK, CLK_DOMAIN DP32_bd_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of en_in : signal is "xilinx.com:signal:data:1.0 DATA.EN_IN DATA";
  attribute X_INTERFACE_PARAMETER of en_in : signal is "XIL_INTERFACENAME DATA.EN_IN, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of in_x : signal is "xilinx.com:signal:data:1.0 DATA.IN_X DATA";
  attribute X_INTERFACE_PARAMETER of in_x : signal is "XIL_INTERFACENAME DATA.IN_X, LAYERED_METADATA undef";
  attribute X_INTERFACE_INFO of o_x1 : signal is "xilinx.com:signal:data:1.0 DATA.O_X1 DATA";
  attribute X_INTERFACE_PARAMETER of o_x1 : signal is "XIL_INTERFACENAME DATA.O_X1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x10 : signal is "xilinx.com:signal:data:1.0 DATA.O_X10 DATA";
  attribute X_INTERFACE_PARAMETER of o_x10 : signal is "XIL_INTERFACENAME DATA.O_X10, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x11 : signal is "xilinx.com:signal:data:1.0 DATA.O_X11 DATA";
  attribute X_INTERFACE_PARAMETER of o_x11 : signal is "XIL_INTERFACENAME DATA.O_X11, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x12 : signal is "xilinx.com:signal:data:1.0 DATA.O_X12 DATA";
  attribute X_INTERFACE_PARAMETER of o_x12 : signal is "XIL_INTERFACENAME DATA.O_X12, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x13 : signal is "xilinx.com:signal:data:1.0 DATA.O_X13 DATA";
  attribute X_INTERFACE_PARAMETER of o_x13 : signal is "XIL_INTERFACENAME DATA.O_X13, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x14 : signal is "xilinx.com:signal:data:1.0 DATA.O_X14 DATA";
  attribute X_INTERFACE_PARAMETER of o_x14 : signal is "XIL_INTERFACENAME DATA.O_X14, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x15 : signal is "xilinx.com:signal:data:1.0 DATA.O_X15 DATA";
  attribute X_INTERFACE_PARAMETER of o_x15 : signal is "XIL_INTERFACENAME DATA.O_X15, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x16 : signal is "xilinx.com:signal:data:1.0 DATA.O_X16 DATA";
  attribute X_INTERFACE_PARAMETER of o_x16 : signal is "XIL_INTERFACENAME DATA.O_X16, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x2 : signal is "xilinx.com:signal:data:1.0 DATA.O_X2 DATA";
  attribute X_INTERFACE_PARAMETER of o_x2 : signal is "XIL_INTERFACENAME DATA.O_X2, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x3 : signal is "xilinx.com:signal:data:1.0 DATA.O_X3 DATA";
  attribute X_INTERFACE_PARAMETER of o_x3 : signal is "XIL_INTERFACENAME DATA.O_X3, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x4 : signal is "xilinx.com:signal:data:1.0 DATA.O_X4 DATA";
  attribute X_INTERFACE_PARAMETER of o_x4 : signal is "XIL_INTERFACENAME DATA.O_X4, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x5 : signal is "xilinx.com:signal:data:1.0 DATA.O_X5 DATA";
  attribute X_INTERFACE_PARAMETER of o_x5 : signal is "XIL_INTERFACENAME DATA.O_X5, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x6 : signal is "xilinx.com:signal:data:1.0 DATA.O_X6 DATA";
  attribute X_INTERFACE_PARAMETER of o_x6 : signal is "XIL_INTERFACENAME DATA.O_X6, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x7 : signal is "xilinx.com:signal:data:1.0 DATA.O_X7 DATA";
  attribute X_INTERFACE_PARAMETER of o_x7 : signal is "XIL_INTERFACENAME DATA.O_X7, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x8 : signal is "xilinx.com:signal:data:1.0 DATA.O_X8 DATA";
  attribute X_INTERFACE_PARAMETER of o_x8 : signal is "XIL_INTERFACENAME DATA.O_X8, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of o_x9 : signal is "xilinx.com:signal:data:1.0 DATA.O_X9 DATA";
  attribute X_INTERFACE_PARAMETER of o_x9 : signal is "XIL_INTERFACENAME DATA.O_X9, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute X_INTERFACE_INFO of rst_in : signal is "xilinx.com:signal:data:1.0 DATA.RST_IN DATA";
  attribute X_INTERFACE_PARAMETER of rst_in : signal is "XIL_INTERFACENAME DATA.RST_IN, LAYERED_METADATA undef";
begin
  clk_1 <= clk;
  en_in_1(0) <= en_in(0);
  in_x_1(0) <= in_x(0);
  o_x1(35 downto 0) <= DP32_1_o_x1(35 downto 0);
  o_x10(35 downto 0) <= DP32_1_o_x10(35 downto 0);
  o_x11(35 downto 0) <= DP32_1_o_x11(35 downto 0);
  o_x12(35 downto 0) <= DP32_1_o_x12(35 downto 0);
  o_x13(35 downto 0) <= DP32_1_o_x13(35 downto 0);
  o_x14(35 downto 0) <= DP32_1_o_x14(35 downto 0);
  o_x15(35 downto 0) <= DP32_1_o_x15(35 downto 0);
  o_x16(35 downto 0) <= DP32_1_o_x16(35 downto 0);
  o_x2(35 downto 0) <= DP32_1_o_x2(35 downto 0);
  o_x3(35 downto 0) <= DP32_1_o_x3(35 downto 0);
  o_x4(35 downto 0) <= DP32_1_o_x4(35 downto 0);
  o_x5(35 downto 0) <= DP32_1_o_x5(35 downto 0);
  o_x6(35 downto 0) <= DP32_1_o_x6(35 downto 0);
  o_x7(35 downto 0) <= DP32_1_o_x7(35 downto 0);
  o_x8(35 downto 0) <= DP32_1_o_x8(35 downto 0);
  o_x9(35 downto 0) <= DP32_1_o_x9(35 downto 0);
  rst_in_1(0) <= rst_in(0);
DP32_1: component DP32_bd_DP32_1_0
     port map (
      clk => clk_1,
      en_in(0) => en_in_1(0),
      in_x(0) => in_x_1(0),
      o_x1(35 downto 0) => DP32_1_o_x1(35 downto 0),
      o_x10(35 downto 0) => DP32_1_o_x10(35 downto 0),
      o_x11(35 downto 0) => DP32_1_o_x11(35 downto 0),
      o_x12(35 downto 0) => DP32_1_o_x12(35 downto 0),
      o_x13(35 downto 0) => DP32_1_o_x13(35 downto 0),
      o_x14(35 downto 0) => DP32_1_o_x14(35 downto 0),
      o_x15(35 downto 0) => DP32_1_o_x15(35 downto 0),
      o_x16(35 downto 0) => DP32_1_o_x16(35 downto 0),
      o_x2(35 downto 0) => DP32_1_o_x2(35 downto 0),
      o_x3(35 downto 0) => DP32_1_o_x3(35 downto 0),
      o_x4(35 downto 0) => DP32_1_o_x4(35 downto 0),
      o_x5(35 downto 0) => DP32_1_o_x5(35 downto 0),
      o_x6(35 downto 0) => DP32_1_o_x6(35 downto 0),
      o_x7(35 downto 0) => DP32_1_o_x7(35 downto 0),
      o_x8(35 downto 0) => DP32_1_o_x8(35 downto 0),
      o_x9(35 downto 0) => DP32_1_o_x9(35 downto 0),
      rst_in(0) => rst_in_1(0)
    );
end STRUCTURE;
