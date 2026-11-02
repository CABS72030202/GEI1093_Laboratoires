-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Mon Nov  2 15:23:31 2026
-- Host        : Portable_Yohan running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/yoyol/lab02p2/lab02p2.gen/sources_1/bd/design_p2/ip/design_p2_Newton_Rhapson_0_0/design_p2_Newton_Rhapson_0_0_stub.vhdl
-- Design      : design_p2_Newton_Rhapson_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu1cg-sbva484-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_p2_Newton_Rhapson_0_0 is
  Port ( 
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 )
  );

end design_p2_Newton_Rhapson_0_0;

architecture stub of design_p2_Newton_Rhapson_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "i_a[31:0],i_b[31:0],i_en[0:0],nbite[7:0],clk,gateway_out[32:0]";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "newton_rhapson,Vivado 2022.2";
begin
end;
