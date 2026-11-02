-- Generated from Simulink block 
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
entity newton_rhapson_stub is
  port (
    i_a : in std_logic_vector( 32-1 downto 0 );
    i_b : in std_logic_vector( 32-1 downto 0 );
    i_en : in std_logic_vector( 1-1 downto 0 );
    nbite : in std_logic_vector( 8-1 downto 0 );
    clk : in std_logic;
    gateway_out : out std_logic_vector( 33-1 downto 0 )
  );
end newton_rhapson_stub;
architecture structural of newton_rhapson_stub is 
begin
  sysgen_dut : entity xil_defaultlib.newton_rhapson 
  port map (
    i_a => i_a,
    i_b => i_b,
    i_en => i_en,
    nbite => nbite,
    clk => clk,
    gateway_out => gateway_out
  );
end structural;
