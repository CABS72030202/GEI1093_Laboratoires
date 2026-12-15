-- =============================================================================
-- sim_core.vhd : coeur de simulation temps réel du FPGA (partie 1).
--   - base de temps : un pas de 200 ns tous les 20 cycles de l'horloge PL (100 MHz)
--   - top commun de 10 us (tous les 50 pas) : sortie « tick » pour synchroniser
--     l'A53 et le R5 (interruption ou scrutation, voir partie 2)
--   - MLI à 20 kHz (pwm_gen) et modèle du buck (buck_model)
--
-- Échanges cohérents au top de 10 us :
--   * sorties ia, iL, vC figées au top (valeurs du dernier pas calculé), Q16.16
--   * wm (Q16.16) écrit par l'A53 converti en e = ke*wm, pris en compte au top
--   * rapport cyclique écrit par le R5 pris en compte au début de la période MLI
-- Le modèle C vitis/partie1/tests/buck_fx_ref.c reproduit ce comportement.
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.sim_buck_pkg.all;

entity sim_core is
  port (
    clk       : in  std_logic;                -- 100 MHz (pl_clk0)
    rst       : in  std_logic;                -- synchrone, actif haut
    run       : in  std_logic;                -- 1 = simulation en marche
    clear     : in  std_logic;                -- remise à zéro des états (à l'arrêt)
    duty_in   : in  unsigned(15 downto 0);    -- rapport cyclique (0..250 pas)
    omega_in  : in  signed(31 downto 0);      -- wm en Q16.16 (rad/s)
    ia_q16    : out signed(31 downto 0);      -- ia au dernier top, Q16.16 (A)
    il_q16    : out signed(31 downto 0);      -- iL au dernier top, Q16.16 (A)
    vc_q16    : out signed(31 downto 0);      -- vC au dernier top, Q16.16 (V)
    s_tick    : out std_logic;                -- état du MOSFET au dernier top
    d_tick    : out std_logic;                -- état de la diode au dernier top
    tick      : out std_logic;                -- impulsion d'un cycle toutes les 10 us
    tick_cnt  : out unsigned(31 downto 0);    -- nombre de tops depuis la remise à zéro
    gate      : out std_logic                 -- commande du MOSFET (observable)
  );
end entity sim_core;

architecture rtl of sim_core is
  signal cyc       : natural range 0 to STEP_CYCLES - 1 := 0;
  signal step      : std_logic := '0';
  signal tick_div  : natural range 0 to TICK_STEPS - 1 := 0;
  signal tick_i    : std_logic := '0';
  signal tcnt      : unsigned(31 downto 0) := (others => '0');
  signal s_pwm     : std_logic;
  signal s_last    : std_logic := '0';
  signal e_next    : etat_t := (others => '0');
  signal e_cur     : etat_t := (others => '0');
  signal prod_e    : signed(63 downto 0) := (others => '0');
  signal start_m   : std_logic := '0';
  signal x0, x1, x2, xu0, xu1 : etat_t;
  signal y3        : acc_t;
  signal d_m       : std_logic;
  signal done_m    : std_logic;
  signal ia_r, il_r, vc_r : signed(31 downto 0) := (others => '0');
  signal s_t, d_t  : std_logic := '0';
  signal clr       : std_logic;

  function sat32(a : acc_t) return signed is
  begin
    if a > to_signed(2147483647, WACC) then
      return to_signed(2147483647, 32);
    elsif a < to_signed(-2147483647, WACC) - 1 then
      return signed'(x"80000000");
    else
      return resize(a, 32);
    end if;
  end function;

  function arrondi(a : acc_t; s : natural) return acc_t is
  begin
    return shift_right(a + shift_left(to_signed(1, WACC), s - 1), s);
  end function;

begin
  clr <= clear and not run;

  -- --------------------------------------------------------------------------
  -- Base de temps : « step » au premier cycle de chaque pas de 200 ns
  -- --------------------------------------------------------------------------
  base : process (clk)
  begin
    if rising_edge(clk) then
      step <= '0';
      if run = '1' then
        if cyc = 0 then
          step <= '1';
        end if;
        if cyc = STEP_CYCLES - 1 then cyc <= 0; else cyc <= cyc + 1; end if;
      end if;
      if rst = '1' or clr = '1' then
        cyc <= 0; step <= '0';
      end if;
    end if;
  end process;

  -- --------------------------------------------------------------------------
  -- e = ke * wm : calculé en continu (2 registres), utilisé à partir du top
  -- --------------------------------------------------------------------------
  conv_e : process (clk)
    variable t : acc_t;
  begin
    if rising_edge(clk) then
      prod_e <= omega_in * KE_Q;                         -- Q16.16 x Q1.30 = 2^-46
      t := arrondi(resize(prod_e, WACC), 16 + KE_FRAC - F_X);
      if t > resize(X_MAX, WACC) then
        e_next <= X_MAX;
      elsif t < resize(X_MIN, WACC) then
        e_next <= X_MIN;
      else
        e_next <= resize(t, WX);
      end if;
    end if;
  end process;

  -- --------------------------------------------------------------------------
  -- Top de 10 us : instantané des sorties, prise en compte de e
  -- --------------------------------------------------------------------------
  top : process (clk)
  begin
    if rising_edge(clk) then
      tick_i  <= '0';
      start_m <= '0';
      if step = '1' then
        if tick_div = 0 then
          tick_i <= '1';
          tcnt   <= tcnt + 1;
          ia_r   <= sat32(arrondi(y3, F_CC + F_X - 16));
          il_r   <= sat32(arrondi(-resize(xu0, WACC), F_X - 16));
          vc_r   <= sat32(arrondi(resize(xu1, WACC), F_X - 16));
          s_t    <= s_last;
          d_t    <= d_m;
          e_cur  <= e_next;
        end if;
        if tick_div = TICK_STEPS - 1 then tick_div <= 0; else tick_div <= tick_div + 1; end if;
        start_m <= '1';            -- le modèle démarre au cycle suivant (MLI à jour)
      end if;
      if done_m = '1' then
        s_last <= s_pwm;
      end if;
      if rst = '1' or clr = '1' then
        tick_div <= 0; tcnt <= (others => '0'); tick_i <= '0'; start_m <= '0';
        ia_r <= (others => '0'); il_r <= (others => '0'); vc_r <= (others => '0');
        s_t <= '0'; d_t <= '0'; s_last <= '0'; e_cur <= (others => '0');
      end if;
    end if;
  end process;

  u_pwm : entity work.pwm_gen
    port map (clk => clk, rst => rst, clear => clr, step => step, duty_in => duty_in,
              s_out => s_pwm, period_beg => open);

  u_buck : entity work.buck_model
    port map (clk => clk, rst => rst, clear => clr, start => start_m, s_in => s_pwm,
              e_in => e_cur, x0_out => x0, x1_out => x1, x2_out => x2,
              xu0_out => xu0, xu1_out => xu1, y3_out => y3, d_out => d_m, done => done_m);

  ia_q16   <= ia_r;
  il_q16   <= il_r;
  vc_q16   <= vc_r;
  s_tick   <= s_t;
  d_tick   <= d_t;
  tick     <= tick_i;
  tick_cnt <= tcnt;
  gate     <= s_pwm;
end architecture rtl;
