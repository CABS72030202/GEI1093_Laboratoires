-- Generated from Simulink block 
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
entity dp32_stub is
  port (
    en_in : in std_logic_vector( 1-1 downto 0 );
    in_x : in std_logic_vector( 1-1 downto 0 );
    rst_in : in std_logic_vector( 1-1 downto 0 );
    clk : in std_logic;
    o_x1 : out std_logic_vector( 36-1 downto 0 );
    o_x10 : out std_logic_vector( 36-1 downto 0 );
    o_x11 : out std_logic_vector( 36-1 downto 0 );
    o_x12 : out std_logic_vector( 36-1 downto 0 );
    o_x13 : out std_logic_vector( 36-1 downto 0 );
    o_x14 : out std_logic_vector( 36-1 downto 0 );
    o_x15 : out std_logic_vector( 36-1 downto 0 );
    o_x16 : out std_logic_vector( 36-1 downto 0 );
    o_x2 : out std_logic_vector( 36-1 downto 0 );
    o_x3 : out std_logic_vector( 36-1 downto 0 );
    o_x4 : out std_logic_vector( 36-1 downto 0 );
    o_x5 : out std_logic_vector( 36-1 downto 0 );
    o_x6 : out std_logic_vector( 36-1 downto 0 );
    o_x7 : out std_logic_vector( 36-1 downto 0 );
    o_x8 : out std_logic_vector( 36-1 downto 0 );
    o_x9 : out std_logic_vector( 36-1 downto 0 )
  );
end dp32_stub;
architecture structural of dp32_stub is 
begin
  sysgen_dut : entity xil_defaultlib.dp32 
  port map (
    en_in => en_in,
    in_x => in_x,
    rst_in => rst_in,
    clk => clk,
    o_x1 => o_x1,
    o_x10 => o_x10,
    o_x11 => o_x11,
    o_x12 => o_x12,
    o_x13 => o_x13,
    o_x14 => o_x14,
    o_x15 => o_x15,
    o_x16 => o_x16,
    o_x2 => o_x2,
    o_x3 => o_x3,
    o_x4 => o_x4,
    o_x5 => o_x5,
    o_x6 => o_x6,
    o_x7 => o_x7,
    o_x8 => o_x8,
    o_x9 => o_x9
  );
end structural;
