// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov  2 14:34:49 2026
// Host        : Portable_Yohan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/yoyol/lab02/lab02.gen/sources_1/bd/design_1/ip/design_1_fibonnaci_0_0/design_1_fibonnaci_0_0_sim_netlist.v
// Design      : design_1_fibonnaci_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu1cg-sbva484-1-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_fibonnaci_0_0,fibonnaci,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "sysgen" *) 
(* x_core_info = "fibonnaci,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module design_1_fibonnaci_0_0
   (n,
    en,
    clk,
    fibonnaci_output);
  (* x_interface_info = "xilinx.com:signal:data:1.0 n DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME n, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 8} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}" *) input [7:0]n;
  (* x_interface_info = "xilinx.com:signal:data:1.0 en DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME en, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}" *) input [0:0]en;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:data:1.0 fibonnaci_output DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME fibonnaci_output, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 48} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}" *) output [47:0]fibonnaci_output;

  wire clk;
  wire [0:0]en;
  wire [47:0]fibonnaci_output;
  wire [7:0]n;

  design_1_fibonnaci_0_0_fibonnaci U0
       (.clk(clk),
        .en(en),
        .fibonnaci_output(fibonnaci_output),
        .n(n));
endmodule

(* ORIG_REF_NAME = "fibonnaci" *) 
module design_1_fibonnaci_0_0_fibonnaci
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

  design_1_fibonnaci_0_0_fibonnaci_struct fibonnaci_struct
       (.clk(clk),
        .en(en),
        .fibonnaci_output(fibonnaci_output),
        .n(n));
endmodule

(* CHECK_LICENSE_TYPE = "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}" *) (* ORIG_REF_NAME = "fibonnaci_c_counter_binary_v12_0_i0" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
module design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0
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
  design_1_fibonnaci_0_0_c_counter_binary_v12_0_15 U0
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
module design_1_fibonnaci_0_0_fibonnaci_en_latch_rising_edge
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

  design_1_fibonnaci_0_0_fibonnaci_xlregister latch_register
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .logical1_y_net(logical1_y_net));
  design_1_fibonnaci_0_0_fibonnaci_rising_edge_detector rising_edge_detector
       (.clk(clk),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_rising_edge_detector" *) 
module design_1_fibonnaci_0_0_fibonnaci_rising_edge_detector
   (inverter_op_net,
    internal_ip_12_1_bitnot,
    clk);
  output inverter_op_net;
  input internal_ip_12_1_bitnot;
  input clk;

  wire clk;
  wire internal_ip_12_1_bitnot;
  wire inverter_op_net;

  design_1_fibonnaci_0_0_sysgen_inverter_cd1e872ae9 inverter
       (.clk(clk),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_struct" *) 
module design_1_fibonnaci_0_0_fibonnaci_struct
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

  design_1_fibonnaci_0_0_fibonnaci_xlcounter_free counter
       (.CE(latch_register_q_net),
        .Q(counter_op_net),
        .SINIT(relational_op_net),
        .clk(clk));
  design_1_fibonnaci_0_0_fibonnaci_xldelay delay1
       (.clk(clk),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net));
  design_1_fibonnaci_0_0_fibonnaci_xldelay_0 delay2
       (.clk(clk),
        .delay2_q_net(delay2_q_net),
        .register_q_net(register_q_net));
  design_1_fibonnaci_0_0_fibonnaci_xldsp48e2 dsp48e2
       (.C(mux_y_net),
        .CE(latch_register_q_net),
        .clk(clk),
        .i(dsp48e2_p_net));
  design_1_fibonnaci_0_0_fibonnaci_en_latch_rising_edge en_latch_rising_edge
       (.CE(latch_register_q_net),
        .SINIT(relational_op_net),
        .clk(clk),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(\rising_edge_detector/inverter_op_net ),
        .logical1_y_net(logical1_y_net));
  design_1_fibonnaci_0_0_sysgen_mux_a03ce3e092 mux
       (.C(mux_y_net),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net),
        .i(dsp48e2_p_net));
  design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized1 register1
       (.clk(clk),
        .fibonnaci_output(fibonnaci_output),
        .i(dsp48e2_p_net));
  design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized0 register_x0
       (.clk(clk),
        .en(en),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(\rising_edge_detector/inverter_op_net ),
        .logical1_y_net(logical1_y_net),
        .register_q_net(register_q_net));
  design_1_fibonnaci_0_0_sysgen_relational_6dbb183b36 relational
       (.Q(counter_op_net),
        .SINIT(relational_op_net),
        .clk(clk),
        .n(n));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xlcounter_free" *) 
module design_1_fibonnaci_0_0_fibonnaci_xlcounter_free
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
  design_1_fibonnaci_0_0_fibonnaci_c_counter_binary_v12_0_i0 \comp0.core_instance0 
       (.CE(CE),
        .CLK(clk),
        .Q(Q),
        .SINIT(SINIT));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xldelay" *) 
