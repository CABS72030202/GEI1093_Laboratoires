-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Mon Nov  2 13:57:01 2026
-- Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/lefebvyo/Desktop/TempsReel/netlist/ip_catalog/fibonnaci.gen/sources_1/bd/fibonnaci_bd/ip/fibonnaci_bd_fibonnaci_1_0/fibonnaci_bd_fibonnaci_1_0_sim_netlist.vhdl
-- Design      : fibonnaci_bd_fibonnaci_1_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu1cg-sbva484-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldsp48e2 is
  port (
    i : out STD_LOGIC_VECTOR ( 47 downto 0 );
    CE : in STD_LOGIC;
    clk : in STD_LOGIC;
    C : in STD_LOGIC_VECTOR ( 47 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldsp48e2 : entity is "fibonnaci_xldsp48e2";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldsp48e2;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldsp48e2 is
  signal dsp48e2_inst_n_0 : STD_LOGIC;
  signal dsp48e2_inst_n_1 : STD_LOGIC;
  signal dsp48e2_inst_n_10 : STD_LOGIC;
  signal dsp48e2_inst_n_106 : STD_LOGIC;
  signal dsp48e2_inst_n_107 : STD_LOGIC;
  signal dsp48e2_inst_n_108 : STD_LOGIC;
  signal dsp48e2_inst_n_109 : STD_LOGIC;
  signal dsp48e2_inst_n_11 : STD_LOGIC;
  signal dsp48e2_inst_n_110 : STD_LOGIC;
  signal dsp48e2_inst_n_111 : STD_LOGIC;
  signal dsp48e2_inst_n_112 : STD_LOGIC;
  signal dsp48e2_inst_n_113 : STD_LOGIC;
  signal dsp48e2_inst_n_114 : STD_LOGIC;
  signal dsp48e2_inst_n_115 : STD_LOGIC;
  signal dsp48e2_inst_n_116 : STD_LOGIC;
  signal dsp48e2_inst_n_117 : STD_LOGIC;
  signal dsp48e2_inst_n_118 : STD_LOGIC;
  signal dsp48e2_inst_n_119 : STD_LOGIC;
  signal dsp48e2_inst_n_12 : STD_LOGIC;
  signal dsp48e2_inst_n_120 : STD_LOGIC;
  signal dsp48e2_inst_n_121 : STD_LOGIC;
  signal dsp48e2_inst_n_122 : STD_LOGIC;
  signal dsp48e2_inst_n_123 : STD_LOGIC;
  signal dsp48e2_inst_n_124 : STD_LOGIC;
  signal dsp48e2_inst_n_125 : STD_LOGIC;
  signal dsp48e2_inst_n_126 : STD_LOGIC;
  signal dsp48e2_inst_n_127 : STD_LOGIC;
  signal dsp48e2_inst_n_128 : STD_LOGIC;
  signal dsp48e2_inst_n_129 : STD_LOGIC;
  signal dsp48e2_inst_n_13 : STD_LOGIC;
  signal dsp48e2_inst_n_130 : STD_LOGIC;
  signal dsp48e2_inst_n_131 : STD_LOGIC;
  signal dsp48e2_inst_n_132 : STD_LOGIC;
  signal dsp48e2_inst_n_133 : STD_LOGIC;
  signal dsp48e2_inst_n_134 : STD_LOGIC;
  signal dsp48e2_inst_n_135 : STD_LOGIC;
  signal dsp48e2_inst_n_136 : STD_LOGIC;
  signal dsp48e2_inst_n_137 : STD_LOGIC;
  signal dsp48e2_inst_n_138 : STD_LOGIC;
  signal dsp48e2_inst_n_139 : STD_LOGIC;
  signal dsp48e2_inst_n_14 : STD_LOGIC;
  signal dsp48e2_inst_n_140 : STD_LOGIC;
  signal dsp48e2_inst_n_141 : STD_LOGIC;
  signal dsp48e2_inst_n_142 : STD_LOGIC;
  signal dsp48e2_inst_n_143 : STD_LOGIC;
  signal dsp48e2_inst_n_144 : STD_LOGIC;
  signal dsp48e2_inst_n_145 : STD_LOGIC;
  signal dsp48e2_inst_n_146 : STD_LOGIC;
  signal dsp48e2_inst_n_147 : STD_LOGIC;
  signal dsp48e2_inst_n_148 : STD_LOGIC;
  signal dsp48e2_inst_n_149 : STD_LOGIC;
  signal dsp48e2_inst_n_15 : STD_LOGIC;
  signal dsp48e2_inst_n_150 : STD_LOGIC;
  signal dsp48e2_inst_n_151 : STD_LOGIC;
  signal dsp48e2_inst_n_152 : STD_LOGIC;
  signal dsp48e2_inst_n_153 : STD_LOGIC;
  signal dsp48e2_inst_n_154 : STD_LOGIC;
  signal dsp48e2_inst_n_155 : STD_LOGIC;
  signal dsp48e2_inst_n_156 : STD_LOGIC;
  signal dsp48e2_inst_n_157 : STD_LOGIC;
  signal dsp48e2_inst_n_158 : STD_LOGIC;
  signal dsp48e2_inst_n_159 : STD_LOGIC;
  signal dsp48e2_inst_n_16 : STD_LOGIC;
  signal dsp48e2_inst_n_160 : STD_LOGIC;
  signal dsp48e2_inst_n_161 : STD_LOGIC;
  signal dsp48e2_inst_n_17 : STD_LOGIC;
  signal dsp48e2_inst_n_18 : STD_LOGIC;
  signal dsp48e2_inst_n_19 : STD_LOGIC;
  signal dsp48e2_inst_n_2 : STD_LOGIC;
  signal dsp48e2_inst_n_20 : STD_LOGIC;
  signal dsp48e2_inst_n_21 : STD_LOGIC;
  signal dsp48e2_inst_n_22 : STD_LOGIC;
  signal dsp48e2_inst_n_23 : STD_LOGIC;
  signal dsp48e2_inst_n_24 : STD_LOGIC;
  signal dsp48e2_inst_n_25 : STD_LOGIC;
  signal dsp48e2_inst_n_26 : STD_LOGIC;
  signal dsp48e2_inst_n_27 : STD_LOGIC;
  signal dsp48e2_inst_n_28 : STD_LOGIC;
  signal dsp48e2_inst_n_29 : STD_LOGIC;
  signal dsp48e2_inst_n_3 : STD_LOGIC;
  signal dsp48e2_inst_n_30 : STD_LOGIC;
  signal dsp48e2_inst_n_31 : STD_LOGIC;
  signal dsp48e2_inst_n_32 : STD_LOGIC;
  signal dsp48e2_inst_n_33 : STD_LOGIC;
  signal dsp48e2_inst_n_34 : STD_LOGIC;
  signal dsp48e2_inst_n_35 : STD_LOGIC;
  signal dsp48e2_inst_n_36 : STD_LOGIC;
  signal dsp48e2_inst_n_37 : STD_LOGIC;
  signal dsp48e2_inst_n_38 : STD_LOGIC;
  signal dsp48e2_inst_n_39 : STD_LOGIC;
  signal dsp48e2_inst_n_4 : STD_LOGIC;
  signal dsp48e2_inst_n_40 : STD_LOGIC;
  signal dsp48e2_inst_n_41 : STD_LOGIC;
  signal dsp48e2_inst_n_42 : STD_LOGIC;
  signal dsp48e2_inst_n_43 : STD_LOGIC;
  signal dsp48e2_inst_n_44 : STD_LOGIC;
  signal dsp48e2_inst_n_45 : STD_LOGIC;
  signal dsp48e2_inst_n_46 : STD_LOGIC;
  signal dsp48e2_inst_n_47 : STD_LOGIC;
  signal dsp48e2_inst_n_48 : STD_LOGIC;
  signal dsp48e2_inst_n_49 : STD_LOGIC;
  signal dsp48e2_inst_n_5 : STD_LOGIC;
  signal dsp48e2_inst_n_50 : STD_LOGIC;
  signal dsp48e2_inst_n_51 : STD_LOGIC;
  signal dsp48e2_inst_n_52 : STD_LOGIC;
  signal dsp48e2_inst_n_53 : STD_LOGIC;
  signal dsp48e2_inst_n_54 : STD_LOGIC;
  signal dsp48e2_inst_n_6 : STD_LOGIC;
  signal dsp48e2_inst_n_7 : STD_LOGIC;
  signal dsp48e2_inst_n_8 : STD_LOGIC;
  signal dsp48e2_inst_n_9 : STD_LOGIC;
  signal NLW_dsp48e2_inst_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of dsp48e2_inst : label is "yes";
  attribute box_type : string;
  attribute box_type of dsp48e2_inst : label is "PRIMITIVE";
begin
dsp48e2_inst: unisim.vcomponents.DSP48E2
    generic map(
      ACASCREG => 1,
      ADREG => 0,
      ALUMODEREG => 1,
      AMULTSEL => "A",
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      AUTORESET_PRIORITY => "RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BMULTSEL => "B",
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 1,
      CARRYINSELREG => 1,
      CREG => 1,
      DREG => 0,
      INMODEREG => 0,
      IS_ALUMODE_INVERTED => B"0000",
      IS_CARRYIN_INVERTED => '0',
      IS_CLK_INVERTED => '0',
      IS_INMODE_INVERTED => B"00000",
      IS_OPMODE_INVERTED => B"000000000",
      IS_RSTALLCARRYIN_INVERTED => '0',
      IS_RSTALUMODE_INVERTED => '0',
      IS_RSTA_INVERTED => '0',
      IS_RSTB_INVERTED => '0',
      IS_RSTCTRL_INVERTED => '0',
      IS_RSTC_INVERTED => '0',
      IS_RSTD_INVERTED => '0',
      IS_RSTINMODE_INVERTED => '0',
      IS_RSTM_INVERTED => '0',
      IS_RSTP_INVERTED => '0',
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 1,
      PATTERN => X"000000000000",
      PREADDINSEL => "A",
      PREG => 1,
      RND => X"000000000000",
      SEL_MASK => "C",
      SEL_PATTERN => "C",
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48",
      USE_WIDEXOR => "FALSE",
      XORSIMD => "XOR12"
    )
        port map (
      A(29 downto 0) => B"000000000000000000000000000000",
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29) => dsp48e2_inst_n_24,
      ACOUT(28) => dsp48e2_inst_n_25,
      ACOUT(27) => dsp48e2_inst_n_26,
      ACOUT(26) => dsp48e2_inst_n_27,
      ACOUT(25) => dsp48e2_inst_n_28,
      ACOUT(24) => dsp48e2_inst_n_29,
      ACOUT(23) => dsp48e2_inst_n_30,
      ACOUT(22) => dsp48e2_inst_n_31,
      ACOUT(21) => dsp48e2_inst_n_32,
      ACOUT(20) => dsp48e2_inst_n_33,
      ACOUT(19) => dsp48e2_inst_n_34,
      ACOUT(18) => dsp48e2_inst_n_35,
      ACOUT(17) => dsp48e2_inst_n_36,
      ACOUT(16) => dsp48e2_inst_n_37,
      ACOUT(15) => dsp48e2_inst_n_38,
      ACOUT(14) => dsp48e2_inst_n_39,
      ACOUT(13) => dsp48e2_inst_n_40,
      ACOUT(12) => dsp48e2_inst_n_41,
      ACOUT(11) => dsp48e2_inst_n_42,
      ACOUT(10) => dsp48e2_inst_n_43,
      ACOUT(9) => dsp48e2_inst_n_44,
      ACOUT(8) => dsp48e2_inst_n_45,
      ACOUT(7) => dsp48e2_inst_n_46,
      ACOUT(6) => dsp48e2_inst_n_47,
      ACOUT(5) => dsp48e2_inst_n_48,
      ACOUT(4) => dsp48e2_inst_n_49,
      ACOUT(3) => dsp48e2_inst_n_50,
      ACOUT(2) => dsp48e2_inst_n_51,
      ACOUT(1) => dsp48e2_inst_n_52,
      ACOUT(0) => dsp48e2_inst_n_53,
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000000000000",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17) => dsp48e2_inst_n_6,
      BCOUT(16) => dsp48e2_inst_n_7,
      BCOUT(15) => dsp48e2_inst_n_8,
      BCOUT(14) => dsp48e2_inst_n_9,
      BCOUT(13) => dsp48e2_inst_n_10,
      BCOUT(12) => dsp48e2_inst_n_11,
      BCOUT(11) => dsp48e2_inst_n_12,
      BCOUT(10) => dsp48e2_inst_n_13,
      BCOUT(9) => dsp48e2_inst_n_14,
      BCOUT(8) => dsp48e2_inst_n_15,
      BCOUT(7) => dsp48e2_inst_n_16,
      BCOUT(6) => dsp48e2_inst_n_17,
      BCOUT(5) => dsp48e2_inst_n_18,
      BCOUT(4) => dsp48e2_inst_n_19,
      BCOUT(3) => dsp48e2_inst_n_20,
      BCOUT(2) => dsp48e2_inst_n_21,
      BCOUT(1) => dsp48e2_inst_n_22,
      BCOUT(0) => dsp48e2_inst_n_23,
      C(47 downto 0) => C(47 downto 0),
      CARRYCASCIN => '0',
      CARRYCASCOUT => dsp48e2_inst_n_0,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3) => dsp48e2_inst_n_54,
      CARRYOUT(2 downto 0) => NLW_dsp48e2_inst_CARRYOUT_UNCONNECTED(2 downto 0),
      CEA1 => '1',
      CEA2 => '1',
      CEAD => '1',
      CEALUMODE => '1',
      CEB1 => '1',
      CEB2 => '1',
      CEC => '1',
      CECARRYIN => '1',
      CECTRL => '1',
      CED => '1',
      CEINMODE => '1',
      CEM => '1',
      CEP => CE,
      CLK => clk,
      D(26 downto 0) => B"000000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => dsp48e2_inst_n_1,
      OPMODE(8 downto 0) => B"000110010",
      OVERFLOW => dsp48e2_inst_n_2,
      P(47 downto 0) => i(47 downto 0),
      PATTERNBDETECT => dsp48e2_inst_n_3,
      PATTERNDETECT => dsp48e2_inst_n_4,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => dsp48e2_inst_n_106,
      PCOUT(46) => dsp48e2_inst_n_107,
      PCOUT(45) => dsp48e2_inst_n_108,
      PCOUT(44) => dsp48e2_inst_n_109,
      PCOUT(43) => dsp48e2_inst_n_110,
      PCOUT(42) => dsp48e2_inst_n_111,
      PCOUT(41) => dsp48e2_inst_n_112,
      PCOUT(40) => dsp48e2_inst_n_113,
      PCOUT(39) => dsp48e2_inst_n_114,
      PCOUT(38) => dsp48e2_inst_n_115,
      PCOUT(37) => dsp48e2_inst_n_116,
      PCOUT(36) => dsp48e2_inst_n_117,
      PCOUT(35) => dsp48e2_inst_n_118,
      PCOUT(34) => dsp48e2_inst_n_119,
      PCOUT(33) => dsp48e2_inst_n_120,
      PCOUT(32) => dsp48e2_inst_n_121,
      PCOUT(31) => dsp48e2_inst_n_122,
      PCOUT(30) => dsp48e2_inst_n_123,
      PCOUT(29) => dsp48e2_inst_n_124,
      PCOUT(28) => dsp48e2_inst_n_125,
      PCOUT(27) => dsp48e2_inst_n_126,
      PCOUT(26) => dsp48e2_inst_n_127,
      PCOUT(25) => dsp48e2_inst_n_128,
      PCOUT(24) => dsp48e2_inst_n_129,
      PCOUT(23) => dsp48e2_inst_n_130,
      PCOUT(22) => dsp48e2_inst_n_131,
      PCOUT(21) => dsp48e2_inst_n_132,
      PCOUT(20) => dsp48e2_inst_n_133,
      PCOUT(19) => dsp48e2_inst_n_134,
      PCOUT(18) => dsp48e2_inst_n_135,
      PCOUT(17) => dsp48e2_inst_n_136,
      PCOUT(16) => dsp48e2_inst_n_137,
      PCOUT(15) => dsp48e2_inst_n_138,
      PCOUT(14) => dsp48e2_inst_n_139,
      PCOUT(13) => dsp48e2_inst_n_140,
      PCOUT(12) => dsp48e2_inst_n_141,
      PCOUT(11) => dsp48e2_inst_n_142,
      PCOUT(10) => dsp48e2_inst_n_143,
      PCOUT(9) => dsp48e2_inst_n_144,
      PCOUT(8) => dsp48e2_inst_n_145,
      PCOUT(7) => dsp48e2_inst_n_146,
      PCOUT(6) => dsp48e2_inst_n_147,
      PCOUT(5) => dsp48e2_inst_n_148,
      PCOUT(4) => dsp48e2_inst_n_149,
      PCOUT(3) => dsp48e2_inst_n_150,
      PCOUT(2) => dsp48e2_inst_n_151,
      PCOUT(1) => dsp48e2_inst_n_152,
      PCOUT(0) => dsp48e2_inst_n_153,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => dsp48e2_inst_n_5,
      XOROUT(7) => dsp48e2_inst_n_154,
      XOROUT(6) => dsp48e2_inst_n_155,
      XOROUT(5) => dsp48e2_inst_n_156,
      XOROUT(4) => dsp48e2_inst_n_157,
      XOROUT(3) => dsp48e2_inst_n_158,
      XOROUT(2) => dsp48e2_inst_n_159,
      XOROUT(1) => dsp48e2_inst_n_160,
      XOROUT(0) => dsp48e2_inst_n_161
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1\ is
  port (
    register_q_net : out STD_LOGIC;
    logical1_y_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : out STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1\ : entity is "single_reg_w_init";
end \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1\;

architecture STRUCTURE of \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1\ is
  signal \^register_q_net\ : STD_LOGIC;
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \fd_prim_array[0].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \op_mem_22_20[0]_i_1\ : label is "soft_lutpair24";
begin
  register_q_net <= \^register_q_net\;
\fd_prim_array[0].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => en(0),
      Q => \^register_q_net\,
      R => '0'
    );
\fd_prim_array[0].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^register_q_net\,
      I1 => inverter_op_net,
      O => logical1_y_net
    );
