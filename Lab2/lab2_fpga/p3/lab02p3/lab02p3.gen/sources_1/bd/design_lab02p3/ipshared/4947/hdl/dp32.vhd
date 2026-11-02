-- Generated from Simulink block labo2_part3/DP32/en_latch_rising_edge/Subsystem1
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity dp32_subsystem1 is
  port (
    in1 : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    out1 : out std_logic_vector( 1-1 downto 0 )
  );
end dp32_subsystem1;
architecture structural of dp32_subsystem1 is 
  signal ce_net : std_logic;
  signal inverter_op_net : std_logic_vector( 1-1 downto 0 );
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
  signal en_in_net : std_logic_vector( 1-1 downto 0 );
  signal clk_net : std_logic;
begin
  out1 <= logical1_y_net;
  en_in_net <= in1;
  clk_net <= clk_1;
  ce_net <= ce_1;
  inverter : entity xil_defaultlib.sysgen_inverter_6a3b27878d 
  port map (
    clr => '0',
    ip => en_in_net,
    clk => clk_net,
    ce => ce_net,
    op => inverter_op_net
  );
  logical1 : entity xil_defaultlib.sysgen_logical_e54abc4b84 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => en_in_net,
    d1 => inverter_op_net,
    y => logical1_y_net
  );
end structural;
-- Generated from Simulink block labo2_part3/DP32/en_latch_rising_edge
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity dp32_en_latch_rising_edge is
  port (
    en : in std_logic_vector( 1-1 downto 0 );
    rst : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    out1 : out std_logic_vector( 1-1 downto 0 )
  );
end dp32_en_latch_rising_edge;
architecture structural of dp32_en_latch_rising_edge is 
  signal en_in_net : std_logic_vector( 1-1 downto 0 );
  signal register16_q_net : std_logic_vector( 1-1 downto 0 );
  signal clk_net : std_logic;
  signal relational_op_net : std_logic_vector( 1-1 downto 0 );
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
  signal constant4_op_net : std_logic_vector( 1-1 downto 0 );
  signal ce_net : std_logic;
begin
  out1 <= register16_q_net;
  en_in_net <= en;
  relational_op_net <= rst;
  clk_net <= clk_1;
  ce_net <= ce_1;
  subsystem1 : entity xil_defaultlib.dp32_subsystem1 
  port map (
    in1 => en_in_net,
    clk_1 => clk_net,
    ce_1 => ce_net,
    out1 => logical1_y_net
  );
  constant4 : entity xil_defaultlib.sysgen_constant_ffee4a57ed 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant4_op_net
  );
  register16 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 1,
    init_value => b"0"
  )
  port map (
    d => constant4_op_net,
    rst => relational_op_net,
    en => logical1_y_net,
    clk => clk_net,
    ce => ce_net,
    q => register16_q_net
  );
