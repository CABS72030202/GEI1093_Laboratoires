--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 14:03:23 2026
--Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
--Command     : generate_target DP32_bd_wrapper.bd
--Design      : DP32_bd_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity DP32_bd_wrapper is
  port (
    clk : in STD_LOGIC;
    en_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    in_x : in STD_LOGIC_VECTOR ( 0 to 0 );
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
    o_x9 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    rst_in : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end DP32_bd_wrapper;

architecture STRUCTURE of DP32_bd_wrapper is
  component DP32_bd is
  port (
    clk : in STD_LOGIC;
    en_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    in_x : in STD_LOGIC_VECTOR ( 0 to 0 );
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
    o_x9 : out STD_LOGIC_VECTOR ( 35 downto 0 );
    rst_in : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component DP32_bd;
begin
DP32_bd_i: component DP32_bd
     port map (
      clk => clk,
      en_in(0) => en_in(0),
      in_x(0) => in_x(0),
      o_x1(35 downto 0) => o_x1(35 downto 0),
      o_x10(35 downto 0) => o_x10(35 downto 0),
      o_x11(35 downto 0) => o_x11(35 downto 0),
      o_x12(35 downto 0) => o_x12(35 downto 0),
      o_x13(35 downto 0) => o_x13(35 downto 0),
      o_x14(35 downto 0) => o_x14(35 downto 0),
      o_x15(35 downto 0) => o_x15(35 downto 0),
      o_x16(35 downto 0) => o_x16(35 downto 0),
      o_x2(35 downto 0) => o_x2(35 downto 0),
      o_x3(35 downto 0) => o_x3(35 downto 0),
      o_x4(35 downto 0) => o_x4(35 downto 0),
      o_x5(35 downto 0) => o_x5(35 downto 0),
      o_x6(35 downto 0) => o_x6(35 downto 0),
      o_x7(35 downto 0) => o_x7(35 downto 0),
      o_x8(35 downto 0) => o_x8(35 downto 0),
      o_x9(35 downto 0) => o_x9(35 downto 0),
      rst_in(0) => rst_in(0)
    );
end STRUCTURE;