\op_mem_22_20[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^register_q_net\,
      O => internal_ip_12_1_bitnot
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1_2\ is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1_2\ : entity is "single_reg_w_init";
end \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1_2\;

architecture STRUCTURE of \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1_2\ is
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "TRUE";
begin
\fd_prim_array[0].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical1_y_net,
      D => '1',
      Q => CE,
      R => SINIT
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized3\ is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized3\ : entity is "single_reg_w_init";
end \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized3\;

architecture STRUCTURE of \fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized3\ is
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[10].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[10].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[11].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[11].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[12].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[12].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[13].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[13].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[14].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[14].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[15].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[15].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[16].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[16].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[17].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[17].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[18].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[18].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[19].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[19].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[1].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[1].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[20].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[20].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[21].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[21].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[22].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[22].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[23].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[23].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[24].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[24].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[25].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[25].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[26].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[26].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[27].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[27].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[28].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[28].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[29].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[29].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[2].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[2].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[30].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[30].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[31].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[31].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[32].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[32].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[33].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[33].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[34].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[34].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[35].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[35].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[36].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[36].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[37].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[37].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[38].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[38].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[39].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[39].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[3].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[3].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[40].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[40].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[41].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[41].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[42].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[42].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[43].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[43].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[44].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[44].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[45].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[45].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[46].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[46].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[47].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[47].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[4].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[4].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[5].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[5].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[6].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[6].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[7].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[7].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[8].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[8].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[9].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[9].bit_is_0.fdre_comp\ : label is "TRUE";
begin
\fd_prim_array[0].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(0),
      Q => fibonnaci_output(0),
      R => '0'
    );
