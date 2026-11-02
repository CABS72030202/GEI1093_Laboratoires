// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov  2 13:57:00 2026
// Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/lefebvyo/Desktop/TempsReel/netlist/ip_catalog/fibonnaci.gen/sources_1/bd/fibonnaci_bd/ip/fibonnaci_bd_fibonnaci_1_0/fibonnaci_bd_fibonnaci_1_0_sim_netlist.v
// Design      : fibonnaci_bd_fibonnaci_1_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu1cg-sbva484-1-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "fibonnaci_bd_fibonnaci_1_0,fibonnaci,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "sysgen" *) 
(* x_core_info = "fibonnaci,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module fibonnaci_bd_fibonnaci_1_0
   (n,
    en,
    clk,
    fibonnaci_output);
  (* x_interface_info = "xilinx.com:signal:data:1.0 n DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME n, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 8} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}" *) input [7:0]n;
  (* x_interface_info = "xilinx.com:signal:data:1.0 en DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME en, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}" *) input [0:0]en;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN fibonnaci_bd_clk, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:data:1.0 fibonnaci_output DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME fibonnaci_output, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}" *) output [47:0]fibonnaci_output;

  wire clk;
  wire [0:0]en;
  wire [47:0]fibonnaci_output;
  wire [7:0]n;

  fibonnaci_bd_fibonnaci_1_0_fibonnaci U0
       (.clk(clk),
        .en(en),
        .fibonnaci_output(fibonnaci_output),
        .n(n));
endmodule

