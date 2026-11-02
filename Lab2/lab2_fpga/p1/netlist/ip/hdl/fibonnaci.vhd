-- Generated from Simulink block labo2_part1/fibonnaci/en_latch_rising_edge/Rising edge detector
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity fibonnaci_rising_edge_detector is
  port (
    in1 : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    out1 : out std_logic_vector( 1-1 downto 0 )
  );
end fibonnaci_rising_edge_detector;
architecture structural of fibonnaci_rising_edge_detector is 
  signal register_q_net : std_logic_vector( 1-1 downto 0 );
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
  signal ce_net : std_logic;
  signal clk_net : std_logic;
  signal inverter_op_net : std_logic_vector( 1-1 downto 0 );
begin
  out1 <= logical1_y_net;
  register_q_net <= in1;
  clk_net <= clk_1;
  ce_net <= ce_1;
  inverter : entity xil_defaultlib.sysgen_inverter_cd1e872ae9 
  port map (
    clr => '0',
    ip => register_q_net,
    clk => clk_net,
    ce => ce_net,
    op => inverter_op_net
  );
  logical1 : entity xil_defaultlib.sysgen_logical_23d4999684 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => register_q_net,
    d1 => inverter_op_net,
    y => logical1_y_net
  );
end structural;
-- Generated from Simulink block labo2_part1/fibonnaci/en_latch_rising_edge
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity fibonnaci_en_latch_rising_edge is
  port (
    en : in std_logic_vector( 1-1 downto 0 );
    rst : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    out_x0 : out std_logic_vector( 1-1 downto 0 )
  );
end fibonnaci_en_latch_rising_edge;
architecture structural of fibonnaci_en_latch_rising_edge is 
  signal latch_register_q_net : std_logic_vector( 1-1 downto 0 );
  signal clk_net : std_logic;
  signal relational_op_net : std_logic_vector( 1-1 downto 0 );
  signal register_q_net : std_logic_vector( 1-1 downto 0 );
  signal constant_op_net : std_logic_vector( 1-1 downto 0 );
  signal ce_net : std_logic;
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
begin
  out_x0 <= latch_register_q_net;
  register_q_net <= en;
  relational_op_net <= rst;
  clk_net <= clk_1;
  ce_net <= ce_1;
  rising_edge_detector : entity xil_defaultlib.fibonnaci_rising_edge_detector 
  port map (
    in1 => register_q_net,
    clk_1 => clk_net,
    ce_1 => ce_net,
    out1 => logical1_y_net
  );
  constant_x0 : entity xil_defaultlib.sysgen_constant_b850bcc533 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant_op_net
  );
  latch_register : entity xil_defaultlib.fibonnaci_xlregister 
  generic map (
    d_width => 1,
    init_value => b"0"
  )
  port map (
    d => constant_op_net,
    rst => relational_op_net,
    en => logical1_y_net,
    clk => clk_net,
    ce => ce_net,
    q => latch_register_q_net
  );
end structural;
-- Generated from Simulink block labo2_part1/fibonnaci_struct
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity fibonnaci_struct is
  port (
    n : in std_logic_vector( 8-1 downto 0 );
    en : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    fibonnaci_output : out std_logic_vector( 48-1 downto 0 )
  );
end fibonnaci_struct;
architecture structural of fibonnaci_struct is 
  signal register1_q_net : std_logic_vector( 48-1 downto 0 );
  signal en_net : std_logic_vector( 1-1 downto 0 );
  signal clk_net : std_logic;
  signal register_q_net : std_logic_vector( 1-1 downto 0 );
  signal n_net : std_logic_vector( 8-1 downto 0 );
  signal ce_net : std_logic;
  signal latch_register_q_net : std_logic_vector( 1-1 downto 0 );
  signal constant2_op_net : std_logic_vector( 30-1 downto 0 );
  signal constant1_op_net : std_logic_vector( 18-1 downto 0 );
  signal constant_op_net : std_logic_vector( 9-1 downto 0 );
  signal constant10_op_net : std_logic_vector( 18-1 downto 0 );
  signal relational_op_net : std_logic_vector( 1-1 downto 0 );
  signal constant3_op_net : std_logic_vector( 18-1 downto 0 );
  signal constant6_op_net : std_logic_vector( 3-1 downto 0 );
  signal constant5_op_net : std_logic_vector( 1-1 downto 0 );
  signal counter_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant4_op_net : std_logic_vector( 4-1 downto 0 );
  signal dsp48e2_p_net : std_logic_vector( 48-1 downto 0 );
  signal mux_y_net : std_logic_vector( 48-1 downto 0 );
  signal mux2_y_net : std_logic_vector( 18-1 downto 0 );
  signal delay2_q_net : std_logic_vector( 1-1 downto 0 );
  signal delay1_q_net : std_logic_vector( 1-1 downto 0 );
