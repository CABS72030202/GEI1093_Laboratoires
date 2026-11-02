-- Generated from Simulink block 
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
entity fibonnaci_stub is
  port (
    n : in std_logic_vector( 8-1 downto 0 );
    en : in std_logic_vector( 1-1 downto 0 );
    clk : in std_logic;
    fibonnaci_output : out std_logic_vector( 48-1 downto 0 )
  );
end fibonnaci_stub;
architecture structural of fibonnaci_stub is 
begin
  sysgen_dut : entity xil_defaultlib.fibonnaci_0 
  port map (
    n => n,
    en => en,
    clk => clk,
    fibonnaci_output => fibonnaci_output
  );
end structural;