\fd_prim_array[10].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(10),
      Q => fibonnaci_output(10),
      R => '0'
    );
\fd_prim_array[11].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(11),
      Q => fibonnaci_output(11),
      R => '0'
    );
\fd_prim_array[12].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(12),
      Q => fibonnaci_output(12),
      R => '0'
    );
\fd_prim_array[13].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(13),
      Q => fibonnaci_output(13),
      R => '0'
    );
\fd_prim_array[14].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(14),
      Q => fibonnaci_output(14),
      R => '0'
    );
\fd_prim_array[15].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(15),
      Q => fibonnaci_output(15),
      R => '0'
    );
\fd_prim_array[16].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(16),
      Q => fibonnaci_output(16),
      R => '0'
    );
\fd_prim_array[17].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(17),
      Q => fibonnaci_output(17),
      R => '0'
    );
\fd_prim_array[18].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(18),
      Q => fibonnaci_output(18),
      R => '0'
    );
\fd_prim_array[19].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(19),
      Q => fibonnaci_output(19),
      R => '0'
    );
\fd_prim_array[1].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(1),
      Q => fibonnaci_output(1),
      R => '0'
    );
\fd_prim_array[20].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(20),
      Q => fibonnaci_output(20),
      R => '0'
    );
\fd_prim_array[21].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(21),
      Q => fibonnaci_output(21),
      R => '0'
    );
\fd_prim_array[22].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(22),
      Q => fibonnaci_output(22),
      R => '0'
    );
\fd_prim_array[23].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(23),
      Q => fibonnaci_output(23),
      R => '0'
    );
\fd_prim_array[24].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(24),
      Q => fibonnaci_output(24),
      R => '0'
    );
\fd_prim_array[25].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(25),
      Q => fibonnaci_output(25),
      R => '0'
    );
\fd_prim_array[26].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(26),
      Q => fibonnaci_output(26),
      R => '0'
    );
\fd_prim_array[27].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(27),
      Q => fibonnaci_output(27),
      R => '0'
    );
\fd_prim_array[28].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(28),
      Q => fibonnaci_output(28),
      R => '0'
    );
\fd_prim_array[29].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(29),
      Q => fibonnaci_output(29),
      R => '0'
    );
\fd_prim_array[2].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(2),
      Q => fibonnaci_output(2),
      R => '0'
    );
\fd_prim_array[30].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(30),
      Q => fibonnaci_output(30),
      R => '0'
    );
\fd_prim_array[31].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(31),
      Q => fibonnaci_output(31),
      R => '0'
    );
\fd_prim_array[32].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(32),
      Q => fibonnaci_output(32),
      R => '0'
    );
\fd_prim_array[33].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(33),
      Q => fibonnaci_output(33),
      R => '0'
    );
\fd_prim_array[34].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(34),
      Q => fibonnaci_output(34),
      R => '0'
    );
\fd_prim_array[35].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(35),
      Q => fibonnaci_output(35),
      R => '0'
    );
\fd_prim_array[36].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(36),
      Q => fibonnaci_output(36),
      R => '0'
    );
\fd_prim_array[37].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(37),
      Q => fibonnaci_output(37),
      R => '0'
    );
\fd_prim_array[38].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(38),
      Q => fibonnaci_output(38),
      R => '0'
    );
\fd_prim_array[39].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(39),
      Q => fibonnaci_output(39),
      R => '0'
    );
\fd_prim_array[3].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(3),
      Q => fibonnaci_output(3),
      R => '0'
    );
\fd_prim_array[40].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(40),
      Q => fibonnaci_output(40),
      R => '0'
    );