end structural;
-- Generated from Simulink block labo2_part3/DP32_struct
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity dp32_struct is
  port (
    en_in : in std_logic_vector( 1-1 downto 0 );
    in_x : in std_logic_vector( 1-1 downto 0 );
    rst_in : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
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
end dp32_struct;
architecture structural of dp32_struct is 
  signal register2_q_net : std_logic_vector( 36-1 downto 0 );
  signal register3_q_net : std_logic_vector( 36-1 downto 0 );
  signal en_in_net : std_logic_vector( 1-1 downto 0 );
  signal register6_q_net : std_logic_vector( 36-1 downto 0 );
  signal register5_q_net : std_logic_vector( 36-1 downto 0 );
  signal register8_q_net : std_logic_vector( 36-1 downto 0 );
  signal rst_in_net : std_logic_vector( 1-1 downto 0 );
  signal in_x_net : std_logic_vector( 1-1 downto 0 );
  signal register9_q_net : std_logic_vector( 36-1 downto 0 );
  signal register7_q_net : std_logic_vector( 36-1 downto 0 );
  signal register1_q_net : std_logic_vector( 36-1 downto 0 );
  signal register12_q_net : std_logic_vector( 36-1 downto 0 );
  signal register4_q_net : std_logic_vector( 36-1 downto 0 );
  signal register_q_net : std_logic_vector( 36-1 downto 0 );
  signal register11_q_net : std_logic_vector( 36-1 downto 0 );
  signal register13_q_net : std_logic_vector( 36-1 downto 0 );
  signal register14_q_net : std_logic_vector( 36-1 downto 0 );
  signal register10_q_net : std_logic_vector( 36-1 downto 0 );
  signal register15_q_net : std_logic_vector( 36-1 downto 0 );
  signal addsub4_s_net : std_logic_vector( 33-1 downto 0 );
  signal addsub5_s_net : std_logic_vector( 33-1 downto 0 );
  signal mult1_p_net : std_logic_vector( 32-1 downto 0 );
  signal addsub7_s_net : std_logic_vector( 33-1 downto 0 );
  signal mult3_p_net : std_logic_vector( 32-1 downto 0 );
  signal addsub13_s_net : std_logic_vector( 35-1 downto 0 );
  signal addsub11_s_net : std_logic_vector( 34-1 downto 0 );
  signal clk_net : std_logic;
  signal ce_net : std_logic;
  signal addsub1_s_net : std_logic_vector( 33-1 downto 0 );
  signal addsub6_s_net : std_logic_vector( 33-1 downto 0 );
  signal relational_op_net : std_logic_vector( 1-1 downto 0 );
  signal addsub_s_net : std_logic_vector( 33-1 downto 0 );
  signal addsub10_s_net : std_logic_vector( 34-1 downto 0 );
  signal addsub8_s_net : std_logic_vector( 34-1 downto 0 );
  signal mult2_p_net : std_logic_vector( 32-1 downto 0 );
  signal addsub9_s_net : std_logic_vector( 34-1 downto 0 );
  signal mult_p_net : std_logic_vector( 32-1 downto 0 );
  signal register16_q_net : std_logic_vector( 1-1 downto 0 );
  signal addsub12_s_net : std_logic_vector( 35-1 downto 0 );
  signal mult11_p_net : std_logic_vector( 32-1 downto 0 );
  signal mult9_p_net : std_logic_vector( 32-1 downto 0 );
  signal mult4_p_net : std_logic_vector( 32-1 downto 0 );
  signal mult13_p_net : std_logic_vector( 32-1 downto 0 );
  signal addsub2_s_net : std_logic_vector( 33-1 downto 0 );
  signal mult15_p_net : std_logic_vector( 32-1 downto 0 );
  signal mult5_p_net : std_logic_vector( 32-1 downto 0 );
  signal addsub3_s_net : std_logic_vector( 33-1 downto 0 );
  signal mult7_p_net : std_logic_vector( 32-1 downto 0 );
  signal addsub14_s_net : std_logic_vector( 36-1 downto 0 );
  signal mult8_p_net : std_logic_vector( 32-1 downto 0 );
  signal mult6_p_net : std_logic_vector( 32-1 downto 0 );
  signal mult10_p_net : std_logic_vector( 32-1 downto 0 );
  signal mult12_p_net : std_logic_vector( 32-1 downto 0 );
  signal mult14_p_net : std_logic_vector( 32-1 downto 0 );
  signal constant13_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant14_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant17_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant1_op_net : std_logic_vector( 16-1 downto 0 );
  signal constant_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant11_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant10_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant12_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant15_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant16_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant3_op_net : std_logic_vector( 16-1 downto 0 );
  signal constant4_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant5_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant18_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant6_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant8_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant9_op_net : std_logic_vector( 8-1 downto 0 );
  signal convert_dout_net : std_logic_vector( 4-1 downto 0 );
  signal counter_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant2_op_net : std_logic_vector( 8-1 downto 0 );
  signal delay_q_net : std_logic_vector( 1-1 downto 0 );
  signal constant7_op_net : std_logic_vector( 8-1 downto 0 );
  signal mux_y_net : std_logic_vector( 16-1 downto 0 );
  signal rom10_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom1_data_net : std_logic_vector( 16-1 downto 0 );
  signal delay1_q_net : std_logic_vector( 8-1 downto 0 );
  signal rom2_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom9_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom13_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom14_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom12_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom15_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom3_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom6_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom7_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom4_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom5_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom8_data_net : std_logic_vector( 16-1 downto 0 );
  signal rom11_data_net : std_logic_vector( 16-1 downto 0 );
  signal relational2_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational1_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational5_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational14_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational13_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational3_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational4_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational15_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational16_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational12_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational11_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational9_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational8_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational7_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational6_op_net : std_logic_vector( 1-1 downto 0 );
  signal relational10_op_net : std_logic_vector( 1-1 downto 0 );
begin
  en_in_net <= en_in;
  in_x_net <= in_x;
  o_x1 <= register_q_net;
  o_x10 <= register9_q_net;
  o_x11 <= register10_q_net;
  o_x12 <= register11_q_net;
  o_x13 <= register12_q_net;
  o_x14 <= register13_q_net;
  o_x15 <= register14_q_net;
  o_x16 <= register15_q_net;
  o_x2 <= register1_q_net;
  o_x3 <= register2_q_net;
  o_x4 <= register3_q_net;
  o_x5 <= register4_q_net;
  o_x6 <= register5_q_net;
  o_x7 <= register6_q_net;
  o_x8 <= register7_q_net;
  o_x9 <= register8_q_net;
  rst_in_net <= rst_in;
  clk_net <= clk_1;
  ce_net <= ce_1;
  en_latch_rising_edge : entity xil_defaultlib.dp32_en_latch_rising_edge 
  port map (
    en => en_in_net,
    rst => relational_op_net,
    clk_1 => clk_net,
    ce_1 => ce_net,
    out1 => register16_q_net
  );
  addsub : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 32,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 32,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 33,
    core_name0 => "dp32_c_addsub_v12_0_i0",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 33,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 33
  )
  port map (
    clr => '0',
    en => "1",
    a => mult_p_net,
    b => mult1_p_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub_s_net
  );
  addsub1 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 32,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 32,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 33,
    core_name0 => "dp32_c_addsub_v12_0_i0",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 33,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 33
  )
  port map (
    clr => '0',
    en => "1",
    a => mult2_p_net,
    b => mult3_p_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub1_s_net
  );
  addsub10 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 33,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 33,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 34,
    core_name0 => "dp32_c_addsub_v12_0_i1",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 34,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 34
  )
  port map (
    clr => '0',
    en => "1",
    a => addsub4_s_net,
    b => addsub5_s_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub10_s_net
  );
  addsub11 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 33,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 33,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 34,
    core_name0 => "dp32_c_addsub_v12_0_i1",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 34,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 34
  )
  port map (
    clr => '0',
    en => "1",
    a => addsub6_s_net,
    b => addsub7_s_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub11_s_net
  );
  addsub12 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 34,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 34,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 35,
    core_name0 => "dp32_c_addsub_v12_0_i2",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 35,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 35
  )
  port map (
    clr => '0',
    en => "1",
    a => addsub8_s_net,
    b => addsub9_s_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub12_s_net
  );
  addsub13 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 34,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 34,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 35,
    core_name0 => "dp32_c_addsub_v12_0_i2",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 35,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 35
  )
  port map (
    clr => '0',
    en => "1",
    a => addsub10_s_net,
    b => addsub11_s_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub13_s_net
  );
  addsub14 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 35,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 35,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 36,
    core_name0 => "dp32_c_addsub_v12_0_i3",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 36,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 36
  )
  port map (
    clr => '0',
    en => "1",
    a => addsub12_s_net,
    b => addsub13_s_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub14_s_net
  );
  addsub2 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 32,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 32,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 33,
    core_name0 => "dp32_c_addsub_v12_0_i0",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 33,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 33
  )
  port map (
    clr => '0',
    en => "1",
    a => mult4_p_net,
    b => mult5_p_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub2_s_net
  );
  addsub3 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 32,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 32,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 33,
    core_name0 => "dp32_c_addsub_v12_0_i0",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 33,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 33
  )
  port map (
    clr => '0',
    en => "1",
    a => mult6_p_net,
    b => mult7_p_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub3_s_net
  );
  addsub4 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 32,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 32,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 33,
    core_name0 => "dp32_c_addsub_v12_0_i0",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 33,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 33
  )
  port map (
    clr => '0',
    en => "1",
    a => mult8_p_net,
    b => mult9_p_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub4_s_net
  );
  addsub5 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 32,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 32,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 33,
    core_name0 => "dp32_c_addsub_v12_0_i0",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 33,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 33
  )
  port map (
    clr => '0',
    en => "1",
    a => mult10_p_net,
    b => mult11_p_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub5_s_net
  );
  addsub6 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 32,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 32,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 33,
    core_name0 => "dp32_c_addsub_v12_0_i0",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 33,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 33
  )
  port map (
    clr => '0',
    en => "1",
    a => mult12_p_net,
    b => mult13_p_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub6_s_net
  );
  addsub7 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 32,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 32,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 33,
    core_name0 => "dp32_c_addsub_v12_0_i0",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 33,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 33
  )
  port map (
    clr => '0',
    en => "1",
    a => mult14_p_net,
    b => mult15_p_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub7_s_net
  );
  addsub8 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 33,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 33,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 34,
    core_name0 => "dp32_c_addsub_v12_0_i1",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 34,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 34
  )
  port map (
    clr => '0',
    en => "1",
    a => addsub_s_net,
    b => addsub1_s_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub8_s_net
  );
  addsub9 : entity xil_defaultlib.dp32_xladdsub 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 33,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 33,
    c_has_c_out => 0,
    c_latency => 1,
    c_output_width => 34,
    core_name0 => "dp32_c_addsub_v12_0_i1",
    extra_registers => 0,
    full_s_arith => 2,
    full_s_width => 34,
    latency => 1,
    overflow => 1,
    quantization => 1,
    s_arith => xlSigned,
    s_bin_pt => 16,
    s_width => 34
  )
  port map (
    clr => '0',
    en => "1",
    a => addsub2_s_net,
    b => addsub3_s_net,
    clk => clk_net,
    ce => ce_net,
    s => addsub9_s_net
  );
  constant_x0 : entity xil_defaultlib.sysgen_constant_8988c114ff 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant_op_net
  );
  constant1 : entity xil_defaultlib.sysgen_constant_981603480c 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant1_op_net
  );
  constant10 : entity xil_defaultlib.sysgen_constant_4846639699 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant10_op_net
  );
  constant11 : entity xil_defaultlib.sysgen_constant_98e5e68b35 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant11_op_net
  );
  constant12 : entity xil_defaultlib.sysgen_constant_70ac5a5a9b 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant12_op_net
  );
  constant13 : entity xil_defaultlib.sysgen_constant_9a55fe06f5 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant13_op_net
  );
  constant14 : entity xil_defaultlib.sysgen_constant_cc76977377 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant14_op_net
  );
  constant15 : entity xil_defaultlib.sysgen_constant_f400b9aac2 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant15_op_net
  );
  constant16 : entity xil_defaultlib.sysgen_constant_a2985d7839 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant16_op_net
  );
  constant17 : entity xil_defaultlib.sysgen_constant_8e85e46b62 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant17_op_net
  );
  constant18 : entity xil_defaultlib.sysgen_constant_0fc121ebf8 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant18_op_net
  );
  constant2 : entity xil_defaultlib.sysgen_constant_28498a6859 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant2_op_net
  );
  constant3 : entity xil_defaultlib.sysgen_constant_c9d12ce3ad 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant3_op_net
  );
  constant4 : entity xil_defaultlib.sysgen_constant_fe3d250ba5 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant4_op_net
  );
  constant5 : entity xil_defaultlib.sysgen_constant_48f8ba99f8 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant5_op_net
  );
  constant6 : entity xil_defaultlib.sysgen_constant_da008a6d51 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant6_op_net
  );
  constant7 : entity xil_defaultlib.sysgen_constant_913a5199d2 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant7_op_net
  );
  constant8 : entity xil_defaultlib.sysgen_constant_53547d0d15 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant8_op_net
  );
  constant9 : entity xil_defaultlib.sysgen_constant_03d12f76e6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant9_op_net
  );
  convert : entity xil_defaultlib.dp32_xlconvert 
  generic map (
    bool_conversion => 0,
    din_arith => 1,
    din_bin_pt => 0,
    din_width => 8,
    dout_arith => 1,
    dout_bin_pt => 0,
    dout_width => 4,
    latency => 0,
    overflow => xlWrap,
    quantization => xlTruncate
  )
  port map (
    clr => '0',
    en => "1",
    din => counter_op_net,
    clk => clk_net,
    ce => ce_net,
    dout => convert_dout_net
  );
  counter : entity xil_defaultlib.dp32_xlcounter_limit 
  generic map (
    cnt_15_0 => 35,
    cnt_31_16 => 0,
    cnt_47_32 => 0,
    cnt_63_48 => 0,
    core_name0 => "dp32_c_counter_binary_v12_0_i0",
    count_limited => 1,
    op_arith => xlUnsigned,
    op_width => 8
  )
  port map (
    clr => '0',
    rst => delay_q_net,
    en => register16_q_net,
    clk => clk_net,
    ce => ce_net,
    op => counter_op_net
  );
  delay : entity xil_defaultlib.dp32_xldelay 
  generic map (
    latency => 1,
    reg_retiming => 0,
    reset => 0,
    width => 1
  )
  port map (
    en => '1',
    rst => '0',
    d => rst_in_net,
    clk => clk_net,
    ce => ce_net,
    q => delay_q_net
  );
  delay1 : entity xil_defaultlib.dp32_xldelay 
  generic map (
    latency => 7,
    reg_retiming => 0,
    reset => 0,
    width => 8
  )
  port map (
    en => '1',
    rst => '0',
    d => counter_op_net,
    clk => clk_net,
    ce => ce_net,
    q => delay1_q_net
  );
  mult : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom2_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult_p_net
  );
  mult1 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom1_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult1_p_net
  );
  mult10 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom10_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult10_p_net
  );
  mult11 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom9_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult11_p_net
  );
  mult12 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom14_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult12_p_net
  );
  mult13 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom13_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult13_p_net
  );
  mult14 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom12_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult14_p_net
  );
  mult15 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom15_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult15_p_net
  );
  mult2 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult2_p_net
  );
  mult3 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom5_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult3_p_net
  );
  mult4 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom4_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult4_p_net
  );
  mult5 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom3_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult5_p_net
  );
  mult6 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom8_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult6_p_net
  );
  mult7 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom7_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult7_p_net
  );
  mult8 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom6_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult8_p_net
  );
  mult9 : entity xil_defaultlib.dp32_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 8,
    a_width => 16,
    b_arith => xlSigned,
    b_bin_pt => 8,
    b_width => 16,
    c_a_type => 0,
    c_a_width => 16,
    c_b_type => 0,
    c_b_width => 16,
    c_baat => 16,
    c_output_width => 32,
    c_type => 0,
    core_name0 => "dp32_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 32,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => rom11_data_net,
    b => mux_y_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult9_p_net
  );
  mux : entity xil_defaultlib.sysgen_mux_77cda3e014 
  port map (
    clr => '0',
    sel => in_x_net,
    d0 => constant1_op_net,
    d1 => constant3_op_net,
    clk => clk_net,
    ce => ce_net,
    y => mux_y_net
  );
  rom : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_c5c3a1_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom_data_net
  );
  rom1 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_f756c2_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom1_data_net
  );
  rom10 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_7caa39_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom10_data_net
  );
  rom11 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_5b1710_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom11_data_net
  );
  rom12 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_54315b_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom12_data_net
  );
  rom13 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_1ec84e_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom13_data_net
  );
  rom14 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_6b8a33_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom14_data_net
  );
  rom15 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_6d4632_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom15_data_net
  );
  rom2 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_9900e5_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom2_data_net
  );
  rom3 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_10f071_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom3_data_net
  );
  rom4 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_38f7e4_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom4_data_net
  );
  rom5 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_fcb7a5_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom5_data_net
  );
  rom6 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_98236f_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom6_data_net
  );
  rom7 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_358e13_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom7_data_net
  );
  rom8 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_03e0ce_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom8_data_net
  );
  rom9 : entity xil_defaultlib.dp32_xlsprom 
  generic map (
    c_address_width => 4,
    c_width => 16,
    latency => 1,
    mem_init_file => "xpm_36d7ac_vivado.mem",
    mem_size => 256,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => convert_dout_net,
    clk => clk_net,
    ce => ce_net,
    data => rom9_data_net
  );
  register_x0 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational1_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register_q_net
  );
  register1 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational2_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register1_q_net
  );
  register10 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational11_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register10_q_net
  );
  register11 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational12_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register11_q_net
  );
  register12 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational13_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register12_q_net
  );
  register13 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational14_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register13_q_net
  );
  register14 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational15_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register14_q_net
  );
  register15 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational16_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register15_q_net
  );
  register2 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational3_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register2_q_net
  );
  register3 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational4_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register3_q_net
  );
  register4 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational5_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register4_q_net
  );
  register5 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational6_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register5_q_net
  );
  register6 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational7_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register6_q_net
  );
  register7 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational8_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register7_q_net
  );
  register8 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational9_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register8_q_net
  );
  register9 : entity xil_defaultlib.dp32_xlregister 
  generic map (
    d_width => 36,
    init_value => b"000000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => addsub14_s_net,
    en => relational10_op_net,
    clk => clk_net,
    ce => ce_net,
    q => register9_q_net
  );
  relational : entity xil_defaultlib.sysgen_relational_7b01ac8532 
  port map (
    clr => '0',
    a => counter_op_net,
    b => constant_op_net,
    clk => clk_net,
    ce => ce_net,
    op => relational_op_net
  );
  relational1 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant2_op_net,
    op => relational1_op_net
  );
  relational10 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant12_op_net,
    op => relational10_op_net
  );
  relational11 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant13_op_net,
    op => relational11_op_net
  );
  relational12 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant14_op_net,
    op => relational12_op_net
  );
  relational13 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant15_op_net,
    op => relational13_op_net
  );
  relational14 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant16_op_net,
    op => relational14_op_net
  );
  relational15 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant17_op_net,
    op => relational15_op_net
  );
  relational16 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant18_op_net,
    op => relational16_op_net
  );
  relational2 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant4_op_net,
    op => relational2_op_net
  );
  relational3 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant5_op_net,
    op => relational3_op_net
  );
  relational4 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant6_op_net,
    op => relational4_op_net
  );
  relational5 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant7_op_net,
    op => relational5_op_net
  );
  relational6 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant8_op_net,
    op => relational6_op_net
  );
  relational7 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant9_op_net,
    op => relational7_op_net
  );
  relational8 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant10_op_net,
    op => relational8_op_net
  );
  relational9 : entity xil_defaultlib.sysgen_relational_15c61c01c6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => delay1_q_net,
    b => constant11_op_net,
    op => relational9_op_net
  );
