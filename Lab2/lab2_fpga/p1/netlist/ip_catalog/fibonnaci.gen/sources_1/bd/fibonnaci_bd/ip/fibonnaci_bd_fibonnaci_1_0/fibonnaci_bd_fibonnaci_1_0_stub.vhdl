-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Mon Nov  2 13:57:00 2026
-- Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/lefebvyo/Desktop/TempsReel/netlist/ip_catalog/fibonnaci.gen/sources_1/bd/fibonnaci_bd/ip/fibonnaci_bd_fibonnaci_1_0/fibonnaci_bd_fibonnaci_1_0_stub.vhdl
-- Design      : fibonnaci_bd_fibonnaci_1_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu1cg-sbva484-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fibonnaci_bd_fibonnaci_1_0 is
  Port ( 
    n : in STD_LOGIC_VECTOR ( 7 downto 0 );
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 )
  );

end fibonnaci_bd_fibonnaci_1_0;

architecture stub of fibonnaci_bd_fibonnaci_1_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "n[7:0],en[0:0],clk,fibonnaci_output[47:0]";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "fibonnaci,Vivado 2022.2";
begin
end;
