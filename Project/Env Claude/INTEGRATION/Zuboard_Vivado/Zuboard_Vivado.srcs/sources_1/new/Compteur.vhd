library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity counter is
    Port (
        clk         : in  std_logic;
        resetn      : in  std_logic;  -- Reset actif BAS
        count_out   : out std_logic_vector(4 downto 0)
    );
end counter;

architecture Behavioral of counter is
    
    signal counter_reg : unsigned(4 downto 0) := to_unsigned(1, 5);
    
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if resetn = '0' then  -- Reset quand = 0
                counter_reg <= to_unsigned(1, 5);
            else
                if counter_reg < 20 then
                    counter_reg <= counter_reg + 1;
                else
                    counter_reg <= to_unsigned(1, 5);
                end if;
            end if;
        end if;
    end process;
    
    count_out <= std_logic_vector(counter_reg);
    
end Behavioral;