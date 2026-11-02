-- Generated from Simulink block labo2_part2/Newton_Rhapson/Subsystem
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity newton_rhapson_subsystem is
  port (
    in1 : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    out1 : out std_logic_vector( 1-1 downto 0 )
  );
end newton_rhapson_subsystem;
architecture structural of newton_rhapson_subsystem is 
  signal ce_net : std_logic;
  signal inverter_op_net : std_logic_vector( 1-1 downto 0 );
  signal clk_net : std_logic;
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
  signal i_en_net : std_logic_vector( 1-1 downto 0 );
begin
  out1 <= logical1_y_net;
  i_en_net <= in1;
  clk_net <= clk_1;
  ce_net <= ce_1;
  inverter : entity xil_defaultlib.sysgen_inverter_9a72c429f9 
  port map (
    clr => '0',
    ip => i_en_net,
    clk => clk_net,
    ce => ce_net,
    op => inverter_op_net
  );
  logical1 : entity xil_defaultlib.sysgen_logical_e710225304 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => i_en_net,
    d1 => inverter_op_net,
    y => logical1_y_net
  );
end structural;
-- Generated from Simulink block labo2_part2/Newton_Rhapson/Subsystem1
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity newton_rhapson_subsystem1 is
  port (
    in1 : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    out1 : out std_logic_vector( 1-1 downto 0 )
  );
end newton_rhapson_subsystem1;
architecture structural of newton_rhapson_subsystem1 is 
  signal clk_net : std_logic;
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
  signal ce_net : std_logic;
  signal relational_op_net : std_logic_vector( 1-1 downto 0 );
  signal inverter_op_net : std_logic_vector( 1-1 downto 0 );
begin
  out1 <= logical1_y_net;
  relational_op_net <= in1;
  clk_net <= clk_1;
  ce_net <= ce_1;
  inverter : entity xil_defaultlib.sysgen_inverter_9a72c429f9 
  port map (
    clr => '0',
    ip => relational_op_net,
    clk => clk_net,
    ce => ce_net,
    op => inverter_op_net
  );
  logical1 : entity xil_defaultlib.sysgen_logical_e710225304 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => relational_op_net,
    d1 => inverter_op_net,
    y => logical1_y_net
  );
end structural;
-- Generated from Simulink block labo2_part2/Newton_Rhapson/Subsystem2
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity newton_rhapson_subsystem2 is
  port (
    in1 : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    out1 : out std_logic_vector( 1-1 downto 0 )
  );
end newton_rhapson_subsystem2;
architecture structural of newton_rhapson_subsystem2 is 
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
  signal clk_net : std_logic;
  signal relational1_op_net : std_logic_vector( 1-1 downto 0 );
  signal ce_net : std_logic;
  signal inverter_op_net : std_logic_vector( 1-1 downto 0 );
begin
  out1 <= logical1_y_net;
  relational1_op_net <= in1;
  clk_net <= clk_1;
  ce_net <= ce_1;
  inverter : entity xil_defaultlib.sysgen_inverter_9a72c429f9 
  port map (
    clr => '0',
    ip => relational1_op_net,
    clk => clk_net,
    ce => ce_net,
    op => inverter_op_net
  );
  logical1 : entity xil_defaultlib.sysgen_logical_e710225304 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => relational1_op_net,
    d1 => inverter_op_net,
    y => logical1_y_net
  );
end structural;
-- Generated from Simulink block labo2_part2/Newton_Rhapson/Subsystem3
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity newton_rhapson_subsystem3 is
  port (
    in1 : in std_logic_vector( 1-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    out1 : out std_logic_vector( 1-1 downto 0 )
  );
end newton_rhapson_subsystem3;
architecture structural of newton_rhapson_subsystem3 is 
  signal i_en_net : std_logic_vector( 1-1 downto 0 );
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
  signal clk_net : std_logic;
  signal ce_net : std_logic;
  signal inverter_op_net : std_logic_vector( 1-1 downto 0 );
begin
  out1 <= logical1_y_net;
  i_en_net <= in1;
  clk_net <= clk_1;
  ce_net <= ce_1;
  inverter : entity xil_defaultlib.sysgen_inverter_9a72c429f9 
  port map (
    clr => '0',
    ip => i_en_net,
    clk => clk_net,
    ce => ce_net,
    op => inverter_op_net
  );
  logical1 : entity xil_defaultlib.sysgen_logical_e710225304 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => i_en_net,
    d1 => inverter_op_net,
    y => logical1_y_net
  );
