// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov  2 14:34:47 2026
// Host        : Portable_Yohan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_fibonnaci_0_0_sim_netlist.v
// Design      : design_1_fibonnaci_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu1cg-sbva484-1-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_fibonnaci_0_0,fibonnaci,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "sysgen" *) 
(* x_core_info = "fibonnaci,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci U0
       (.clk(clk),
        .en(en),
        .fibonnaci_output(fibonnaci_output),
        .n(n));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_struct fibonnaci_struct
       (.clk(clk),
        .en(en),
        .fibonnaci_output(fibonnaci_output),
        .n(n));
endmodule

(* CHECK_LICENSE_TYPE = "fibonnaci_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_c_counter_binary_v12_0_i0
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_counter_binary_v12_0_15 U0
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

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_en_latch_rising_edge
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister latch_register
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .logical1_y_net(logical1_y_net));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_rising_edge_detector rising_edge_detector
       (.clk(clk),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_rising_edge_detector
   (inverter_op_net,
    internal_ip_12_1_bitnot,
    clk);
  output inverter_op_net;
  input internal_ip_12_1_bitnot;
  input clk;

  wire clk;
  wire internal_ip_12_1_bitnot;
  wire inverter_op_net;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_inverter_cd1e872ae9 inverter
       (.clk(clk),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_struct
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlcounter_free counter
       (.CE(latch_register_q_net),
        .Q(counter_op_net),
        .SINIT(relational_op_net),
        .clk(clk));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay delay1
       (.clk(clk),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay_0 delay2
       (.clk(clk),
        .delay2_q_net(delay2_q_net),
        .register_q_net(register_q_net));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldsp48e2 dsp48e2
       (.C(mux_y_net),
        .CE(latch_register_q_net),
        .clk(clk),
        .i(dsp48e2_p_net));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_en_latch_rising_edge en_latch_rising_edge
       (.CE(latch_register_q_net),
        .SINIT(relational_op_net),
        .clk(clk),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(\rising_edge_detector/inverter_op_net ),
        .logical1_y_net(logical1_y_net));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_mux_a03ce3e092 mux
       (.C(mux_y_net),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net),
        .i(dsp48e2_p_net));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized1 register1
       (.clk(clk),
        .fibonnaci_output(fibonnaci_output),
        .i(dsp48e2_p_net));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized0 register_x0
       (.clk(clk),
        .en(en),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(\rising_edge_detector/inverter_op_net ),
        .logical1_y_net(logical1_y_net),
        .register_q_net(register_q_net));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_relational_6dbb183b36 relational
       (.Q(counter_op_net),
        .SINIT(relational_op_net),
        .clk(clk),
        .n(n));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlcounter_free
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_c_counter_binary_v12_0_i0 \comp0.core_instance0 
       (.CE(CE),
        .CLK(clk),
        .Q(Q),
        .SINIT(SINIT));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay
   (delay1_q_net,
    delay2_q_net,
    clk);
  output delay1_q_net;
  input delay2_q_net;
  input clk;

  wire clk;
  wire delay1_q_net;
  wire delay2_q_net;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_3 \srl_delay.synth_reg_srl_inst 
       (.clk(clk),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xldelay" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldelay_0
   (delay2_q_net,
    register_q_net,
    clk);
  output delay2_q_net;
  input register_q_net;
  input clk;

  wire clk;
  wire delay2_q_net;
  wire register_q_net;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg \srl_delay.synth_reg_srl_inst 
       (.clk(clk),
        .delay2_q_net(delay2_q_net),
        .register_q_net(register_q_net));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xldsp48e2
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

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1_1 synth_reg_inst
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .logical1_y_net(logical1_y_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xlregister" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized0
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1 synth_reg_inst
       (.clk(clk),
        .en(en),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net),
        .logical1_y_net(logical1_y_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "fibonnaci_xlregister" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci_xlregister__parameterized1
   (fibonnaci_output,
    i,
    clk);
  output [47:0]fibonnaci_output;
  input [47:0]i;
  input clk;

  wire clk;
  wire [47:0]fibonnaci_output;
  wire [47:0]i;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized3 synth_reg_inst
       (.clk(clk),
        .fibonnaci_output(fibonnaci_output),
        .i(i));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1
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
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1_2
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
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized3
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

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e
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
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e_4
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

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg
   (delay2_q_net,
    register_q_net,
    clk);
  output delay2_q_net;
  input register_q_net;
  input clk;

  wire clk;
  wire delay2_q_net;
  wire register_q_net;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e \partial_one.last_srlc33e 
       (.clk(clk),
        .delay2_q_net(delay2_q_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "synth_reg" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_3
   (delay1_q_net,
    delay2_q_net,
    clk);
  output delay1_q_net;
  input delay2_q_net;
  input clk;

  wire clk;
  wire delay1_q_net;
  wire delay2_q_net;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_srlc33e_4 \partial_one.last_srlc33e 
       (.clk(clk),
        .delay1_q_net(delay1_q_net),
        .delay2_q_net(delay2_q_net));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1 \latency_gt_0.fd_array[1].reg_comp 
       (.clk(clk),
        .en(en),
        .internal_ip_12_1_bitnot(internal_ip_12_1_bitnot),
        .inverter_op_net(inverter_op_net),
        .logical1_y_net(logical1_y_net),
        .register_q_net(register_q_net));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized1_1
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized1_2 \latency_gt_0.fd_array[1].reg_comp 
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .logical1_y_net(logical1_y_net));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_synth_reg_w_init__parameterized3
   (fibonnaci_output,
    i,
    clk);
  output [47:0]fibonnaci_output;
  input [47:0]i;
  input clk;

  wire clk;
  wire [47:0]fibonnaci_output;
  wire [47:0]i;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_single_reg_w_init__parameterized3 \latency_gt_0.fd_array[1].reg_comp 
       (.clk(clk),
        .fibonnaci_output(fibonnaci_output),
        .i(i));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_inverter_cd1e872ae9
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

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_mux_a03ce3e092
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

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sysgen_relational_6dbb183b36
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
UpnFjALYyZwoqzr56jwwiJemxe0W4QXyIWuZN70itMCwNC1NV7/HNHeRSMtcZecR7vPPnxzkkCKP
8iL9g57U3+0oPNcufcgkTsPubIrZdR4iS5XG/31knAAA0w739z4s9yN2MKYnZVLDIkJ8XsiWS4gB
nhdEdhplAy5Z1v6qRm/29cjsY8cIL5wFrwmAvhFd+ChF3qXM8xjaNtPvqovVh75p3yBKiJkDx0Fm
rbVsLh1wfl07IkbbxUI3KfJCeHG0LHhPksmi3k7WbY9P3DlVbYBg5uQrf9W5gPANrBkQk3zrzjvv
97H8qhNpOSYwq8dm+AwlaWfNZZlwPTyKvuCy8g==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
fwjQj9eXSAoxUaGqlJeu0fL5sUygIny7Az3sT7uYetMhEv+gXQJvXGeKY0aLh1ZlUnFVoIzd1YuO
rVqKF00epXTfYsDHSTX54/jL88eV1uScnnWSvcRbVEI8HgGzRHMmeM7zNCY5mTaWiJUdGIlw9V7s
5raQHLfl8AFBQMwrhgrmhVyBtsWNAQ2Fgkfjho8yAeXK0UOYhM+cIfP5bDzNY/XGqtUpoxToid6N
gxrga1JmQR/Qsr0Ytc/+4JtRlFCQVbf0FKktZ+zqydQ9aWDhDp9EaDcPBBsSVoQkqCTRprHda5zu
Bp8kykzI+Vh6zb/qhfp6ZXFVKRyaHyYlkBLT0w==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 9184)
`pragma protect data_block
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
UdHOTZpidg==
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
