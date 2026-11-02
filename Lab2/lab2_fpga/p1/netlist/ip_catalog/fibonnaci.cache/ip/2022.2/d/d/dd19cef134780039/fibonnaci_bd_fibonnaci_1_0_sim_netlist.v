// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov  2 13:56:57 2026
// Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ fibonnaci_bd_fibonnaci_1_0_sim_netlist.v
// Design      : fibonnaci_bd_fibonnaci_1_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu1cg-sbva484-1-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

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

(* CHECK_LICENSE_TYPE = "fibonnaci_bd_fibonnaci_1_0,fibonnaci,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "sysgen" *) 
(* x_core_info = "fibonnaci,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fibonnaci U0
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
Tgp6c5yvPvfdHOa1zqKPEBW6JRkscHESkKjX9HbX+yLzebdK0In294bzxLxK5jo1ahyjHpY8YQos
mzqAq7kZhtyq30E3nqGPSMq8ZQ99bKKcTtkFLBC1EN6iJ9x+2EgZZebHB6ARitGdYa6jPQaFM72r
ewMBrpR5RYm7MZIrG3JjoMCOTK1GLDQwEAH/7IaytH+Hd4o5T/3HewiPFZg6tVryppUgfdhk+6kR
YaMBm/LKG8r3e67onq66e1uHENV5aSkFx2s24Wwwgsfn8EZMLehnNA28+mgJu6k4sTrAj8OtYaH1
oJ4qp8B81MeeKlbDLkkn3sWgvD7SneSGr27kgg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
tewLilyou2K7n+HaxIT5CXuejx/OELWQnpPLoUCaeQ/2k7Cae1Yv/FUCgt2fncPilYmylZYxsoFk
ucx0Abcts0wMVmFZyEfW2WbdgVJNcOp4fxxiwrfQYrbVlHBGx4miNnPxOC6it8ioXUiyhYg+iC4+
WAsaSGcrnvILeX1KGPP/sP1qqYZoptbDknT07AjkvkNjlLhQqBo6lXqFKBAATiHw1+L1+I0yf8az
j3Mwqp1dm8VDclMsE3dxJ3T+U29J+wXyaLbTmbxN1XSBR865F6bUDsR9PzDmAF/kk0pdG/tB5bRc
DykIAWFJcF1chNfwm2JzISPJdoQJGXw3aEWJLA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 9184)
`pragma protect data_block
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
x+p0f7XWwA==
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
