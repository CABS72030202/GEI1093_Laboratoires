library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity axi_stream is
    Port (
        -- Clock et Reset
        aclk            : in  std_logic;
        aresetn         : in  std_logic;
        
        -- Entrée depuis le compteur (5 bits)
        data_in         : in  std_logic_vector(4 downto 0);
        
        -- AXI Stream Master vers DMA (32 bits avec zéros)
        m_axis_tdata    : out std_logic_vector(31 downto 0);
        m_axis_tvalid   : out std_logic;
        m_axis_tready   : in  std_logic;
        m_axis_tlast    : out std_logic
    );
end axi_stream;

architecture Behavioral of axi_stream is
    
begin

    process(aclk)
    begin
        if rising_edge(aclk) then
            if aresetn = '0' then
                m_axis_tdata <= (others => '0');
                m_axis_tvalid <= '0';
                m_axis_tlast <= '0';
                
            else
                -- Étendre à 32 bits avec des zéros
                m_axis_tdata <= (31 downto 5 => '0') & data_in;
                m_axis_tvalid <= '1';
                
                -- tlast quand la donnée vaut 20
                if unsigned(data_in) = 20 then
                    m_axis_tlast <= '1';
                else
                    m_axis_tlast <= '0';
                end if;
                
            end if;
        end if;
    end process;
    
end Behavioral;