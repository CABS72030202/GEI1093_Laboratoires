// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov  2 15:23:31 2026
// Host        : Portable_Yohan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/yoyol/lab02p2/lab02p2.gen/sources_1/bd/design_p2/ip/design_p2_Newton_Rhapson_0_0/design_p2_Newton_Rhapson_0_0_sim_netlist.v
// Design      : design_p2_Newton_Rhapson_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu1cg-sbva484-1-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_p2_Newton_Rhapson_0_0,newton_rhapson,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "sysgen" *) 
(* x_core_info = "newton_rhapson,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module design_p2_Newton_Rhapson_0_0
   (i_a,
    i_b,
    i_en,
    nbite,
    clk,
    gateway_out);
  (* x_interface_info = "xilinx.com:signal:data:1.0 i_a DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME i_a, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 32} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}" *) input [31:0]i_a;
  (* x_interface_info = "xilinx.com:signal:data:1.0 i_b DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME i_b, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 32} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}" *) input [31:0]i_b;
  (* x_interface_info = "xilinx.com:signal:data:1.0 i_en DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME i_en, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}" *) input [0:0]i_en;
  (* x_interface_info = "xilinx.com:signal:data:1.0 nbite DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME nbite, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 8} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}" *) input [7:0]nbite;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_p2_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:data:1.0 gateway_out DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME gateway_out, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 33} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}" *) output [32:0]gateway_out;

  wire clk;
  wire [32:0]gateway_out;
  wire [31:0]i_a;
  wire [31:0]i_b;
  wire [0:0]i_en;
  wire [7:0]nbite;

  design_p2_Newton_Rhapson_0_0_newton_rhapson U0
       (.clk(clk),
        .gateway_out(gateway_out),
        .i_a(i_a),
        .i_b(i_b),
        .i_en(i_en),
        .nbite(nbite));
endmodule