begin
  n_net <= n;
  fibonnaci_output <= register1_q_net;
  en_net <= en;
  clk_net <= clk_1;
  ce_net <= ce_1;
  en_latch_rising_edge : entity xil_defaultlib.fibonnaci_en_latch_rising_edge 
  port map (
    en => register_q_net,
    rst => relational_op_net,
    clk_1 => clk_net,
    ce_1 => ce_net,
    out_x0 => latch_register_q_net
  );
  constant_x0 : entity xil_defaultlib.sysgen_constant_7a34ef8630 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant_op_net
  );
  constant1 : entity xil_defaultlib.sysgen_constant_7030e4a0c0 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant1_op_net
  );
  constant10 : entity xil_defaultlib.sysgen_constant_7a1ab255c2 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant10_op_net
  );
  constant2 : entity xil_defaultlib.sysgen_constant_51631f4c28 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant2_op_net
  );
  constant3 : entity xil_defaultlib.sysgen_constant_7a1ab255c2 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant3_op_net
  );
  constant4 : entity xil_defaultlib.sysgen_constant_f51f172d39 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant4_op_net
  );
  constant5 : entity xil_defaultlib.sysgen_constant_9f18b3a078 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant5_op_net
  );
  constant6 : entity xil_defaultlib.sysgen_constant_69cbe404ba 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant6_op_net
  );
  counter : entity xil_defaultlib.fibonnaci_xlcounter_free 
  generic map (
    core_name0 => "fibonnaci_c_counter_binary_v12_0_i0",
    op_arith => xlUnsigned,
    op_width => 8
  )
  port map (
    clr => '0',
    rst => relational_op_net,
    en => latch_register_q_net,
    clk => clk_net,
    ce => ce_net,
    op => counter_op_net
  );
  dsp48e2 : entity xil_defaultlib.fibonnaci_xldsp48e2 
  generic map (
    a_input => "DIRECT",
    acascreg => 1,
    adreg => 0,
    alumodereg => 1,
    amultsel => "A",
    areg => 1,
    autoreset_pattern_detect => "NO_RESET",
    autoreset_priority => "RESET",
    b_input => "DIRECT",
    bcascreg => 1,
    bmultsel => "B",
    breg => 1,
    carryinreg => 1,
    carryinselreg => 1,
    carryout_width => 4,
    creg => 1,
    dreg => 0,
    inmodereg => 0,
    is_alumode_inverted => "0000",
    is_carryin_inverted => '0',
    is_clk_inverted => '0',
    is_inmode_inverted => "00000",
    is_opmode_inverted => "000000000",
    is_rsta_inverted => '0',
    is_rstallcarryin_inverted => '0',
    is_rstalumode_inverted => '0',
    is_rstb_inverted => '0',
    is_rstc_inverted => '0',
    is_rstctrl_inverted => '0',
    is_rstd_inverted => '0',
    is_rstinmode_inverted => '0',
    is_rstm_inverted => '0',
    is_rstp_inverted => '0',
    mreg => 1,
    opmodereg => 1,
    preaddinsel => "A",
    preg => 1,
    rnd => X"000000000000",
    sel_mask => "C",
    sel_pattern => "C",
    use_c_port => 1,
    use_mult => "MULTIPLY",
    use_op => 0,
    use_pattern_detect => "NO_PATDET",
    use_simd => "ONE48",
    use_widexor => "FALSE",
    xorsimd => "XOR12"
  )
  port map (
    en => "1",
    cea1 => "1",
    cea2 => "1",
    ceb1 => "1",
    ceb2 => "1",
    cec => "1",
    cem => "1",
    cealumode => "1",
    cemultcarryin => "1",
    cectrl => "1",
    cecarryin => "1",
    ced => "1",
    cead => "1",
    ceinmode => "1",
    rst => "0",
    rsta => "0",
    rstb => "0",
    rstc => "0",
    rstm => "0",
    rstctrl => "0",
    rstcarryin => "0",
    rstalumode => "0",
    rstp => "0",
    rstd => "0",
    rstinmode => "0",
    a => constant2_op_net,
    b => constant3_op_net,
    c => mux_y_net,
    opmode => constant_op_net,
    alumode => constant4_op_net,
    carryin => constant5_op_net,
    carryinsel => constant6_op_net,
    cep => latch_register_q_net,
    clk => clk_net,
    ce => ce_net,
    p => dsp48e2_p_net
  );
  delay1 : entity xil_defaultlib.fibonnaci_xldelay 
  generic map (
    latency => 1,
    reg_retiming => 0,
    reset => 0,
    width => 1
  )
  port map (
    en => '1',
    rst => '0',
    d => delay2_q_net,
    clk => clk_net,
    ce => ce_net,
    q => delay1_q_net
  );
  delay2 : entity xil_defaultlib.fibonnaci_xldelay 
  generic map (
    latency => 1,
    reg_retiming => 0,
    reset => 0,
    width => 1
  )
  port map (
    en => '1',
    rst => '0',
    d => register_q_net,
    clk => clk_net,
    ce => ce_net,
    q => delay2_q_net
  );
  mux : entity xil_defaultlib.sysgen_mux_a03ce3e092 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    sel => delay1_q_net,
    d0 => mux2_y_net,
    d1 => dsp48e2_p_net,
    y => mux_y_net
  );
  mux2 : entity xil_defaultlib.sysgen_mux_1a39c5cd3c 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    sel => delay2_q_net,
    d0 => constant10_op_net,
    d1 => constant1_op_net,
    y => mux2_y_net
  );
  register_x0 : entity xil_defaultlib.fibonnaci_xlregister 
  generic map (
    d_width => 1,
    init_value => b"0"
  )
  port map (
    en => "1",
    rst => "0",
    d => en_net,
    clk => clk_net,
    ce => ce_net,
    q => register_q_net
  );
  register1 : entity xil_defaultlib.fibonnaci_xlregister 
  generic map (
    d_width => 48,
    init_value => b"000000000000000000000000000000000000000000000000"
  )
  port map (
    en => "1",
    rst => "0",
    d => dsp48e2_p_net,
    clk => clk_net,
    ce => ce_net,
    q => register1_q_net
  );
  relational : entity xil_defaultlib.sysgen_relational_6dbb183b36 
  port map (
    clr => '0',
    a => counter_op_net,
    b => n_net,
    clk => clk_net,
    ce => ce_net,
    op => relational_op_net
  );
