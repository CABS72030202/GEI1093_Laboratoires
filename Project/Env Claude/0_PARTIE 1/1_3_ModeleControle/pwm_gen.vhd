-- =============================================================================
-- pwm_gen.vhd : MLI à 20 kHz synchronisée sur les pas du modèle.
-- Un compteur avance d'un cran par pas de 200 ns et reboucle à 250 (50 us).
-- Le MOSFET est fermé tant que compteur < rapport cyclique (dent de scie
-- comparée à la consigne, comme le bloc Repeating Sequence du modèle Simulink).
-- Le rapport cyclique n'est pris en compte qu'au début de chaque période
-- (registre fantôme) : une seule commutation par période, valeur stable.
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.sim_buck_pkg.all;

entity pwm_gen is
  port (
    clk        : in  std_logic;
    rst        : in  std_logic;
    clear      : in  std_logic;
    step       : in  std_logic;              -- début de pas (1 cycle)
    duty_in    : in  unsigned(15 downto 0);  -- rapport cyclique demandé (0..250 pas)
    s_out      : out std_logic;              -- commande du MOSFET pour ce pas
    period_beg : out std_logic               -- 1 pendant le premier pas de la période
  );
end entity pwm_gen;

architecture rtl of pwm_gen is
  signal cnt         : natural range 0 to PWM_PERIOD_STEPS - 1 := 0;
  signal duty_active : natural range 0 to PWM_PERIOD_STEPS := 0;
  signal s_i         : std_logic := '0';
  signal beg_i       : std_logic := '0';
begin
  process (clk)
    variable dv : natural range 0 to PWM_PERIOD_STEPS;
  begin
    if rising_edge(clk) then
      if step = '1' then
        dv := duty_active;
        if cnt = 0 then
          if duty_in > to_unsigned(PWM_PERIOD_STEPS, 16) then
            dv := PWM_PERIOD_STEPS;
          else
            dv := to_integer(duty_in);
          end if;
          duty_active <= dv;
          beg_i <= '1';
        else
          beg_i <= '0';
        end if;
        if cnt < dv then s_i <= '1'; else s_i <= '0'; end if;
        if cnt = PWM_PERIOD_STEPS - 1 then cnt <= 0; else cnt <= cnt + 1; end if;
      end if;
      if rst = '1' or clear = '1' then
        cnt <= 0; duty_active <= 0; s_i <= '0'; beg_i <= '0';
      end if;
    end if;
  end process;
  s_out      <= s_i;
  period_beg <= beg_i;
end architecture rtl;