(* ORIG_REF_NAME = "newton_rhapson" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson
   (i_a,
    i_b,
    i_en,
    nbite,
    clk,
    gateway_out);
  input [31:0]i_a;
  input [31:0]i_b;
  input [0:0]i_en;
  input [7:0]nbite;
  input clk;
  output [32:0]gateway_out;

  wire clk;
  wire [32:0]gateway_out;
  wire [31:0]i_a;
  wire [31:0]i_b;
  wire [0:0]i_en;
  wire [7:0]nbite;

  design_p2_Newton_Rhapson_0_0_newton_rhapson_struct newton_rhapson_struct
       (.clk(clk),
        .gateway_out(gateway_out),
        .i_a(i_a),
        .i_b(i_b),
        .i_en(i_en),
        .nbite(nbite));
endmodule

(* CHECK_LICENSE_TYPE = "newton_rhapson_c_addsub_v12_0_i0,c_addsub_v12_0_14,{}" *) (* ORIG_REF_NAME = "newton_rhapson_c_addsub_v12_0_i0" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0
   (A,
    B,
    CLK,
    CE,
    S);
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [33:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [33:0]B;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 s_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef" *) output [33:0]S;

  wire [33:0]B;
  wire CLK;
  wire [33:0]S;
  wire NLW_U0_C_OUT_UNCONNECTED;

  (* C_AINIT_VAL = "0" *) 
  (* C_BORROW_LOW = "1" *) 
  (* C_CE_OVERRIDES_BYPASS = "1" *) 
  (* C_CE_OVERRIDES_SCLR = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* c_a_type = "0" *) 
  (* c_a_width = "34" *) 
  (* c_add_mode = "1" *) 
  (* c_b_constant = "0" *) 
  (* c_b_type = "0" *) 
  (* c_b_value = "0000000000000000000000000000000000" *) 
  (* c_b_width = "34" *) 
  (* c_bypass_low = "0" *) 
  (* c_has_bypass = "0" *) 
  (* c_has_c_in = "0" *) 
  (* c_has_c_out = "0" *) 
  (* c_latency = "1" *) 
  (* c_out_width = "34" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  design_p2_Newton_Rhapson_0_0_c_addsub_v12_0_14 U0
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADD(1'b1),
        .B({1'b0,B[32:0]}),
        .BYPASS(1'b0),
        .CE(1'b1),
        .CLK(CLK),
        .C_IN(1'b0),
        .C_OUT(NLW_U0_C_OUT_UNCONNECTED),
        .S(S),
        .SCLR(1'b0),
        .SINIT(1'b0),
        .SSET(1'b0));
endmodule

(* CHECK_LICENSE_TYPE = "newton_rhapson_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}" *) (* ORIG_REF_NAME = "newton_rhapson_c_counter_binary_v12_0_i0" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0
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
  (* c_width = "8" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  design_p2_Newton_Rhapson_0_0_c_counter_binary_v12_0_15 U0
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

(* CHECK_LICENSE_TYPE = "newton_rhapson_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}" *) (* ORIG_REF_NAME = "newton_rhapson_c_counter_binary_v12_0_i0" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1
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
  (* c_width = "8" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  design_p2_Newton_Rhapson_0_0_c_counter_binary_v12_0_15__1 U0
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

(* CHECK_LICENSE_TYPE = "newton_rhapson_mult_gen_v12_0_i0,mult_gen_v12_0_18,{}" *) (* ORIG_REF_NAME = "newton_rhapson_mult_gen_v12_0_i0" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "mult_gen_v12_0_18,Vivado 2022.2" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0
   (CLK,
    A,
    B,
    CE,
    SCLR,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:b_intf:a_intf, ASSOCIATED_RESET sclr, ASSOCIATED_CLKEN ce, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [32:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [32:0]B;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [65:0]P;

  wire \<const0> ;
  wire [32:0]A;
  wire [32:0]B;
  wire CLK;
  wire [48:16]\^P ;
  wire [65:0]NLW_U0_P_UNCONNECTED;
  wire [47:0]NLW_U0_PCASC_UNCONNECTED;
  wire [1:0]NLW_U0_ZERO_DETECT_UNCONNECTED;

  assign P[65] = \<const0> ;
  assign P[64] = \<const0> ;
  assign P[63] = \<const0> ;
  assign P[62] = \<const0> ;
  assign P[61] = \<const0> ;
  assign P[60] = \<const0> ;
  assign P[59] = \<const0> ;
  assign P[58] = \<const0> ;
  assign P[57] = \<const0> ;
  assign P[56] = \<const0> ;
  assign P[55] = \<const0> ;
  assign P[54] = \<const0> ;
  assign P[53] = \<const0> ;
  assign P[52] = \<const0> ;
  assign P[51] = \<const0> ;
  assign P[50] = \<const0> ;
  assign P[49] = \<const0> ;
  assign P[48:16] = \^P [48:16];
  assign P[15] = \<const0> ;
  assign P[14] = \<const0> ;
  assign P[13] = \<const0> ;
  assign P[12] = \<const0> ;
  assign P[11] = \<const0> ;
  assign P[10] = \<const0> ;
  assign P[9] = \<const0> ;
  assign P[8] = \<const0> ;
  assign P[7] = \<const0> ;
  assign P[6] = \<const0> ;
  assign P[5] = \<const0> ;
  assign P[4] = \<const0> ;
  assign P[3] = \<const0> ;
  assign P[2] = \<const0> ;
  assign P[1] = \<const0> ;
  assign P[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_CCM_IMP = "0" *) 
  (* C_CE_OVERRIDES_SCLR = "1" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_ZERO_DETECT = "0" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_MULT_TYPE = "1" *) 
  (* C_OPTIMIZE_GOAL = "1" *) 
  (* C_OUT_HIGH = "65" *) 
  (* C_OUT_LOW = "0" *) 
  (* C_ROUND_OUTPUT = "0" *) 
  (* C_ROUND_PT = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* c_a_type = "1" *) 
  (* c_a_width = "33" *) 
  (* c_b_type = "0" *) 
  (* c_b_value = "10000001" *) 
  (* c_b_width = "33" *) 
  (* c_latency = "2" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  design_p2_Newton_Rhapson_0_0_mult_gen_v12_0_18 U0
       (.A({1'b0,A[31:0]}),
        .B(B),
        .CE(1'b1),
        .CLK(CLK),
        .P({NLW_U0_P_UNCONNECTED[65:49],\^P ,NLW_U0_P_UNCONNECTED[15:0]}),
        .PCASC(NLW_U0_PCASC_UNCONNECTED[47:0]),
        .SCLR(1'b0),
        .ZERO_DETECT(NLW_U0_ZERO_DETECT_UNCONNECTED[1:0]));
endmodule

(* CHECK_LICENSE_TYPE = "newton_rhapson_mult_gen_v12_0_i1,mult_gen_v12_0_18,{}" *) (* ORIG_REF_NAME = "newton_rhapson_mult_gen_v12_0_i1" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "mult_gen_v12_0_18,Vivado 2022.2" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1
   (CLK,
    A,
    B,
    CE,
    SCLR,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:b_intf:a_intf, ASSOCIATED_RESET sclr, ASSOCIATED_CLKEN ce, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [33:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [32:0]B;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [66:0]P;

  wire \<const0> ;
  wire [33:0]A;
  wire [32:0]B;
  wire CLK;
  wire [48:16]\^P ;
  wire [66:0]NLW_U0_P_UNCONNECTED;
  wire [47:0]NLW_U0_PCASC_UNCONNECTED;
  wire [1:0]NLW_U0_ZERO_DETECT_UNCONNECTED;

  assign P[66] = \<const0> ;
  assign P[65] = \<const0> ;
  assign P[64] = \<const0> ;
  assign P[63] = \<const0> ;
  assign P[62] = \<const0> ;
  assign P[61] = \<const0> ;
  assign P[60] = \<const0> ;
  assign P[59] = \<const0> ;
  assign P[58] = \<const0> ;
  assign P[57] = \<const0> ;
  assign P[56] = \<const0> ;
  assign P[55] = \<const0> ;
  assign P[54] = \<const0> ;
  assign P[53] = \<const0> ;
  assign P[52] = \<const0> ;
  assign P[51] = \<const0> ;
  assign P[50] = \<const0> ;
  assign P[49] = \<const0> ;
  assign P[48:16] = \^P [48:16];
  assign P[15] = \<const0> ;
  assign P[14] = \<const0> ;
  assign P[13] = \<const0> ;
  assign P[12] = \<const0> ;
  assign P[11] = \<const0> ;
  assign P[10] = \<const0> ;
  assign P[9] = \<const0> ;
  assign P[8] = \<const0> ;
  assign P[7] = \<const0> ;
  assign P[6] = \<const0> ;
  assign P[5] = \<const0> ;
  assign P[4] = \<const0> ;
  assign P[3] = \<const0> ;
  assign P[2] = \<const0> ;
  assign P[1] = \<const0> ;
  assign P[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_CCM_IMP = "0" *) 
  (* C_CE_OVERRIDES_SCLR = "1" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_ZERO_DETECT = "0" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_MULT_TYPE = "1" *) 
  (* C_OPTIMIZE_GOAL = "1" *) 
  (* C_OUT_HIGH = "66" *) 
  (* C_OUT_LOW = "0" *) 
  (* C_ROUND_OUTPUT = "0" *) 
  (* C_ROUND_PT = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* c_a_type = "0" *) 
  (* c_a_width = "34" *) 
  (* c_b_type = "0" *) 
  (* c_b_value = "10000001" *) 
  (* c_b_width = "33" *) 
  (* c_latency = "2" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  design_p2_Newton_Rhapson_0_0_mult_gen_v12_0_18__parameterized1 U0
       (.A(A),
        .B(B),
        .CE(1'b1),
        .CLK(CLK),
        .P({NLW_U0_P_UNCONNECTED[66:49],\^P ,NLW_U0_P_UNCONNECTED[15:0]}),
        .PCASC(NLW_U0_PCASC_UNCONNECTED[47:0]),
        .SCLR(1'b0),
        .ZERO_DETECT(NLW_U0_ZERO_DETECT_UNCONNECTED[1:0]));
endmodule

(* CHECK_LICENSE_TYPE = "newton_rhapson_mult_gen_v12_0_i2,mult_gen_v12_0_18,{}" *) (* ORIG_REF_NAME = "newton_rhapson_mult_gen_v12_0_i2" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "mult_gen_v12_0_18,Vivado 2022.2" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2
   (CLK,
    A,
    B,
    CE,
    SCLR,
    P);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:b_intf:a_intf, ASSOCIATED_RESET sclr, ASSOCIATED_CLKEN ce, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:data:1.0 a_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef" *) input [32:0]A;
  (* x_interface_info = "xilinx.com:signal:data:1.0 b_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef" *) input [31:0]B;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 sclr_intf RST" *) (* x_interface_parameter = "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input SCLR;
  (* x_interface_info = "xilinx.com:signal:data:1.0 p_intf DATA" *) (* x_interface_parameter = "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef" *) output [64:0]P;

  wire \<const0> ;
  wire [32:0]A;
  wire [31:0]B;
  wire CLK;
  wire [48:16]\^P ;
  wire [64:0]NLW_U0_P_UNCONNECTED;
  wire [47:0]NLW_U0_PCASC_UNCONNECTED;
  wire [1:0]NLW_U0_ZERO_DETECT_UNCONNECTED;

  assign P[64] = \<const0> ;
  assign P[63] = \<const0> ;
  assign P[62] = \<const0> ;
  assign P[61] = \<const0> ;
  assign P[60] = \<const0> ;
  assign P[59] = \<const0> ;
  assign P[58] = \<const0> ;
  assign P[57] = \<const0> ;
  assign P[56] = \<const0> ;
  assign P[55] = \<const0> ;
  assign P[54] = \<const0> ;
  assign P[53] = \<const0> ;
  assign P[52] = \<const0> ;
  assign P[51] = \<const0> ;
  assign P[50] = \<const0> ;
  assign P[49] = \<const0> ;
  assign P[48:16] = \^P [48:16];
  assign P[15] = \<const0> ;
  assign P[14] = \<const0> ;
  assign P[13] = \<const0> ;
  assign P[12] = \<const0> ;
  assign P[11] = \<const0> ;
  assign P[10] = \<const0> ;
  assign P[9] = \<const0> ;
  assign P[8] = \<const0> ;
  assign P[7] = \<const0> ;
  assign P[6] = \<const0> ;
  assign P[5] = \<const0> ;
  assign P[4] = \<const0> ;
  assign P[3] = \<const0> ;
  assign P[2] = \<const0> ;
  assign P[1] = \<const0> ;
  assign P[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_CCM_IMP = "0" *) 
  (* C_CE_OVERRIDES_SCLR = "1" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_SCLR = "1" *) 
  (* C_HAS_ZERO_DETECT = "0" *) 
  (* C_MODEL_TYPE = "0" *) 
  (* C_MULT_TYPE = "1" *) 
  (* C_OPTIMIZE_GOAL = "1" *) 
  (* C_OUT_HIGH = "64" *) 
  (* C_OUT_LOW = "0" *) 
  (* C_ROUND_OUTPUT = "0" *) 
  (* C_ROUND_PT = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* c_a_type = "0" *) 
  (* c_a_width = "33" *) 
  (* c_b_type = "0" *) 
  (* c_b_value = "10000001" *) 
  (* c_b_width = "32" *) 
  (* c_latency = "2" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  design_p2_Newton_Rhapson_0_0_mult_gen_v12_0_18__parameterized3 U0
       (.A(A),
        .B(B),
        .CE(1'b1),
        .CLK(CLK),
        .P({NLW_U0_P_UNCONNECTED[64:49],\^P ,NLW_U0_P_UNCONNECTED[15:0]}),
        .PCASC(NLW_U0_PCASC_UNCONNECTED[47:0]),
        .SCLR(1'b0),
        .ZERO_DETECT(NLW_U0_ZERO_DETECT_UNCONNECTED[1:0]));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_reductor_for_x0" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_reductor_for_x0
   (out1,
    i_b,
    clk);
  output [32:0]out1;
  input [31:0]i_b;
  input clk;

  wire clk;
  wire [31:0]i_b;
  wire logical10_y_net;
  wire logical1_y_net;
  wire logical2_y_net;
  wire logical3_y_net;
  wire logical4_y_net;
  wire logical5_y_net;
  wire logical6_y_net;
  wire logical7_y_net;
  wire logical8_y_net;
  wire logical9_y_net;
  wire [32:0]out1;

  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57 logical1
       (.addra(logical1_y_net),
        .i_b(i_b[28:26]));
  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_11 logical10
       (.addra(logical10_y_net),
        .i_b(i_b[4:2]));
  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_12 logical2
       (.addra(logical2_y_net),
        .i_b(i_b[25:23]));
  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_13 logical3
       (.addra(logical3_y_net),
        .i_b(i_b[31:29]));
  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_14 logical4
       (.addra(logical4_y_net),
        .i_b(i_b[22:20]));
  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_15 logical5
       (.addra(logical5_y_net),
        .i_b(i_b[19:17]));
  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_16 logical6
       (.addra(logical6_y_net),
        .i_b(i_b[16:14]));
  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_17 logical7
       (.addra(logical7_y_net),
        .i_b(i_b[13:11]));
  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_18 logical8
       (.addra(logical8_y_net),
        .i_b(i_b[10:8]));
  design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_19 logical9
       (.addra(logical9_y_net),
        .i_b(i_b[7:5]));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlsprom rom
       (.addra({logical3_y_net,logical1_y_net,logical2_y_net,logical4_y_net,logical5_y_net,logical6_y_net,logical7_y_net,logical8_y_net,logical9_y_net,logical10_y_net}),
        .clk(clk),
        .i_b(i_b[1:0]),
        .out1(out1));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_struct" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_struct
   (gateway_out,
    i_b,
    clk,
    i_a,
    i_en,
    nbite);
  output [32:0]gateway_out;
  input [31:0]i_b;
  input clk;
  input [31:0]i_a;
  input [0:0]i_en;
  input [7:0]nbite;

  wire [31:0]b;
  wire [32:0]b_x;
  wire clk;
  wire [31:0]convert_dout_net;
  wire counter1_n_1;
  wire counter_n_0;
  wire delay1_q_net;
  wire delay_q_net;
  wire [32:0]gateway_out;
  wire [31:0]i_a;
  wire [31:0]i_b;
  wire [0:0]i_en;
  wire inverter_op_net;
  wire inverter_op_net_0;
  wire logical1_y_net;
  wire logical1_y_net_x0;
  wire logical1_y_net_x1;
  wire logical_y_net;
  wire [32:0]mult2_p_net;
  wire [32:0]mux_y_net;
  wire [7:0]nbite;
  wire register3_q_net;
  wire register5_q_net;
  wire relational_op_net;
  wire [32:0]rom_data_net;
  wire \subsystem3/inverter_op_net ;
  wire [32:0]x;
  wire [33:0]x2_b_x;
  wire [32:0]x_2_b_x;

  design_p2_Newton_Rhapson_0_0_newton_rhapson_xladdsub addsub
       (.P(b_x),
        .S(x2_b_x),
        .clk(clk));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlconvert convert
       (.clk(clk),
        .i_b(i_b),
        .q(convert_dout_net));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_limit counter
       (.CE(register5_q_net),
        .clk(clk),
        .d(relational_op_net),
        .i_en(i_en),
        .\i_no_async_controls.output_reg[7] (counter_n_0),
        .\i_no_async_controls.output_reg[8] (logical1_y_net_x1),
        .inverter_op_net(inverter_op_net),
        .inverter_op_net_0(\subsystem3/inverter_op_net ),
        .logical_y_net(logical_y_net));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_free counter1
       (.SINIT(logical1_y_net_x0),
        .clk(clk),
        .\i_no_async_controls.output_reg[1] (logical1_y_net_x1),
        .\i_no_async_controls.output_reg[7] (counter1_n_1),
        .inverter_op_net(inverter_op_net_0),
        .nbite(nbite));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay delay
       (.clk(clk),
        .d(logical1_y_net),
        .q(delay_q_net));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay__parameterized0 delay1
       (.clk(clk),
        .d(relational_op_net),
        .q(delay1_q_net));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult mult
       (.DSP_ALU_INST(x),
        .P(b_x),
        .clk(clk),
        .o(b));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized0 mult1
       (.P(x_2_b_x),
        .S(x2_b_x),
        .clk(clk),
        .o(x));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized1 mult2
       (.P(x_2_b_x),
        .clk(clk),
        .i(mult2_p_net),
        .i_a(i_a));
  design_p2_Newton_Rhapson_0_0_sysgen_mux_771dc69294 mux
       (.P(x_2_b_x),
        .i(mux_y_net),
        .out1(rom_data_net),
        .register3_q_net(register3_q_net));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_reductor_for_x0 reductor_for_x0
       (.clk(clk),
        .i_b(i_b),
        .out1(rom_data_net));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister register2
       (.clk(clk),
        .i(mux_y_net),
        .logical_y_net(logical_y_net),
        .o(x));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0 register3
       (.SINIT(logical1_y_net_x0),
        .clk(clk),
        .q(delay_q_net),
        .register3_q_net(register3_q_net));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_0 register4
       (.ce(delay1_q_net),
        .clk(clk),
        .gateway_out(gateway_out),
        .i(mult2_p_net));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0_1 register5
       (.CE(register5_q_net),
        .SINIT(logical1_y_net_x0),
        .clk(clk),
        .d(logical1_y_net));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_2 register_x0
       (.clk(clk),
        .i(convert_dout_net),
        .logical_y_net(logical_y_net),
        .o(b));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem subsystem
       (.clk(clk),
        .d(logical1_y_net),
        .i_en(i_en),
        .inverter_op_net(\subsystem3/inverter_op_net ));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem1 subsystem1
       (.clk(clk),
        .inverter_op_net(inverter_op_net),
        .\op_mem_22_20_reg[0] (counter_n_0));
  design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem2 subsystem2
       (.clk(clk),
        .inverter_op_net(inverter_op_net_0),
        .\op_mem_22_20_reg[0] (counter1_n_1));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_subsystem" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem
   (inverter_op_net,
    d,
    clk,
    i_en);
  output inverter_op_net;
  output [0:0]d;
  input clk;
  input [0:0]i_en;

  wire clk;
  wire [0:0]d;
  wire [0:0]i_en;
  wire inverter_op_net;

  design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_4 inverter
       (.clk(clk),
        .d(d),
        .i_en(i_en),
        .inverter_op_net(inverter_op_net));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_subsystem1" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem1
   (inverter_op_net,
    \op_mem_22_20_reg[0] ,
    clk);
  output inverter_op_net;
  input \op_mem_22_20_reg[0] ;
  input clk;

  wire clk;
  wire inverter_op_net;
  wire \op_mem_22_20_reg[0] ;

  design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_3 inverter
       (.clk(clk),
        .inverter_op_net(inverter_op_net),
        .\op_mem_22_20_reg[0]_0 (\op_mem_22_20_reg[0] ));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_subsystem2" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem2
   (inverter_op_net,
    \op_mem_22_20_reg[0] ,
    clk);
  output inverter_op_net;
  input \op_mem_22_20_reg[0] ;
  input clk;

  wire clk;
  wire inverter_op_net;
  wire \op_mem_22_20_reg[0] ;

  design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9 inverter
       (.clk(clk),
        .inverter_op_net(inverter_op_net),
        .\op_mem_22_20_reg[0]_0 (\op_mem_22_20_reg[0] ));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xladdsub" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xladdsub
   (S,
    P,
    clk);
  output [33:0]S;
  input [32:0]P;
  input clk;

  wire [32:0]P;
  wire [33:0]S;
  wire clk;

  (* CHECK_LICENSE_TYPE = "newton_rhapson_c_addsub_v12_0_i0,c_addsub_v12_0_14,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "c_addsub_v12_0_14,Vivado 2022.2" *) 
  design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0 \comp0.core_instance0 
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,P}),
        .CE(1'b1),
        .CLK(clk),
        .S(S));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlconvert" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlconvert
   (q,
    i_b,
    clk);
  output [31:0]q;
  input [31:0]i_b;
  input clk;

  wire clk;
  wire [31:0]i_b;
  wire [31:0]q;

  design_p2_Newton_Rhapson_0_0_synth_reg \latency_test.reg 
       (.clk(clk),
        .i_b(i_b),
        .q(q));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlcounter_free" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_free
   (SINIT,
    \i_no_async_controls.output_reg[7] ,
    clk,
    \i_no_async_controls.output_reg[1] ,
    inverter_op_net,
    nbite);
  output SINIT;
  output \i_no_async_controls.output_reg[7] ;
  input clk;
  input \i_no_async_controls.output_reg[1] ;
  input inverter_op_net;
  input [7:0]nbite;

  wire SINIT;
  wire clk;
  wire \comp0.core_instance0_i_3_n_0 ;
  wire \comp0.core_instance0_i_4_n_0 ;
  wire \comp0.core_instance0_i_5_n_0 ;
  wire [7:0]counter1_op_net;
  wire \i_no_async_controls.output_reg[1] ;
  wire \i_no_async_controls.output_reg[7] ;
  wire inverter_op_net;
  wire [7:0]nbite;

  (* CHECK_LICENSE_TYPE = "newton_rhapson_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
  design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0 \comp0.core_instance0 
       (.CE(\i_no_async_controls.output_reg[1] ),
        .CLK(clk),
        .Q(counter1_op_net),
        .SINIT(SINIT));
  LUT4 #(
    .INIT(16'h0800)) 
    \comp0.core_instance0_i_2__0 
       (.I0(\comp0.core_instance0_i_3_n_0 ),
        .I1(\comp0.core_instance0_i_4_n_0 ),
        .I2(\comp0.core_instance0_i_5_n_0 ),
        .I3(inverter_op_net),
        .O(SINIT));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \comp0.core_instance0_i_3 
       (.I0(counter1_op_net[0]),
        .I1(nbite[0]),
        .I2(nbite[2]),
        .I3(counter1_op_net[2]),
        .I4(nbite[1]),
        .I5(counter1_op_net[1]),
        .O(\comp0.core_instance0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \comp0.core_instance0_i_4 
       (.I0(counter1_op_net[3]),
        .I1(nbite[3]),
        .I2(nbite[5]),
        .I3(counter1_op_net[5]),
        .I4(nbite[4]),
        .I5(counter1_op_net[4]),
        .O(\comp0.core_instance0_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h6FF6)) 
    \comp0.core_instance0_i_5 
       (.I0(counter1_op_net[6]),
        .I1(nbite[6]),
        .I2(counter1_op_net[7]),
        .I3(nbite[7]),
        .O(\comp0.core_instance0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h7FF7FFFFFFFF7FF7)) 
    \op_mem_22_20[0]_i_1__1 
       (.I0(\comp0.core_instance0_i_3_n_0 ),
        .I1(\comp0.core_instance0_i_4_n_0 ),
        .I2(counter1_op_net[6]),
        .I3(nbite[6]),
        .I4(counter1_op_net[7]),
        .I5(nbite[7]),
        .O(\i_no_async_controls.output_reg[7] ));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlcounter_limit" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_limit
   (\i_no_async_controls.output_reg[7] ,
    \i_no_async_controls.output_reg[8] ,
    logical_y_net,
    d,
    clk,
    CE,
    inverter_op_net,
    i_en,
    inverter_op_net_0);
  output \i_no_async_controls.output_reg[7] ;
  output \i_no_async_controls.output_reg[8] ;
  output logical_y_net;
  output [0:0]d;
  input clk;
  input CE;
  input inverter_op_net;
  input [0:0]i_en;
  input inverter_op_net_0;

  wire CE;
  wire SINIT;
  wire clk;
  wire \comp0.core_instance0_i_2_n_0 ;
  wire [7:0]counter_op_net;
  wire [0:0]d;
  wire [0:0]i_en;
  wire \i_no_async_controls.output_reg[7] ;
  wire \i_no_async_controls.output_reg[8] ;
  wire inverter_op_net;
  wire inverter_op_net_0;
  wire logical_y_net;
  wire \op_mem_22_20[0]_i_2_n_0 ;

  (* CHECK_LICENSE_TYPE = "newton_rhapson_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "c_counter_binary_v12_0_15,Vivado 2022.2" *) 
  design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1 \comp0.core_instance0 
       (.CE(CE),
        .CLK(clk),
        .Q(counter_op_net),
        .SINIT(SINIT));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \comp0.core_instance0_i_1 
       (.I0(counter_op_net[7]),
        .I1(\comp0.core_instance0_i_2_n_0 ),
        .I2(counter_op_net[6]),
        .I3(inverter_op_net),
        .O(\i_no_async_controls.output_reg[8] ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \comp0.core_instance0_i_1__0 
       (.I0(counter_op_net[7]),
        .I1(\comp0.core_instance0_i_2_n_0 ),
        .I2(counter_op_net[6]),
        .I3(CE),
        .O(SINIT));
  LUT6 #(
    .INIT(64'h0000000000001000)) 
    \comp0.core_instance0_i_2 
       (.I0(counter_op_net[4]),
        .I1(counter_op_net[3]),
        .I2(counter_op_net[2]),
        .I3(counter_op_net[0]),
        .I4(counter_op_net[1]),
        .I5(counter_op_net[5]),
        .O(\comp0.core_instance0_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h88888F88)) 
    \fd_prim_array[0].bit_is_0.fdre_comp_i_1 
       (.I0(i_en),
        .I1(inverter_op_net_0),
        .I2(counter_op_net[6]),
        .I3(\comp0.core_instance0_i_2_n_0 ),
        .I4(counter_op_net[7]),
        .O(logical_y_net));
  LUT3 #(
    .INIT(8'hFE)) 
    \op_mem_22_20[0]_i_1 
       (.I0(counter_op_net[6]),
        .I1(\op_mem_22_20[0]_i_2_n_0 ),
        .I2(counter_op_net[7]),
        .O(\i_no_async_controls.output_reg[7] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFEFFF)) 
    \op_mem_22_20[0]_i_2 
       (.I0(counter_op_net[4]),
        .I1(counter_op_net[3]),
        .I2(counter_op_net[0]),
        .I3(counter_op_net[2]),
        .I4(counter_op_net[1]),
        .I5(counter_op_net[5]),
        .O(\op_mem_22_20[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \reg_array[0].srlc32_used.u1_i_1 
       (.I0(counter_op_net[6]),
        .I1(\comp0.core_instance0_i_2_n_0 ),
        .I2(counter_op_net[7]),
        .O(d));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xldelay" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay
   (q,
    d,
    clk);
  output [0:0]q;
  input [0:0]d;
  input clk;

  wire clk;
  wire [0:0]d;
  wire [0:0]q;

  design_p2_Newton_Rhapson_0_0_synth_reg__parameterized1 \srl_delay.synth_reg_srl_inst 
       (.clk(clk),
        .d(d),
        .q(q));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xldelay" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay__parameterized0
   (q,
    d,
    clk);
  output [0:0]q;
  input [0:0]d;
  input clk;

  wire clk;
  wire [0:0]d;
  wire [0:0]q;

  design_p2_Newton_Rhapson_0_0_synth_reg__parameterized3 \srl_delay.synth_reg_srl_inst 
       (.clk(clk),
        .d(d),
        .q(q));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlmult" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult
   (P,
    clk,
    o,
    DSP_ALU_INST);
  output [32:0]P;
  input clk;
  input [31:0]o;
  input [32:0]DSP_ALU_INST;

  wire [32:0]DSP_ALU_INST;
  wire [32:0]P;
  wire clk;
  wire [31:0]o;
  wire [65:0]\NLW_comp0.core_instance0_P_UNCONNECTED ;

  (* CHECK_LICENSE_TYPE = "newton_rhapson_mult_gen_v12_0_i0,mult_gen_v12_0_18,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "mult_gen_v12_0_18,Vivado 2022.2" *) 
  design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0 \comp0.core_instance0 
       (.A({1'b0,o}),
        .B(DSP_ALU_INST),
        .CE(1'b1),
        .CLK(clk),
        .P({\NLW_comp0.core_instance0_P_UNCONNECTED [65:49],P,\NLW_comp0.core_instance0_P_UNCONNECTED [15:0]}),
        .SCLR(1'b0));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlmult" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized0
   (P,
    clk,
    S,
    o);
  output [32:0]P;
  input clk;
  input [33:0]S;
  input [32:0]o;

  wire [32:0]P;
  wire [33:0]S;
  wire clk;
  wire [32:0]o;
  wire [66:0]\NLW_comp1.core_instance1_P_UNCONNECTED ;

  (* CHECK_LICENSE_TYPE = "newton_rhapson_mult_gen_v12_0_i1,mult_gen_v12_0_18,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "mult_gen_v12_0_18,Vivado 2022.2" *) 
  design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1 \comp1.core_instance1 
       (.A(S),
        .B(o),
        .CE(1'b1),
        .CLK(clk),
        .P({\NLW_comp1.core_instance1_P_UNCONNECTED [66:49],P,\NLW_comp1.core_instance1_P_UNCONNECTED [15:0]}),
        .SCLR(1'b0));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlmult" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized1
   (i,
    clk,
    P,
    i_a);
  output [32:0]i;
  input clk;
  input [32:0]P;
  input [31:0]i_a;

  wire [32:0]P;
  wire clk;
  wire [32:0]i;
  wire [31:0]i_a;
  wire [64:0]\NLW_comp2.core_instance2_P_UNCONNECTED ;

  (* CHECK_LICENSE_TYPE = "newton_rhapson_mult_gen_v12_0_i2,mult_gen_v12_0_18,{}" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* x_core_info = "mult_gen_v12_0_18,Vivado 2022.2" *) 
  design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2 \comp2.core_instance2 
       (.A(P),
        .B(i_a),
        .CE(1'b1),
        .CLK(clk),
        .P({\NLW_comp2.core_instance2_P_UNCONNECTED [64:49],i,\NLW_comp2.core_instance2_P_UNCONNECTED [15:0]}),
        .SCLR(1'b0));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlregister" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister
   (o,
    logical_y_net,
    i,
    clk);
  output [32:0]o;
  input logical_y_net;
  input [32:0]i;
  input clk;

  wire clk;
  wire [32:0]i;
  wire logical_y_net;
  wire [32:0]o;

  design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_9 synth_reg_inst
       (.clk(clk),
        .i(i),
        .logical_y_net(logical_y_net),
        .o(o));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlregister" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_0
   (gateway_out,
    ce,
    i,
    clk);
  output [32:0]gateway_out;
  input ce;
  input [32:0]i;
  input clk;

  wire ce;
  wire clk;
  wire [32:0]gateway_out;
  wire [32:0]i;

  design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_5 synth_reg_inst
       (.ce(ce),
        .clk(clk),
        .gateway_out(gateway_out),
        .i(i));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlregister" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_2
   (o,
    logical_y_net,
    i,
    clk);
  output [31:0]o;
  input logical_y_net;
  input [31:0]i;
  input clk;

  wire clk;
  wire [31:0]i;
  wire logical_y_net;
  wire [31:0]o;

  design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1 synth_reg_inst
       (.clk(clk),
        .i(i),
        .logical_y_net(logical_y_net),
        .o(o));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlregister" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0
   (register3_q_net,
    SINIT,
    q,
    clk);
  output register3_q_net;
  input SINIT;
  input [0:0]q;
  input clk;

  wire SINIT;
  wire clk;
  wire [0:0]q;
  wire register3_q_net;

  design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3_7 synth_reg_inst
       (.SINIT(SINIT),
        .clk(clk),
        .q(q),
        .register3_q_net(register3_q_net));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlregister" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0_1
   (CE,
    SINIT,
    d,
    clk);
  output CE;
  input SINIT;
  input [0:0]d;
  input clk;

  wire CE;
  wire SINIT;
  wire clk;
  wire [0:0]d;

  design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3 synth_reg_inst
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .d(d));
endmodule

(* ORIG_REF_NAME = "newton_rhapson_xlsprom" *) 
module design_p2_Newton_Rhapson_0_0_newton_rhapson_xlsprom
   (out1,
    clk,
    addra,
    i_b);
  output [32:0]out1;
  input clk;
  input [9:0]addra;
  input [1:0]i_b;

  wire [9:0]addra;
  wire clk;
  wire [1:0]i_b;
  wire [32:0]out1;

  design_p2_Newton_Rhapson_0_0_xpm_memory_sprom xpm_memory_sprom_inst
       (.addra(addra),
        .clk(clk),
        .i_b(i_b),
        .out1(out1));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1
   (o,
    logical_y_net,
    i,
    clk);
  output [31:0]o;
  input logical_y_net;
  input [31:0]i;
  input clk;

  wire clk;
  wire [31:0]i;
  wire logical_y_net;
  wire [31:0]o;

  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[0].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[0]),
        .Q(o[0]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[10].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[10]),
        .Q(o[10]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[11].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[11]),
        .Q(o[11]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[12].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[12]),
        .Q(o[12]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[13].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[13]),
        .Q(o[13]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[14].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[14]),
        .Q(o[14]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[15].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[15]),
        .Q(o[15]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[16].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[16]),
        .Q(o[16]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[17].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[17]),
        .Q(o[17]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[18].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[18]),
        .Q(o[18]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[19].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[19]),
        .Q(o[19]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[1].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[1]),
        .Q(o[1]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[20].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[20]),
        .Q(o[20]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[21].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[21]),
        .Q(o[21]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[22].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[22]),
        .Q(o[22]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[23].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[23]),
        .Q(o[23]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[24].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[24]),
        .Q(o[24]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[25].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[25]),
        .Q(o[25]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[26].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[26]),
        .Q(o[26]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[27].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[27]),
        .Q(o[27]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[28].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[28]),
        .Q(o[28]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[29].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[29]),
        .Q(o[29]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[2].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[2]),
        .Q(o[2]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[30].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[30]),
        .Q(o[30]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[31].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[31]),
        .Q(o[31]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[3].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[3]),
        .Q(o[3]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[4].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[4]),
        .Q(o[4]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[5].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[5]),
        .Q(o[5]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[6].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[6]),
        .Q(o[6]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[7].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[7]),
        .Q(o[7]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[8].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[8]),
        .Q(o[8]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[9].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[9]),
        .Q(o[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_10
   (o,
    logical_y_net,
    i,
    clk);
  output [32:0]o;
  input logical_y_net;
  input [32:0]i;
  input clk;

  wire clk;
  wire [32:0]i;
  wire logical_y_net;
  wire [32:0]o;

  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[0].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[0]),
        .Q(o[0]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[10].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[10]),
        .Q(o[10]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[11].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[11]),
        .Q(o[11]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[12].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[12]),
        .Q(o[12]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[13].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[13]),
        .Q(o[13]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[14].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[14]),
        .Q(o[14]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[15].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[15]),
        .Q(o[15]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[16].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[16]),
        .Q(o[16]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[17].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[17]),
        .Q(o[17]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[18].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[18]),
        .Q(o[18]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[19].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[19]),
        .Q(o[19]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[1].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[1]),
        .Q(o[1]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[20].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[20]),
        .Q(o[20]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[21].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[21]),
        .Q(o[21]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[22].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[22]),
        .Q(o[22]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[23].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[23]),
        .Q(o[23]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[24].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[24]),
        .Q(o[24]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[25].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[25]),
        .Q(o[25]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[26].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[26]),
        .Q(o[26]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[27].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[27]),
        .Q(o[27]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[28].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[28]),
        .Q(o[28]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[29].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[29]),
        .Q(o[29]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[2].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[2]),
        .Q(o[2]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[30].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[30]),
        .Q(o[30]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[31].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[31]),
        .Q(o[31]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[32].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[32]),
        .Q(o[32]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[3].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[3]),
        .Q(o[3]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[4].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[4]),
        .Q(o[4]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[5].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[5]),
        .Q(o[5]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[6].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[6]),
        .Q(o[6]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[7].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[7]),
        .Q(o[7]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[8].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[8]),
        .Q(o[8]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[9].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(logical_y_net),
        .D(i[9]),
        .Q(o[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_6
   (gateway_out,
    ce,
    i,
    clk);
  output [32:0]gateway_out;
  input ce;
  input [32:0]i;
  input clk;

  wire ce;
  wire clk;
  wire [32:0]gateway_out;
  wire [32:0]i;

  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[0].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[0]),
        .Q(gateway_out[0]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[10].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[10]),
        .Q(gateway_out[10]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[11].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[11]),
        .Q(gateway_out[11]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[12].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[12]),
        .Q(gateway_out[12]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[13].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[13]),
        .Q(gateway_out[13]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[14].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[14]),
        .Q(gateway_out[14]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[15].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[15]),
        .Q(gateway_out[15]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[16].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[16]),
        .Q(gateway_out[16]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[17].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[17]),
        .Q(gateway_out[17]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[18].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[18]),
        .Q(gateway_out[18]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[19].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[19]),
        .Q(gateway_out[19]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[1].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[1]),
        .Q(gateway_out[1]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[20].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[20]),
        .Q(gateway_out[20]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[21].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[21]),
        .Q(gateway_out[21]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[22].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[22]),
        .Q(gateway_out[22]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[23].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[23]),
        .Q(gateway_out[23]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[24].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[24]),
        .Q(gateway_out[24]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[25].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[25]),
        .Q(gateway_out[25]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[26].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[26]),
        .Q(gateway_out[26]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[27].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[27]),
        .Q(gateway_out[27]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[28].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[28]),
        .Q(gateway_out[28]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[29].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[29]),
        .Q(gateway_out[29]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[2].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[2]),
        .Q(gateway_out[2]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[30].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[30]),
        .Q(gateway_out[30]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[31].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[31]),
        .Q(gateway_out[31]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[32].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[32]),
        .Q(gateway_out[32]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[3].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[3]),
        .Q(gateway_out[3]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[4].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[4]),
        .Q(gateway_out[4]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[5].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[5]),
        .Q(gateway_out[5]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[6].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[6]),
        .Q(gateway_out[6]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[7].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[7]),
        .Q(gateway_out[7]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[8].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[8]),
        .Q(gateway_out[8]),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[9].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(ce),
        .D(i[9]),
        .Q(gateway_out[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3
   (CE,
    SINIT,
    d,
    clk);
  output CE;
  input SINIT;
  input [0:0]d;
  input clk;

  wire CE;
  wire SINIT;
  wire clk;
  wire [0:0]d;

  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[0].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(d),
        .D(1'b1),
        .Q(CE),
        .R(SINIT));
endmodule

(* ORIG_REF_NAME = "single_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3_8
   (register3_q_net,
    SINIT,
    q,
    clk);
  output register3_q_net;
  input SINIT;
  input [0:0]q;
  input clk;

  wire SINIT;
  wire clk;
  wire [0:0]q;
  wire register3_q_net;

  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE \fd_prim_array[0].bit_is_0.fdre_comp 
       (.C(clk),
        .CE(q),
        .D(1'b1),
        .Q(register3_q_net),
        .R(SINIT));
endmodule

(* ORIG_REF_NAME = "srlc33e" *) 
module design_p2_Newton_Rhapson_0_0_srlc33e
   (q,
    i_b,
    clk);
  output [31:0]q;
  input [31:0]i_b;
  input clk;

  wire clk;
  wire [31:0]i_b;
  wire [31:0]q;

  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[0].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[0]),
        .Q(q[0]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[10].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[10]),
        .Q(q[10]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[11].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[11]),
        .Q(q[11]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[12].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[12]),
        .Q(q[12]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[13].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[13]),
        .Q(q[13]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[14].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[14]),
        .Q(q[14]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[15].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[15]),
        .Q(q[15]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[16].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[16]),
        .Q(q[16]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[17].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[17]),
        .Q(q[17]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[18].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[18]),
        .Q(q[18]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[19].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[19]),
        .Q(q[19]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[1].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[1]),
        .Q(q[1]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[20].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[20]),
        .Q(q[20]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[21].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[21]),
        .Q(q[21]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[22].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[22]),
        .Q(q[22]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[23].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[23]),
        .Q(q[23]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[24].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[24]),
        .Q(q[24]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[25].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[25]),
        .Q(q[25]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[26].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[26]),
        .Q(q[26]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[27].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[27]),
        .Q(q[27]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[28].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[28]),
        .Q(q[28]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[29].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[29]),
        .Q(q[29]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[2].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[2]),
        .Q(q[2]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[30].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[30]),
        .Q(q[30]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[31].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[31]),
        .Q(q[31]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[3].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[3]),
        .Q(q[3]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[4].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[4]),
        .Q(q[4]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[5].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[5]),
        .Q(q[5]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[6].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[6]),
        .Q(q[6]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[7].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[7]),
        .Q(q[7]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[8].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[8]),
        .Q(q[8]),
        .R(1'b0));
  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[9].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(i_b[9]),
        .Q(q[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "srlc33e" *) 
module design_p2_Newton_Rhapson_0_0_srlc33e__parameterized1
   (q,
    d,
    clk);
  output [0:0]q;
  input [0:0]d;
  input clk;

  wire clk;
  wire [0:0]d;
  wire [0:0]q;
  wire srlc32_out;
  wire \NLW_reg_array[0].srlc32_used.u1_Q31_UNCONNECTED ;

  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[0].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(srlc32_out),
        .Q(q),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* srl_bus_name = "U0/\newton_rhapson_struct/delay/srl_delay.synth_reg_srl_inst/partial_one.last_srlc33e/reg_array " *) 
  (* srl_name = "U0/\newton_rhapson_struct/delay/srl_delay.synth_reg_srl_inst/partial_one.last_srlc33e/reg_array[0].srlc32_used.u1 " *) 
  (* syn_black_box = "TRUE" *) 
  SRLC32E \reg_array[0].srlc32_used.u1 
       (.A({1'b0,1'b0,1'b0,1'b1,1'b1}),
        .CE(1'b1),
        .CLK(clk),
        .D(d),
        .Q(srlc32_out),
        .Q31(\NLW_reg_array[0].srlc32_used.u1_Q31_UNCONNECTED ));
endmodule

(* ORIG_REF_NAME = "srlc33e" *) 
module design_p2_Newton_Rhapson_0_0_srlc33e__parameterized3
   (q,
    d,
    clk);
  output [0:0]q;
  input [0:0]d;
  input clk;

  wire clk;
  wire [0:0]d;
  wire [0:0]q;
  wire srlc32_out;
  wire \NLW_reg_array[0].srlc32_used.u1_Q31_UNCONNECTED ;

  (* XILINX_LEGACY_PRIM = "FDE" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:R" *) 
  (* fpga_dont_touch = "true" *) 
  (* syn_black_box = "TRUE" *) 
  FDRE #(
    .INIT(1'b0)) 
    \reg_array[0].fde_used.u2 
       (.C(clk),
        .CE(1'b1),
        .D(srlc32_out),
        .Q(q),
        .R(1'b0));
  (* fpga_dont_touch = "true" *) 
  (* srl_bus_name = "U0/\newton_rhapson_struct/delay1/srl_delay.synth_reg_srl_inst/partial_one.last_srlc33e/reg_array " *) 
  (* srl_name = "U0/\newton_rhapson_struct/delay1/srl_delay.synth_reg_srl_inst/partial_one.last_srlc33e/reg_array[0].srlc32_used.u1 " *) 
  (* syn_black_box = "TRUE" *) 
  SRLC32E \reg_array[0].srlc32_used.u1 
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CE(1'b1),
        .CLK(clk),
        .D(d),
        .Q(srlc32_out),
        .Q31(\NLW_reg_array[0].srlc32_used.u1_Q31_UNCONNECTED ));
endmodule

(* ORIG_REF_NAME = "synth_reg" *) 
module design_p2_Newton_Rhapson_0_0_synth_reg
   (q,
    i_b,
    clk);
  output [31:0]q;
  input [31:0]i_b;
  input clk;

  wire clk;
  wire [31:0]i_b;
  wire [31:0]q;

  design_p2_Newton_Rhapson_0_0_srlc33e \partial_one.last_srlc33e 
       (.clk(clk),
        .i_b(i_b),
        .q(q));
endmodule

(* ORIG_REF_NAME = "synth_reg" *) 
module design_p2_Newton_Rhapson_0_0_synth_reg__parameterized1
   (q,
    d,
    clk);
  output [0:0]q;
  input [0:0]d;
  input clk;

  wire clk;
  wire [0:0]d;
  wire [0:0]q;

  design_p2_Newton_Rhapson_0_0_srlc33e__parameterized1 \partial_one.last_srlc33e 
       (.clk(clk),
        .d(d),
        .q(q));
endmodule

(* ORIG_REF_NAME = "synth_reg" *) 
module design_p2_Newton_Rhapson_0_0_synth_reg__parameterized3
   (q,
    d,
    clk);
  output [0:0]q;
  input [0:0]d;
  input clk;

  wire clk;
  wire [0:0]d;
  wire [0:0]q;

  design_p2_Newton_Rhapson_0_0_srlc33e__parameterized3 \partial_one.last_srlc33e 
       (.clk(clk),
        .d(d),
        .q(q));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1
   (o,
    logical_y_net,
    i,
    clk);
  output [31:0]o;
  input logical_y_net;
  input [31:0]i;
  input clk;

  wire clk;
  wire [31:0]i;
  wire logical_y_net;
  wire [31:0]o;

  design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1 \latency_gt_0.fd_array[1].reg_comp 
       (.clk(clk),
        .i(i),
        .logical_y_net(logical_y_net),
        .o(o));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_5
   (gateway_out,
    ce,
    i,
    clk);
  output [32:0]gateway_out;
  input ce;
  input [32:0]i;
  input clk;

  wire ce;
  wire clk;
  wire [32:0]gateway_out;
  wire [32:0]i;

  design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_6 \latency_gt_0.fd_array[1].reg_comp 
       (.ce(ce),
        .clk(clk),
        .gateway_out(gateway_out),
        .i(i));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_9
   (o,
    logical_y_net,
    i,
    clk);
  output [32:0]o;
  input logical_y_net;
  input [32:0]i;
  input clk;

  wire clk;
  wire [32:0]i;
  wire logical_y_net;
  wire [32:0]o;

  design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_10 \latency_gt_0.fd_array[1].reg_comp 
       (.clk(clk),
        .i(i),
        .logical_y_net(logical_y_net),
        .o(o));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3
   (CE,
    SINIT,
    d,
    clk);
  output CE;
  input SINIT;
  input [0:0]d;
  input clk;

  wire CE;
  wire SINIT;
  wire clk;
  wire [0:0]d;

  design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3 \latency_gt_0.fd_array[1].reg_comp 
       (.CE(CE),
        .SINIT(SINIT),
        .clk(clk),
        .d(d));
endmodule

(* ORIG_REF_NAME = "synth_reg_w_init" *) 
module design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3_7
   (register3_q_net,
    SINIT,
    q,
    clk);
  output register3_q_net;
  input SINIT;
  input [0:0]q;
  input clk;

  wire SINIT;
  wire clk;
  wire [0:0]q;
  wire register3_q_net;

  design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3_8 \latency_gt_0.fd_array[1].reg_comp 
       (.SINIT(SINIT),
        .clk(clk),
        .q(q),
        .register3_q_net(register3_q_net));
endmodule

(* ORIG_REF_NAME = "sysgen_inverter_9a72c429f9" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9
   (inverter_op_net,
    \op_mem_22_20_reg[0]_0 ,
    clk);
  output inverter_op_net;
  input \op_mem_22_20_reg[0]_0 ;
  input clk;

  wire clk;
  wire inverter_op_net;
  wire \op_mem_22_20_reg[0]_0 ;

  FDRE #(
    .INIT(1'b0)) 
    \op_mem_22_20_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\op_mem_22_20_reg[0]_0 ),
        .Q(inverter_op_net),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "sysgen_inverter_9a72c429f9" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_3
   (inverter_op_net,
    \op_mem_22_20_reg[0]_0 ,
    clk);
  output inverter_op_net;
  input \op_mem_22_20_reg[0]_0 ;
  input clk;

  wire clk;
  wire inverter_op_net;
  wire \op_mem_22_20_reg[0]_0 ;

  FDRE #(
    .INIT(1'b0)) 
    \op_mem_22_20_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\op_mem_22_20_reg[0]_0 ),
        .Q(inverter_op_net),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "sysgen_inverter_9a72c429f9" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_4
   (inverter_op_net,
    d,
    clk,
    i_en);
  output inverter_op_net;
  output [0:0]d;
  input clk;
  input [0:0]i_en;

  wire clk;
  wire [0:0]d;
  wire [0:0]i_en;
  wire internal_ip_12_1_bitnot;
  wire inverter_op_net;

  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \op_mem_22_20[0]_i_1__0 
       (.I0(i_en),
        .O(internal_ip_12_1_bitnot));
  FDRE #(
    .INIT(1'b0)) 
    \op_mem_22_20_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(internal_ip_12_1_bitnot),
        .Q(inverter_op_net),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \reg_array[0].srlc32_used.u1_i_1__0 
       (.I0(i_en),
        .I1(inverter_op_net),
        .O(d));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_2
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_11
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_10
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_12
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_3
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_13
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_1
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_14
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_4
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_15
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_5
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_16
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_6
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_17
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_7
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_18
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_8
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_logical_064326dc57" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_19
   (addra,
    i_b);
  output [0:0]addra;
  input [2:0]i_b;

  wire [0:0]addra;
  wire [2:0]i_b;

  LUT3 #(
    .INIT(8'hFE)) 
    xpm_memory_base_inst_i_9
       (.I0(i_b[2]),
        .I1(i_b[1]),
        .I2(i_b[0]),
        .O(addra));
endmodule

(* ORIG_REF_NAME = "sysgen_mux_771dc69294" *) 
module design_p2_Newton_Rhapson_0_0_sysgen_mux_771dc69294
   (i,
    P,
    out1,
    register3_q_net);
  output [32:0]i;
  input [32:0]P;
  input [32:0]out1;
  input register3_q_net;

  wire [32:0]P;
  wire [32:0]i;
  wire [32:0]out1;
  wire register3_q_net;

  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[0].bit_is_0.fdre_comp_i_1 
       (.I0(P[0]),
        .I1(out1[0]),
        .I2(register3_q_net),
        .O(i[0]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[10].bit_is_0.fdre_comp_i_1 
       (.I0(P[10]),
        .I1(out1[10]),
        .I2(register3_q_net),
        .O(i[10]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[11].bit_is_0.fdre_comp_i_1 
       (.I0(P[11]),
        .I1(out1[11]),
        .I2(register3_q_net),
        .O(i[11]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[12].bit_is_0.fdre_comp_i_1 
       (.I0(P[12]),
        .I1(out1[12]),
        .I2(register3_q_net),
        .O(i[12]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[13].bit_is_0.fdre_comp_i_1 
       (.I0(P[13]),
        .I1(out1[13]),
        .I2(register3_q_net),
        .O(i[13]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[14].bit_is_0.fdre_comp_i_1 
       (.I0(P[14]),
        .I1(out1[14]),
        .I2(register3_q_net),
        .O(i[14]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[15].bit_is_0.fdre_comp_i_1 
       (.I0(P[15]),
        .I1(out1[15]),
        .I2(register3_q_net),
        .O(i[15]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[16].bit_is_0.fdre_comp_i_1 
       (.I0(P[16]),
        .I1(out1[16]),
        .I2(register3_q_net),
        .O(i[16]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[17].bit_is_0.fdre_comp_i_1 
       (.I0(P[17]),
        .I1(out1[17]),
        .I2(register3_q_net),
        .O(i[17]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[18].bit_is_0.fdre_comp_i_1 
       (.I0(P[18]),
        .I1(out1[18]),
        .I2(register3_q_net),
        .O(i[18]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[19].bit_is_0.fdre_comp_i_1 
       (.I0(P[19]),
        .I1(out1[19]),
        .I2(register3_q_net),
        .O(i[19]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[1].bit_is_0.fdre_comp_i_1 
       (.I0(P[1]),
        .I1(out1[1]),
        .I2(register3_q_net),
        .O(i[1]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[20].bit_is_0.fdre_comp_i_1 
       (.I0(P[20]),
        .I1(out1[20]),
        .I2(register3_q_net),
        .O(i[20]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[21].bit_is_0.fdre_comp_i_1 
       (.I0(P[21]),
        .I1(out1[21]),
        .I2(register3_q_net),
        .O(i[21]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[22].bit_is_0.fdre_comp_i_1 
       (.I0(P[22]),
        .I1(out1[22]),
        .I2(register3_q_net),
        .O(i[22]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[23].bit_is_0.fdre_comp_i_1 
       (.I0(P[23]),
        .I1(out1[23]),
        .I2(register3_q_net),
        .O(i[23]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[24].bit_is_0.fdre_comp_i_1 
       (.I0(P[24]),
        .I1(out1[24]),
        .I2(register3_q_net),
        .O(i[24]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[25].bit_is_0.fdre_comp_i_1 
       (.I0(P[25]),
        .I1(out1[25]),
        .I2(register3_q_net),
        .O(i[25]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[26].bit_is_0.fdre_comp_i_1 
       (.I0(P[26]),
        .I1(out1[26]),
        .I2(register3_q_net),
        .O(i[26]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[27].bit_is_0.fdre_comp_i_1 
       (.I0(P[27]),
        .I1(out1[27]),
        .I2(register3_q_net),
        .O(i[27]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[28].bit_is_0.fdre_comp_i_1 
       (.I0(P[28]),
        .I1(out1[28]),
        .I2(register3_q_net),
        .O(i[28]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[29].bit_is_0.fdre_comp_i_1 
       (.I0(P[29]),
        .I1(out1[29]),
        .I2(register3_q_net),
        .O(i[29]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[2].bit_is_0.fdre_comp_i_1 
       (.I0(P[2]),
        .I1(out1[2]),
        .I2(register3_q_net),
        .O(i[2]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[30].bit_is_0.fdre_comp_i_1 
       (.I0(P[30]),
        .I1(out1[30]),
        .I2(register3_q_net),
        .O(i[30]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[31].bit_is_0.fdre_comp_i_1 
       (.I0(P[31]),
        .I1(out1[31]),
        .I2(register3_q_net),
        .O(i[31]));
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[32].bit_is_0.fdre_comp_i_1 
       (.I0(P[32]),
        .I1(out1[32]),
        .I2(register3_q_net),
        .O(i[32]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[3].bit_is_0.fdre_comp_i_1 
       (.I0(P[3]),
        .I1(out1[3]),
        .I2(register3_q_net),
        .O(i[3]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[4].bit_is_0.fdre_comp_i_1 
       (.I0(P[4]),
        .I1(out1[4]),
        .I2(register3_q_net),
        .O(i[4]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[5].bit_is_0.fdre_comp_i_1 
       (.I0(P[5]),
        .I1(out1[5]),
        .I2(register3_q_net),
        .O(i[5]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[6].bit_is_0.fdre_comp_i_1 
       (.I0(P[6]),
        .I1(out1[6]),
        .I2(register3_q_net),
        .O(i[6]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[7].bit_is_0.fdre_comp_i_1 
       (.I0(P[7]),
        .I1(out1[7]),
        .I2(register3_q_net),
        .O(i[7]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[8].bit_is_0.fdre_comp_i_1 
       (.I0(P[8]),
        .I1(out1[8]),
        .I2(register3_q_net),
        .O(i[8]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \fd_prim_array[9].bit_is_0.fdre_comp_i_1 
       (.I0(P[9]),
        .I1(out1[9]),
        .I2(register3_q_net),
        .O(i[9]));
endmodule

(* ADDR_WIDTH_A = "11" *) (* ADDR_WIDTH_B = "11" *) (* AUTO_SLEEP_TIME = "0" *) 
(* BYTE_WRITE_WIDTH_A = "33" *) (* BYTE_WRITE_WIDTH_B = "33" *) (* CASCADE_HEIGHT = "0" *) 
(* CLOCKING_MODE = "0" *) (* ECC_BIT_RANGE = "[7:0]" *) (* ECC_MODE = "0" *) 
(* ECC_TYPE = "NONE" *) (* IGNORE_INIT_SYNTH = "0" *) (* MAX_NUM_CHAR = "0" *) 
(* MEMORY_INIT_FILE = "xpm_bc3bbe_vivado.mem" *) (* MEMORY_INIT_PARAM = "" *) (* MEMORY_OPTIMIZATION = "true" *) 
(* MEMORY_PRIMITIVE = "2" *) (* MEMORY_SIZE = "67584" *) (* MEMORY_TYPE = "3" *) 
(* MESSAGE_CONTROL = "0" *) (* NUM_CHAR_LOC = "0" *) (* ORIG_REF_NAME = "xpm_memory_base" *) 
(* P_ECC_MODE = "no_ecc" *) (* P_ENABLE_BYTE_WRITE_A = "0" *) (* P_ENABLE_BYTE_WRITE_B = "0" *) 
(* P_MAX_DEPTH_DATA = "2048" *) (* P_MEMORY_OPT = "yes" *) (* P_MEMORY_PRIMITIVE = "block" *) 
(* P_MIN_WIDTH_DATA = "33" *) (* P_MIN_WIDTH_DATA_A = "33" *) (* P_MIN_WIDTH_DATA_B = "33" *) 
(* P_MIN_WIDTH_DATA_ECC = "33" *) (* P_MIN_WIDTH_DATA_LDW = "4" *) (* P_MIN_WIDTH_DATA_SHFT = "33" *) 
(* P_NUM_COLS_WRITE_A = "1" *) (* P_NUM_COLS_WRITE_B = "1" *) (* P_NUM_ROWS_READ_A = "1" *) 
(* P_NUM_ROWS_READ_B = "1" *) (* P_NUM_ROWS_WRITE_A = "1" *) (* P_NUM_ROWS_WRITE_B = "1" *) 
(* P_SDP_WRITE_MODE = "yes" *) (* P_WIDTH_ADDR_LSB_READ_A = "0" *) (* P_WIDTH_ADDR_LSB_READ_B = "0" *) 
(* P_WIDTH_ADDR_LSB_WRITE_A = "0" *) (* P_WIDTH_ADDR_LSB_WRITE_B = "0" *) (* P_WIDTH_ADDR_READ_A = "11" *) 
(* P_WIDTH_ADDR_READ_B = "11" *) (* P_WIDTH_ADDR_WRITE_A = "11" *) (* P_WIDTH_ADDR_WRITE_B = "11" *) 
(* P_WIDTH_COL_WRITE_A = "33" *) (* P_WIDTH_COL_WRITE_B = "33" *) (* READ_DATA_WIDTH_A = "33" *) 
(* READ_DATA_WIDTH_B = "33" *) (* READ_LATENCY_A = "1" *) (* READ_LATENCY_B = "1" *) 
(* READ_RESET_VALUE_A = "0" *) (* READ_RESET_VALUE_B = "0" *) (* RST_MODE_A = "SYNC" *) 
(* RST_MODE_B = "SYNC" *) (* SIM_ASSERT_CHK = "0" *) (* USE_EMBEDDED_CONSTRAINT = "0" *) 
(* USE_MEM_INIT = "1" *) (* USE_MEM_INIT_MMI = "0" *) (* VERSION = "0" *) 
(* WAKEUP_TIME = "0" *) (* WRITE_DATA_WIDTH_A = "33" *) (* WRITE_DATA_WIDTH_B = "33" *) 
(* WRITE_MODE_A = "1" *) (* WRITE_MODE_B = "1" *) (* WRITE_PROTECT = "1" *) 
(* XPM_MODULE = "TRUE" *) (* keep_hierarchy = "soft" *) (* rsta_loop_iter = "36" *) 
(* rstb_loop_iter = "36" *) 
module design_p2_Newton_Rhapson_0_0_xpm_memory_base
   (sleep,
    clka,
    rsta,
    ena,
    regcea,
    wea,
    addra,
    dina,
    injectsbiterra,
    injectdbiterra,
    douta,
    sbiterra,
    dbiterra,
    clkb,
    rstb,
    enb,
    regceb,
    web,
    addrb,
    dinb,
    injectsbiterrb,
    injectdbiterrb,
    doutb,
    sbiterrb,
    dbiterrb);
  input sleep;
  input clka;
  input rsta;
  input ena;
  input regcea;
  input [0:0]wea;
  input [10:0]addra;
  input [32:0]dina;
  input injectsbiterra;
  input injectdbiterra;
  output [32:0]douta;
  output sbiterra;
  output dbiterra;
  input clkb;
  input rstb;
  input enb;
  input regceb;
  input [0:0]web;
  input [10:0]addrb;
  input [32:0]dinb;
  input injectsbiterrb;
  input injectdbiterrb;
  output [32:0]doutb;
  output sbiterrb;
  output dbiterrb;

  wire \<const0> ;
  wire [10:0]addra;
  wire clka;
  wire [32:0]douta;
  wire sleep;
  wire \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASOUTDBITERR_UNCONNECTED ;
  wire \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASOUTSBITERR_UNCONNECTED ;
  wire \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DBITERR_UNCONNECTED ;
  wire \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_SBITERR_UNCONNECTED ;
  wire [31:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTA_UNCONNECTED ;
  wire [31:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTB_UNCONNECTED ;
  wire [3:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTPA_UNCONNECTED ;
  wire [3:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTPB_UNCONNECTED ;
  wire [31:16]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTADOUT_UNCONNECTED ;
  wire [31:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTBDOUT_UNCONNECTED ;
  wire [3:2]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTPADOUTP_UNCONNECTED ;
  wire [3:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTPBDOUTP_UNCONNECTED ;
  wire [7:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_ECCPARITY_UNCONNECTED ;
  wire [8:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_RDADDRECC_UNCONNECTED ;
  wire \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASOUTDBITERR_UNCONNECTED ;
  wire \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASOUTSBITERR_UNCONNECTED ;
  wire \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DBITERR_UNCONNECTED ;
  wire \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_SBITERR_UNCONNECTED ;
  wire [31:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTA_UNCONNECTED ;
  wire [31:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTB_UNCONNECTED ;
  wire [3:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTPA_UNCONNECTED ;
  wire [3:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTPB_UNCONNECTED ;
  wire [31:15]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTADOUT_UNCONNECTED ;
  wire [31:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTBDOUT_UNCONNECTED ;
  wire [3:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTPADOUTP_UNCONNECTED ;
  wire [3:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTPBDOUTP_UNCONNECTED ;
  wire [7:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_ECCPARITY_UNCONNECTED ;
  wire [8:0]\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_RDADDRECC_UNCONNECTED ;

  assign dbiterra = \<const0> ;
  assign dbiterrb = \<const0> ;
  assign doutb[32] = \<const0> ;
  assign doutb[31] = \<const0> ;
  assign doutb[30] = \<const0> ;
  assign doutb[29] = \<const0> ;
  assign doutb[28] = \<const0> ;
  assign doutb[27] = \<const0> ;
  assign doutb[26] = \<const0> ;
  assign doutb[25] = \<const0> ;
  assign doutb[24] = \<const0> ;
  assign doutb[23] = \<const0> ;
  assign doutb[22] = \<const0> ;
  assign doutb[21] = \<const0> ;
  assign doutb[20] = \<const0> ;
  assign doutb[19] = \<const0> ;
  assign doutb[18] = \<const0> ;
  assign doutb[17] = \<const0> ;
  assign doutb[16] = \<const0> ;
  assign doutb[15] = \<const0> ;
  assign doutb[14] = \<const0> ;
  assign doutb[13] = \<const0> ;
  assign doutb[12] = \<const0> ;
  assign doutb[11] = \<const0> ;
  assign doutb[10] = \<const0> ;
  assign doutb[9] = \<const0> ;
  assign doutb[8] = \<const0> ;
  assign doutb[7] = \<const0> ;
  assign doutb[6] = \<const0> ;
  assign doutb[5] = \<const0> ;
  assign doutb[4] = \<const0> ;
  assign doutb[3] = \<const0> ;
  assign doutb[2] = \<const0> ;
  assign doutb[1] = \<const0> ;
  assign doutb[0] = \<const0> ;
  assign sbiterra = \<const0> ;
  assign sbiterrb = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "0" *) 
  (* \MEM.PORTA.ADDRESS_END  = "2047" *) 
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p2_d16" *) 
  (* \MEM.PORTA.DATA_LSB  = "0" *) 
  (* \MEM.PORTA.DATA_MSB  = "17" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "67584" *) 
  (* RTL_RAM_NAME = "U0/newton_rhapson_struct/reductor_for_x0/rom/xpm_memory_sprom_inst/xpm_memory_base_inst/gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "2047" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "17" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h000000000000000000000000000000000000000000000001FFFFFFFC00BC3000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h03801C0ECA51E38EE4FA03F0E0100000E0701C721F820000E38E000000000000),
    .INIT_01(256'h000E0070031F038218E5194A1C0D1C72DC24DC9FE002E07EFB83FC02FF800000),
    .INIT_02(256'hFB83FB84FB92FB94FBFEFC00FC0EFC10FF6EFF70FF7EFF80FFEEFFF0FFFE0000),
    .INIT_03(256'hE000E002E00CE00EE062E064E06FE070E31BE31DE328E329E380E382E38DE38E),
    .INIT_04(256'h1FEE1FEE1FEE1FEE1FF01FF01FF01FF01FFE1FFE1FFE1FFE2000200020002000),
    .INIT_05(256'h1F701F701F711F711F721F721F721F721F801F801F801F801F821F821F821F82),
    .INIT_06(256'h1C631C631C641C641C651C651C651C651C701C701C701C701C721C721C721C72),
    .INIT_07(256'h1C001C001C001C001C021C021C021C021C0C1C0C1C0C1C0C1C0E1C0E1C0E1C0E),
    .INIT_08(256'h0400040004000400040004000400040004000400040004000400040004000400),
    .INIT_09(256'h03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE),
    .INIT_0A(256'h03F003F003F003F003F003F003F003F003F003F003F003F003F003F003F003F0),
    .INIT_0B(256'h03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE),
    .INIT_0C(256'h038E038E038E038E038E038E038E038E038E038E038E038E038E038E038E038E),
    .INIT_0D(256'h038C038C038C038C038C038C038C038C038D038D038D038D038D038D038D038D),
    .INIT_0E(256'h0382038203820382038203820382038203820382038203820382038203820382),
    .INIT_0F(256'h0380038003800380038003800380038003800380038003800380038003800380),
    .INIT_10(256'h0080008000800080008000800080008000800080008000800080008000800080),
    .INIT_11(256'h0080008000800080008000800080008000800080008000800080008000800080),
    .INIT_12(256'h0080008000800080008000800080008000800080008000800080008000800080),
    .INIT_13(256'h0080008000800080008000800080008000800080008000800080008000800080),
    .INIT_14(256'h007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E),
    .INIT_15(256'h007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E),
    .INIT_16(256'h007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E),
    .INIT_17(256'h007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E),
    .INIT_18(256'h0072007200720072007200720072007200720072007200720072007200720072),
    .INIT_19(256'h0072007200720072007200720072007200720072007200720072007200720072),
    .INIT_1A(256'h0072007200720072007200720072007200720072007200720072007200720072),
    .INIT_1B(256'h0072007200720072007200720072007200720072007200720072007200720072),
    .INIT_1C(256'h0070007000700070007000700070007000700070007000700070007000700070),
    .INIT_1D(256'h0070007000700070007000700070007000700070007000700070007000700070),
    .INIT_1E(256'h0070007000700070007000700070007000700070007000700070007000700070),
    .INIT_1F(256'h0070007000700070007000700070007000700070007000700070007000700070),
    .INIT_20(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_21(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_22(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_23(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_24(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_25(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_26(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_27(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_28(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_29(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_2A(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_2B(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_2C(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_2D(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_2E(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_2F(256'h0010001000100010001000100010001000100010001000100010001000100010),
    .INIT_30(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_31(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_32(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_33(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_34(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_35(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_36(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_37(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_38(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_39(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_3A(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_3B(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_3C(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_3D(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_3E(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_3F(256'h000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E),
    .INIT_40(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_41(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_42(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_43(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_44(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_45(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_46(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_47(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_48(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_49(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_4A(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_4B(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_4C(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_4D(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_4E(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_4F(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_50(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_51(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_52(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_53(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_54(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_55(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_56(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_57(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_58(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_59(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_5A(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_5B(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_5C(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_5D(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_5E(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_5F(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_60(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_61(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_62(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_63(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_64(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_65(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_66(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_67(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_68(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_69(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_6A(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_6B(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_6C(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_6D(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_6E(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_6F(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_70(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_71(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_72(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_73(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_74(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_75(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_76(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_77(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_78(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_79(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_7A(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_7B(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_7C(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_7D(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_7E(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_7F(256'h0002000200020002000200020002000200020002000200020002000200020002),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0 
       (.ADDRARDADDR({addra,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTA_UNCONNECTED [31:0]),
        .CASDOUTB(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTB_UNCONNECTED [31:0]),
        .CASDOUTPA(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTPA_UNCONNECTED [3:0]),
        .CASDOUTPB(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTPB_UNCONNECTED [3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASOUTDBITERR_UNCONNECTED ),
        .CASOUTSBITERR(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASOUTSBITERR_UNCONNECTED ),
        .CLKARDCLK(clka),
        .CLKBWRCLK(1'b0),
        .DBITERR(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DBITERR_UNCONNECTED ),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b1,1'b1}),
        .DINPBDINP({1'b1,1'b1,1'b1,1'b1}),
        .DOUTADOUT({\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTADOUT_UNCONNECTED [31:16],douta[15:0]}),
        .DOUTBDOUT(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTBDOUT_UNCONNECTED [31:0]),
        .DOUTPADOUTP({\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTPADOUTP_UNCONNECTED [3:2],douta[17:16]}),
        .DOUTPBDOUTP(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTPBDOUTP_UNCONNECTED [3:0]),
        .ECCPARITY(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_ECCPARITY_UNCONNECTED [7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_RDADDRECC_UNCONNECTED [8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_SBITERR_UNCONNECTED ),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0,1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* \MEM.PORTA.ADDRESS_BEGIN  = "0" *) 
  (* \MEM.PORTA.ADDRESS_END  = "2047" *) 
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d15" *) 
  (* \MEM.PORTA.DATA_LSB  = "18" *) 
  (* \MEM.PORTA.DATA_MSB  = "32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "67584" *) 
  (* RTL_RAM_NAME = "U0/newton_rhapson_struct/reductor_for_x0/rom/xpm_memory_sprom_inst/xpm_memory_base_inst/gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "2047" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "32" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h000E000E000E000E000F000F000F001000700071007E0080038E040020000000),
    .INIT_01(256'h0001000100010001000100010001000100010001000100010001000100010002),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1 
       (.ADDRARDADDR({addra,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTA_UNCONNECTED [31:0]),
        .CASDOUTB(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTB_UNCONNECTED [31:0]),
        .CASDOUTPA(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTPA_UNCONNECTED [3:0]),
        .CASDOUTPB(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTPB_UNCONNECTED [3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASOUTDBITERR_UNCONNECTED ),
        .CASOUTSBITERR(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASOUTSBITERR_UNCONNECTED ),
        .CLKARDCLK(clka),
        .CLKBWRCLK(1'b0),
        .DBITERR(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DBITERR_UNCONNECTED ),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1,1'b1,1'b1}),
        .DOUTADOUT({\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTADOUT_UNCONNECTED [31:15],douta[32:18]}),
        .DOUTBDOUT(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTBDOUT_UNCONNECTED [31:0]),
        .DOUTPADOUTP(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTPADOUTP_UNCONNECTED [3:0]),
        .DOUTPBDOUTP(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTPBDOUTP_UNCONNECTED [3:0]),
        .ECCPARITY(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_ECCPARITY_UNCONNECTED [7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_RDADDRECC_UNCONNECTED [8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(\NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_SBITERR_UNCONNECTED ),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0,1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
endmodule

(* ORIG_REF_NAME = "xpm_memory_sprom" *) 
module design_p2_Newton_Rhapson_0_0_xpm_memory_sprom
   (out1,
    clk,
    addra,
    i_b);
  output [32:0]out1;
  input clk;
  input [9:0]addra;
  input [1:0]i_b;

  wire [9:0]addra;
  wire clk;
  wire [1:0]i_b;
  wire logical11_y_net;
  wire [32:0]out1;
  wire NLW_xpm_memory_base_inst_dbiterra_UNCONNECTED;
  wire NLW_xpm_memory_base_inst_dbiterrb_UNCONNECTED;
  wire NLW_xpm_memory_base_inst_sbiterra_UNCONNECTED;
  wire NLW_xpm_memory_base_inst_sbiterrb_UNCONNECTED;
  wire [32:0]NLW_xpm_memory_base_inst_doutb_UNCONNECTED;

  (* ADDR_WIDTH_A = "11" *) 
  (* ADDR_WIDTH_B = "11" *) 
  (* AUTO_SLEEP_TIME = "0" *) 
  (* BYTE_WRITE_WIDTH_A = "33" *) 
  (* BYTE_WRITE_WIDTH_B = "33" *) 
  (* CASCADE_HEIGHT = "0" *) 
  (* CLOCKING_MODE = "0" *) 
  (* ECC_BIT_RANGE = "[7:0]" *) 
  (* ECC_MODE = "0" *) 
  (* ECC_TYPE = "NONE" *) 
  (* IGNORE_INIT_SYNTH = "0" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* MAX_NUM_CHAR = "0" *) 
  (* \MEM.ADDRESS_SPACE  *) 
  (* \MEM.ADDRESS_SPACE_BEGIN  = "0" *) 
  (* \MEM.ADDRESS_SPACE_DATA_LSB  = "0" *) 
  (* \MEM.ADDRESS_SPACE_DATA_MSB  = "32" *) 
  (* \MEM.ADDRESS_SPACE_END  = "2047" *) 
  (* \MEM.CORE_MEMORY_WIDTH  = "33" *) 
  (* MEMORY_INIT_FILE = "xpm_bc3bbe_vivado.mem" *) 
  (* MEMORY_INIT_PARAM = "" *) 
  (* MEMORY_OPTIMIZATION = "true" *) 
  (* MEMORY_PRIMITIVE = "2" *) 
  (* MEMORY_SIZE = "67584" *) 
  (* MEMORY_TYPE = "3" *) 
  (* MESSAGE_CONTROL = "0" *) 
  (* NUM_CHAR_LOC = "0" *) 
  (* P_ECC_MODE = "no_ecc" *) 
  (* P_ENABLE_BYTE_WRITE_A = "0" *) 
  (* P_ENABLE_BYTE_WRITE_B = "0" *) 
  (* P_MAX_DEPTH_DATA = "2048" *) 
  (* P_MEMORY_OPT = "yes" *) 
  (* P_MEMORY_PRIMITIVE = "block" *) 
  (* P_MIN_WIDTH_DATA = "33" *) 
  (* P_MIN_WIDTH_DATA_A = "33" *) 
  (* P_MIN_WIDTH_DATA_B = "33" *) 
  (* P_MIN_WIDTH_DATA_ECC = "33" *) 
  (* P_MIN_WIDTH_DATA_LDW = "4" *) 
  (* P_MIN_WIDTH_DATA_SHFT = "33" *) 
  (* P_NUM_COLS_WRITE_A = "1" *) 
  (* P_NUM_COLS_WRITE_B = "1" *) 
  (* P_NUM_ROWS_READ_A = "1" *) 
  (* P_NUM_ROWS_READ_B = "1" *) 
  (* P_NUM_ROWS_WRITE_A = "1" *) 
  (* P_NUM_ROWS_WRITE_B = "1" *) 
  (* P_SDP_WRITE_MODE = "yes" *) 
  (* P_WIDTH_ADDR_LSB_READ_A = "0" *) 
  (* P_WIDTH_ADDR_LSB_READ_B = "0" *) 
  (* P_WIDTH_ADDR_LSB_WRITE_A = "0" *) 
  (* P_WIDTH_ADDR_LSB_WRITE_B = "0" *) 
  (* P_WIDTH_ADDR_READ_A = "11" *) 
  (* P_WIDTH_ADDR_READ_B = "11" *) 
  (* P_WIDTH_ADDR_WRITE_A = "11" *) 
  (* P_WIDTH_ADDR_WRITE_B = "11" *) 
  (* P_WIDTH_COL_WRITE_A = "33" *) 
  (* P_WIDTH_COL_WRITE_B = "33" *) 
  (* READ_DATA_WIDTH_A = "33" *) 
  (* READ_DATA_WIDTH_B = "33" *) 
  (* READ_LATENCY_A = "1" *) 
  (* READ_LATENCY_B = "1" *) 
  (* READ_RESET_VALUE_A = "0" *) 
  (* READ_RESET_VALUE_B = "0" *) 
  (* RST_MODE_A = "SYNC" *) 
  (* RST_MODE_B = "SYNC" *) 
  (* SIM_ASSERT_CHK = "0" *) 
  (* USE_EMBEDDED_CONSTRAINT = "0" *) 
  (* USE_MEM_INIT = "1" *) 
  (* USE_MEM_INIT_MMI = "0" *) 
  (* VERSION = "0" *) 
  (* WAKEUP_TIME = "0" *) 
  (* WRITE_DATA_WIDTH_A = "33" *) 
  (* WRITE_DATA_WIDTH_B = "33" *) 
  (* WRITE_MODE_A = "1" *) 
  (* WRITE_MODE_B = "1" *) 
  (* WRITE_PROTECT = "1" *) 
  (* XPM_MODULE = "TRUE" *) 
  (* rsta_loop_iter = "36" *) 
  (* rstb_loop_iter = "36" *) 
  design_p2_Newton_Rhapson_0_0_xpm_memory_base xpm_memory_base_inst
       (.addra({addra,logical11_y_net}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clk),
        .clkb(1'b0),
        .dbiterra(NLW_xpm_memory_base_inst_dbiterra_UNCONNECTED),
        .dbiterrb(NLW_xpm_memory_base_inst_dbiterrb_UNCONNECTED),
        .dina({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(out1),
        .doutb(NLW_xpm_memory_base_inst_doutb_UNCONNECTED[32:0]),
        .ena(1'b1),
        .enb(1'b0),
        .injectdbiterra(1'b0),
        .injectdbiterrb(1'b0),
        .injectsbiterra(1'b0),
        .injectsbiterrb(1'b0),
        .regcea(1'b1),
        .regceb(1'b0),
        .rsta(1'b0),
        .rstb(1'b0),
        .sbiterra(NLW_xpm_memory_base_inst_sbiterra_UNCONNECTED),
        .sbiterrb(NLW_xpm_memory_base_inst_sbiterrb_UNCONNECTED),
        .sleep(1'b0),
        .wea(1'b0),
        .web(1'b0));
  LUT2 #(
    .INIT(4'hE)) 
    xpm_memory_base_inst_i_11
       (.I0(i_b[1]),
        .I1(i_b[0]),
        .O(logical11_y_net));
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
VkInVhkgvSrQiOZLw5dPSNko6kB9o9BhIOkKLO5odDHK3hU+IL6fNhzEj9V3+0mDXgSjDmeXC4MQ
yYQKIpvhYTdnan6giVKrYSjXmvwSAtTfg7RBtwL+cMxY+HTFruAIaxplquoL8EZw9G14A46XbKJK
BpafUoqUX8tZMGNczXmi98IQrZxI6Tm7BNXIC26zxV542plQeCd/oblfJej8SaOqrGNpKDDA4ncA
ZkEQf/iOCSzWVOWXN/5Uqcnoo1XkiCDvemaHU75SIJ6jn03qASSHQTdPj1rJzGbeCiCOsfl5f8r4
E8rFvapsGZcvpbvvXeG1alXybTNQJ93sGTt7Kw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
y4+pjk0DGRfQ7KhrOfZD2FgqTgU7ChP2wtbQi0iMwEUEtPJSrzdxzO6cCeDsPfq5k5D8KucHMVga
lCaMRhUKbdkPcx90EhlsXwsE4VmABnetCdEU1+Q0AvGcpKunkAB5pOuIK9y/krV7WiUp18C9tcsz
rPKZgPccvaTM0eCLpZBMsAh4zg1y9Pr3fNAfhBjpHgSxJ8iABVscPfZ75c93P81qPIyfgs8Xv5M6
qDDwMy0zFGvV0mVSG2KU6bgro1+yBxr+Y6DeKjzR4FFKJL3hbRPIFNxekgk7w0BP6pS7n7eE4hVu
LSuxuYPhLBxmrCsYIGW7aywx3BFLpDBw2a4/8A==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 178496)
`pragma protect data_block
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
AFLGBNZv+ZQwhBoKRj8ZCCFywsHl6TAA++FvAvc=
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
