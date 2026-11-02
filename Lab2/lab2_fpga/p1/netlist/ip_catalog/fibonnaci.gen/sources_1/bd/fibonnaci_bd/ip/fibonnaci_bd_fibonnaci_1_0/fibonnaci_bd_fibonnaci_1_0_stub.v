// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Mon Nov  2 13:57:00 2026
// Host        : LIUL2482X136308 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/lefebvyo/Desktop/TempsReel/netlist/ip_catalog/fibonnaci.gen/sources_1/bd/fibonnaci_bd/ip/fibonnaci_bd_fibonnaci_1_0/fibonnaci_bd_fibonnaci_1_0_stub.v
// Design      : fibonnaci_bd_fibonnaci_1_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu1cg-sbva484-1-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "fibonnaci,Vivado 2022.2" *)
module fibonnaci_bd_fibonnaci_1_0(n, en, clk, fibonnaci_output)
/* synthesis syn_black_box black_box_pad_pin="n[7:0],en[0:0],clk,fibonnaci_output[47:0]" */;
  input [7:0]n;
  input [0:0]en;
  input clk;
  output [47:0]fibonnaci_output;
endmodule