end structural;
-- Generated from Simulink block labo2_part2/Newton_Rhapson/reductor for x0
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity newton_rhapson_reductor_for_x0 is
  port (
    in1 : in std_logic_vector( 32-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    out1 : out std_logic_vector( 33-1 downto 0 )
  );
end newton_rhapson_reductor_for_x0;
architecture structural of newton_rhapson_reductor_for_x0 is 
  signal bitbasher13_a1_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher13_a2_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher16_a1_net : std_logic_vector( 1-1 downto 0 );
  signal reinterpret1_output_port_net : std_logic_vector( 32-1 downto 0 );
  signal bitbasher14_a1_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher16_a3_net : std_logic_vector( 1-1 downto 0 );
  signal rom_data_net : std_logic_vector( 33-1 downto 0 );
  signal bitbasher15_a3_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher14_a0_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher13_a3_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher15_a0_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher13_a0_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher14_a3_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher15_a2_net : std_logic_vector( 1-1 downto 0 );
  signal clk_net : std_logic;
  signal bitbasher16_a2_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher14_a2_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher16_a0_net : std_logic_vector( 1-1 downto 0 );
  signal i_b_net : std_logic_vector( 32-1 downto 0 );
  signal bitbasher15_a1_net : std_logic_vector( 1-1 downto 0 );
  signal ce_net : std_logic;
  signal logical2_y_net : std_logic_vector( 1-1 downto 0 );
  signal logical5_y_net : std_logic_vector( 1-1 downto 0 );
  signal logical6_y_net : std_logic_vector( 1-1 downto 0 );
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
  signal logical7_y_net : std_logic_vector( 1-1 downto 0 );
  signal logical3_y_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher18_a1_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher20_a0_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher20_a3_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher17_a1_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher17_a3_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher18_a3_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher19_a0_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher20_a2_net : std_logic_vector( 1-1 downto 0 );
  signal logical4_y_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher18_a0_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher19_a3_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher19_a2_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher17_a2_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher17_a0_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher18_a2_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher20_a1_net : std_logic_vector( 1-1 downto 0 );
  signal bitbasher19_a1_net : std_logic_vector( 1-1 downto 0 );
  signal concat_y_net : std_logic_vector( 11-1 downto 0 );
  signal logical8_y_net : std_logic_vector( 1-1 downto 0 );
  signal logical11_y_net : std_logic_vector( 1-1 downto 0 );
  signal logical9_y_net : std_logic_vector( 1-1 downto 0 );
  signal logical10_y_net : std_logic_vector( 1-1 downto 0 );
begin
  out1 <= rom_data_net;
  i_b_net <= in1;
  clk_net <= clk_1;
  ce_net <= ce_1;
  bitbasher13 : entity xil_defaultlib.sysgen_bitbasher_05ed6fea23 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    b => reinterpret1_output_port_net,
    a0 => bitbasher13_a0_net,
    a1 => bitbasher13_a1_net,
    a2 => bitbasher13_a2_net,
    a3 => bitbasher13_a3_net
  );
  bitbasher14 : entity xil_defaultlib.sysgen_bitbasher_df0c1d9ac7 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    b => reinterpret1_output_port_net,
    a0 => bitbasher14_a0_net,
    a1 => bitbasher14_a1_net,
    a2 => bitbasher14_a2_net,
    a3 => bitbasher14_a3_net
  );
  bitbasher15 : entity xil_defaultlib.sysgen_bitbasher_5abe83e9ce 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    b => reinterpret1_output_port_net,
    a0 => bitbasher15_a0_net,
    a1 => bitbasher15_a1_net,
    a2 => bitbasher15_a2_net,
    a3 => bitbasher15_a3_net
  );
  bitbasher16 : entity xil_defaultlib.sysgen_bitbasher_1ac8c2b372 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    b => reinterpret1_output_port_net,
    a0 => bitbasher16_a0_net,
    a1 => bitbasher16_a1_net,
    a2 => bitbasher16_a2_net,
    a3 => bitbasher16_a3_net
  );
  bitbasher17 : entity xil_defaultlib.sysgen_bitbasher_49416d61f6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    b => reinterpret1_output_port_net,
    a0 => bitbasher17_a0_net,
    a1 => bitbasher17_a1_net,
    a2 => bitbasher17_a2_net,
    a3 => bitbasher17_a3_net
  );
  bitbasher18 : entity xil_defaultlib.sysgen_bitbasher_eaff3fa9a4 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    b => reinterpret1_output_port_net,
    a0 => bitbasher18_a0_net,
    a1 => bitbasher18_a1_net,
    a2 => bitbasher18_a2_net,
    a3 => bitbasher18_a3_net
  );
  bitbasher19 : entity xil_defaultlib.sysgen_bitbasher_bbf06a3e00 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    b => reinterpret1_output_port_net,
    a0 => bitbasher19_a0_net,
    a1 => bitbasher19_a1_net,
    a2 => bitbasher19_a2_net,
    a3 => bitbasher19_a3_net
  );
  bitbasher20 : entity xil_defaultlib.sysgen_bitbasher_05f9e976bb 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    b => reinterpret1_output_port_net,
    a0 => bitbasher20_a0_net,
    a1 => bitbasher20_a1_net,
    a2 => bitbasher20_a2_net,
    a3 => bitbasher20_a3_net
  );
  concat : entity xil_defaultlib.sysgen_concat_b66eb77841 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    in0 => logical3_y_net,
    in1 => logical1_y_net,
    in2 => logical2_y_net,
    in3 => logical4_y_net,
    in4 => logical5_y_net,
    in5 => logical6_y_net,
    in6 => logical7_y_net,
    in7 => logical8_y_net,
    in8 => logical9_y_net,
    in9 => logical10_y_net,
    in10 => logical11_y_net,
    y => concat_y_net
  );
  logical1 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher13_a3_net,
    d1 => bitbasher14_a0_net,
    d2 => bitbasher14_a1_net,
    y => logical1_y_net
  );
  logical10 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher19_a3_net,
    d1 => bitbasher20_a0_net,
    d2 => bitbasher20_a1_net,
    y => logical10_y_net
  );
  logical11 : entity xil_defaultlib.sysgen_logical_b82719d8ad 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher20_a2_net,
    d1 => bitbasher20_a3_net,
    y => logical11_y_net
  );
  logical2 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher14_a2_net,
    d1 => bitbasher14_a3_net,
    d2 => bitbasher15_a0_net,
    y => logical2_y_net
  );
  logical3 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher13_a0_net,
    d1 => bitbasher13_a1_net,
    d2 => bitbasher13_a2_net,
    y => logical3_y_net
  );
  logical4 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher15_a1_net,
    d1 => bitbasher15_a2_net,
    d2 => bitbasher15_a3_net,
    y => logical4_y_net
  );
  logical5 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher16_a0_net,
    d1 => bitbasher16_a1_net,
    d2 => bitbasher16_a2_net,
    y => logical5_y_net
  );
  logical6 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher16_a3_net,
    d1 => bitbasher17_a0_net,
    d2 => bitbasher17_a1_net,
    y => logical6_y_net
  );
  logical7 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher17_a2_net,
    d1 => bitbasher17_a3_net,
    d2 => bitbasher18_a0_net,
    y => logical7_y_net
  );
  logical8 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher18_a1_net,
    d1 => bitbasher18_a2_net,
    d2 => bitbasher18_a3_net,
    y => logical8_y_net
  );
  logical9 : entity xil_defaultlib.sysgen_logical_064326dc57 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => bitbasher19_a0_net,
    d1 => bitbasher19_a1_net,
    d2 => bitbasher19_a2_net,
    y => logical9_y_net
  );
  rom : entity xil_defaultlib.newton_rhapson_xlsprom 
  generic map (
    c_address_width => 11,
    c_width => 33,
    latency => 1,
    mem_init_file => "xpm_bc3bbe_vivado.mem",
    mem_size => 67584,
    mem_type => "block",
    read_reset_val => "0"
  )
  port map (
    en => "1",
    rst => "0",
    addr => concat_y_net,
    clk => clk_net,
    ce => ce_net,
    data => rom_data_net
  );
  reinterpret1 : entity xil_defaultlib.sysgen_reinterpret_e0fa1a7ef4 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    input_port => i_b_net,
    output_port => reinterpret1_output_port_net
  );