\fd_prim_array[41].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(41),
      Q => fibonnaci_output(41),
      R => '0'
    );
\fd_prim_array[42].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(42),
      Q => fibonnaci_output(42),
      R => '0'
    );
\fd_prim_array[43].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(43),
      Q => fibonnaci_output(43),
      R => '0'
    );
\fd_prim_array[44].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(44),
      Q => fibonnaci_output(44),
      R => '0'
    );
\fd_prim_array[45].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(45),
      Q => fibonnaci_output(45),
      R => '0'
    );
\fd_prim_array[46].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(46),
      Q => fibonnaci_output(46),
      R => '0'
    );
\fd_prim_array[47].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(47),
      Q => fibonnaci_output(47),
      R => '0'
    );
\fd_prim_array[4].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(4),
      Q => fibonnaci_output(4),
      R => '0'
    );
\fd_prim_array[5].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(5),
      Q => fibonnaci_output(5),
      R => '0'
    );
\fd_prim_array[6].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(6),
      Q => fibonnaci_output(6),
      R => '0'
    );
\fd_prim_array[7].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(7),
      Q => fibonnaci_output(7),
      R => '0'
    );
\fd_prim_array[8].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(8),
      Q => fibonnaci_output(8),
      R => '0'
    );
\fd_prim_array[9].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => i(9),
      Q => fibonnaci_output(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_srlc33e is
  port (
    delay2_q_net : out STD_LOGIC;
    register_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_srlc33e : entity is "srlc33e";
end fibonnaci_bd_fibonnaci_1_0_srlc33e;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_srlc33e is
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \reg_array[0].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[0].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \reg_array[0].fde_used.u2\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \reg_array[0].fde_used.u2\ : label is "TRUE";
begin
\reg_array[0].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => register_q_net,
      Q => delay2_q_net,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_srlc33e_4 is
  port (
    delay1_q_net : out STD_LOGIC;
    delay2_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_srlc33e_4 : entity is "srlc33e";
end fibonnaci_bd_fibonnaci_1_0_srlc33e_4;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_srlc33e_4 is
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \reg_array[0].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[0].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \reg_array[0].fde_used.u2\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \reg_array[0].fde_used.u2\ : label is "TRUE";
begin
\reg_array[0].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => delay2_q_net,
      Q => delay1_q_net,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_sysgen_inverter_cd1e872ae9 is
  port (
    inverter_op_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_sysgen_inverter_cd1e872ae9 : entity is "sysgen_inverter_cd1e872ae9";
end fibonnaci_bd_fibonnaci_1_0_sysgen_inverter_cd1e872ae9;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_sysgen_inverter_cd1e872ae9 is
begin
\op_mem_22_20_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => internal_ip_12_1_bitnot,
      Q => inverter_op_net,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_sysgen_mux_a03ce3e092 is
  port (
    C : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    delay1_q_net : in STD_LOGIC;
    delay2_q_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_sysgen_mux_a03ce3e092 : entity is "sysgen_mux_a03ce3e092";
end fibonnaci_bd_fibonnaci_1_0_sysgen_mux_a03ce3e092;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_sysgen_mux_a03ce3e092 is
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of dsp48e2_inst_i_1 : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_10 : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_11 : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_12 : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_13 : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_14 : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_15 : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_16 : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_17 : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_18 : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_19 : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_2 : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_20 : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_21 : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_22 : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_23 : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_24 : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_25 : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_26 : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_27 : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_28 : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_29 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_3 : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_30 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_31 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_32 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_33 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_34 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_35 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_36 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_37 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_38 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_39 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_4 : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_40 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_41 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_42 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_43 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_44 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_45 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_46 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_47 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_48 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_5 : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_6 : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_7 : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_8 : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of dsp48e2_inst_i_9 : label is "soft_lutpair19";
begin
dsp48e2_inst_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(47),
      O => C(47)
    );
dsp48e2_inst_i_10: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(38),
      O => C(38)
    );
dsp48e2_inst_i_11: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(37),
      O => C(37)
    );
dsp48e2_inst_i_12: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(36),
      O => C(36)
    );
dsp48e2_inst_i_13: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(35),
      O => C(35)
    );
dsp48e2_inst_i_14: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(34),
      O => C(34)
    );
dsp48e2_inst_i_15: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(33),
      O => C(33)
    );
dsp48e2_inst_i_16: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(32),
      O => C(32)
    );
dsp48e2_inst_i_17: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(31),
      O => C(31)
    );
dsp48e2_inst_i_18: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(30),
      O => C(30)
    );
dsp48e2_inst_i_19: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(29),
      O => C(29)
    );
dsp48e2_inst_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(46),
      O => C(46)
    );
dsp48e2_inst_i_20: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(28),
      O => C(28)
    );
dsp48e2_inst_i_21: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(27),
      O => C(27)
    );
dsp48e2_inst_i_22: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(26),
      O => C(26)
    );
dsp48e2_inst_i_23: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(25),
      O => C(25)
    );
dsp48e2_inst_i_24: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(24),
      O => C(24)
    );
dsp48e2_inst_i_25: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(23),
      O => C(23)
    );
dsp48e2_inst_i_26: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(22),
      O => C(22)
    );
dsp48e2_inst_i_27: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(21),
      O => C(21)
    );
dsp48e2_inst_i_28: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(20),
      O => C(20)
    );
dsp48e2_inst_i_29: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(19),
      O => C(19)
    );
dsp48e2_inst_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(45),
      O => C(45)
    );
dsp48e2_inst_i_30: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(18),
      O => C(18)
    );
dsp48e2_inst_i_31: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(17),
      O => C(17)
    );
dsp48e2_inst_i_32: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(16),
      O => C(16)
    );
dsp48e2_inst_i_33: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(15),
      O => C(15)
    );
dsp48e2_inst_i_34: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(14),
      O => C(14)
    );
dsp48e2_inst_i_35: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(13),
      O => C(13)
    );
dsp48e2_inst_i_36: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(12),
      O => C(12)
    );
dsp48e2_inst_i_37: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(11),
      O => C(11)
    );
dsp48e2_inst_i_38: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(10),
      O => C(10)
    );
dsp48e2_inst_i_39: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(9),
      O => C(9)
    );
dsp48e2_inst_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(44),
      O => C(44)
    );
dsp48e2_inst_i_40: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(8),
      O => C(8)
    );
dsp48e2_inst_i_41: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(7),
      O => C(7)
    );
dsp48e2_inst_i_42: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(6),
      O => C(6)
    );
dsp48e2_inst_i_43: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(5),
      O => C(5)
    );
dsp48e2_inst_i_44: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(4),
      O => C(4)
    );
dsp48e2_inst_i_45: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(3),
      O => C(3)
    );
dsp48e2_inst_i_46: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(2),
      O => C(2)
    );
dsp48e2_inst_i_47: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(1),
      O => C(1)
    );
dsp48e2_inst_i_48: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => i(0),
      I1 => delay1_q_net,
      I2 => delay2_q_net,
      O => C(0)
    );
dsp48e2_inst_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(43),
      O => C(43)
    );
dsp48e2_inst_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(42),
      O => C(42)
    );
dsp48e2_inst_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(41),
      O => C(41)
    );
dsp48e2_inst_i_8: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(40),
      O => C(40)
    );