end structural;
-- Generated from Simulink block 
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity dp32_default_clock_driver is
  port (
    dp32_sysclk : in std_logic;
    dp32_sysce : in std_logic;
    dp32_sysclr : in std_logic;
    dp32_clk1 : out std_logic;
    dp32_ce1 : out std_logic
  );
end dp32_default_clock_driver;
architecture structural of dp32_default_clock_driver is 
begin
  clockdriver : entity xil_defaultlib.xlclockdriver 
  generic map (
    period => 1,
    log_2_period => 1
  )
  port map (
    sysclk => dp32_sysclk,
    sysce => dp32_sysce,
    sysclr => dp32_sysclr,
    clk => dp32_clk1,
    ce => dp32_ce1
  );
end structural;
-- Generated from Simulink block 
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity dp32 is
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
end dp32;
architecture structural of dp32 is 
  attribute core_generation_info : string;
  attribute core_generation_info of structural : architecture is "dp32,sysgen_core_2022_2,{,compilation=IP Catalog,block_icon_display=Default,family=zynquplus,part=xczu1cg,speed=-1-e,package=sbva484,synthesis_language=vhdl,hdl_library=xil_defaultlib,synthesis_strategy=Vivado Synthesis Defaults,implementation_strategy=Vivado Implementation Defaults,testbench=0,interface_doc=0,ce_clr=0,clock_period=10,system_simulink_period=1e-08,waveform_viewer=0,axilite_interface=0,ip_catalog_plugin=0,hwcosim_burst_mode=0,simulation_time=1e-06,addsub=15,constant=20,convert=1,counter=1,delay=2,inv=1,logical=1,mult=16,mux=1,register=17,relational=17,sprom=16,}";
  signal clk_1_net : std_logic;
  signal ce_1_net : std_logic;
begin
  dp32_default_clock_driver : entity xil_defaultlib.dp32_default_clock_driver 
  port map (
    dp32_sysclk => clk,
    dp32_sysce => '1',
    dp32_sysclr => '0',
    dp32_clk1 => clk_1_net,
    dp32_ce1 => ce_1_net
  );
  dp32_struct : entity xil_defaultlib.dp32_struct 
  port map (
    en_in => en_in,
    in_x => in_x,
    rst_in => rst_in,
    clk_1 => clk_1_net,
    ce_1 => ce_1_net,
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