end structural;
-- Generated from Simulink block labo2_part2/Newton_Rhapson_struct
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity newton_rhapson_struct is
  port (
    i_a : in std_logic_vector( 32-1 downto 0 );
    i_b : in std_logic_vector( 32-1 downto 0 );
    i_en : in std_logic_vector( 1-1 downto 0 );
    nbite : in std_logic_vector( 8-1 downto 0 );
    clk_1 : in std_logic;
    ce_1 : in std_logic;
    gateway_out : out std_logic_vector( 33-1 downto 0 )
  );
end newton_rhapson_struct;
architecture structural of newton_rhapson_struct is 
  signal relational1_op_net : std_logic_vector( 1-1 downto 0 );
  signal i_a_net : std_logic_vector( 32-1 downto 0 );
  signal constant_op_net : std_logic_vector( 33-1 downto 0 );
  signal i_en_net : std_logic_vector( 1-1 downto 0 );
  signal relational_op_net : std_logic_vector( 1-1 downto 0 );
  signal i_b_net : std_logic_vector( 32-1 downto 0 );
  signal nbite_net : std_logic_vector( 8-1 downto 0 );
  signal logical1_y_net_x1 : std_logic_vector( 1-1 downto 0 );
  signal logical1_y_net_x0 : std_logic_vector( 1-1 downto 0 );
  signal rom_data_net : std_logic_vector( 33-1 downto 0 );
  signal b_x : std_logic_vector( 33-1 downto 0 );
  signal x2_b_x : std_logic_vector( 34-1 downto 0 );
  signal logical1_y_net_x2 : std_logic_vector( 1-1 downto 0 );
  signal logical1_y_net : std_logic_vector( 1-1 downto 0 );
  signal clk_net : std_logic;
  signal register4_q_net : std_logic_vector( 33-1 downto 0 );
  signal ce_net : std_logic;
  signal delay_q_net : std_logic_vector( 1-1 downto 0 );
  signal counter_op_net : std_logic_vector( 8-1 downto 0 );
  signal counter1_op_net : std_logic_vector( 8-1 downto 0 );
  signal convert_dout_net : std_logic_vector( 33-1 downto 0 );
  signal constant1_op_net : std_logic_vector( 8-1 downto 0 );
  signal constant2_op_net : std_logic_vector( 1-1 downto 0 );
  signal logical_y_net : std_logic_vector( 1-1 downto 0 );
  signal delay1_q_net : std_logic_vector( 1-1 downto 0 );
  signal constant4_op_net : std_logic_vector( 1-1 downto 0 );
  signal register5_q_net : std_logic_vector( 1-1 downto 0 );
  signal mult2_p_net : std_logic_vector( 33-1 downto 0 );
  signal x : std_logic_vector( 33-1 downto 0 );
  signal mux_y_net : std_logic_vector( 33-1 downto 0 );
  signal register3_q_net : std_logic_vector( 1-1 downto 0 );
  signal b : std_logic_vector( 33-1 downto 0 );
  signal x_2_b_x : std_logic_vector( 33-1 downto 0 );