module design_1_fibonnaci_0_0_fibonnaci_xldelay
   (delay1_q_net,
    delay2_q_net,
    clk);
  output delay1_q_net;
  input delay2_q_net;
  input clk;

  wire clk;
  wire delay1_q_net;
  wire delay2_q_net;

  design_1_fibonnaci_0_0_synth_reg_3 \srl_delay.synth_reg_srl_inst 
       (.clk(clk),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xldelay" *) 
module design_1_fibonnaci_0_0_fibonnaci_xldelay_0
   (delay2_q_net,
    register_q_net,
    clk);
  output delay2_q_net;
  input register_q_net;
  input clk;

  wire clk;
  wire delay2_q_net;
  wire register_q_net;

  design_1_fibonnaci_0_0_synth_reg \srl_delay.synth_reg_srl_inst 
       (.clk(clk),
        .delay2_q_net(delay2_q_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xldsp48e2" *) 
module design_1_fibonnaci_0_0_fibonnaci_xldsp48e2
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
module design_1_fibonnaci_0_0_fibonnaci_xlregister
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

  design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1_1 synth_reg_inst
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .logical1_y_net(logical1_y_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xlregister" *) 
module design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized0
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

  design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1 synth_reg_inst
       (.clk(clk),
        .en(en),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net),
        .logical1_y_net(logical1_y_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xlregister" *) 
module design_1_fibonnaci_0_0_fibonnaci_xlregister__parameterized1
   (fibonnaci_output,
    i,
    clk);
  output [47:0]fibonnaci_output;
  input [47:0]i;
  input clk;

  wire clk;
  wire [47:0]fibonnaci_output;
  wire [47:0]i;

  design_1_fibonnaci_0_0_synth_reg_w_init__parameterized3 synth_reg_inst
       (.clk(clk),
        .fibonnaci_output(fibonnaci_output),
        .i(i));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module design_1_fibonnaci_0_0_single_reg_w_init__parameterized1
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
module design_1_fibonnaci_0_0_single_reg_w_init__parameterized1_2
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
module design_1_fibonnaci_0_0_single_reg_w_init__parameterized3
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
module design_1_fibonnaci_0_0_srlc33e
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
module design_1_fibonnaci_0_0_srlc33e_4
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
module design_1_fibonnaci_0_0_synth_reg
   (delay2_q_net,
    register_q_net,
    clk);
  output delay2_q_net;
  input register_q_net;
  input clk;

  wire clk;
  wire delay2_q_net;
  wire register_q_net;

  design_1_fibonnaci_0_0_srlc33e \partial_one.last_srlc33e 
       (.clk(clk),
        .delay2_q_net(delay2_q_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "synth_reg" *) 
module design_1_fibonnaci_0_0_synth_reg_3
   (delay1_q_net,
    delay2_q_net,
    clk);
  output delay1_q_net;
  input delay2_q_net;
  input clk;

  wire clk;
  wire delay1_q_net;
  wire delay2_q_net;

  design_1_fibonnaci_0_0_srlc33e_4 \partial_one.last_srlc33e 
       (.clk(clk),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1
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

  design_1_fibonnaci_0_0_single_reg_w_init__parameterized1 \latency_gt_0.fd_array[1].reg_comp 
       (.clk(clk),
        .en(en),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net),
        .logical1_y_net(logical1_y_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module design_1_fibonnaci_0_0_synth_reg_w_init__parameterized1_1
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

  design_1_fibonnaci_0_0_single_reg_w_init__parameterized1_2 \latency_gt_0.fd_array[1].reg_comp 
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .logical1_y_net(logical1_y_net));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module design_1_fibonnaci_0_0_synth_reg_w_init__parameterized3
   (fibonnaci_output,
    i,
    clk);
  output [47:0]fibonnaci_output;
  input [47:0]i;
  input clk;

  wire clk;
  wire [47:0]fibonnaci_output;
  wire [47:0]i;

  design_1_fibonnaci_0_0_single_reg_w_init__parameterized3 \latency_gt_0.fd_array[1].reg_comp 
       (.clk(clk),
        .fibonnaci_output(fibonnaci_output),
        .i(i));
endmodule

(* ORIG_REF_NAME = "sysgen_inverter_cd1e872ae9" *) 
module design_1_fibonnaci_0_0_sysgen_inverter_cd1e872ae9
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
module design_1_fibonnaci_0_0_sysgen_mux_a03ce3e092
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
module design_1_fibonnaci_0_0_sysgen_relational_6dbb183b36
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
Xap90M6kkqDPrMfNiEyVBUd3jjdDSLU/7ZtxpS8H+EARNNAmzUuncsv00dgFJ1DtG7nQX/QfijQ/
v5RhD725LDzDjOTLReyy76c1AMZyMnmbJwUll0ICsfM2bRBFpQ4+xneflrVpfESmhSTACiKr+n9D
cfTK/r/cPbKusgBownMflENh2evU41AtceIUX1lNhMGHv/Kx5jmHe/v+a2DqMpeZsFFqt/mOEu8H
wRVzt976s+ceuT2xV/yNKNmoIx+w1rn35sSGldJ4M8pFaz3yvj6cn9BKf4WXo5twt1i4jsfBSp7Z
Mywyuqsd2WPQ2WTGrSE5BM7WPnT3g8w+hYs/xg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
6zpXnFeEOm+TU4lJIH9pYu6Pd90D/ks77IL5N2pUhRFiWFLDVhvMh9D3LzphFZf5T4/tj9+a9lJV
EXiW2NoVtYm4ghjzQHqDBXV3oWlY3JvfOdF8+gRG/mSzk9S1kr/56OeRFBC2sYiCe0hs1NNaWTKG
VHxxwaAlzOsXcCqURAZNMujdeMO026pqlNeNHoLd/GXTKk+hnojnPZQDITlFANCYrL1T8gUMOBfy
RsUHVsHc7ZQNmSf/VolgRmSY7Wytts33fflaC2RT6x1Mk2NKYvFKaIIoCJosn1hLtSr+jrkqRJ/F
caIFY6pWPP+YatcYFKC23OKpbidtn5fQIDPVpQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 9296)
`pragma protect data_block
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
s4kdqf4=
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
