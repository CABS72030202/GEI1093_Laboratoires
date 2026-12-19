-- =============================================================================
-- buck_model.vhd : modèle du convertisseur abaisseur, un pas de calcul par
-- impulsion « start » (un pas = 200 ns = 20 cycles à 100 MHz).
--
-- Algorithme (identique à la MATLAB Function du modèle Simulink fourni) :
--   1) y1 = C1(m0) x + D11(m0) Vs + D12(m0) e     avec m0 = 2*S + D_ancien
--   2) D_nouveau = (y1 <= 0,1 V)                  (commutation naturelle)
--   3) m1 = 2*S + D_nouveau
--      x <- x + (Ad(m1) - I) x + Bd1(m1) Vs + Bd2(m1) e   (forme delta)
--      ia = C3(m1) x + D31(m1) Vs + D32(m1) e     (mesure physique de ia)
--
-- Architecture : un produit scalaire de 4 termes pipeliné (4 multiplicateurs
-- 36x36, latence 5 cycles, une nouvelle opération par cycle). Les 5 opérations
-- d'un pas (y1, 3 lignes d'état, ia) passent dans le même pipeline : y1 d'abord,
-- puis les 4 autres à la suite dès que D est connu. Pas complet en 15 cycles.
-- Le modèle C buck_fx_ref.c reproduit ce calcul bit pour bit.
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.sim_buck_pkg.all;