begin
  gateway_out <= register4_q_net;
  i_a_net <= i_a;
  i_b_net <= i_b;
  i_en_net <= i_en;
  nbite_net <= nbite;
  clk_net <= clk_1;
  ce_net <= ce_1;
  subsystem : entity xil_defaultlib.newton_rhapson_subsystem 
  port map (
    in1 => i_en_net,
    clk_1 => clk_net,
    ce_1 => ce_net,
    out1 => logical1_y_net_x2
  );
  subsystem1 : entity xil_defaultlib.newton_rhapson_subsystem1 
  port map (
    in1 => relational_op_net,
    clk_1 => clk_net,
    ce_1 => ce_net,
    out1 => logical1_y_net_x1
  );
  subsystem2 : entity xil_defaultlib.newton_rhapson_subsystem2 
  port map (
    in1 => relational1_op_net,
    clk_1 => clk_net,
    ce_1 => ce_net,
    out1 => logical1_y_net_x0
  );
  subsystem3 : entity xil_defaultlib.newton_rhapson_subsystem3 
  port map (
    in1 => i_en_net,
    clk_1 => clk_net,
    ce_1 => ce_net,
    out1 => logical1_y_net
  );
  reductor_for_x0 : entity xil_defaultlib.newton_rhapson_reductor_for_x0 
  port map (
    in1 => i_b_net,
    clk_1 => clk_net,
    ce_1 => ce_net,
    out1 => rom_data_net
  );
  addsub : entity xil_defaultlib.newton_rhapson_xladdsub 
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
    core_name0 => "newton_rhapson_c_addsub_v12_0_i0",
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
    a => constant_op_net,
    b => b_x,
    clk => clk_net,
    ce => ce_net,
    s => x2_b_x
  );
  constant_x0 : entity xil_defaultlib.sysgen_constant_1eada463c4 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant_op_net
  );
  constant1 : entity xil_defaultlib.sysgen_constant_bb885fbfa6 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant1_op_net
  );
  constant2 : entity xil_defaultlib.sysgen_constant_8bc4a978cf 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant2_op_net
  );
  constant4 : entity xil_defaultlib.sysgen_constant_8bc4a978cf 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    op => constant4_op_net
  );
  convert : entity xil_defaultlib.newton_rhapson_xlconvert 
  generic map (
    bool_conversion => 0,
    din_arith => 1,
    din_bin_pt => 16,
    din_width => 32,
    dout_arith => 1,
    dout_bin_pt => 16,
    dout_width => 33,
    latency => 1,
    overflow => xlWrap,
    quantization => xlTruncate
  )
  port map (
    clr => '0',
    en => "1",
    din => i_b_net,
    clk => clk_net,
    ce => ce_net,
    dout => convert_dout_net
  );
  counter : entity xil_defaultlib.newton_rhapson_xlcounter_limit 
  generic map (
    cnt_15_0 => 5,
    cnt_31_16 => 0,
    cnt_47_32 => 0,
    cnt_63_48 => 0,
    core_name0 => "newton_rhapson_c_counter_binary_v12_0_i0",
    count_limited => 1,
    op_arith => xlUnsigned,
    op_width => 8
  )
  port map (
    rst => "0",
    clr => '0',
    en => register5_q_net,
    clk => clk_net,
    ce => ce_net,
    op => counter_op_net
  );
  counter1 : entity xil_defaultlib.newton_rhapson_xlcounter_free 
  generic map (
    core_name0 => "newton_rhapson_c_counter_binary_v12_0_i0",
    op_arith => xlUnsigned,
    op_width => 8
  )
  port map (
    clr => '0',
    rst => logical1_y_net_x0,
    en => logical1_y_net_x1,
    clk => clk_net,
    ce => ce_net,
    op => counter1_op_net
  );
  delay : entity xil_defaultlib.newton_rhapson_xldelay 
  generic map (
    latency => 5,
    reg_retiming => 0,
    reset => 0,
    width => 1
  )
  port map (
    en => '1',
    rst => '0',
    d => logical1_y_net_x2,
    clk => clk_net,
    ce => ce_net,
    q => delay_q_net
  );
  delay1 : entity xil_defaultlib.newton_rhapson_xldelay 
  generic map (
    latency => 2,
    reg_retiming => 0,
    reset => 0,
    width => 1
  )
  port map (
    en => '1',
    rst => '0',
    d => relational_op_net,
    clk => clk_net,
    ce => ce_net,
    q => delay1_q_net
  );
  logical : entity xil_defaultlib.sysgen_logical_f45dc69720 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    d0 => logical1_y_net_x2,
    d1 => relational_op_net,
    y => logical_y_net
  );
  mult : entity xil_defaultlib.newton_rhapson_xlmult 
  generic map (
    a_arith => xlUnsigned,
    a_bin_pt => 16,
    a_width => 33,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 33,
    c_a_type => 1,
    c_a_width => 33,
    c_b_type => 0,
    c_b_width => 33,
    c_baat => 33,
    c_output_width => 66,
    c_type => 0,
    core_name0 => "newton_rhapson_mult_gen_v12_0_i0",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 33,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => b,
    b => x,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => b_x
  );
  mult1 : entity xil_defaultlib.newton_rhapson_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 34,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 33,
    c_a_type => 0,
    c_a_width => 34,
    c_b_type => 0,
    c_b_width => 33,
    c_baat => 34,
    c_output_width => 67,
    c_type => 0,
    core_name0 => "newton_rhapson_mult_gen_v12_0_i1",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 33,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => x2_b_x,
    b => x,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => x_2_b_x
  );
  mult2 : entity xil_defaultlib.newton_rhapson_xlmult 
  generic map (
    a_arith => xlSigned,
    a_bin_pt => 16,
    a_width => 33,
    b_arith => xlSigned,
    b_bin_pt => 16,
    b_width => 32,
    c_a_type => 0,
    c_a_width => 33,
    c_b_type => 0,
    c_b_width => 32,
    c_baat => 33,
    c_output_width => 65,
    c_type => 0,
    core_name0 => "newton_rhapson_mult_gen_v12_0_i2",
    extra_registers => 0,
    multsign => 2,
    overflow => 1,
    p_arith => xlSigned,
    p_bin_pt => 16,
    p_width => 33,
    quantization => 1
  )
  port map (
    clr => '0',
    core_clr => '1',
    en => "1",
    rst => "0",
    a => x_2_b_x,
    b => i_a_net,
    clk => clk_net,
    ce => ce_net,
    core_clk => clk_net,
    core_ce => ce_net,
    p => mult2_p_net
  );
  mux : entity xil_defaultlib.sysgen_mux_771dc69294 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    sel => register3_q_net,
    d0 => rom_data_net,
    d1 => x_2_b_x,
    y => mux_y_net
  );
  register_x0 : entity xil_defaultlib.newton_rhapson_xlregister 
  generic map (
    d_width => 33,
    init_value => b"000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => convert_dout_net,
    en => logical_y_net,
    clk => clk_net,
    ce => ce_net,
    q => b
  );
  register2 : entity xil_defaultlib.newton_rhapson_xlregister 
  generic map (
    d_width => 33,
    init_value => b"000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => mux_y_net,
    en => logical_y_net,
    clk => clk_net,
    ce => ce_net,
    q => x
  );
  register3 : entity xil_defaultlib.newton_rhapson_xlregister 
  generic map (
    d_width => 1,
    init_value => b"0"
  )
  port map (
    d => constant2_op_net,
    rst => logical1_y_net_x0,
    en => delay_q_net,
    clk => clk_net,
    ce => ce_net,
    q => register3_q_net
  );
  register4 : entity xil_defaultlib.newton_rhapson_xlregister 
  generic map (
    d_width => 33,
    init_value => b"000000000000000000000000000000000"
  )
  port map (
    rst => "0",
    d => mult2_p_net,
    en => delay1_q_net,
    clk => clk_net,
    ce => ce_net,
    q => register4_q_net
  );
  register5 : entity xil_defaultlib.newton_rhapson_xlregister 
  generic map (
    d_width => 1,
    init_value => b"0"
  )
  port map (
    d => constant4_op_net,
    rst => logical1_y_net_x0,
    en => logical1_y_net,
    clk => clk_net,
    ce => ce_net,
    q => register5_q_net
  );
  relational : entity xil_defaultlib.sysgen_relational_ecdffb225c 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => counter_op_net,
    b => constant1_op_net,
    op => relational_op_net
  );
  relational1 : entity xil_defaultlib.sysgen_relational_ecdffb225c 
  port map (
    clk => '0',
    ce => '0',
    clr => '0',
    a => counter1_op_net,
    b => nbite_net,
    op => relational1_op_net
  );
