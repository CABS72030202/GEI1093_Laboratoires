-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Mon Nov  2 14:34:49 2026
-- Host        : Portable_Yohan running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/yoyol/lab02/lab02.gen/sources_1/bd/design_1/ip/design_1_fibonnaci_0_0/design_1_fibonnaci_0_0_sim_netlist.vhdl
-- Design      : design_1_fibonnaci_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu1cg-sbva484-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fibonnaci_0_0_fibonnaci_xldsp48e2 is
  port (
    i : out STD_LOGIC_VECTOR ( 47 downto 0 );
    CE : in STD_LOGIC;
    clk : in STD_LOGIC;
    C : in STD_LOGIC_VECTOR ( 47 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci_xldsp48e2 : entity is "fibonnaci_xldsp48e2";
end design_1_fibonnaci_0_0_fibonnaci_xldsp48e2;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci_xldsp48e2 is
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
entity \design_1_fibonnaci_0_0_single_reg_w_init__parameterized1\ is
  port (
    register_q_net : out STD_LOGIC;
    logical1_y_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : out STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fibonnaci_0_0_single_reg_w_init__parameterized1\ : entity is "single_reg_w_init";
end \design_1_fibonnaci_0_0_single_reg_w_init__parameterized1\;

architecture STRUCTURE of \design_1_fibonnaci_0_0_single_reg_w_init__parameterized1\ is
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
entity \design_1_fibonnaci_0_0_single_reg_w_init__parameterized1_2\ is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fibonnaci_0_0_single_reg_w_init__parameterized1_2\ : entity is "single_reg_w_init";
end \design_1_fibonnaci_0_0_single_reg_w_init__parameterized1_2\;

architecture STRUCTURE of \design_1_fibonnaci_0_0_single_reg_w_init__parameterized1_2\ is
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
entity \design_1_fibonnaci_0_0_single_reg_w_init__parameterized3\ is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fibonnaci_0_0_single_reg_w_init__parameterized3\ : entity is "single_reg_w_init";
end \design_1_fibonnaci_0_0_single_reg_w_init__parameterized3\;

architecture STRUCTURE of \design_1_fibonnaci_0_0_single_reg_w_init__parameterized3\ is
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
entity design_1_fibonnaci_0_0_srlc33e is
  port (
    delay2_q_net : out STD_LOGIC;
    register_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_srlc33e : entity is "srlc33e";
end design_1_fibonnaci_0_0_srlc33e;

architecture STRUCTURE of design_1_fibonnaci_0_0_srlc33e is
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
entity design_1_fibonnaci_0_0_srlc33e_4 is
  port (
    delay1_q_net : out STD_LOGIC;
    delay2_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_srlc33e_4 : entity is "srlc33e";
end design_1_fibonnaci_0_0_srlc33e_4;

architecture STRUCTURE of design_1_fibonnaci_0_0_srlc33e_4 is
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
entity design_1_fibonnaci_0_0_sysgen_inverter_cd1e872ae9 is
  port (
    inverter_op_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_sysgen_inverter_cd1e872ae9 : entity is "sysgen_inverter_cd1e872ae9";
end design_1_fibonnaci_0_0_sysgen_inverter_cd1e872ae9;

architecture STRUCTURE of design_1_fibonnaci_0_0_sysgen_inverter_cd1e872ae9 is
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
entity design_1_fibonnaci_0_0_sysgen_mux_a03ce3e092 is
  port (
    C : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    delay1_q_net : in STD_LOGIC;
    delay2_q_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_sysgen_mux_a03ce3e092 : entity is "sysgen_mux_a03ce3e092";
end design_1_fibonnaci_0_0_sysgen_mux_a03ce3e092;

architecture STRUCTURE of design_1_fibonnaci_0_0_sysgen_mux_a03ce3e092 is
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
entity design_1_fibonnaci_0_0_sysgen_relational_6dbb183b36 is
  port (
    SINIT : out STD_LOGIC;
    clk : in STD_LOGIC;
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_sysgen_relational_6dbb183b36 : entity is "sysgen_relational_6dbb183b36";
end design_1_fibonnaci_0_0_sysgen_relational_6dbb183b36;

architecture STRUCTURE of design_1_fibonnaci_0_0_sysgen_relational_6dbb183b36 is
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
iaS38+0rOEblh7Gcpzx3KhmrSO7d9V96B2E2DqF1ENs0gILwrGdtbKxMDJ+ltKWuHkZUxWqqoC/0
DnvnfNeQ/xv/l+GHlnI5SEyWsnowJRvuOQBiOGY2xSX97QnLgR2HKNwXQjS00H7NX48f9I3UDMdS
WGXolQdnaoHH5dT0IrkyvXHMihVufs/hsY4zBXGYryMBv5UlRkIZxn2wq/lAJACfEClAuG2a9RaX
IF+pYcpf/EI/LaRaE3IsiIpn6AMvjJUpOyZLCdb3fW4m0XOlqHznPn72N87X0PCs168UF/BRbXO/
nSnVcEbClcGRjhKFBUm93p3cpkpHnSn8u7RcWA==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
MmW1jzrnxPoBZSiYP3yr96Q096rJMfqihfBudGE3xCHIrFTy30BLf1wyc3R+4fea4jp4EQtBoke0
SEGiI+vcOSYcPDricCWX/0Kr1A+nC1k8C6Ynqcj7AN/tbcihGva/ICdMH1LazTwjxN1Up3rNbyT2
MC+nlJ4CC9D3uet8yuCXJhporXInWI9zfHWQGJUPVbXsVV+e3nU5/kdPU2jlj66U4OYfc5NbmoQZ
S+oEm9ygC/7Sx8roxIPsXI6eQRwP5bTiCFW8/9vFBeJlrYR0RaT/YVHfPhR4F7hGlMO250PALrnm
X6+8F6IOYML0Eugkt3HMLFCQHraQJormfy9Zfg==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2608)
`protect data_block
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
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fibonnaci_0_0_fibonnaci_rising_edge_detector is
  port (
    inverter_op_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci_rising_edge_detector : entity is "fibonnaci_rising_edge_detector";
end design_1_fibonnaci_0_0_fibonnaci_rising_edge_detector;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci_rising_edge_detector is
begin
inverter: entity work.design_1_fibonnaci_0_0_sysgen_inverter_cd1e872ae9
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
entity design_1_fibonnaci_0_0_synth_reg is
  port (
    delay2_q_net : out STD_LOGIC;
    register_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_synth_reg : entity is "synth_reg";
end design_1_fibonnaci_0_0_synth_reg;

architecture STRUCTURE of design_1_fibonnaci_0_0_synth_reg is
begin
\partial_one.last_srlc33e\: entity work.design_1_fibonnaci_0_0_srlc33e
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
entity design_1_fibonnaci_0_0_synth_reg_3 is
  port (
    delay1_q_net : out STD_LOGIC;
    delay2_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_synth_reg_3 : entity is "synth_reg";
end design_1_fibonnaci_0_0_synth_reg_3;

architecture STRUCTURE of design_1_fibonnaci_0_0_synth_reg_3 is
begin
\partial_one.last_srlc33e\: entity work.design_1_fibonnaci_0_0_srlc33e_4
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
entity \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1\ is
  port (
    register_q_net : out STD_LOGIC;
    logical1_y_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : out STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1\ : entity is "synth_reg_w_init";
end \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1\;

architecture STRUCTURE of \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\design_1_fibonnaci_0_0_single_reg_w_init__parameterized1\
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
entity \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1_1\ is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1_1\ : entity is "synth_reg_w_init";
end \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1_1\;

architecture STRUCTURE of \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1_1\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\design_1_fibonnaci_0_0_single_reg_w_init__parameterized1_2\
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
entity \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized3\ is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized3\ : entity is "synth_reg_w_init";
end \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized3\;

architecture STRUCTURE of \design_1_fibonnaci_0_0_synth_reg_w_init__parameterized3\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\design_1_fibonnaci_0_0_single_reg_w_init__parameterized3\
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
WoAP8Gd3W+SERfsauQAOVvAkLDvtoTAhXh4npf5Okssku5txpF5CzK/wShhsc5T2VxQ6TxvDbwdD
FSZUNbPZkmiaA4fH65zymFoO2tXz41aO2TUJw/z2cem2HDp0HoFEJmEtldCyETm6/l44VlBu27lE
IIu23kRqknZUdClHC6DAzWw9TjRhetk+qFDVhyf9M1MH0SNd4JG1uGJPJpXdNFDj35QRy70KrSkf
C0eIjR8+nG/6AditxHd1k/LZYyFcAagnIbTEQwIkOmoKhcn/k0w5TyOqMhhEehbz8AykBpAbLujA
A3DZiSihcziHy3/tqKVra6DHx4eD+0gCqwhJnw==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
2mutTXhF+OUgKd7LJkQNk4i/WXlHbLNWyUkaSHTqorAhsTjCQdqgm2Nj78blemhREARoCjI1y9cF
N8ViKnO2Y9oc7FFzrZvjfQrxSfW0qK55uXNjvNex3c0Lf/d6JsgENhJzCGlMRZwCi/bT+Z8x1XtT
IaAgDA79is+dNqxwsLTU6/RcJZy0hq9Nub3uFxznoUVPEaQlCD3CvbQdkY+pcdtUXxSkjeM1z+/X
4300YNuJghLf6JoapOs41HcuMvWCt6+A1HAN4fwUZ4mI+VUfT/R4nhB4SNdlQBqJjEK4IX0Z6jmI
7YmQikuY16VlPLHondDnRkov80jS7JJyLfUoLQ==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 3968)
`protect data_block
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
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fibonnaci_0_0_fibonnaci_xldelay is
  port (
    delay1_q_net : out STD_LOGIC;
    delay2_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci_xldelay : entity is "fibonnaci_xldelay";
end design_1_fibonnaci_0_0_fibonnaci_xldelay;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci_xldelay is
begin
\srl_delay.synth_reg_srl_inst\: entity work.design_1_fibonnaci_0_0_synth_reg_3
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
entity design_1_fibonnaci_0_0_fibonnaci_xldelay_0 is
  port (
    delay2_q_net : out STD_LOGIC;
    register_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci_xldelay_0 : entity is "fibonnaci_xldelay";
end design_1_fibonnaci_0_0_fibonnaci_xldelay_0;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci_xldelay_0 is
begin
\srl_delay.synth_reg_srl_inst\: entity work.design_1_fibonnaci_0_0_synth_reg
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
entity design_1_fibonnaci_0_0_fibonnaci_xlregister is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci_xlregister : entity is "fibonnaci_xlregister";
end design_1_fibonnaci_0_0_fibonnaci_xlregister;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci_xlregister is
begin
synth_reg_inst: entity work.\design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1_1\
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
entity \design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized0\ is
  port (
    register_q_net : out STD_LOGIC;
    logical1_y_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : out STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized0\ : entity is "fibonnaci_xlregister";
end \design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized0\;

architecture STRUCTURE of \design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized0\ is
begin
synth_reg_inst: entity work.\design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1\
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
entity \design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized1\ is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized1\ : entity is "fibonnaci_xlregister";
end \design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized1\;

architecture STRUCTURE of \design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized1\ is
begin
synth_reg_inst: entity work.\design_1_fibonnaci_0_0_synth_reg_w_init__parameterized3\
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
Ipz1dUmB0BSj4760pw5DITpYdWpqlqvEdul0VsyKI92PK4PgVm3S6d+Oec2rmVyji3xgDum+CNsN
sgIgaeI7P65eRtYOrwrsHUMJ/Kgg3iSijGnw4gDf8ewUIg7BODpTuT7Q0jBvgrprV+BjAvo57ZZA
T1nbK0KlIBdK3TQfnIwz3Pu/EkWwNh8Fig7wuVeNVrygISHfSb5FildQkSnOsYmVgd3y2OzLd1Op
2LQVBhsO56TH271pQ6DZKnkkNd7yeVJX8ApOT3lv/DJaP5KSc5DICiVanrezKKbyc021kvIruKr3
Jmlb6aJkwP8cwbxv1PBN31fSsikC4ACb0Q8aJA==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
m/pTwfs2EH8QKcR+pmPqqRFDDo5KBwfQzZwnxWH1XXU4TuDSMjuoW5ZcZx5bFYhOTC1r7Pl1RbTX
twLou3cyqoHUtfpmTHaLdjgryI41yyTW6mPkomWQ5ghegTqO092d+xhjZabbqBxnNMX/uM9we+ob
/2vJwGkCEzUb98+z8z4VelMCsn4z1KsPwP4599ofYWH5jl7rpCffGM/dw/1No6d5Afx4q4vWPDPE
7duZ9KeEW4zhB0mQOxH/wXyrPI6uIRu/osLnpE/bHklZ5bPJ1pK5GEmOa0CjahLV7KpwhiqKztb6
NZ48/qX0j3zdXy0ws//IDqAEBRZSITe/ohf6Zw==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 848)
`protect data_block
RoOeIF44iDaW0ivq/N8HDcVcR5IqWpRHzX9jfOwKRjgTvq7LO4U9D0U21ZO4gmRN0w1ZjkY0mrXQ
Zhr8F7xos3FVDKCqCOEd5uMeIY2Vi5KBq1WhCs5wWTBGD7Nrxl2GOohPvy+4yodvgKfHXNBLGezg
kiCcEv2NFO0GderIIZyudsgTkQg9rqxUB2hK3W1HWIAKoa1JZ3aCpj3PtTdZmAMtWVeEI9glSwyu
RSh6/sAbahJtDZ40Z3m1rrag0IT+cPqcC3YIpbL3ddb08Xg9zFHu7ogtH7nZn/xeJ+/2jaLngi8E
g8jXVIsvImROP3MLpD3bpjwJJ2PVw4cEP3AEOqCOx+8yUwK9ffKfiaK7OFK2Jyh5JyXQHy1QKlPU
mE4Z9fVssDSuXvDsbIPGNCVO7SIrEG3rlMksb5ii290Dvr2cOEBZi557CT1plRiCnVuNBkzpf51d
30op6nKC+kOCiDaVA3QMzjgs4FdonixDUKiGJKnLl7FazQHNHcyzZX/DG87ALrRqmHsAbWwGgX3S
ABPXfWxjZRlUBhVXiSeJIPYXcOP/JGdzWFALHA45eg5lnFNA0Tl/C/nZFheNn9x/ahLIIP/59rF3
Lc1nuFpKYsqhEYehJDSTiaG/HXbLB7JwNnZN/6czt5PmkY0l7oK7kH4lRXugmSbTK714GM3R0UVU
UuqzSUMDjAonhR710UuQBGCnxMMT5sFO5lY+vSosF4x7AocqejUM4Jt5BEPLCdSD6KZOvw62bYdR
NR4SVNfdqAAgv9PYfioRomqv3h8gAsZ9ZyFq0MfH8GT13iug/Tl67fMMIzYBSh2DzIw6R9Z+QChO
5+urgfr6k+B01F4WvCYESsQPB7Uad2Zkq4TIhpeUweaYDhgr/lZuwxpURPljSfv59ugpimkr4ior
dssuJzOFBXW8fb28OkOSBEC2fYsSHSJY5S8a7pt0QZhs9CTWrQgFBmMNTq4mtTL30ddmyRZEvnr7
4l1NENcHhD2Owf7YpMwrc/MuBnNpontAUgP6aH8Q42TbwZOslXzRm/7TUBakkiidd75xkhdNl8Wr
aFAoxxXlC1juIrbB8tMV6F+BPlEO7yt3p6EgYLeFQkb9m2tJFS3DiFuV71yMM6Cabc8=
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fibonnaci_0_0_fibonnaci_en_latch_rising_edge is
  port (
    CE : out STD_LOGIC;
    inverter_op_net : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC;
    internal_ip_12_1_bitnot : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci_en_latch_rising_edge : entity is "fibonnaci_en_latch_rising_edge";
end design_1_fibonnaci_0_0_fibonnaci_en_latch_rising_edge;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci_en_latch_rising_edge is
begin
latch_register: entity work.design_1_fibonnaci_0_0_fibonnaci_xlregister
     port map (
      CE => CE,
      SINIT => SINIT,
      clk => clk,
      logical1_y_net => logical1_y_net
    );
rising_edge_detector: entity work.design_1_fibonnaci_0_0_fibonnaci_rising_edge_detector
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
pu69XHlRfrtYlpzncsXC8PS4sp3ukfGgnqOBB7w6VbfvFpalD3RbqwDozLLN9GQqTDShFo5SrM9g
BO9RWbj1aKP0hQMxZaiWH9mxmnIm16PCcNf19xoTKdXoZYsBiUc22oSN9F/JfziwssedvJeM846T
phhDQIxaWKx2j9eR8aVuRtZjwjm5AuEFCvTy9fZv1AHF/eBnddCEVVPs8v4lYcxC1NE4CebusJ7z
56d7DS2Cnw3IhEoCWchIDRxjUOv8eKaI6bCjuu91/4+xAA1Q1oVinTmDniN2RgwBkZerxEDZ+DjT
oxpThQw3Rk2LydR3qht/zaB9D7evw8MwqzGpiw==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
D/m0jfvi9xN2CXvtOL3yXKNY+2s4bAOIzcsu2TXRDqfZt0rD/NXaf9g2XJ2k4m1TdUB9ln+09mQ0
MAjnINZw0cWStGp9E9LKZBPINFolhhy+XRh5b1q1+ouJk1Vsa3omFgxvONvVwEgD/V4D5bP1Q+Uu
3K9IvimKlQ2d2ubw9fMhe6LOivVi+c0jT0xbLXv5xOk3rf82mBvB14rFzhgvmtmdZreTbgBGzKyo
jknP3RULD3Vkc8sia4KGsVbMel3kA6UNFeuLwF/RR10zCx/Zip6ZcfbRrpRQY61yX4sPH4Vak8nJ
E2J+E/ck4tpSuHOwLFh9WIVo2pdD3HDOj0rzoQ==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12608)
`protect data_block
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
6LBqu098CrRphWg=
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0 is
  port (
    CLK : in STD_LOGIC;
    CE : in STD_LOGIC;
    SINIT : in STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0 : entity is "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0 : entity is "fibonnaci_c_counter_binary_v12_0_i0";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0 : entity is "c_counter_binary_v12_0_15,Vivado 2022.2";
end design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0 is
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
U0: entity work.design_1_fibonnaci_0_0_c_counter_binary_v12_0_15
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
entity design_1_fibonnaci_0_0_fibonnaci_xlcounter_free is
  port (
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    CE : in STD_LOGIC;
    SINIT : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci_xlcounter_free : entity is "fibonnaci_xlcounter_free";
end design_1_fibonnaci_0_0_fibonnaci_xlcounter_free;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci_xlcounter_free is
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \comp0.core_instance0\ : label is "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \comp0.core_instance0\ : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \comp0.core_instance0\ : label is "c_counter_binary_v12_0_15,Vivado 2022.2";
begin
\comp0.core_instance0\: entity work.design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0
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
entity design_1_fibonnaci_0_0_fibonnaci_struct is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    n : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci_struct : entity is "fibonnaci_struct";
end design_1_fibonnaci_0_0_fibonnaci_struct;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci_struct is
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
counter: entity work.design_1_fibonnaci_0_0_fibonnaci_xlcounter_free
     port map (
      CE => latch_register_q_net,
      Q(7 downto 0) => counter_op_net(7 downto 0),
      SINIT => relational_op_net,
      clk => clk
    );
delay1: entity work.design_1_fibonnaci_0_0_fibonnaci_xldelay
     port map (
      clk => clk,
      delay1_q_net => delay1_q_net,
      delay2_q_net => delay2_q_net
    );
delay2: entity work.design_1_fibonnaci_0_0_fibonnaci_xldelay_0
     port map (
      clk => clk,
      delay2_q_net => delay2_q_net,
      register_q_net => register_q_net
    );
dsp48e2: entity work.design_1_fibonnaci_0_0_fibonnaci_xldsp48e2
     port map (
      C(47 downto 0) => mux_y_net(47 downto 0),
      CE => latch_register_q_net,
      clk => clk,
      i(47 downto 0) => dsp48e2_p_net(47 downto 0)
    );
en_latch_rising_edge: entity work.design_1_fibonnaci_0_0_fibonnaci_en_latch_rising_edge
     port map (
      CE => latch_register_q_net,
      SINIT => relational_op_net,
      clk => clk,
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => \rising_edge_detector/inverter_op_net\,
      logical1_y_net => logical1_y_net
    );
mux: entity work.design_1_fibonnaci_0_0_sysgen_mux_a03ce3e092
     port map (
      C(47 downto 0) => mux_y_net(47 downto 0),
      delay1_q_net => delay1_q_net,
      delay2_q_net => delay2_q_net,
      i(47 downto 0) => dsp48e2_p_net(47 downto 0)
    );
register1: entity work.\design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized1\
     port map (
      clk => clk,
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      i(47 downto 0) => dsp48e2_p_net(47 downto 0)
    );
register_x0: entity work.\design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized0\
     port map (
      clk => clk,
      en(0) => en(0),
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => \rising_edge_detector/inverter_op_net\,
      logical1_y_net => logical1_y_net,
      register_q_net => register_q_net
    );
relational: entity work.design_1_fibonnaci_0_0_sysgen_relational_6dbb183b36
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
entity design_1_fibonnaci_0_0_fibonnaci is
  port (
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fibonnaci_0_0_fibonnaci : entity is "fibonnaci";
end design_1_fibonnaci_0_0_fibonnaci;

architecture STRUCTURE of design_1_fibonnaci_0_0_fibonnaci is
begin
fibonnaci_struct: entity work.design_1_fibonnaci_0_0_fibonnaci_struct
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
entity design_1_fibonnaci_0_0 is
  port (
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_fibonnaci_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_fibonnaci_0_0 : entity is "design_1_fibonnaci_0_0,fibonnaci,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_fibonnaci_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_fibonnaci_0_0 : entity is "sysgen";
  attribute x_core_info : string;
  attribute x_core_info of design_1_fibonnaci_0_0 : entity is "fibonnaci,Vivado 2022.2";
end design_1_fibonnaci_0_0;

architecture STRUCTURE of design_1_fibonnaci_0_0 is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  attribute x_interface_info of en : signal is "xilinx.com:signal:data:1.0 en DATA";
  attribute x_interface_parameter of en : signal is "XIL_INTERFACENAME en, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
  attribute x_interface_info of fibonnaci_output : signal is "xilinx.com:signal:data:1.0 fibonnaci_output DATA";
  attribute x_interface_parameter of fibonnaci_output : signal is "XIL_INTERFACENAME fibonnaci_output, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute x_interface_info of n : signal is "xilinx.com:signal:data:1.0 n DATA";
  attribute x_interface_parameter of n : signal is "XIL_INTERFACENAME n, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 8} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
begin
U0: entity work.design_1_fibonnaci_0_0_fibonnaci
     port map (
      clk => clk,
      en(0) => en(0),
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      n(7 downto 0) => n(7 downto 0)
    );
end STRUCTURE;