dsp48e2_inst_i_9: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => delay1_q_net,
      I1 => i(39),
      O => C(39)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_sysgen_relational_6dbb183b36 is
  port (
    SINIT : out STD_LOGIC;
    clk : in STD_LOGIC;
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_sysgen_relational_6dbb183b36 : entity is "sysgen_relational_6dbb183b36";
end fibonnaci_bd_fibonnaci_1_0_sysgen_relational_6dbb183b36;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_sysgen_relational_6dbb183b36 is
  signal \op_mem_37_22[0]_i_2_n_0\ : STD_LOGIC;
  signal \op_mem_37_22[0]_i_3_n_0\ : STD_LOGIC;
  signal result_12_3_rel : STD_LOGIC;
begin
\op_mem_37_22[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000000000"
    )
        port map (
      I0 => n(7),
      I1 => Q(7),
      I2 => n(6),
      I3 => Q(6),
      I4 => \op_mem_37_22[0]_i_2_n_0\,
      I5 => \op_mem_37_22[0]_i_3_n_0\,
      O => result_12_3_rel
    );
\op_mem_37_22[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => Q(3),
      I1 => n(3),
      I2 => n(5),
      I3 => Q(5),
      I4 => n(4),
      I5 => Q(4),
      O => \op_mem_37_22[0]_i_2_n_0\
    );
\op_mem_37_22[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => Q(0),
      I1 => n(0),
      I2 => n(2),
      I3 => Q(2),
      I4 => n(1),
      I5 => Q(1),
      O => \op_mem_37_22[0]_i_3_n_0\
    );
\op_mem_37_22_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => result_12_3_rel,
      Q => SINIT,
      R => '0'
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
c/wA5liyV/LPsKRmFzwxOzMM9n38OKoskM2eV12+p8ymcpS5TSWtutYPfQvZnGZZfd8i/h93sskE
aYtyaj9r82ZsRS//wjee3CGcJ96gsie1s/zVMyvtQwl06PGFCfBpzauOVKiMwENeLpUT1RKqAXkx
Yl5ZRwDQye7scTEiJ00=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pvq46JXLahp5XPx+a/0qqI+q3DAS5hdJHtrc58f+wKPIWSonA73Ry+sA2G22W5m9gcLjdutlrO3Z
tCFoOk9903pekANOyDnxNVC3XokdoOx60qR9SkTdoRSoFtoxsXGHf/DcXUII9M+W0bO/CDmYDcNo
r7aqLbU+SA6OqBOCM8rMYE4IRqWsN0B39RVdHWhmWVgQBS2mZk+30c3XYyN7rnCOE6eaGwaVtnwH
VfWH9pTe4g8uibOl93VQ7HnnI1im9xFEv0e1HXGZooWf4JBBcPjWG2olWoMegh1BWyXPDYsLai8q
DiMBE0Qcpk5n0TNTCsarWZUuaxcDrGxLdPdlKQ==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
mB8YWCR0O9x0T00SavylLJzD4EOwijo0xEcicZ6cVxQZWuyWbx+k/ZiPXGZlw54BI2rUVCcV2BLI
4gUw7aTkHqyMqWOZpc4RgAwB2x7+FB4EO/gBeGyMowJrid6yIiuOU1eXMIJlEudw057p9X069359
VOBwC7cPvZI8vSf4TAU=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
Q3No/YDkVIy0FiweeVvn76i7Ri3EOYVbYAiHi2wWauttiokshnXqj8dkiKMFGvPocjMgQabi5r+y
aL7TsVpBMAiOxtVu1Mt6MAqN751M3k7qrb0Z0nLX3H/YHpXC7njMit3jmOHIafYANCF1YyMgR06C
lsmoPymvHm7N9d9Bj92VCkDOO0UYArO9YpQYzlUCe4iN6Bawbjge00kwpPm06b+LF85F+tlqlAxx
ntSor+XsBKxptIxSH+4BJafJ02+0JVXsdURVaycuWGCJsvUAbWNiRoPeN2woA3V/7ZIp551OSSJA
FHwaGLDcmtxipE0tjMmg/fMt8sEatgUs9amLcA==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
jnx7WBfdUta1DP+YRTT3fGRtjq857NO8Wcmmz63XNNB7mnqRUarhreRnndqogngF5poSxm+Fp9Qe
5/N64PQhcrXe7INbzX7GqJBCYQaDzLlx56Ezocscr/wB/94g1XHh5C7L+OaGsz73/C6nTrTx+qoO
vYXsLhOATbupH15I0QqrflKRn191h77YQ6O9D2LbiFJLiBIlQibYncy/VYCVBL3bZwpru4o+gy64
EClBbsC0+k/WEH0aCsQDlF37rB3VMvcwl0smwqdm6RZ2gzh2ohWxtz+8yh604ISRnvEqw+NQyZQf
QshGn3q1u43MADSpPe9C5Gl4T6pk+LZ/JSs3lw==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
S4JCYpvS357WfAEsQX/qUC4UZCr/A2YWWyJiXN9E8HjVpOdVBXoy9Yw4qqWt5SAZDrW3fpCiU6Xk
I3QWXZAsQv0gGfjq5c+nhZBf5SZ75y594X6JmZur+YdJk/D0QxsIXGWxZsRjfV5PXynYs9YZuxMc
PY5DzwXE9IIacOBWm31qWbCIhMpZwoDkmkU6+q8bWNbhSwGwr+XN9yy9KdFMwoQUPjQ7CL0HdF+o
DYz5SXrTzlc+1BZNT82zYZqGwxDcghaR33/vWKZMzqeR3ZpnIUUZBKJIroCkx+oEaeczxK5/DBcc
t7cgRzglxN2qg60fApXAf3SDcJ/+weCZKL1nGw==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
Vjtlu8KNjnlNuUIE5zPRhhb8tB0OK/vR9xaBOqOYDrP2jeqyxMSFwVjyddbpvhJa4cs7tpaKRfqn
s4JFJ7oeyKOadS9yc/j1irJpOQQ4riipe4vewDCIq71FwpXqXOnRlt26x0r5rH9Y5eNCMItZs5II
8VnEtl8vauM5POdGNhFUGryFciFJg/7/xFV29uZxlno+WssvhIerE0b6i4Yj6PdEVf4KX2tMA8l9
g+sUhj5pwuErpZh8WwZYeve4N9FuVSUYlMmxJgpjPBPRdHXOtONBerkAJMxrr/1DhwILKg0RB3sm
rGYB7e6AiN9fJHD89spJ4K1S4h200ROiEbpNug==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
G43T8ZCfcyBws9KaAojYCDvIQxBJSUDk3BWoc7oxKs/Bh7fzJ8yxhRl3C4UER8pby+YR52a1OhxH
Gpcoj3PHLWs8FpQkDOgIbp7KEdqdbJ/7IjPbOWyn+Mjgni7Jk9ZsKLq023EGhEwxyz8KR492uBhP
y2S7Pkb9myeTsa6kHt6qseaYyHJG4Tt6iwEaQSFLscOQwGw2eNnH3Bm6v4ZEqL0W0iIpBqYvpeiE
GJApSzBSZ30dACWN2sN0OuBC0/IXNmR+syVqSB+PO/GN1n1p9E+ltyzmOgWeWiqBwxJhstmViafi
01TSaGccEU1yzCSNTWINZ7UhLf+0zGvHXdPZRblwHA91uxGramDe4ElhhYOLpbY8aKN1Tvst37Lw
Ev1cq+WJTrArjWnNufDZAxwO0huX9sDiT19/v28kSfYeTzFRxcyjCSRSjUxhmYMR+EM8DNfpvWFu
V2tqwwoQ35phMEIidKsu81KHd6hjUph5Ii3jbgSuDXYqHydSoflU4FZT

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
LTVGG4EqxAN35+EjEQ5dQgqkhUon8FKa6+oaA5F3/XQpOpJaz5NletAny4izGuEj/Rcko5Mb15Sv
55lokHX4MQDMfJEvj/xRT2uEHXNljDKmKN8zikxCTdy9H1PdStFfNS1CWujTtex7/zc9dxqgOd67
QcK7WbgKgh04q+osXEo4VG7R4xmwNDdiprgPhEOw+q0jLkLX9kdvNuzZ4KkdTBFHG2q2Ho4epXzg
wTRR/KDnf9ffxfSFCsxB49EOByzVzzdO2bud/VCR5VKw5dgQ3uTI6BTBEGKOe0igY+nZ2l6VtFv3
OL3+xEJUZheoPKRNA62H+2zw/prkdd2r+oBWOA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
gSIt6Gcm+lK60FzsxAEUMyvoezh5Trt57UhnIFHwCDtDxB5EpGG9UTE6OvvrIvrhVC0mwX7pqTTh
QvvL+kMEKPITR2PqEkecOqNwry4KAm6cBOjhKoOAdw+ce64EHB0l6NSRxGAZN9zPJqhHr7s0w9UY
qV3vKxJOR7yug+wLGqHKGpqqnXR7uTV8PafMrx390GrEmRmIR+jTNPyp8AKcgK/8NsfqkJmHqwws
gicdIEMuanY7JzIzbPI2a9/0sGHw/RQzUSSfuGajBbykuGvORASt2PJWf4BfgChmmxuf3iq3xPqm
Wqm06sBokD7WEj5NhnySFkNp44JajBYviCy3BA==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
HksTidqdrf3FlK7bKMc2fEmCq/Prmrs6OpVdMBWDjWQRPrnC4OIoGatOZuEI70Ed6el37RN6VRQw
LxjpoelOjPYInme8fxgdtI4c1FJ9EgF1U3hKcmbE7BNXcBoARB6GPd1MOHqlv6SSLeyPAQIDaie4
UgPu7Ug1PNF04G57V79uaCm/lTcQ1/g34Iwt4OoDn2J3w29T40bYCrZJfl+NYSZWNgQnyot/yMax
8HneinlKtQgLt1qcXXJbo4M/QThBwZiDzEgy+rsHxDsMFvkJTOTxKeQvvj7qf+DKyG8kntGPWktq
r7sxY/AK3Ytybuh3CeAIo+HiqJwKnb+6DekEww==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2624)
`protect data_block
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
Nds=
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci_rising_edge_detector is
  port (
    inverter_op_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci_rising_edge_detector : entity is "fibonnaci_rising_edge_detector";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci_rising_edge_detector;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_rising_edge_detector is
begin
inverter: entity work.fibonnaci_bd_fibonnaci_1_0_sysgen_inverter_cd1e872ae9
     port map (
      clk => clk,
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => inverter_op_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_synth_reg is
  port (
    delay2_q_net : out STD_LOGIC;
    register_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_synth_reg : entity is "synth_reg";
end fibonnaci_bd_fibonnaci_1_0_synth_reg;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_synth_reg is
begin
\partial_one.last_srlc33e\: entity work.fibonnaci_bd_fibonnaci_1_0_srlc33e
     port map (
      clk => clk,
      delay2_q_net => delay2_q_net,
      register_q_net => register_q_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_synth_reg_3 is
  port (
    delay1_q_net : out STD_LOGIC;
    delay2_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_synth_reg_3 : entity is "synth_reg";
end fibonnaci_bd_fibonnaci_1_0_synth_reg_3;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_synth_reg_3 is
begin
\partial_one.last_srlc33e\: entity work.fibonnaci_bd_fibonnaci_1_0_srlc33e_4
     port map (
      clk => clk,
      delay1_q_net => delay1_q_net,
      delay2_q_net => delay2_q_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1\ is
  port (
    register_q_net : out STD_LOGIC;
    logical1_y_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : out STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1\ : entity is "synth_reg_w_init";
end \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1\;

architecture STRUCTURE of \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1\
     port map (
      clk => clk,
      en(0) => en(0),
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => inverter_op_net,
      logical1_y_net => logical1_y_net,
      register_q_net => register_q_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1_1\ is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1_1\ : entity is "synth_reg_w_init";
end \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1_1\;

architecture STRUCTURE of \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1_1\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1_2\
     port map (
      CE => CE,
      SINIT => SINIT,
      clk => clk,
      logical1_y_net => logical1_y_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized3\ is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized3\ : entity is "synth_reg_w_init";
end \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized3\;

architecture STRUCTURE of \fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized3\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized3\
     port map (
      clk => clk,
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      i(47 downto 0) => i(47 downto 0)
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
VSyOFyGDZ1W6fgKogrrhGrIi73hkw8I//MapSVKWpgcqPsJfifiqo6iyFyYxbCmzjM7i/J4cGrWN
2RCHdY3jL3bkQWmDVD4Oe299PyN3J/Rbj2Q18a0zQsnpm90Yg4Qt0Bai2tiuzOkW3EeS5UQrgLp7
2on4PV2BPtQtA807pukUDqqckPLb3U66kbT58u+Tc8h79oZU2cg+WVAXq60ZPtdNNKcjlDVPBuKM
1x/dcS0xu9swxqN/dxKtnap3rbVPumcPGM19+lSO3a+VNs7umNmAwZeDfW/Lx5AlUe4f5UPiBFA3
gtMOn8fV4x8n3+vUXgiH92pM/E1GMwLZ9sbW8Q==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
DYasYuZMD2qaMrg6eDZPSyzV4YvAu2hrHL4mocav+NdvWy0ddJQKqcAcEgwxMv6Dxvsv4Ck7TkJg
5A7kwl9WouwuOjz8bk2ZR+PeGnNoW+CoOh8ikduRohONYxoBxzVrf9fNLFuSw8bXMIQlaxEQMY20
NWQmoOdsQSKE66lr8JbMoQZ/XAscYYahYIIYAieoIPM1aWxjdinoDWushVn8/tksoFmYlxER9yT3
cd8xO9rENqBQYNhlAgTUHasO+fgeBqZJ0VNdZJ62hMkFG1vE5O3iCUafaq6uCo9ksh/rhxvAaQYt
r3wnpLLMHN2DVKtse9XmK0LCffPB6oqPTIzgLg==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 3984)
`protect data_block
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
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay is
  port (
    delay1_q_net : out STD_LOGIC;
    delay2_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay : entity is "fibonnaci_xldelay";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay is
begin
\srl_delay.synth_reg_srl_inst\: entity work.fibonnaci_bd_fibonnaci_1_0_synth_reg_3
     port map (
      clk => clk,
      delay1_q_net => delay1_q_net,
      delay2_q_net => delay2_q_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay_0 is
  port (
    delay2_q_net : out STD_LOGIC;
    register_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay_0 : entity is "fibonnaci_xldelay";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay_0;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay_0 is
begin
\srl_delay.synth_reg_srl_inst\: entity work.fibonnaci_bd_fibonnaci_1_0_synth_reg
     port map (
      clk => clk,
      delay2_q_net => delay2_q_net,
      register_q_net => register_q_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister : entity is "fibonnaci_xlregister";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister is
begin
synth_reg_inst: entity work.\fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1_1\
     port map (
      CE => CE,
      SINIT => SINIT,
      clk => clk,
      logical1_y_net => logical1_y_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized0\ is
  port (
    register_q_net : out STD_LOGIC;
    logical1_y_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : out STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized0\ : entity is "fibonnaci_xlregister";
end \fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized0\;

architecture STRUCTURE of \fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized0\ is
begin
synth_reg_inst: entity work.\fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1\
     port map (
      clk => clk,
      en(0) => en(0),
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => inverter_op_net,
      logical1_y_net => logical1_y_net,
      register_q_net => register_q_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized1\ is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized1\ : entity is "fibonnaci_xlregister";
end \fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized1\;

architecture STRUCTURE of \fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized1\ is
begin
synth_reg_inst: entity work.\fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized3\
     port map (
      clk => clk,
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      i(47 downto 0) => i(47 downto 0)
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
jaqq6RynK4sB4cUiF7Z2Mk11tZRiGj+OSm2k6wOhYcmYvBbjrRuc2TmknGT/SE7QfuhuGkJ601UF
2fNZaej5MYSGALgQm0kGS/DNfSXtvcrNKlKfWuZO6Qu9RqvVZJc2Y21ap5vI9RYsML0jOKHt+m0L
zxFJhUNfGqvzbYfjgqQwAyOdBqVXZJ/sj6wrzd2bp83OCVzk4yc/RXVU7AZZNqGwbvdr7iXjOrfz
bAcLo3+CHwWBoxuJayM+/9VZ+Nee+0Zc9WAnzP3Cdj/k79m1QYDXxXR2yQZjjL8rJlmnZMNNSrNw
xpjdxWtPWClcjDMUG9mVEkjiRQSnal4MjNct6Q==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
3EsfozgZbmn7PCrh7AWTLk7PXAo2L0U9TUFaifAtdRtcGZFzFR+xkwcKcLKG6Sk4Fsa9ir3ncryE
5F4c3JAtSbLa5k+srvYfhNPo88hqWUwfccnz2ekjcvaN/LS+OTmPjKNzV/wTkTzLgNyKLlUssjiu
YteW6tZz7OR3Dtb5Jamf0i+oJT5MxWO6g6w4eDyEBd9SKagfg+TtB9RP9eTeJ2pNBw9we6q+xyYz
j+oKG9tO1gRBX3lXT9I0M3whmp0fqNOf3cTj+M0EK0iLdKunQyWYIysUx6kUDPDYZhPJx4bE5PTJ
iDLuRwYV8tdGcfmh9JMf/2x3kdEP3bpLWaGqDw==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 864)
`protect data_block
T/mwrzG3ZyD4iC6+3icJD0XGsuj37OLuYZInRgxEOGoFZsfYmkGIpM5rLmNfpUn6aMxHACmol21H
2wOnFinDak+8Panyu4QGcimE4AsOH7nxC6jZp+a9mxUcja6sMXVBje4jrvo/O3R6LAt4nZb0V/6D
u7EgQIVgxQ56TQOq5Uht1YeqaAiuutzNMt9Qe10m0eBimCC6Lp3iKIKaG7mT8lfDSwzDQL2WXio4
gr5FJ1vUuioeqR0SApCVxpYy7L8xIBIJ9x38C7aTF4xJkhkA6gutDwdle5j0lCtJ37xROZW3OFRb
SBmYOR5EOzZKZ57pI1hH13XtcYDbaceiR/7xZu8KS6mcghpVFD4zKrf0HN2cAa+jSUxmnhd3hv+L
BvB5rhbGZMVCi9+UszCREETm/FGoVvKPSU8ZA9IgQ8/ejlyrIIN6tO88lJCFzSSHPALn7CDAVKB3
4xmVcM86PFPbHSFtQ6fE7mTjs5oIrlClvzaBpXChzNyZi0zD6IPpJ+XYLe2259ggEm4DTpkcfMra
VwmGdPZAvTilJvZRw1jhulKdlW5vEtzuRHP8eqbVxn4lnUzC9SFlliGal9Y34NmYcHYgFyJgErRA
MtmQFtfHTMfRhqrHWTTK+3lGMa3kRQsfHvdWzg9mua0cs1jAfBfroteVikM3lqXAZ7iEaaOoMJLJ
AMPhwyCH4uSWVcX4q5DNKu7xDITwxWh4dLwKTQxVonrlUoir0Qv/A0J8k49dSxM9ddmBcgDg7lvv
Is/TNAwQQjsI5z5DWczoD/wXkX1+6lJQFfu72K95+Lkz2kEmou2mqKI7S7CFcifPWMh4H7gcarB2
AANvhQmcXuZwkg09CXfx/ZKBk43YP0w6YQJr1tfLk15OdrsLpPU/A9b0kjmB6i8/gPiIvOmeAoTd
SX8YREIuXOyOUBjtLyglVLqEwY7KVFzcJ/nKCPYpAHA+Q22NuqcMhtTedqjpHiZQqAqHLZSP7/ju
iEAOxqIz0aN2R5XAw1gHTedHXK3qczILS3y0fmfb8LpfvZj1nwPKBiEZ9R/CvWrBkf1oa7iV0w+k
bk0eSnj1zWcbciCOsTkJBCsoWOZhMso3uk+ih2BDRnHg65EGRs3NwEsq4/solzLyoE2Nl50O/hdf
Ol+l/0hibx3Z
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci_en_latch_rising_edge is
  port (
    CE : out STD_LOGIC;
    inverter_op_net : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC;
    internal_ip_12_1_bitnot : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci_en_latch_rising_edge : entity is "fibonnaci_en_latch_rising_edge";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci_en_latch_rising_edge;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_en_latch_rising_edge is
begin
latch_register: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister
     port map (
      CE => CE,
      SINIT => SINIT,
      clk => clk,
      logical1_y_net => logical1_y_net
    );
rising_edge_detector: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci_rising_edge_detector
     port map (
      clk => clk,
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => inverter_op_net
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
nxdjKU8CIQ6fwHPCPP82iusPg10ebLQp/ViIYHLzFbq5z5z+/MvaANcxjKzcxavoEbH30kApj/CH
InmRwxspOJ7/xQbxMId/dAi7XKsMq7+WzKmRw6k3pgczISaZrrSV8dM+OxDl2tktNUlYq3Dw/GpT
rFCyqwC3Hlx/R0fffOlVgsMBBwFLP31fLaPtdp2iMIp9i8+ykBybWv52CPDleGjL8qad0GznEJ4s
2tNqxiJfkGmJhaK49bhhzjKVV18U3JAmahb9gxKWRaxtQdr6jGukXFL9frhqEQV2thy3+C7XpGDp
VoP01EMpDVBEeKrcDAxszJbPbijhMUm5kYjLRg==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
HIVozcSbNeJVGMsbA0/Q85kAXB5Qf27paulKgmO4EO/rtSN+eq6upNdB5pdEmi9X9OxKa2NsmRMn
SFqQDe28Yye6CgDrygfLcvTlNEfcwnRwz4YH5zpbAelcY0IKU85ibF2kjG40KsfT3bsrhj+xSMAy
++6F9Q88C657S/07ICZbrbYJONShtFtb//52coyFzZfuhFKpRwlcMRYJd/XDUiy7U7GatBUan5Vf
MZHjZT2ihqpzXmcZ631bj8yUH+hza1tn2E8vQL+9mEo5XLlO1LMKT/O2s15V8fVRa7RQ7CBe+wAE
bJBbWXAGEGEZ7H1azVOwc524cpnwgGgbT3kxqA==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12896)
`protect data_block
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
ULQGERGF2wUrcmPTkDM=
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0 is
  port (
    CLK : in STD_LOGIC;
    CE : in STD_LOGIC;
    SINIT : in STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0 : entity is "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0 : entity is "fibonnaci_c_counter_binary_v12_0_i0";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0 : entity is "c_counter_binary_v12_0_15,Vivado 2022.2";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0 is
  signal NLW_U0_THRESH0_UNCONNECTED : STD_LOGIC;
  attribute C_AINIT_VAL : string;
  attribute C_AINIT_VAL of U0 : label is "0";
  attribute C_CE_OVERRIDES_SYNC : integer;
  attribute C_CE_OVERRIDES_SYNC of U0 : label is 0;
  attribute C_FB_LATENCY : integer;
  attribute C_FB_LATENCY of U0 : label is 0;
  attribute C_HAS_CE : integer;
  attribute C_HAS_CE of U0 : label is 1;
  attribute C_HAS_SCLR : integer;
  attribute C_HAS_SCLR of U0 : label is 0;
  attribute C_HAS_SINIT : integer;
  attribute C_HAS_SINIT of U0 : label is 1;
  attribute C_HAS_SSET : integer;
  attribute C_HAS_SSET of U0 : label is 0;
  attribute C_IMPLEMENTATION : integer;
  attribute C_IMPLEMENTATION of U0 : label is 0;
  attribute C_SCLR_OVERRIDES_SSET : integer;
  attribute C_SCLR_OVERRIDES_SSET of U0 : label is 1;
  attribute C_SINIT_VAL : string;
  attribute C_SINIT_VAL of U0 : label is "0";
  attribute C_VERBOSITY : integer;
  attribute C_VERBOSITY of U0 : label is 0;
  attribute C_WIDTH : integer;
  attribute C_WIDTH of U0 : label is 8;
  attribute C_XDEVICEFAMILY : string;
  attribute C_XDEVICEFAMILY of U0 : label is "zynquplus";
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of U0 : label is "soft";
  attribute c_count_by : string;
  attribute c_count_by of U0 : label is "1";
  attribute c_count_mode : integer;
  attribute c_count_mode of U0 : label is 0;
  attribute c_count_to : string;
  attribute c_count_to of U0 : label is "1";
  attribute c_has_load : integer;
  attribute c_has_load of U0 : label is 0;
  attribute c_has_thresh0 : integer;
  attribute c_has_thresh0 of U0 : label is 0;
  attribute c_latency : integer;
  attribute c_latency of U0 : label is 1;
  attribute c_load_low : integer;
  attribute c_load_low of U0 : label is 0;
  attribute c_restrict_count : integer;
  attribute c_restrict_count of U0 : label is 0;
  attribute c_thresh0_value : string;
  attribute c_thresh0_value of U0 : label is "1";
  attribute downgradeipidentifiedwarnings of U0 : label is "yes";
  attribute is_du_within_envelope : string;
  attribute is_du_within_envelope of U0 : label is "true";
  attribute x_interface_info : string;
  attribute x_interface_info of CE : signal is "xilinx.com:signal:clockenable:1.0 ce_intf CE";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of CE : signal is "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH";
  attribute x_interface_info of CLK : signal is "xilinx.com:signal:clock:1.0 clk_intf CLK";
  attribute x_interface_parameter of CLK : signal is "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:thresh0_intf:l_intf:load_intf:up_intf:sinit_intf:sset_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of SINIT : signal is "xilinx.com:signal:data:1.0 sinit_intf DATA";
  attribute x_interface_parameter of SINIT : signal is "XIL_INTERFACENAME sinit_intf, LAYERED_METADATA undef";
  attribute x_interface_info of Q : signal is "xilinx.com:signal:data:1.0 q_intf DATA";
  attribute x_interface_parameter of Q : signal is "XIL_INTERFACENAME q_intf, LAYERED_METADATA undef";
begin
U0: entity work.fibonnaci_bd_fibonnaci_1_0_c_counter_binary_v12_0_15
     port map (
      CE => CE,
      CLK => CLK,
      L(7 downto 0) => B"00000000",
      LOAD => '0',
      Q(7 downto 0) => Q(7 downto 0),
      SCLR => '0',
      SINIT => SINIT,
      SSET => '0',
      THRESH0 => NLW_U0_THRESH0_UNCONNECTED,
      UP => '1'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlcounter_free is
  port (
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    CE : in STD_LOGIC;
    SINIT : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlcounter_free : entity is "fibonnaci_xlcounter_free";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlcounter_free;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlcounter_free is
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \comp0.core_instance0\ : label is "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \comp0.core_instance0\ : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \comp0.core_instance0\ : label is "c_counter_binary_v12_0_15,Vivado 2022.2";
begin
\comp0.core_instance0\: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0
     port map (
      CE => CE,
      CLK => clk,
      Q(7 downto 0) => Q(7 downto 0),
      SINIT => SINIT
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci_struct is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    n : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci_struct : entity is "fibonnaci_struct";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci_struct;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci_struct is
  signal counter_op_net : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal delay1_q_net : STD_LOGIC;
  signal delay2_q_net : STD_LOGIC;
  signal dsp48e2_p_net : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal internal_ip_12_1_bitnot : STD_LOGIC;
  signal latch_register_q_net : STD_LOGIC;
  signal logical1_y_net : STD_LOGIC;
  signal mux_y_net : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal register_q_net : STD_LOGIC;
  signal relational_op_net : STD_LOGIC;
  signal \rising_edge_detector/inverter_op_net\ : STD_LOGIC;
begin
counter: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlcounter_free
     port map (
      CE => latch_register_q_net,
      Q(7 downto 0) => counter_op_net(7 downto 0),
      SINIT => relational_op_net,
      clk => clk
    );
delay1: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay
     port map (
      clk => clk,
      delay1_q_net => delay1_q_net,
      delay2_q_net => delay2_q_net
    );
delay2: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay_0
     port map (
      clk => clk,
      delay2_q_net => delay2_q_net,
      register_q_net => register_q_net
    );
dsp48e2: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldsp48e2
     port map (
      C(47 downto 0) => mux_y_net(47 downto 0),
      CE => latch_register_q_net,
      clk => clk,
      i(47 downto 0) => dsp48e2_p_net(47 downto 0)
    );
en_latch_rising_edge: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci_en_latch_rising_edge
     port map (
      CE => latch_register_q_net,
      SINIT => relational_op_net,
      clk => clk,
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => \rising_edge_detector/inverter_op_net\,
      logical1_y_net => logical1_y_net
    );
mux: entity work.fibonnaci_bd_fibonnaci_1_0_sysgen_mux_a03ce3e092
     port map (
      C(47 downto 0) => mux_y_net(47 downto 0),
      delay1_q_net => delay1_q_net,
      delay2_q_net => delay2_q_net,
      i(47 downto 0) => dsp48e2_p_net(47 downto 0)
    );
register1: entity work.\fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized1\
     port map (
      clk => clk,
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      i(47 downto 0) => dsp48e2_p_net(47 downto 0)
    );
register_x0: entity work.\fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized0\
     port map (
      clk => clk,
      en(0) => en(0),
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => \rising_edge_detector/inverter_op_net\,
      logical1_y_net => logical1_y_net,
      register_q_net => register_q_net
    );
relational: entity work.fibonnaci_bd_fibonnaci_1_0_sysgen_relational_6dbb183b36
     port map (
      Q(7 downto 0) => counter_op_net(7 downto 0),
      SINIT => relational_op_net,
      clk => clk,
      n(7 downto 0) => n(7 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0_fibonnaci is
  port (
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of fibonnaci_bd_fibonnaci_1_0_fibonnaci : entity is "fibonnaci";
end fibonnaci_bd_fibonnaci_1_0_fibonnaci;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0_fibonnaci is
begin
fibonnaci_struct: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci_struct
     port map (
      clk => clk,
      en(0) => en(0),
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      n(7 downto 0) => n(7 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_fibonnaci_1_0 is
  port (
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of fibonnaci_bd_fibonnaci_1_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of fibonnaci_bd_fibonnaci_1_0 : entity is "fibonnaci_bd_fibonnaci_1_0,fibonnaci,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of fibonnaci_bd_fibonnaci_1_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of fibonnaci_bd_fibonnaci_1_0 : entity is "sysgen";
  attribute x_core_info : string;
  attribute x_core_info of fibonnaci_bd_fibonnaci_1_0 : entity is "fibonnaci,Vivado 2022.2";
end fibonnaci_bd_fibonnaci_1_0;

architecture STRUCTURE of fibonnaci_bd_fibonnaci_1_0 is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN fibonnaci_bd_clk, INSERT_VIP 0";
  attribute x_interface_info of en : signal is "xilinx.com:signal:data:1.0 en DATA";
  attribute x_interface_parameter of en : signal is "XIL_INTERFACENAME en, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
  attribute x_interface_info of fibonnaci_output : signal is "xilinx.com:signal:data:1.0 fibonnaci_output DATA";
  attribute x_interface_parameter of fibonnaci_output : signal is "XIL_INTERFACENAME fibonnaci_output, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute x_interface_info of n : signal is "xilinx.com:signal:data:1.0 n DATA";
  attribute x_interface_parameter of n : signal is "XIL_INTERFACENAME n, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 8} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
begin
U0: entity work.fibonnaci_bd_fibonnaci_1_0_fibonnaci
     port map (
      clk => clk,
      en(0) => en(0),
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      n(7 downto 0) => n(7 downto 0)
    );
end STRUCTURE;