end structural;
-- Generated from Simulink block 
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity newton_rhapson_default_clock_driver is
  port (
    newton_rhapson_sysclk : in std_logic;
    newton_rhapson_sysce : in std_logic;
    newton_rhapson_sysclr : in std_logic;
    newton_rhapson_clk1 : out std_logic;
    newton_rhapson_ce1 : out std_logic
  );
end newton_rhapson_default_clock_driver;
architecture structural of newton_rhapson_default_clock_driver is 
begin
  clockdriver : entity xil_defaultlib.xlclockdriver 
  generic map (
    period => 1,
    log_2_period => 1
  )
  port map (
    sysclk => newton_rhapson_sysclk,
    sysce => newton_rhapson_sysce,
    sysclr => newton_rhapson_sysclr,
    clk => newton_rhapson_clk1,
    ce => newton_rhapson_ce1
  );
end structural;
-- Generated from Simulink block 
library IEEE;
use IEEE.std_logic_1164.all;
library xil_defaultlib;
use xil_defaultlib.conv_pkg.all;
entity newton_rhapson is
  port (
    i_a : in std_logic_vector( 32-1 downto 0 );
    i_b : in std_logic_vector( 32-1 downto 0 );
    i_en : in std_logic_vector( 1-1 downto 0 );
    nbite : in std_logic_vector( 8-1 downto 0 );
    clk : in std_logic;
    gateway_out : out std_logic_vector( 33-1 downto 0 )
  );
