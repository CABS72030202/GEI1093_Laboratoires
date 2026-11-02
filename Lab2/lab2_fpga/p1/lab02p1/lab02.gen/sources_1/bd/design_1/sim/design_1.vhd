--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 14:32:52 2026
--Host        : Portable_Yohan running 64-bit major release  (build 9200)
--Command     : generate_target design_1.bd
--Design      : design_1
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1 is
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1 : entity is "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=4,numReposBlks=4,numNonXlnxBlks=1,numHierBlks=0,maxHierDepth=0,numSysgenBlks=1,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,da_clkrst_cnt=1,da_zynq_ultra_ps_e_cnt=1,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_1 : entity is "design_1.hwdef";
end design_1;

architecture STRUCTURE of design_1 is
  component design_1_zynq_ultra_ps_e_0_0 is
  port (
    pl_resetn0 : out STD_LOGIC;
    pl_clk0 : out STD_LOGIC
  );
  end component design_1_zynq_ultra_ps_e_0_0;
  component design_1_fibonnaci_0_0 is
  port (
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );
  end component design_1_fibonnaci_0_0;
  component design_1_vio_0_0 is
  port (
    clk : in STD_LOGIC;
    probe_in0 : in STD_LOGIC_VECTOR ( 47 downto 0 );
    probe_out0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    probe_out1 : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  end component design_1_vio_0_0;
  component design_1_ila_0_0 is
  port (
    clk : in STD_LOGIC;
    probe0 : in STD_LOGIC_VECTOR ( 47 downto 0 );
    probe1 : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component design_1_ila_0_0;
  signal fibonnaci_0_fibonnaci_output : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal vio_0_probe_out0 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal vio_0_probe_out1 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal zynq_ultra_ps_e_0_pl_clk0 : STD_LOGIC;
  signal NLW_zynq_ultra_ps_e_0_pl_resetn0_UNCONNECTED : STD_LOGIC;
begin
fibonnaci_0: component design_1_fibonnaci_0_0
     port map (
      clk => zynq_ultra_ps_e_0_pl_clk0,
      en(0) => vio_0_probe_out0(0),
      fibonnaci_output(47 downto 0) => fibonnaci_0_fibonnaci_output(47 downto 0),
      n(7 downto 0) => vio_0_probe_out1(7 downto 0)
    );
ila_0: component design_1_ila_0_0
     port map (
      clk => zynq_ultra_ps_e_0_pl_clk0,
      probe0(47 downto 0) => fibonnaci_0_fibonnaci_output(47 downto 0),
      probe1(0) => vio_0_probe_out0(0)
    );
vio_0: component design_1_vio_0_0
     port map (
      clk => zynq_ultra_ps_e_0_pl_clk0,
      probe_in0(47 downto 0) => fibonnaci_0_fibonnaci_output(47 downto 0),
      probe_out0(0) => vio_0_probe_out0(0),
      probe_out1(7 downto 0) => vio_0_probe_out1(7 downto 0)
    );
zynq_ultra_ps_e_0: component design_1_zynq_ultra_ps_e_0_0
     port map (
      pl_clk0 => zynq_ultra_ps_e_0_pl_clk0,
      pl_resetn0 => NLW_zynq_ultra_ps_e_0_pl_resetn0_UNCONNECTED
    );
end STRUCTURE;
