-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Mon Nov  2 13:56:58 2026
-- Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ fibonnaci_bd_fibonnaci_1_0_sim_netlist.vhdl
-- Design      : fibonnaci_bd_fibonnaci_1_0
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
eCNEdIjjrpsTuWD15uflrU4x20fBV0NY4rz07WQsH272/iWj4WLa6id8iCAp/1zpCo4d5L9CTlh8
kap9XLPT92Q1tavtW/avX31GFLGm1J0KXfIm/Fk7tpNhM/hSvXy1rfCaVX6IirY4GZCjnANCjuuX
1dcA1WWO2Z8CsUlPcJYPSjyxPAEfzEtq8VcHgn+ywSa6Yvlz4Ez/nUJnlqY0WpxY2RDfARuriAt7
V4k4Vg6nUCxgcfaUuOYqrYNbADB/ln7Nbe0BaQIJQLvWujpwJlOW2OIVGik8yGQV0pD85DTdcALo
K4WOPKBJztAUMIcuNa0hamhnX7Q6w6c4l94EXA==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
DeNMZdbKt6O9c8utzMn1gluIvLkQiiePJznWYeEEvkTcaTbPueJ/5tYm/QmixfoRRfrwCgplsfco
FoIMQUyDcvhOr/4BzfO6oxtXTq1eAb4GFwUswCBIvnGcMDJIB6AzpM+Ihw6XmmgrsIsHuni4To7m
Mx8Uv7E3mj8lzsqNgLJ1hLEmbw6ftDcdrLfyXC3FTWCQKnYki/H4CfLkduMIqhVY5l8l71T6CZ+o
OGMFvaCnn25rG7HLLOZ+InwYIFf0mWVFyd/kM5Svuz5Z0+jZLJMjy0mokgo00MEJGKA48UBABJqj
RHxJE58CBTSnwZ5PvirzhUvB9dXOHVVvlFPTUg==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2528)
`protect data_block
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
ksBByD8NlV5BJLlSz2TvoHrUNgY=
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
NEeG6vFNKi8mzi5sdM9k0y7y91AH++Z1XBKn9gvy55aQpsNLg4BL7wCXtc+MZ6Jvj8P5bUj3BZFl
3QlxspscSDzHmrWfe0c5BKg8EKxkma9M8NViWbBBDxRfa/aDVIPVITKVaeGOAcR3/ocwL301rmc6
jpL/MOwQ/KasMGsTsehhmRELOheaZU3ZxgJfDLs+118mlg0Kt5kYltDLNoXfZl26mSokbO4y0iIH
0Q5tfzm04f44WVPKsRgXEFkB+3Pi3QcFbs7FhaRDd6hygFo7QvuyCAYn7+kJCwR1DIsbCBHhqlD1
MyK53+btqKP0cmjQlu4iDcoGTvWeCYbkB1tA4w==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
2ofrhdOQaVDxWbiqALMixZCsBQ6cyisojsKOpEIpPeGOUmxSiCGysMNG1nQSrkE5A9RGRCgHOUUP
a/KSSVdRBi323QD1QNKTGyW2cNjVX7TMlPHEKElR+bIrYpOkouWV4nQTN4nki/jNE5OkeClTrbV3
yUrd4+9CXirbYEzxsTOU6F3WIt0UzER+K/RcOo/KdYBMvQposWFLX4g8h0JhcgPE4OaqfoGVhj/p
VXUgDIydmSdVfrGjLAAIS6gCGC16+wh5yWwKKGInDhxxWjJ/ddDpWx+KXv3xbIi9+dDj0oMUdB9m
xHzckB/IVTxkAvRGK66Xuto+dcHXwDDFrSwDvQ==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 3888)
`protect data_block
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
lLQo+WmMQeUJiwpr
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
PdPvvLsU8I0hJkuWbeLa2n9xL7PFgVkNx9hBKbhgB/ufR84hcFd8kfNYNy+agfHThQHA9uqZB5k+
iNqgiKn9s+a96CtOTo+HXfONE7jipW0cacGE4CWFPpDQX70MoVgWGvhwyt3O68yYQZyWDhf7R60u
VgFowxIpt0lC7WHIvL6jb1dsHRm25QN0mq03WIphYXxLG/z05PQP/fzT3hBDkiLZO1pkoVDaoMBk
Ju9VNzRQ0vcHtSyZ3L+TTKxdogyNyeW2e811QlXM4oFmJDlx1NRIx6mb45YUzyN9npfB5+7baZ6U
v+nDEjsvsXOVwl1ns5sqXIVZHxX+65h/btuSQA==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
M6k72S1E7x+3PaSVvQNUjvw2ccqJ+ylJVZ6MQ/SfWsYXhZjTjswsGyOjoWz+GItwuc0Dfash1g61
5BKz9fEOoMrE4s1qQRxmT5JlSJhMzm+ZWfhvlF9CtlKJu0FlVKepAtPUBjdVsfj14WyXSZcsZVlO
NeNn7hye+TP5u9OSZEQTfTS9zKzb9J8xIu3V782WuN/1RKPGA+y0ijjc3S04CuN4/cy39JDm96O5
GNRNIj1bS0RVg/uljOLhvt0FQWDCc6XrG34Wek9/J9hNZpF+tB4VXLt1ASIDO4JzZibF2teQ53pY
ys6wgsur4n7ux34dN6vTswkokJTRjA5BiYmBzg==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 752)
`protect data_block
8mkHDEvIgITo3u5h+cBwS7GWk+rjRVT/wXV64yqjMH5ToOYqSbgNhBO1mU8EUOogtp94X3ZFCNOj
qes4XgKwzqSAMdDej6TIfEz29mQlPM8uU15iAsVX//LDD9+HsN/1JJ0f3VtrkWmlocl5xtL+cRrI
u6P2rt2n7Spvo7vNyrbAN+jfYMRlepvZlrhAb8pfWtAcxPzMWmooGGCqMbz8o6MO/PcTjKQ2Rubz
t/qyN1qNiFEj8yi/DFIgd/ab4/3OSt57c62Xoy6unV1BW4s7ycD39yJWjHlh1lNI3XLZgu2t6JWZ
zJ2vKPfYTokghM/UcTgZeWxTlAuc9HvyBENyfjMVxKtNoqRjtN2f5slNAV87RH5o33hl5ZYJOSvM
RCTb0gNPAdo9yes613fZKq5NH3Gx6qngeeBbKZEUimNIDGPjrUBf5kj5mNeP0OzFrhj5GeH+7su5
lSE07RcHjwEMYUrHHJQcN3yb/1BywpQIJvTEVKjVIx+yXqCHij2JjvyxwjiJRdfWlcLIKXpbMAao
t/XYytRkNEuZqulKDko0rfFBaXtdQ5LFSZNyXpuVwJEo3Z4dXWjsXoHNUxo+cxRIjemrJy6hVt61
S4+9I2vHMIoh7/aBWIo4dLdiJkv0IbzE2j8F7enPNIRZP/PJLLMDLFBQiauwPpym7M9o1OuXpjTu
YWh6qu58TlHiu9OyKK1U/Kii1PwhnkkgtiFwkltCdhEKgvINNa+FxeMiJYRhRtaOAR26dCcAQ0Sk
h2Ekf7pOMI/qZo3/xmgH2l3se/BbS/JpdaNyYvlG8kIGHyp8m7hsWSb1mUgfFjNJztsqigrOMFCb
5UHXOrb1AIsQTMluAyVpLxvXz3VEnYq535df64TB7ryan+xUeA+cozBHgYF1LpP2lWjgAZJAvQ32
k2AiNUM+RFY7p3udfGzr+893UugzMPKobUhrNaMnNxmbh7d2yvYs4NwYQv4QqQwJv0ki8kOHdPaw
t1VDgnjtbKl5O1g=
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
X2Gc3V7uyLoqhd3QxlZLaZ7eaLFQPnjiIJgxWvBDgYd0EeBIlEJDBZl2poYtzrSlAVRDWwTp7f/D
NHL0c6kKoMHZ3mAqWAHT443VZ6B0FCHaX8c1Rv0+2kulfdvaL18S0s7/EAUDEEZkJk95+5txCNOX
xk+gis2D4YRY2rfidq76gg1lSa1mgSR1eIapmuPJcglP/zdrB60emCBTLE4F4OSLQnGEeSnDCX5E
NSg4Cmb+QQJ1m4yVYAG7Ik7Q8fNRiCKKbmo9hLEYXhKdBW+aGv/3PMMAsBgIQiWl0rJ5k1LwtLzR
shXEatYukVqodc3xy54uc59LmmQJbvcIxvKTyw==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
bxT3E+/wqKRsO6UK5fT+8FQgQydWxuWgOduanlMCD10QyGbIbflfGGY6LBYCNxD6Ao1/qGsI2gpD
IkWE1F5lnM5pLQfRjMJmfn2MzGyAwW+TIQ5rUyEdi9c/U3YK2jB0ldqKznW6+jG8Xm/170rCEjiR
z0LUb6Y7qB9jwqJqSRLfcBcokFtSbu0pckBvqKkwymHQUAGG+np7iq+byhuz3cPeNrGjA4Y6VAS0
wFi42X1UYe1QRdOBu/jidFeFt3qZes1Uy94su/it+K7uGm1Eg7ZDEJ7El1LkCHj5nKBuDqVWa8V+
k63HCof6GxBbHQqUI/WfdP9Y1U7wvVTcwaq6jg==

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
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "fibonnaci_bd_fibonnaci_1_0,fibonnaci,{}";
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
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN fibonnaci_bd_clk, INSERT_VIP 0";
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