end newton_rhapson;
architecture structural of newton_rhapson is 
  attribute core_generation_info : string;
  attribute core_generation_info of structural : architecture is "newton_rhapson,sysgen_core_2022_2,{,compilation=IP Catalog,block_icon_display=Default,family=zynquplus,part=xczu1cg,speed=-1-e,package=sbva484,synthesis_language=vhdl,hdl_library=xil_defaultlib,synthesis_strategy=Vivado Synthesis Defaults,implementation_strategy=Vivado Implementation Defaults,testbench=0,interface_doc=0,ce_clr=0,clock_period=10,system_simulink_period=1e-08,waveform_viewer=0,axilite_interface=0,ip_catalog_plugin=0,hwcosim_burst_mode=0,simulation_time=1e-06,addsub=1,bitbasher=8,concat=1,constant=4,convert=1,counter=2,delay=2,inv=4,logical=16,mult=3,mux=1,register=5,reinterpret=1,relational=2,sprom=1,}";
  signal clk_1_net : std_logic;
  signal ce_1_net : std_logic;
begin
  newton_rhapson_default_clock_driver : entity xil_defaultlib.newton_rhapson_default_clock_driver 
  port map (
    newton_rhapson_sysclk => clk,
    newton_rhapson_sysce => '1',
    newton_rhapson_sysclr => '0',
    newton_rhapson_clk1 => clk_1_net,
    newton_rhapson_ce1 => ce_1_net
  );
  newton_rhapson_struct : entity xil_defaultlib.newton_rhapson_struct 
  port map (
    i_a => i_a,
    i_b => i_b,
    i_en => i_en,
    nbite => nbite,
    clk_1 => clk_1_net,
    ce_1 => ce_1_net,
    gateway_out => gateway_out
  );
end structural;
