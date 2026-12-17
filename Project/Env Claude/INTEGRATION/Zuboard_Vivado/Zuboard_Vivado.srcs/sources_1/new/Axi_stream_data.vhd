----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/17/2025 05:58:10 PM
-- Design Name: 
-- Module Name: Axi_stream_data - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity axi_stream_data_extractor is
    generic (
        DATA_WIDTH : integer := 32  -- Largeur des données (ajustez selon votre DMA)
    );
    port (
        -- Horloge et reset
        clk         : in  std_logic;
        rst_n       : in  std_logic;
        
        -- Interface AXI Stream (entrée depuis DMA)
        s_axis_tdata  : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        s_axis_tvalid : in  std_logic;
        s_axis_tready : out std_logic;
        s_axis_tlast  : in  std_logic;  
        
        -- Sortie des données extraites
        data_out      : out std_logic_vector(DATA_WIDTH-1 downto 0);
        data_valid    : out std_logic
    );
end axi_stream_data_extractor;

architecture rtl of axi_stream_data_extractor is
begin
    -- Prêt à recevoir en continu
    s_axis_tready <= '1';
    
    -- Extraction simple des données
    process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                data_out   <= (others => '0');
                data_valid <= '0';
            else
                -- Quand des données valides arrivent, on les sort
                if s_axis_tvalid = '1' then
                    data_out   <= s_axis_tdata;
                    data_valid <= '1';
                else
                    data_valid <= '0';
                end if;
            end if;
        end if;
    end process;
    
end rtl;