(* ORIG_REF_NAME = "fibonnaci" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci
   (n,
    en,
    clk,
    fibonnaci_output);
  input [7:0]n;
  input [0:0]en;
  input clk;
  output [47:0]fibonnaci_output;

  wire clk;
  wire [0:0]en;
  wire [47:0]fibonnaci_output;
  wire [7:0]n;

  fibonnaci_bd_fibonnaci_1_0_fibonnaci_struct fibonnaci_struct
       (.clk(clk),
        .en(en),
        .fibonnaci_output(fibonnaci_output),
        .n(n));
endmodule

(* CHECK_LICENSE_TYPE = "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}" *) (* ORIG_REF_NAME = "fibonnaci_c_counter_binary_v12_0_i0" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0
   (CLK,
    CE,
    SINIT,
    Q);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:thresh0_intf:l_intf:load_intf:up_intf:sinit_intf:sset_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 sinit_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME sinit_intf, LAYERED_METADATA undef" *) input SINIT;
  (* x_interface_info = "xilinx.com:signal:data:1.0 q_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME q_intf, LAYERED_METADATA undef" *) output [7:0]Q;

  wire CE;
  wire CLK;
  wire [7:0]Q;
  wire SINIT;
  wire NLW_U0_THRESH0_UNCONNECTED;

  (* C_AINIT_VAL = "0" *) 
  (* C_CE_OVERRIDES_SYNC = "0" *) 
  (* C_FB_LATENCY = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "1" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_WIDTH = "8" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* c_count_by = "1" *) 
  (* c_count_mode = "0" *) 
  (* c_count_to = "1" *) 
  (* c_has_load = "0" *) 
  (* c_has_thresh0 = "0" *) 
  (* c_latency = "1" *) 
  (* c_load_low = "0" *) 
  (* c_restrict_count = "0" *) 
  (* c_thresh0_value = "1" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  fibonnaci_bd_fibonnaci_1_0_c_counter_binary_v12_0_15 U0
       (.CE(CE),
        .CLK(CLK),
        .L({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .LOAD(1'b0),
        .Q(Q),
        .SCLR(1'b0),
        .SINIT(SINIT),
        .SSET(1'b0),
        .THRESH0(NLW_U0_THRESH0_UNCONNECTED),
        .UP(1'b1));
endmodule

(* ORIG_REF_NAME = "fibonnaci_en_latch_rising_edge" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_en_latch_rising_edge
   (CE,
    inverter_op_net,
    SINIT,
    logical1_y_net,
    clk,
    internal_ip_12_1_bitnot);
  output CE;
  output inverter_op_net;
  input SINIT;
  input logical1_y_net;
  input clk;
  input internal_ip_12_1_bitnot;

  wire CE;
  wire SINIT;
  wire clk;
  wire internal_ip_12_1_bitnot;
  wire inverter_op_net;
  wire logical1_y_net;

  fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister latch_register
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .logical1_y_net(logical1_y_net));
  fibonnaci_bd_fibonnaci_1_0_fibonnaci_rising_edge_detector rising_edge_detector
       (.clk(clk),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_rising_edge_detector" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_rising_edge_detector
   (inverter_op_net,
    internal_ip_12_1_bitnot,
    clk);
  output inverter_op_net;
  input internal_ip_12_1_bitnot;
  input clk;

  wire clk;
  wire internal_ip_12_1_bitnot;
  wire inverter_op_net;

  fibonnaci_bd_fibonnaci_1_0_sysgen_inverter_cd1e872ae9 inverter
       (.clk(clk),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_struct" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_struct
   (fibonnaci_output,
    clk,
    en,
    n);
  output [47:0]fibonnaci_output;
  input clk;
  input [0:0]en;
  input [7:0]n;

  wire clk;
  wire [7:0]counter_op_net;
  wire delay1_q_net;
  wire delay2_q_net;
  wire [47:0]dsp48e2_p_net;
  wire [0:0]en;
  wire [47:0]fibonnaci_output;
  wire internal_ip_12_1_bitnot;
  wire latch_register_q_net;
  wire logical1_y_net;
  wire [47:0]mux_y_net;
  wire [7:0]n;
  wire register_q_net;
  wire relational_op_net;
  wire \rising_edge_detector/inverter_op_net ;

  fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlcounter_free counter
       (.CE(latch_register_q_net),
        .Q(counter_op_net),
        .SINIT(relational_op_net),
        .clk(clk));
  fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay delay1
       (.clk(clk),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net));
  fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay_0 delay2
       (.clk(clk),
        .delay2_q_net(delay2_q_net),
        .register_q_net(register_q_net));
  fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldsp48e2 dsp48e2
       (.C(mux_y_net),
        .CE(latch_register_q_net),
        .clk(clk),
        .i(dsp48e2_p_net));
  fibonnaci_bd_fibonnaci_1_0_fibonnaci_en_latch_rising_edge en_latch_rising_edge
       (.CE(latch_register_q_net),
        .SINIT(relational_op_net),
        .clk(clk),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(\rising_edge_detector/inverter_op_net ),
        .logical1_y_net(logical1_y_net));
  fibonnaci_bd_fibonnaci_1_0_sysgen_mux_a03ce3e092 mux
       (.C(mux_y_net),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net),
        .i(dsp48e2_p_net));
  fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized1 register1
       (.clk(clk),
        .fibonnaci_output(fibonnaci_output),
        .i(dsp48e2_p_net));
  fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized0 register_x0
       (.clk(clk),
        .en(en),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(\rising_edge_detector/inverter_op_net ),
        .logical1_y_net(logical1_y_net),
        .register_q_net(register_q_net));
  fibonnaci_bd_fibonnaci_1_0_sysgen_relational_6dbb183b36 relational
       (.Q(counter_op_net),
        .SINIT(relational_op_net),
        .clk(clk),
        .n(n));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xlcounter_free" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlcounter_free
   (Q,
    clk,
    CE,
    SINIT);
  output [7:0]Q;
  input clk;
  input CE;
  input SINIT;

  wire CE;
  wire [7:0]Q;
  wire SINIT;
  wire clk;

  (* CHECK_LICENSE_TYPE = "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
  fibonnaci_bd_fibonnaci_1_0_fibonnaci_c_counter_binary_v12_0_i0 \comp0.core_instance0 
       (.CE(CE),
        .CLK(clk),
        .Q(Q),
        .SINIT(SINIT));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xldelay" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay
   (delay1_q_net,
    delay2_q_net,
    clk);
  output delay1_q_net;
  input delay2_q_net;
  input clk;

  wire clk;
  wire delay1_q_net;
  wire delay2_q_net;

  fibonnaci_bd_fibonnaci_1_0_synth_reg_3 \srl_delay.synth_reg_srl_inst 
       (.clk(clk),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xldelay" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldelay_0
   (delay2_q_net,
    register_q_net,
    clk);
  output delay2_q_net;
  input register_q_net;
  input clk;

  wire clk;
  wire delay2_q_net;
  wire register_q_net;

  fibonnaci_bd_fibonnaci_1_0_synth_reg \srl_delay.synth_reg_srl_inst 
       (.clk(clk),
        .delay2_q_net(delay2_q_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xldsp48e2" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_xldsp48e2
   (i,
    CE,
    clk,
    C);
  output [47:0]i;
  input CE;
  input clk;
  input [47:0]C;

  wire [47:0]C;
  wire CE;
  wire clk;
  wire dsp48e2_inst_n_0;
  wire dsp48e2_inst_n_1;
  wire dsp48e2_inst_n_10;
  wire dsp48e2_inst_n_106;
  wire dsp48e2_inst_n_107;
  wire dsp48e2_inst_n_108;
  wire dsp48e2_inst_n_109;
  wire dsp48e2_inst_n_11;
  wire dsp48e2_inst_n_110;
  wire dsp48e2_inst_n_111;
  wire dsp48e2_inst_n_112;
  wire dsp48e2_inst_n_113;
  wire dsp48e2_inst_n_114;
  wire dsp48e2_inst_n_115;
  wire dsp48e2_inst_n_116;
  wire dsp48e2_inst_n_117;
  wire dsp48e2_inst_n_118;
  wire dsp48e2_inst_n_119;
  wire dsp48e2_inst_n_12;
  wire dsp48e2_inst_n_120;
  wire dsp48e2_inst_n_121;
  wire dsp48e2_inst_n_122;
  wire dsp48e2_inst_n_123;
  wire dsp48e2_inst_n_124;
  wire dsp48e2_inst_n_125;
  wire dsp48e2_inst_n_126;
  wire dsp48e2_inst_n_127;
  wire dsp48e2_inst_n_128;
  wire dsp48e2_inst_n_129;
  wire dsp48e2_inst_n_13;
  wire dsp48e2_inst_n_130;
  wire dsp48e2_inst_n_131;
  wire dsp48e2_inst_n_132;
  wire dsp48e2_inst_n_133;
  wire dsp48e2_inst_n_134;
  wire dsp48e2_inst_n_135;
  wire dsp48e2_inst_n_136;
  wire dsp48e2_inst_n_137;
  wire dsp48e2_inst_n_138;
  wire dsp48e2_inst_n_139;
  wire dsp48e2_inst_n_14;
  wire dsp48e2_inst_n_140;
  wire dsp48e2_inst_n_141;
  wire dsp48e2_inst_n_142;
  wire dsp48e2_inst_n_143;
  wire dsp48e2_inst_n_144;
  wire dsp48e2_inst_n_145;
  wire dsp48e2_inst_n_146;
  wire dsp48e2_inst_n_147;
  wire dsp48e2_inst_n_148;
  wire dsp48e2_inst_n_149;
  wire dsp48e2_inst_n_15;
  wire dsp48e2_inst_n_150;
  wire dsp48e2_inst_n_151;
  wire dsp48e2_inst_n_152;
  wire dsp48e2_inst_n_153;
  wire dsp48e2_inst_n_154;
  wire dsp48e2_inst_n_155;
  wire dsp48e2_inst_n_156;
  wire dsp48e2_inst_n_157;
  wire dsp48e2_inst_n_158;
  wire dsp48e2_inst_n_159;
  wire dsp48e2_inst_n_16;
  wire dsp48e2_inst_n_160;
  wire dsp48e2_inst_n_161;
  wire dsp48e2_inst_n_17;
  wire dsp48e2_inst_n_18;
  wire dsp48e2_inst_n_19;
  wire dsp48e2_inst_n_2;
  wire dsp48e2_inst_n_20;
  wire dsp48e2_inst_n_21;
  wire dsp48e2_inst_n_22;
  wire dsp48e2_inst_n_23;
  wire dsp48e2_inst_n_24;
  wire dsp48e2_inst_n_25;
  wire dsp48e2_inst_n_26;
  wire dsp48e2_inst_n_27;
  wire dsp48e2_inst_n_28;
  wire dsp48e2_inst_n_29;
  wire dsp48e2_inst_n_3;
  wire dsp48e2_inst_n_30;
  wire dsp48e2_inst_n_31;
  wire dsp48e2_inst_n_32;
  wire dsp48e2_inst_n_33;
  wire dsp48e2_inst_n_34;
  wire dsp48e2_inst_n_35;
  wire dsp48e2_inst_n_36;
  wire dsp48e2_inst_n_37;
  wire dsp48e2_inst_n_38;
  wire dsp48e2_inst_n_39;
  wire dsp48e2_inst_n_4;
  wire dsp48e2_inst_n_40;
  wire dsp48e2_inst_n_41;
  wire dsp48e2_inst_n_42;
  wire dsp48e2_inst_n_43;
  wire dsp48e2_inst_n_44;
  wire dsp48e2_inst_n_45;
  wire dsp48e2_inst_n_46;
  wire dsp48e2_inst_n_47;
  wire dsp48e2_inst_n_48;
  wire dsp48e2_inst_n_49;
  wire dsp48e2_inst_n_5;
  wire dsp48e2_inst_n_50;
  wire dsp48e2_inst_n_51;
  wire dsp48e2_inst_n_52;
  wire dsp48e2_inst_n_53;
  wire dsp48e2_inst_n_54;
  wire dsp48e2_inst_n_6;
  wire dsp48e2_inst_n_7;
  wire dsp48e2_inst_n_8;
  wire dsp48e2_inst_n_9;
  wire [47:0]i;
  wire [2:0]NLW_dsp48e2_inst_CARRYOUT_UNCONNECTED;

  (* KEEP_HIERARCHY = "yes" *) 
  (* box_type = "PRIMITIVE" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(0),
    .ALUMODEREG(1),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(1),
    .CARRYINSELREG(1),
    .CREG(1),
    .DREG(0),
    .INMODEREG(0),
    .IS_ALUMODE_INVERTED(4'b0000),
    .IS_CARRYIN_INVERTED(1'b0),
    .IS_CLK_INVERTED(1'b0),
    .IS_INMODE_INVERTED(5'b00000),
    .IS_OPMODE_INVERTED(9'b000000000),
    .IS_RSTALLCARRYIN_INVERTED(1'b0),
    .IS_RSTALUMODE_INVERTED(1'b0),
    .IS_RSTA_INVERTED(1'b0),
    .IS_RSTB_INVERTED(1'b0),
    .IS_RSTCTRL_INVERTED(1'b0),
    .IS_RSTC_INVERTED(1'b0),
    .IS_RSTD_INVERTED(1'b0),
    .IS_RSTINMODE_INVERTED(1'b0),
    .IS_RSTM_INVERTED(1'b0),
    .IS_RSTP_INVERTED(1'b0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(1),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("C"),
    .SEL_PATTERN("C"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR12")) 
    dsp48e2_inst
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT({dsp48e2_inst_n_24,dsp48e2_inst_n_25,dsp48e2_inst_n_26,dsp48e2_inst_n_27,dsp48e2_inst_n_28,dsp48e2_inst_n_29,dsp48e2_inst_n_30,dsp48e2_inst_n_31,dsp48e2_inst_n_32,dsp48e2_inst_n_33,dsp48e2_inst_n_34,dsp48e2_inst_n_35,dsp48e2_inst_n_36,dsp48e2_inst_n_37,dsp48e2_inst_n_38,dsp48e2_inst_n_39,dsp48e2_inst_n_40,dsp48e2_inst_n_41,dsp48e2_inst_n_42,dsp48e2_inst_n_43,dsp48e2_inst_n_44,dsp48e2_inst_n_45,dsp48e2_inst_n_46,dsp48e2_inst_n_47,dsp48e2_inst_n_48,dsp48e2_inst_n_49,dsp48e2_inst_n_50,dsp48e2_inst_n_51,dsp48e2_inst_n_52,dsp48e2_inst_n_53}),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT({dsp48e2_inst_n_6,dsp48e2_inst_n_7,dsp48e2_inst_n_8,dsp48e2_inst_n_9,dsp48e2_inst_n_10,dsp48e2_inst_n_11,dsp48e2_inst_n_12,dsp48e2_inst_n_13,dsp48e2_inst_n_14,dsp48e2_inst_n_15,dsp48e2_inst_n_16,dsp48e2_inst_n_17,dsp48e2_inst_n_18,dsp48e2_inst_n_19,dsp48e2_inst_n_20,dsp48e2_inst_n_21,dsp48e2_inst_n_22,dsp48e2_inst_n_23}),
        .C(C),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(dsp48e2_inst_n_0),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT({dsp48e2_inst_n_54,NLW_dsp48e2_inst_CARRYOUT_UNCONNECTED[2:0]}),
        .CEA1(1'b1),
        .CEA2(1'b1),
        .CEAD(1'b1),
        .CEALUMODE(1'b1),
        .CEB1(1'b1),
        .CEB2(1'b1),
        .CEC(1'b1),
        .CECARRYIN(1'b1),
        .CECTRL(1'b1),
        .CED(1'b1),
        .CEINMODE(1'b1),
        .CEM(1'b1),
        .CEP(CE),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(dsp48e2_inst_n_1),
        .OPMODE({1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0}),
        .OVERFLOW(dsp48e2_inst_n_2),
        .P(i),
        .PATTERNBDETECT(dsp48e2_inst_n_3),
        .PATTERNDETECT(dsp48e2_inst_n_4),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({dsp48e2_inst_n_106,dsp48e2_inst_n_107,dsp48e2_inst_n_108,dsp48e2_inst_n_109,dsp48e2_inst_n_110,dsp48e2_inst_n_111,dsp48e2_inst_n_112,dsp48e2_inst_n_113,dsp48e2_inst_n_114,dsp48e2_inst_n_115,dsp48e2_inst_n_116,dsp48e2_inst_n_117,dsp48e2_inst_n_118,dsp48e2_inst_n_119,dsp48e2_inst_n_120,dsp48e2_inst_n_121,dsp48e2_inst_n_122,dsp48e2_inst_n_123,dsp48e2_inst_n_124,dsp48e2_inst_n_125,dsp48e2_inst_n_126,dsp48e2_inst_n_127,dsp48e2_inst_n_128,dsp48e2_inst_n_129,dsp48e2_inst_n_130,dsp48e2_inst_n_131,dsp48e2_inst_n_132,dsp48e2_inst_n_133,dsp48e2_inst_n_134,dsp48e2_inst_n_135,dsp48e2_inst_n_136,dsp48e2_inst_n_137,dsp48e2_inst_n_138,dsp48e2_inst_n_139,dsp48e2_inst_n_140,dsp48e2_inst_n_141,dsp48e2_inst_n_142,dsp48e2_inst_n_143,dsp48e2_inst_n_144,dsp48e2_inst_n_145,dsp48e2_inst_n_146,dsp48e2_inst_n_147,dsp48e2_inst_n_148,dsp48e2_inst_n_149,dsp48e2_inst_n_150,dsp48e2_inst_n_151,dsp48e2_inst_n_152,dsp48e2_inst_n_153}),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(dsp48e2_inst_n_5),
        .XOROUT({dsp48e2_inst_n_154,dsp48e2_inst_n_155,dsp48e2_inst_n_156,dsp48e2_inst_n_157,dsp48e2_inst_n_158,dsp48e2_inst_n_159,dsp48e2_inst_n_160,dsp48e2_inst_n_161}));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xlregister" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister
   (CE,
    SINIT,
    logical1_y_net,
    clk);
  output CE;
  input SINIT;
  input logical1_y_net;
  input clk;

  wire CE;
  wire SINIT;
  wire clk;
  wire logical1_y_net;

  fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1_1 synth_reg_inst
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .logical1_y_net(logical1_y_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xlregister" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized0
   (register_q_net,
    logical1_y_net,
    internal_ip_12_1_bitnot,
    en,
    clk,
    inverter_op_net);
  output register_q_net;
  output logical1_y_net;
  output internal_ip_12_1_bitnot;
  input [0:0]en;
  input clk;
  input inverter_op_net;

  wire clk;
  wire [0:0]en;
  wire internal_ip_12_1_bitnot;
  wire inverter_op_net;
  wire logical1_y_net;
  wire register_q_net;

  fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1 synth_reg_inst
       (.clk(clk),
        .en(en),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net),
        .logical1_y_net(logical1_y_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xlregister" *) 
module fibonnaci_bd_fibonnaci_1_0_fibonnaci_xlregister__parameterized1
   (fibonnaci_output,
    i,
    clk);
  output [47:0]fibonnaci_output;
  input [47:0]i;
  input clk;

  wire clk;
  wire [47:0]fibonnaci_output;
  wire [47:0]i;

  fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized3 synth_reg_inst
       (.clk(clk),
        .fibonnaci_output(fibonnaci_output),
        .i(i));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1
   (register_q_net,
    logical1_y_net,
    internal_ip_12_1_bitnot,
    en,
    clk,
    inverter_op_net);
  output register_q_net;
  output logical1_y_net;
  output internal_ip_12_1_bitnot;
  input [0:0]en;
  input clk;
  input inverter_op_net;

  wire clk;
  wire [0:0]en;
  wire internal_ip_12_1_bitnot;
  wire inverter_op_net;
  wire logical1_y_net;
  wire register_q_net;

  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[0].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(en),
        .Q(register_q_net),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fd_prim_array[0].bit_is_0.fdre_comp_i_1 
       (.I0(register_q_net),
        .I1(inverter_op_net),
        .O(logical1_y_net));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \op_mem_22_20[0]_i_1 
       (.I0(register_q_net),
        .O(internal_ip_12_1_bitnot));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1_2
   (CE,
    SINIT,
    logical1_y_net,
    clk);
  output CE;
  input SINIT;
  input logical1_y_net;
  input clk;

  wire CE;
  wire SINIT;
  wire clk;
  wire logical1_y_net;

  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[0].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical1_y_net),
        .D(1'b1),
        .Q(CE),
        .R(SINIT));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized3
   (fibonnaci_output,
    i,
    clk);
  output [47:0]fibonnaci_output;
  input [47:0]i;
  input clk;

  wire clk;
  wire [47:0]fibonnaci_output;
  wire [47:0]i;

  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[0].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[0]),
        .Q(fibonnaci_output[0]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[10].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[10]),
        .Q(fibonnaci_output[10]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[11].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[11]),
        .Q(fibonnaci_output[11]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[12].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[12]),
        .Q(fibonnaci_output[12]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[13].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[13]),
        .Q(fibonnaci_output[13]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[14].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[14]),
        .Q(fibonnaci_output[14]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[15].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[15]),
        .Q(fibonnaci_output[15]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[16].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[16]),
        .Q(fibonnaci_output[16]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[17].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[17]),
        .Q(fibonnaci_output[17]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[18].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[18]),
        .Q(fibonnaci_output[18]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[19].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[19]),
        .Q(fibonnaci_output[19]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[1].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[1]),
        .Q(fibonnaci_output[1]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[20].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[20]),
        .Q(fibonnaci_output[20]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[21].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[21]),
        .Q(fibonnaci_output[21]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[22].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[22]),
        .Q(fibonnaci_output[22]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[23].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[23]),
        .Q(fibonnaci_output[23]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[24].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[24]),
        .Q(fibonnaci_output[24]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[25].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[25]),
        .Q(fibonnaci_output[25]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[26].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[26]),
        .Q(fibonnaci_output[26]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[27].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[27]),
        .Q(fibonnaci_output[27]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[28].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[28]),
        .Q(fibonnaci_output[28]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[29].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[29]),
        .Q(fibonnaci_output[29]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[2].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[2]),
        .Q(fibonnaci_output[2]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[30].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[30]),
        .Q(fibonnaci_output[30]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[31].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[31]),
        .Q(fibonnaci_output[31]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[32].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[32]),
        .Q(fibonnaci_output[32]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[33].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[33]),
        .Q(fibonnaci_output[33]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[34].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[34]),
        .Q(fibonnaci_output[34]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[35].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[35]),
        .Q(fibonnaci_output[35]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[36].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[36]),
        .Q(fibonnaci_output[36]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[37].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[37]),
        .Q(fibonnaci_output[37]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[38].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[38]),
        .Q(fibonnaci_output[38]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[39].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[39]),
        .Q(fibonnaci_output[39]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[3].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[3]),
        .Q(fibonnaci_output[3]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[40].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[40]),
        .Q(fibonnaci_output[40]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[41].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[41]),
        .Q(fibonnaci_output[41]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[42].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[42]),
        .Q(fibonnaci_output[42]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[43].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[43]),
        .Q(fibonnaci_output[43]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[44].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[44]),
        .Q(fibonnaci_output[44]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[45].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[45]),
        .Q(fibonnaci_output[45]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[46].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[46]),
        .Q(fibonnaci_output[46]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[47].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[47]),
        .Q(fibonnaci_output[47]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[4].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[4]),
        .Q(fibonnaci_output[4]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[5].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[5]),
        .Q(fibonnaci_output[5]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[6].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[6]),
        .Q(fibonnaci_output[6]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[7].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[7]),
        .Q(fibonnaci_output[7]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[8].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[8]),
        .Q(fibonnaci_output[8]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[9].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(1'b1),
        .D(i[9]),
        .Q(fibonnaci_output[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "srlc33e" *) 
module fibonnaci_bd_fibonnaci_1_0_srlc33e
   (delay2_q_net,
    register_q_net,
    clk);
  output delay2_q_net;
  input register_q_net;
  input clk;

  wire clk;
  wire delay2_q_net;
  wire register_q_net;

  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[0].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(register_q_net),
        .Q(delay2_q_net),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "srlc33e" *) 
module fibonnaci_bd_fibonnaci_1_0_srlc33e_4
   (delay1_q_net,
    delay2_q_net,
    clk);
  output delay1_q_net;
  input delay2_q_net;
  input clk;

  wire clk;
  wire delay1_q_net;
  wire delay2_q_net;

  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[0].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(delay2_q_net),
        .Q(delay1_q_net),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "synth_reg" *) 
module fibonnaci_bd_fibonnaci_1_0_synth_reg
   (delay2_q_net,
    register_q_net,
    clk);
  output delay2_q_net;
  input register_q_net;
  input clk;

  wire clk;
  wire delay2_q_net;
  wire register_q_net;

  fibonnaci_bd_fibonnaci_1_0_srlc33e \partial_one.last_srlc33e 
       (.clk(clk),
        .delay2_q_net(delay2_q_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "synth_reg" *) 
module fibonnaci_bd_fibonnaci_1_0_synth_reg_3
   (delay1_q_net,
    delay2_q_net,
    clk);
  output delay1_q_net;
  input delay2_q_net;
  input clk;

  wire clk;
  wire delay1_q_net;
  wire delay2_q_net;

  fibonnaci_bd_fibonnaci_1_0_srlc33e_4 \partial_one.last_srlc33e 
       (.clk(clk),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1
   (register_q_net,
    logical1_y_net,
    internal_ip_12_1_bitnot,
    en,
    clk,
    inverter_op_net);
  output register_q_net;
  output logical1_y_net;
  output internal_ip_12_1_bitnot;
  input [0:0]en;
  input clk;
  input inverter_op_net;

  wire clk;
  wire [0:0]en;
  wire internal_ip_12_1_bitnot;
  wire inverter_op_net;
  wire logical1_y_net;
  wire register_q_net;

  fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1 \latency_gt_0.fd_array[1].reg_comp 
       (.clk(clk),
        .en(en),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net),
        .logical1_y_net(logical1_y_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized1_1
   (CE,
    SINIT,
    logical1_y_net,
    clk);
  output CE;
  input SINIT;
  input logical1_y_net;
  input clk;

  wire CE;
  wire SINIT;
  wire clk;
  wire logical1_y_net;

  fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized1_2 \latency_gt_0.fd_array[1].reg_comp 
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .logical1_y_net(logical1_y_net));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module fibonnaci_bd_fibonnaci_1_0_synth_reg_w_init__parameterized3
   (fibonnaci_output,
    i,
    clk);
  output [47:0]fibonnaci_output;
  input [47:0]i;
  input clk;

  wire clk;
  wire [47:0]fibonnaci_output;
  wire [47:0]i;

  fibonnaci_bd_fibonnaci_1_0_single_reg_w_init__parameterized3 \latency_gt_0.fd_array[1].reg_comp 
       (.clk(clk),
        .fibonnaci_output(fibonnaci_output),
        .i(i));
endmodule

(* ORIG_REF_NAME = "sysgen_inverter_cd1e872ae9" *) 
module fibonnaci_bd_fibonnaci_1_0_sysgen_inverter_cd1e872ae9
   (inverter_op_net,
    internal_ip_12_1_bitnot,
    clk);
  output inverter_op_net;
  input internal_ip_12_1_bitnot;
  input clk;

  wire clk;
  wire internal_ip_12_1_bitnot;
  wire inverter_op_net;

  FDRE #(
    .INIT(1'b0)) 
    \op_mem_22_20_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(internal_ip_12_1_bitnot),
        .Q(inverter_op_net),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "sysgen_mux_a03ce3e092" *) 
module fibonnaci_bd_fibonnaci_1_0_sysgen_mux_a03ce3e092
   (C,
    i,
    delay1_q_net,
    delay2_q_net);
  output [47:0]C;
  input [47:0]i;
  input delay1_q_net;
  input delay2_q_net;

  wire [47:0]C;
  wire delay1_q_net;
  wire delay2_q_net;
  wire [47:0]i;

  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_1
       (.I0(delay1_q_net),
        .I1(i[47]),
        .O(C[47]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_10
       (.I0(delay1_q_net),
        .I1(i[38]),
        .O(C[38]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_11
       (.I0(delay1_q_net),
        .I1(i[37]),
        .O(C[37]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_12
       (.I0(delay1_q_net),
        .I1(i[36]),
        .O(C[36]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_13
       (.I0(delay1_q_net),
        .I1(i[35]),
        .O(C[35]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_14
       (.I0(delay1_q_net),
        .I1(i[34]),
        .O(C[34]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_15
       (.I0(delay1_q_net),
        .I1(i[33]),
        .O(C[33]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_16
       (.I0(delay1_q_net),
        .I1(i[32]),
        .O(C[32]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_17
       (.I0(delay1_q_net),
        .I1(i[31]),
        .O(C[31]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_18
       (.I0(delay1_q_net),
        .I1(i[30]),
        .O(C[30]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_19
       (.I0(delay1_q_net),
        .I1(i[29]),
        .O(C[29]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_2
       (.I0(delay1_q_net),
        .I1(i[46]),
        .O(C[46]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_20
       (.I0(delay1_q_net),
        .I1(i[28]),
        .O(C[28]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_21
       (.I0(delay1_q_net),
        .I1(i[27]),
        .O(C[27]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_22
       (.I0(delay1_q_net),
        .I1(i[26]),
        .O(C[26]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_23
       (.I0(delay1_q_net),
        .I1(i[25]),
        .O(C[25]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_24
       (.I0(delay1_q_net),
        .I1(i[24]),
        .O(C[24]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_25
       (.I0(delay1_q_net),
        .I1(i[23]),
        .O(C[23]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_26
       (.I0(delay1_q_net),
        .I1(i[22]),
        .O(C[22]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_27
       (.I0(delay1_q_net),
        .I1(i[21]),
        .O(C[21]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_28
       (.I0(delay1_q_net),
        .I1(i[20]),
        .O(C[20]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_29
       (.I0(delay1_q_net),
        .I1(i[19]),
        .O(C[19]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_3
       (.I0(delay1_q_net),
        .I1(i[45]),
        .O(C[45]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_30
       (.I0(delay1_q_net),
        .I1(i[18]),
        .O(C[18]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_31
       (.I0(delay1_q_net),
        .I1(i[17]),
        .O(C[17]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_32
       (.I0(delay1_q_net),
        .I1(i[16]),
        .O(C[16]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_33
       (.I0(delay1_q_net),
        .I1(i[15]),
        .O(C[15]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_34
       (.I0(delay1_q_net),
        .I1(i[14]),
        .O(C[14]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_35
       (.I0(delay1_q_net),
        .I1(i[13]),
        .O(C[13]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_36
       (.I0(delay1_q_net),
        .I1(i[12]),
        .O(C[12]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_37
       (.I0(delay1_q_net),
        .I1(i[11]),
        .O(C[11]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_38
       (.I0(delay1_q_net),
        .I1(i[10]),
        .O(C[10]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_39
       (.I0(delay1_q_net),
        .I1(i[9]),
        .O(C[9]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_4
       (.I0(delay1_q_net),
        .I1(i[44]),
        .O(C[44]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_40
       (.I0(delay1_q_net),
        .I1(i[8]),
        .O(C[8]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_41
       (.I0(delay1_q_net),
        .I1(i[7]),
        .O(C[7]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_42
       (.I0(delay1_q_net),
        .I1(i[6]),
        .O(C[6]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_43
       (.I0(delay1_q_net),
        .I1(i[5]),
        .O(C[5]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_44
       (.I0(delay1_q_net),
        .I1(i[4]),
        .O(C[4]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_45
       (.I0(delay1_q_net),
        .I1(i[3]),
        .O(C[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_46
       (.I0(delay1_q_net),
        .I1(i[2]),
        .O(C[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_47
       (.I0(delay1_q_net),
        .I1(i[1]),
        .O(C[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    dsp48e2_inst_i_48
       (.I0(i[0]),
        .I1(delay1_q_net),
        .I2(delay2_q_net),
        .O(C[0]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_5
       (.I0(delay1_q_net),
        .I1(i[43]),
        .O(C[43]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_6
       (.I0(delay1_q_net),
        .I1(i[42]),
        .O(C[42]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_7
       (.I0(delay1_q_net),
        .I1(i[41]),
        .O(C[41]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_8
       (.I0(delay1_q_net),
        .I1(i[40]),
        .O(C[40]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    dsp48e2_inst_i_9
       (.I0(delay1_q_net),
        .I1(i[39]),
        .O(C[39]));
endmodule

(* ORIG_REF_NAME = "sysgen_relational_6dbb183b36" *) 
module fibonnaci_bd_fibonnaci_1_0_sysgen_relational_6dbb183b36
   (SINIT,
    clk,
    n,
    Q);
  output SINIT;
  input clk;
  input [7:0]n;
  input [7:0]Q;

  wire [7:0]Q;
  wire SINIT;
  wire clk;
  wire [7:0]n;
  wire \op_mem_37_22[0]_i_2_n_0 ;
  wire \op_mem_37_22[0]_i_3_n_0 ;
  wire result_12_3_rel;

  LUT6 #(
    .INIT(64'h9009000000000000)) 
    \op_mem_37_22[0]_i_1 
       (.I0(n[7]),
        .I1(Q[7]),
        .I2(n[6]),
        .I3(Q[6]),
        .I4(\op_mem_37_22[0]_i_2_n_0 ),
        .I5(\op_mem_37_22[0]_i_3_n_0 ),
        .O(result_12_3_rel));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \op_mem_37_22[0]_i_2 
       (.I0(Q[3]),
        .I1(n[3]),
        .I2(n[5]),
        .I3(Q[5]),
        .I4(n[4]),
        .I5(Q[4]),
        .O(\op_mem_37_22[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \op_mem_37_22[0]_i_3 
       (.I0(Q[0]),
        .I1(n[0]),
        .I2(n[2]),
        .I3(Q[2]),
        .I4(n[1]),
        .I5(Q[1]),
        .O(\op_mem_37_22[0]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \op_mem_37_22_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(result_12_3_rel),
        .Q(SINIT),
        .R(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
gs+LYb5BNbjjE7VQMaYaD6f3/hWPzZOcw4Nj/mKpp6mLvufaeQuWmvZHbR3D65bRzsOgyvmBxUyz
Fm9wrJezLwCeqbF/ZsaQqIIEzAhqMGjBtBgYmFGTD0Wf7d68kRLpH7uUaXEn+lKfLmQKAMhvBz+v
Hv1jrdKS7rbgpb2zd93UAkEiHBfEJh4K1ZHOy8Gf1I8zjokpn05qynW2r8SxPfCm+Xk5rNMzdU5w
w5g1bxinhALj/XLkzHaRyBMHdX9bjGic4WIZGIBLH+NYrZ4kXcf9M7zY78CUl8xIEAaxitV+rbIA
ptwQdA3ZzGnMWr+nTiDhy1J/cpp2osWKSQz/bg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
tNO8mOwJtFrcANDbCb5BTzg2nJFfIXZ+toPtcldM94RMo9QBwZwx62ieb5gJjremknM424xUrq5F
+TYIe7a2M1JLrpB6Uhum4Z+F6BzV/zWeUywWUCDQLsxpnfGQdJ7K9S8EhaNg5z+XBmlZYABp4Krs
f7Ex/DWk6YZx14UZXwITgpwPn8nDlCK9Zhn2oqaaAzwGAB3aap6ixlooa1s6l41Msb8LtVYk8YCS
ICo5hM+dj3k8MPCfYPu+vSyMGXCwwAtQvP3YjCSOsBks7XDeLyJCRmNrQvXu6Qx8Emm1wgDFXrVw
PoxCiOb6BpAhFTgumoYt9FEJijZruhS+JO2Hlg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 9360)
`pragma protect data_block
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
4zm7zNKcy6QZ6in+
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
