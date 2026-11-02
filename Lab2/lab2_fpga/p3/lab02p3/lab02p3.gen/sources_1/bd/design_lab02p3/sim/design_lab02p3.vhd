--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 15:44:02 2026
--Host        : Portable_Yohan running 64-bit major release  (build 9200)
--Command     : generate_target design_lab02p3.bd
--Design      : design_lab02p3
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_lab02p3 is
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_lab02p3 : entity is "design_lab02p3,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_lab02p3,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=4,numReposBlks=4,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=1,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,da_zynq_ultra_ps_e_cnt=1,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_lab02p3 : entity is "design_lab02p3.hwdef";
end design_lab02p3;

architecture STRUCTURE of design_lab02p3 is
  component design_lab02p3_zynq_ultra_ps_e_0_0 is
  port (
    pl_resetn0 : out STD_LOGIC;
    pl_clk0 : out STD_LOGIC
  );
  end component design_lab02p3_zynq_ultra_ps_e_0_0;
  component design_lab02p3_DP32_0_0 is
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
  end component design_lab02p3_DP32_0_0;
  component design_lab02p3_vio_0_0 is
  port (
    clk : in STD_LOGIC;
    probe_in0 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe_out0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    probe_out1 : out STD_LOGIC_VECTOR ( 0 to 0 );
    probe_out2 : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component design_lab02p3_vio_0_0;
  component design_lab02p3_ila_0_0 is
  port (
    clk : in STD_LOGIC;
    probe0 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe1 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe2 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe3 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe4 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe5 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe6 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe7 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe8 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe9 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe10 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe11 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe12 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe13 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe14 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe15 : in STD_LOGIC_VECTOR ( 35 downto 0 );
    probe16 : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component design_lab02p3_ila_0_0;
  signal DP32_0_o_x1 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x10 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x11 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x12 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x13 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x14 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x15 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x16 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x2 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x3 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x4 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x5 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x6 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x7 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x8 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal DP32_0_o_x9 : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal Net : STD_LOGIC;
  signal vio_0_probe_out0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal vio_0_probe_out1 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal vio_0_probe_out2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_zynq_ultra_ps_e_0_pl_resetn0_UNCONNECTED : STD_LOGIC;
begin
DP32_0: component design_lab02p3_DP32_0_0
     port map (
      clk => Net,
      en_in(0) => vio_0_probe_out0(0),
      in_x(0) => vio_0_probe_out2(0),
      o_x1(35 downto 0) => DP32_0_o_x1(35 downto 0),
      o_x10(35 downto 0) => DP32_0_o_x10(35 downto 0),
      o_x11(35 downto 0) => DP32_0_o_x11(35 downto 0),
      o_x12(35 downto 0) => DP32_0_o_x12(35 downto 0),
      o_x13(35 downto 0) => DP32_0_o_x13(35 downto 0),
      o_x14(35 downto 0) => DP32_0_o_x14(35 downto 0),
      o_x15(35 downto 0) => DP32_0_o_x15(35 downto 0),
      o_x16(35 downto 0) => DP32_0_o_x16(35 downto 0),
      o_x2(35 downto 0) => DP32_0_o_x2(35 downto 0),
      o_x3(35 downto 0) => DP32_0_o_x3(35 downto 0),
      o_x4(35 downto 0) => DP32_0_o_x4(35 downto 0),
      o_x5(35 downto 0) => DP32_0_o_x5(35 downto 0),
      o_x6(35 downto 0) => DP32_0_o_x6(35 downto 0),
      o_x7(35 downto 0) => DP32_0_o_x7(35 downto 0),
      o_x8(35 downto 0) => DP32_0_o_x8(35 downto 0),
      o_x9(35 downto 0) => DP32_0_o_x9(35 downto 0),
      rst_in(0) => vio_0_probe_out1(0)
    );
ila_0: component design_lab02p3_ila_0_0
     port map (
      clk => Net,
      probe0(35 downto 0) => DP32_0_o_x1(35 downto 0),
      probe1(35 downto 0) => DP32_0_o_x2(35 downto 0),
      probe10(35 downto 0) => DP32_0_o_x11(35 downto 0),
      probe11(35 downto 0) => DP32_0_o_x12(35 downto 0),
      probe12(35 downto 0) => DP32_0_o_x13(35 downto 0),
      probe13(35 downto 0) => DP32_0_o_x14(35 downto 0),
      probe14(35 downto 0) => DP32_0_o_x15(35 downto 0),
      probe15(35 downto 0) => DP32_0_o_x16(35 downto 0),
      probe16(0) => vio_0_probe_out0(0),
      probe2(35 downto 0) => DP32_0_o_x3(35 downto 0),
      probe3(35 downto 0) => DP32_0_o_x4(35 downto 0),
      probe4(35 downto 0) => DP32_0_o_x5(35 downto 0),
      probe5(35 downto 0) => DP32_0_o_x6(35 downto 0),
      probe6(35 downto 0) => DP32_0_o_x7(35 downto 0),
      probe7(35 downto 0) => DP32_0_o_x8(35 downto 0),
      probe8(35 downto 0) => DP32_0_o_x9(35 downto 0),
      probe9(35 downto 0) => DP32_0_o_x10(35 downto 0)
    );
vio_0: component design_lab02p3_vio_0_0
     port map (
      clk => Net,
      probe_in0(35 downto 0) => DP32_0_o_x16(35 downto 0),
      probe_out0(0) => vio_0_probe_out0(0),
      probe_out1(0) => vio_0_probe_out1(0),
      probe_out2(0) => vio_0_probe_out2(0)
    );
zynq_ultra_ps_e_0: component design_lab02p3_zynq_ultra_ps_e_0_0
     port map (
      pl_clk0 => Net,
      pl_resetn0 => NLW_zynq_ultra_ps_e_0_pl_resetn0_UNCONNECTED
    );
end STRUCTURE;
