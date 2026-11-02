-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Mon Nov  2 15:45:12 2026
-- Host        : Portable_Yohan running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_lab02p3_DP32_0_0_stub.vhdl
-- Design      : design_lab02p3_DP32_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu1cg-sbva484-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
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

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "en_in[0:0],in_x[0:0],rst_in[0:0],clk,o_x1[35:0],o_x10[35:0],o_x11[35:0],o_x12[35:0],o_x13[35:0],o_x14[35:0],o_x15[35:0],o_x16[35:0],o_x2[35:0],o_x3[35:0],o_x4[35:0],o_x5[35:0],o_x6[35:0],o_x7[35:0],o_x8[35:0],o_x9[35:0]";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "dp32,Vivado 2022.2";
begin
end;
