--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 13:55:20 2026
--Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
--Command     : generate_target fibonnaci_bd_wrapper.bd
--Design      : fibonnaci_bd_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity fibonnaci_bd_wrapper is
  port (
    clk : in STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    n : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
end fibonnaci_bd_wrapper;

architecture STRUCTURE of fibonnaci_bd_wrapper is
  component fibonnaci_bd is
  port (
    clk : in STD_LOGIC;
    en : in STD_LOGIC_VECTOR ( 0 to 0 );
    fibonnaci_output : out STD_LOGIC_VECTOR ( 47 downto 0 );
    n : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  end component fibonnaci_bd;
begin
fibonnaci_bd_i: component fibonnaci_bd
     port map (
      clk => clk,
      en(0) => en(0),
      fibonnaci_output(47 downto 0) => fibonnaci_output(47 downto 0),
      n(7 downto 0) => n(7 downto 0)
    );
end STRUCTURE;