end structural;
-- Generated from Simulink block 
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity fibonnaci_default_clock_driver is
  port (
    fibonnaci_sysclk : in std_logic;
    fibonnaci_sysce : in std_logic;
    fibonnaci_sysclr : in std_logic;
    fibonnaci_clk1 : out std_logic;
    fibonnaci_ce1 : out std_logic
  );
end fibonnaci_default_clock_driver;
architecture structural of fibonnaci_default_clock_driver is 
begin
  clockdriver : entity xil_defaultlib.xlclockdriver 
  generic map (
    period => 1,
    log_2_period => 1
  )
  port map (
    sysclk => fibonnaci_sysclk,
    sysce => fibonnaci_sysce,
    sysclr => fibonnaci_sysclr,
    clk => fibonnaci_clk1,
    ce => fibonnaci_ce1
  );
end structural;
-- Generated from Simulink block 
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity fibonnaci is
  port (
    n : in std_logic_vector( 8-1 downto 0 );
    en : in std_logic_vector( 1-1 downto 0 );
    clk : in std_logic;
    fibonnaci_output : out std_logic_vector( 48-1 downto 0 )
  );
end fibonnaci;
architecture structural of fibonnaci is 
  attribute core_generation_info : string;
  attribute core_generation_info of structural : architecture is "fibonnaci,sysgen_core_2022_2,{,compilation=IP Catalog,block_icon_display=Default,family=zynquplus,part=xczu1cg,speed=-1-e,package=sbva484,synthesis_language=vhdl,hdl_library=xil_defaultlib,synthesis_strategy=Vivado Synthesis Defaults,implementation_strategy=Vivado Implementation Defaults,testbench=0,interface_doc=0,ce_clr=0,clock_period=10,system_simulink_period=1e-08,waveform_viewer=0,axilite_interface=0,ip_catalog_plugin=0,hwcosim_burst_mode=0,simulation_time=1e-06,constant=9,counter=1,delay=2,dsp48e2=1,inv=1,logical=1,mux=2,register=3,relational=1,}";
  signal ce_1_net : std_logic;
  signal clk_1_net : std_logic;
begin
  fibonnaci_default_clock_driver : entity xil_defaultlib.fibonnaci_default_clock_driver 
  port map (
    fibonnaci_sysclk => clk,
    fibonnaci_sysce => '1',
    fibonnaci_sysclr => '0',
    fibonnaci_clk1 => clk_1_net,
    fibonnaci_ce1 => ce_1_net
  );
  fibonnaci_struct : entity xil_defaultlib.fibonnaci_struct 
  port map (
    n => n,
    en => en,
    clk_1 => clk_1_net,
    ce_1 => ce_1_net,
    fibonnaci_output => fibonnaci_output
  );
end structural;
