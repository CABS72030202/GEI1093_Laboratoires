// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov  2 15:23:29 2026
// Host        : Portable_Yohan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_p2_Newton_Rhapson_0_0_stub.v
// Design      : design_p2_Newton_Rhapson_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu1cg-sbva484-1-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "newton_rhapson,Vivado 2022.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(i_a, i_b, i_en, nbite, clk, gateway_out)
/* synthesis syn_black_box black_box_pad_pin="i_a[31:0],i_b[31:0],i_en[0:0],nbite[7:0],clk,gateway_out[32:0]" */;
  input [31:0]i_a;
  input [31:0]i_b;
  input [0:0]i_en;
  input [7:0]nbite;
  input clk;
  output [32:0]gateway_out;
endmodule
