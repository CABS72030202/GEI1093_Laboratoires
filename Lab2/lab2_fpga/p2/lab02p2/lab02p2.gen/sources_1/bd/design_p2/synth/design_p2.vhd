--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 15:22:33 2026
--Host        : Portable_Yohan running 64-bit major release  (build 9200)
--Command     : generate_target design_p2.bd
--Design      : design_p2
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2 is
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_p2 : entity is "design_p2,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_p2,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=4,numReposBlks=4,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=1,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,da_zynq_ultra_ps_e_cnt=1,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_p2 : entity is "design_p2.hwdef";
end design_p2;

architecture STRUCTURE of design_p2 is
  component design_p2_zynq_ultra_ps_e_0_0 is
  port (
    pl_resetn0 : out STD_LOGIC;
    pl_clk0 : out STD_LOGIC
  );
  end component design_p2_zynq_ultra_ps_e_0_0;
  component design_p2_Newton_Rhapson_0_0 is
  port (
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 )
  );
  end component design_p2_Newton_Rhapson_0_0;
  component design_p2_vio_0_0 is
  port (
    clk : in STD_LOGIC;
    probe_in0 : in STD_LOGIC_VECTOR ( 32 downto 0 );
    probe_out0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    probe_out1 : out STD_LOGIC_VECTOR ( 7 downto 0 );
    probe_out2 : out STD_LOGIC_VECTOR ( 31 downto 0 );
    probe_out3 : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  end component design_p2_vio_0_0;
  component design_p2_ila_0_0 is
  port (
    clk : in STD_LOGIC;
    probe0 : in STD_LOGIC_VECTOR ( 32 downto 0 );
    probe1 : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component design_p2_ila_0_0;
  signal Newton_Rhapson_0_gateway_out : STD_LOGIC_VECTOR ( 32 downto 0 );
  signal vio_0_probe_out0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal vio_0_probe_out1 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal vio_0_probe_out2 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal vio_0_probe_out3 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal zynq_ultra_ps_e_0_pl_clk0 : STD_LOGIC;
  signal NLW_zynq_ultra_ps_e_0_pl_resetn0_UNCONNECTED : STD_LOGIC;
begin
Newton_Rhapson_0: component design_p2_Newton_Rhapson_0_0
     port map (
      clk => zynq_ultra_ps_e_0_pl_clk0,
      gateway_out(32 downto 0) => Newton_Rhapson_0_gateway_out(32 downto 0),
      i_a(31 downto 0) => vio_0_probe_out2(31 downto 0),
      i_b(31 downto 0) => vio_0_probe_out3(31 downto 0),
      i_en(0) => vio_0_probe_out0(0),
      nbite(7 downto 0) => vio_0_probe_out1(7 downto 0)
    );
ila_0: component design_p2_ila_0_0
     port map (
      clk => zynq_ultra_ps_e_0_pl_clk0,
      probe0(32 downto 0) => Newton_Rhapson_0_gateway_out(32 downto 0),
      probe1(0) => vio_0_probe_out0(0)
    );
vio_0: component design_p2_vio_0_0
     port map (
      clk => zynq_ultra_ps_e_0_pl_clk0,
      probe_in0(32 downto 0) => Newton_Rhapson_0_gateway_out(32 downto 0),
      probe_out0(0) => vio_0_probe_out0(0),
      probe_out1(7 downto 0) => vio_0_probe_out1(7 downto 0),
      probe_out2(31 downto 0) => vio_0_probe_out2(31 downto 0),
      probe_out3(31 downto 0) => vio_0_probe_out3(31 downto 0)
    );
zynq_ultra_ps_e_0: component design_p2_zynq_ultra_ps_e_0_0
     port map (
      pl_clk0 => zynq_ultra_ps_e_0_pl_clk0,
      pl_resetn0 => NLW_zynq_ultra_ps_e_0_pl_resetn0_UNCONNECTED
    );
end STRUCTURE;
