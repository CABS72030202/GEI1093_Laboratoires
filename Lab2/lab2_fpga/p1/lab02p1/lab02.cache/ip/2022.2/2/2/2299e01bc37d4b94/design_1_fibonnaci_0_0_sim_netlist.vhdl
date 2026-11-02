-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Mon Nov  2 14:34:48 2026
-- Host        : Portable_Yohan running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_fibonnaci_0_0_sim_netlist.vhdl
-- Design      : design_1_fibonnaci_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu1cg-sbva484-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldsp48e2 is
  port (
    i : out STD_LOGIC_VECTOR ( 47 downto 0 );
    CE : in STD_LOGIC;
    clk : in STD_LOGIC;
    C : in STD_LOGIC_VECTOR ( 47 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldsp48e2;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldsp48e2 is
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1\ is
  port (
    register_q_net : out STD_LOGIC;
    logical1_y_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : out STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1\ : entity is "single_reg_w_init";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1\ is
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1_2\ is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1_2\ : entity is "single_reg_w_init";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1_2\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1_2\ is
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized3\ is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized3\ : entity is "single_reg_w_init";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized3\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized3\ is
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e is
  port (
    delay2_q_net : out STD_LOGIC;
    register_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e is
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e_4 is
  port (
    delay1_q_net : out STD_LOGIC;
    delay2_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e_4 : entity is "srlc33e";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e_4;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e_4 is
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_inverter_cd1e872ae9 is
  port (
    inverter_op_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : in STD_LOGIC;
    clk : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_inverter_cd1e872ae9;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_inverter_cd1e872ae9 is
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_mux_a03ce3e092 is
  port (
    C : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    delay1_q_net : in STD_LOGIC;
    delay2_q_net : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_mux_a03ce3e092;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_mux_a03ce3e092 is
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_relational_6dbb183b36 is
  port (
    SINIT : out STD_LOGIC;
    clk : in STD_LOGIC;
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_relational_6dbb183b36;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_relational_6dbb183b36 is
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
PeCYA7J+jiP0HuevUYolO1y+VUOtayVPUcpV5tHJ92Fs74/DYSILAUlKSmJqGhri8QD4pqbxZKYY
lzhFnhC/V2r/XYEXJsg2DRcg4JKyLw9bimYAc2kKtMgQiuTBMA87e4eZlrr8EBD/D/PKZQw9x13K
8t9xdCMa8kJ8BiyOnuYZDCZuShMv78E2xjMWgcSJmaX8oF6Ygw+TwSIzxw6HJhO5qG4ggBvqsQA8
NP1Fdj7R2nZBiO88y8yodZAcFj+gOoR6oGTq6Jfj+JsJyd6quYzcJSv8hwNCTVfIgiff/euBQjRI
kJDDIG2YzD0TSy3otnmzc7BQXTyud328Om6l3Q==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
c/VvGhY61/fjr4YDo3nUz+4nMLR/oRk9NvZ+qTuthobOZeSiPJmO8ltg6NdKKBWaDnfxEuBTi4sk
E9y8MWozwx1Gs40ZGdB+DLQp1Qg/9RjqbJxtAhJG+cbZX6emvv1WPD8f7FJdT65ZMHtV8I5X1YaW
iH+36h2OI3PKY/gkIMAJRxpzdncyvLdfO7okgRef0tc4neV4DM2sEpAhsJrixgeR+mmnsPPN4Z0x
6imZvFee3Yja/wjl68Wp6QmbxWR+llONAlxwucYl2sQzisXyyjaguiQ/ZXDWQRBX7ylhxXbmo5uV
/wFlNlt2nnOZ7mWR38qhIfORW8n7dC1AJHsRsA==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2528)
`protect data_block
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
XH0wL1qehZaGZh1rHi+dSZuy2ts=
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_rising_edge_detector is
  port (
    inverter_op_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : in STD_LOGIC;
    clk : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_rising_edge_detector;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_rising_edge_detector is
begin
inverter: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_inverter_cd1e872ae9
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg is
  port (
    delay2_q_net : out STD_LOGIC;
    register_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg is
begin
\partial_one.last_srlc33e\: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_3 is
  port (
    delay1_q_net : out STD_LOGIC;
    delay2_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_3 : entity is "synth_reg";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_3;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_3 is
begin
\partial_one.last_srlc33e\: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e_4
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1\ is
  port (
    register_q_net : out STD_LOGIC;
    logical1_y_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : out STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1\ : entity is "synth_reg_w_init";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1\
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1_1\ is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1_1\ : entity is "synth_reg_w_init";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1_1\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1_1\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1_2\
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized3\ is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized3\ : entity is "synth_reg_w_init";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized3\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized3\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized3\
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
oBJNb0bEeBW60JKc3MgHmiZgVAIkctSdxA4pQ2xx7uwZBl1QX6ELR7Ej3be4QRaWjcFYUwdDd6w0
/f+3dm39Bwgh88e5k6meVjTIW1yuTHGdXdL0/O6a3C4vHawki1GvpzOytS1dgSwYiUf7e30tzVlD
Nl/mRNST6Z13i1RLxrj+3whZs2O0+Z2QNeCOW8OJ0x2+KATYzN4slcVPUoMpqPWGoRnWFYzwRj7Q
LKJcA9yZL18H0XDw5h1w7z6UZv9rRj+tYBUo5ipo5wRUR7+g3aTGzCLlYl801gS5E7FYqJE1/C3b
ATLliA2+IIRKY3ymKon/2LpFJmVoK2TcbSr7EQ==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
aj+K5A1/Vl4oTfPbyLeC/Y6+ys3593V3vpTKHGIBaFE3JXcGifOyxyY7vxj2DXYP3krQ2ihAoSI4
QrxTR5efUSlVoycB7xuHmnXPqwyFQfShMNDszg3NmzP3d7/tUiz/Yozd8A4ELoZWFzfk2VVbNp+9
6LQe8kijPv7Juskx39c2ZTXMuQEeeB1N198KZZE/O6YeLxqDuIXg4eIa2qhY16Oj665WB33snHmR
67tx5u4WKFf41uxB9YWUMNQBPs1uoFUk/TlDu8AiMRH7sHdFIulRMEGrPmV+XjmZVAvM08d9Bd+E
Ts3hKI7PAfvjHpF47kOvv+1OekBQI8YJOOuHFw==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 3888)
`protect data_block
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
R7an0mBPqvtBYMjB
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay is
  port (
    delay1_q_net : out STD_LOGIC;
    delay2_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay is
begin
\srl_delay.synth_reg_srl_inst\: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_3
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay_0 is
  port (
    delay2_q_net : out STD_LOGIC;
    register_q_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay_0 : entity is "fibonnaci_xldelay";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay_0 is
begin
\srl_delay.synth_reg_srl_inst\: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister is
begin
synth_reg_inst: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1_1\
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized0\ is
  port (
    register_q_net : out STD_LOGIC;
    logical1_y_net : out STD_LOGIC;
    internal_ip_12_1_bitnot : out STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized0\ : entity is "fibonnaci_xlregister";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized0\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized0\ is
begin
synth_reg_inst: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1\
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized1\ is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    i : in STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized1\ : entity is "fibonnaci_xlregister";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized1\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized1\ is
begin
synth_reg_inst: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized3\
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
QRSOdES7u/1V2KHcznStwC1tjakTaFGVHvH40KV/dRj5JMmjPpVUh5JAK2cf6STbK1vMD1fGXddu
VB+LDbGL2HYldCcu1HuqSdLST229gGsa3QmYwAMN7Rw9O8aPtgMV4u05/TX4CJGtDKyDf80tjxRW
GA084+QRJjMDO1ukPjy1puVD0dyqiLOnsRbLD3C+9Y9XWzMXyRVeEEMwg9OIHjRTWLUQMaOMXnfo
CM6fBKSurYjjSsz3bHm1NzGimO15zLLKHnMO1DuhA2+kio2DorRF9GvwLOTkeV4SNnB87c4EUTFK
2WAuaVesz+4ublehv8+/xAxc2BbBWTOTZ4H6Pw==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
cDqOKtOnupsHH1UdspOnSw71j5pOCghMRu8c62U3m/FsR61TRoulL3CFYfJDx/v8O0Nbzn8mSc08
XY5y6vmjDB33LqGy6pxDGJBNZEemhX5NTt9k3Zh21HvCF3WGjakdOIQA+56e6ret0BJWJ+aXN+0c
/zSsSQtA/MfS/r7h74WJO9469/zS4RDdDi9aI5iMvA6OxbIrqYTx7hEZRIvWP6NVXGXMbiuxjQG0
8n3BWP++pnjdJtuNuJmFzccsK8IHP0kLiiL9/VUInER8tBlB11RAKCLHBMON/3TGHu3FrCqzYkTj
whTnxKHVNzHalurtrOKbj0/qzevwELkBEsCg2g==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 752)
`protect data_block
ch47nE0CRKlpeQnKRJTbfQ2bwnnB8txNU4c3gMntopDDDJU7IULJu/SJp1bmXTFyHHjZ8yy0kojC
ntxuyd5CslmTsAH7WoX2gk6XPohRjdZL2hbNjO/CJ5JHjSKaChGOXGLXDx3fhTGWcbVHhbJ4jHHU
JhIicZLsBxA1gkL76osyXDz7KUPlP+nY/cZjs2rb3brXdWjsiVeLz2Dn+bDBIFJjCMdT/SgGWubY
WAEhK/3pOqgIvyPqLM7ylB/Tt4feek2HK0Wj1ISR3jW3OHnYgSUtmy7OppEXjMUt4eNAkL1FgZbd
EHf+e//SVU3fkOOF76n+RE33quQClX35+LknLunWIeE+oOTxoaDXr4x3J6Q84NO8p+Sv8+TwMCie
dwaLX2KzyON7Sp2Yt09XFNdR5BgSkHGnkLD+JvY2w+60nOxDMd3qPwBvLyyt7vst4egflOB14H46
9sEW3lWQ7x8ngIA8tlYkKAzeHpYr8LDhR6M9Ngw+wub1ZQuPK8ov34CrpfXTbdU6kwP09okrSCmC
khcdhSdS8Ly9GT/QsCfIVos9zEILgqeZwOYZvotiFLV+L8hVYMjbEAGe8d5wjNjb6oX9xc2zbC4U
HfgxstnzAHIqRNdjkuX6TkVtJFL0F9Wwgzt14GxLkCoVg8EzVhSeZDuEib84cByFo6Nwm3/EGMvr
cImR6oeILbA7ujVUtWqxcc0UG2NTu6/kdmFkfTQzFLVnKVgx6MKetuze3xgQdl8pTrbB229cyJfR
il4fhqQ4PlN+n2nLwyHxIyp1AI+HBMuw1p4sapJS2bEmKixF90l7DKtP6+GlY3Yr5C9gbq8HlF+S
CneYZ1tfGhjL5UFN5Tsywgbrxw+99UV2GTGjhehuMfa+d2mEGWIelGPCJjXdUEL1naWt8eXq+RwQ
yoXRrPnJKk3fIPonOq/7QrdXDApftMJm7Hv9SGKnZoZriDKyfjv3BsMr0de7l7IU4rQFrQxysk03
wdP/WKtoEoaNcGo=
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_en_latch_rising_edge is
  port (
    CE : out STD_LOGIC;
    inverter_op_net : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    logical1_y_net : in STD_LOGIC;
    clk : in STD_LOGIC;
    internal_ip_12_1_bitnot : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_en_latch_rising_edge;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_en_latch_rising_edge is
begin
latch_register: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister
     port map (
      CE => CE,
      SINIT => SINIT,
      clk => clk,
      logical1_y_net => logical1_y_net
    );
rising_edge_detector: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_rising_edge_detector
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
KxKJZhUHtLSOgTT/75EmLpzZE0o48/YOpSbVBgMYBqDQkmy8l61lrtFRk27ZsVuaJxEskOlcTvxY
a8bb3YFdZnXR22n0W4Q7N6gu0/MsJSbM7+YhLM1WMYCzNcIqMtxzAGmMuAjOuQYoB0qw5uEN6VxT
71pKxizSKlSOwkOgmdIeuozRS/4DbHlZY/RT7H79rdcFpJ9ZuI54vUoQ+sgBMm3XCcd+vzgxN+C1
MJtgs11OmZcZWlFD5JIJuPiUtJFSDEFRkWgOsZhs+WypS922foyiLX4a+fOV1BcOnMeGpkHFb3Dh
xPDdqVfcPV4d47inuJlyzO7jpKQgjvNIjP5ClA==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
IeQTjOcZi+keL6xXZovb0/OdBhsI5YALftPYLExYg7diUPnB7M86JI/BCJWH7OxQ6i6nz4aOQGmw
upE5wFf/ZSR/utmo+Mm6JOYahnsHqUOms+NMGB9AE1Bqre9HgMGGU1IEPnawKdhaybVoQdOTNS5Q
hQuof5h/VMdaZMAx+UTbmTTg8M1TxT83zZlxhb9e3BUV4EP/0zSiw4uUK20wC+2bP3ywOM8ekOd2
nNPLaW1I+Y8vR39hkNhmLwdA4qsC9KjYgT5Q8Bk+i5rfqf/X1zgpN/gy08FpOdr77oBq9JWCI/+W
tNk9WEs4fAYqjgyShOTeE/AIKCJhIgS4iDn/aQ==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 13280)
`protect data_block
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
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_c_counter_binary_v12_0_i0 is
  port (
    CLK : in STD_LOGIC;
    CE : in STD_LOGIC;
    SINIT : in STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_c_counter_binary_v12_0_i0 : entity is "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_c_counter_binary_v12_0_i0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_c_counter_binary_v12_0_i0 : entity is "c_counter_binary_v12_0_15,Vivado 2022.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_c_counter_binary_v12_0_i0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_c_counter_binary_v12_0_i0 is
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
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_counter_binary_v12_0_15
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlcounter_free is
  port (
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    CE : in STD_LOGIC;
    SINIT : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlcounter_free;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlcounter_free is
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \comp0.core_instance0\ : label is "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \comp0.core_instance0\ : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \comp0.core_instance0\ : label is "c_counter_binary_v12_0_15,Vivado 2022.2";
begin
\comp0.core_instance0\: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_c_counter_binary_v12_0_i0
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_struct is
  port (
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    clk : in STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    n : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_struct;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_struct is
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
counter: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlcounter_free
     port map (
      CE => latch_register_q_net,
      Q(7 downto 0) => counter_op_net(7 downto 0),
      SINIT => relational_op_net,
      clk => clk
    );
delay1: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay
     port map (
      clk => clk,
      delay1_q_net => delay1_q_net,
      delay2_q_net => delay2_q_net
    );
delay2: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay_0
     port map (
      clk => clk,
      delay2_q_net => delay2_q_net,
      register_q_net => register_q_net
    );
dsp48e2: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldsp48e2
     port map (
      C(47 downto 0) => mux_y_net(47 downto 0),
      CE => latch_register_q_net,
      clk => clk,
      i(47 downto 0) => dsp48e2_p_net(47 downto 0)
    );
en_latch_rising_edge: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_en_latch_rising_edge
     port map (
      CE => latch_register_q_net,
      SINIT => relational_op_net,
      clk => clk,
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => \rising_edge_detector/inverter_op_net\,
      logical1_y_net => logical1_y_net
    );
mux: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_mux_a03ce3e092
     port map (
      C(47 downto 0) => mux_y_net(47 downto 0),
      delay1_q_net => delay1_q_net,
      delay2_q_net => delay2_q_net,
      i(47 downto 0) => dsp48e2_p_net(47 downto 0)
    );
register1: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized1\
     port map (
      clk => clk,
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      i(47 downto 0) => dsp48e2_p_net(47 downto 0)
    );
register_x0: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized0\
     port map (
      clk => clk,
      en(0) => en(0),
      internal_ip_12_1_bitnot => internal_ip_12_1_bitnot,
      inverter_op_net => \rising_edge_detector/inverter_op_net\,
      logical1_y_net => logical1_y_net,
      register_q_net => register_q_net
    );
relational: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_relational_6dbb183b36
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci is
  port (
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci is
begin
fibonnaci_struct: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_struct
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_fibonnaci_0_0,fibonnaci,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "sysgen";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "fibonnaci,Vivado 2022.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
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
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci
     port map (
      clk => clk,
      en(0) => en(0),
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      n(7 downto 0) => n(7 downto 0)
    );
end STRUCTURE;