entity buck_model is
  port (
    clk      : in  std_logic;
    rst      : in  std_logic;                 -- synchrone, actif haut
    clear    : in  std_logic;                 -- remet les états à zéro (hors calcul)
    start    : in  std_logic;                 -- début d'un pas (1 cycle)
    s_in     : in  std_logic;                 -- état du MOSFET pour ce pas (MLI)
    e_in     : in  etat_t;                    -- f.c.é.m. e = ke*wm, échelle 2^-F_X
    x0_out   : out etat_t;                    -- -iL après le pas
    x1_out   : out etat_t;                    -- vC  après le pas
    x2_out   : out etat_t;                    -- ia  après le pas (variable d'état)
    xu0_out  : out etat_t;                    -- -iL utilisé pendant le pas
    xu1_out  : out etat_t;                    -- vC  utilisé pendant le pas
    y3_out   : out acc_t;                     -- ia mesuré au pas, échelle 2^-(F_CC+F_X)
    d_out    : out std_logic;                 -- état de la diode
    done     : out std_logic                  -- fin du pas (1 cycle)
  );
end entity buck_model;

architecture rtl of buck_model is

  -- étiquettes des opérations dans le pipeline
  constant OP_Y1  : natural := 0;
  constant OP_X0  : natural := 1;
  constant OP_X1  : natural := 2;
  constant OP_X2  : natural := 3;
  constant OP_Y3  : natural := 4;

  type coef4_t is array (0 to 3) of coef_t;
  type opd4_t  is array (0 to 3) of etat_t;
  type prod4_t is array (0 to 3) of signed(2*WX-1 downto 0);
  type tag_pipe_t is array (1 to 5) of natural range 0 to 4;

  signal x       : opd4_t := (others => (others => '0'));   -- x(0..2), x(3) inutilisé
  signal xu      : opd4_t := (others => (others => '0'));
  signal d       : std_logic := '0';
  signal s_reg   : std_logic := '0';
  signal dn      : std_logic := '0';
  signal m1      : natural range 0 to 3 := 0;

  -- entrée du pipeline
  signal iss_v   : std_logic := '0';
  signal iss_tag : natural range 0 to 4 := 0;
  signal iss_a   : coef4_t := (others => (others => '0'));
  signal iss_b   : opd4_t  := (others => (others => '0'));
  signal iss_k   : acc_t   := (others => '0');

  -- étages du pipeline
  signal v1, v2, v3, v4, v5 : std_logic := '0';
  signal tags    : tag_pipe_t := (others => 0);
  signal a1      : coef4_t := (others => (others => '0'));
  signal b1      : opd4_t  := (others => (others => '0'));
  signal k1r, k2r, k3r : acc_t := (others => '0');
  signal p2, p3  : prod4_t := (others => (others => '0'));
  signal s01, s23 : acc_t := (others => '0');
  signal sum5    : acc_t := (others => '0');

  -- séquencement
  type etat_fsm_t is (REPOS, ATTENTE_Y1, EMISSION, ATTENTE_FIN);
  signal fsm     : etat_fsm_t := REPOS;
  signal n_emis  : natural range 0 to 4 := 0;
  signal n_recu  : natural range 0 to 4 := 0;
  signal acc_x   : acc3_t := (others => (others => '0'));
  signal acc_y3  : acc_t := (others => '0');
  signal done_i  : std_logic := '0';

  -- (a + 2^(s-1)) >> s, décalage arithmétique : arrondi au plus proche
  function arrondi(a : acc_t; s : natural) return acc_t is
    variable r : acc_t;
  begin
    r := a + shift_left(to_signed(1, WACC), s - 1);
    return shift_right(r, s);
  end function;

  -- x + arrondi(acc), saturé à la largeur de l'état
  function maj_sat(xv : etat_t; a : acc_t) return etat_t is
    variable t : acc_t;
  begin
    t := resize(xv, WACC) + arrondi(a, F_CA);
    if t > resize(X_MAX, WACC) then
      return X_MAX;
    elsif t < resize(X_MIN, WACC) then
      return X_MIN;
    else
      return resize(t, WX);
    end if;
  end function;

begin

  -- ===========================================================================
  -- Pipeline du produit scalaire à 4 termes : somme(a_i * b_i) + k
  --   c+1 : opérandes enregistrées   c+2, c+3 : produits (2 registres -> DSP48E2)
  --   c+4 : sommes partielles        c+5 : résultat
  -- ===========================================================================
  pipe : process (clk)
  begin
    if rising_edge(clk) then
      v1 <= iss_v; v2 <= v1; v3 <= v2; v4 <= v3; v5 <= v4;
      tags(1) <= iss_tag; tags(2) <= tags(1); tags(3) <= tags(2);
      tags(4) <= tags(3); tags(5) <= tags(4);
      a1  <= iss_a;  b1 <= iss_b;  k1r <= iss_k;
      for i in 0 to 3 loop
        p2(i) <= a1(i) * b1(i);
        p3(i) <= p2(i);
      end loop;
      k2r <= k1r; k3r <= k2r;
      s01 <= resize(p3(0), WACC) + resize(p3(1), WACC);
      s23 <= resize(p3(2), WACC) + resize(p3(3), WACC) + k3r;
      sum5 <= s01 + s23;
      if rst = '1' then
        v1 <= '0'; v2 <= '0'; v3 <= '0'; v4 <= '0'; v5 <= '0';
      end if;
    end if;
  end process;

  -- ===========================================================================
  -- Séquencement d'un pas
  -- ===========================================================================
  seq : process (clk)
    variable m0 : natural range 0 to 3;
    variable mm : natural range 0 to 3;
    variable dv : std_logic;
  begin
    if rising_edge(clk) then
      iss_v  <= '0';
      done_i <= '0';

      case fsm is
        when REPOS =>
          if start = '1' then
            s_reg <= s_in;
            if s_in = '1' then m0 := 2; else m0 := 0; end if;
            if d = '1' then m0 := m0 + 1; end if;
            -- émission de y1
            iss_v   <= '1';
            iss_tag <= OP_Y1;
            iss_a   <= (C1(m0)(0), C1(m0)(1), C1(m0)(2), E1(m0));
            iss_b   <= (x(0), x(1), x(2), e_in);
            iss_k   <= K1(m0);
            fsm     <= ATTENTE_Y1;
          elsif clear = '1' then
            x  <= (others => (others => '0'));
            xu <= (others => (others => '0'));
            d  <= '0';
            acc_y3 <= (others => '0');
          end if;

        when ATTENTE_Y1 =>
          if v5 = '1' and tags(5) = OP_Y1 then
            if sum5 <= Y_SEUIL then dv := '1'; else dv := '0'; end if;
            dn <= dv;
            if s_reg = '1' then mm := 2; else mm := 0; end if;
            if dv = '1' then mm := mm + 1; end if;
            m1     <= mm;
            n_emis <= 0;
            n_recu <= 0;
            fsm    <= EMISSION;
          end if;

        when EMISSION =>
          iss_v <= '1';
          iss_b <= (x(0), x(1), x(2), e_in);
          case n_emis is
            when 0 =>
              iss_tag <= OP_X0;
              iss_a   <= (DA(m1)(0)(0), DA(m1)(0)(1), DA(m1)(0)(2), BE(m1)(0));
              iss_k   <= KV(m1)(0);
            when 1 =>
              iss_tag <= OP_X1;
              iss_a   <= (DA(m1)(1)(0), DA(m1)(1)(1), DA(m1)(1)(2), BE(m1)(1));
              iss_k   <= KV(m1)(1);
            when 2 =>
              iss_tag <= OP_X2;
              iss_a   <= (DA(m1)(2)(0), DA(m1)(2)(1), DA(m1)(2)(2), BE(m1)(2));
              iss_k   <= KV(m1)(2);
            when others =>
              iss_tag <= OP_Y3;
              iss_a   <= (C3(m1)(0), C3(m1)(1), C3(m1)(2), E3(m1));
              iss_k   <= K3(m1);
          end case;
          if n_emis = 3 then
            fsm <= ATTENTE_FIN;
          else
            n_emis <= n_emis + 1;
          end if;

        when ATTENTE_FIN =>
          null;
      end case;

      -- réception des résultats des lignes d'état et de ia
      if v5 = '1' and tags(5) /= OP_Y1 then
        case tags(5) is
          when OP_X0  => acc_x(0) <= sum5;
          when OP_X1  => acc_x(1) <= sum5;
          when OP_X2  => acc_x(2) <= sum5;
          when others => acc_y3   <= sum5;
        end case;
        if tags(5) = OP_Y3 then
          -- dernier résultat : on valide le pas (acc_x déjà reçus aux cycles précédents)
          xu   <= x;
          x(0) <= maj_sat(x(0), acc_x(0));
          x(1) <= maj_sat(x(1), acc_x(1));
          x(2) <= maj_sat(x(2), acc_x(2));
          d    <= dn;
          done_i <= '1';
          fsm  <= REPOS;
        end if;
      end if;

      if rst = '1' then
        fsm    <= REPOS;
        x      <= (others => (others => '0'));
        xu     <= (others => (others => '0'));
        d      <= '0';
        acc_y3 <= (others => '0');
        iss_v  <= '0';
        done_i <= '0';
      end if;
    end if;
  end process;

  x0_out  <= x(0);
  x1_out  <= x(1);
  x2_out  <= x(2);
  xu0_out <= xu(0);
  xu1_out <= xu(1);
  y3_out  <= acc_y3;
  d_out   <= d;
  done    <= done_i;

end architecture rtl;
