--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 14:01:23 2026
--Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
--Command     : generate_target Newton_Rhapson_bd_wrapper.bd
--Design      : Newton_Rhapson_bd_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity Newton_Rhapson_bd_wrapper is
  port (
    clk : in STD_LOGIC;
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 );
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
end Newton_Rhapson_bd_wrapper;

architecture STRUCTURE of Newton_Rhapson_bd_wrapper is
  component Newton_Rhapson_bd is
  port (
    clk : in STD_LOGIC;
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 );
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  end component Newton_Rhapson_bd;
begin
Newton_Rhapson_bd_i: component Newton_Rhapson_bd
     port map (
      clk => clk,
      gateway_out(32 downto 0) => gateway_out(32 downto 0),
      i_a(31 downto 0) => i_a(31 downto 0),
      i_b(31 downto 0) => i_b(31 downto 0),
      i_en(0) => i_en(0),
      nbite(7 downto 0) => nbite(7 downto 0)
    );
end STRUCTURE;
