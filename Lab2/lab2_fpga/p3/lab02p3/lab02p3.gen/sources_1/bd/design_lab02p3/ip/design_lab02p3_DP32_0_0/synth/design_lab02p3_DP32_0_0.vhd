-- (c) Copyright 1995-2026 Xilinx, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of Xilinx, Inc. and is protected under U.S. and
-- international copyright and other intellectual property
-- laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- Xilinx, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) Xilinx shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or Xilinx had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- Xilinx products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of Xilinx products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.

-- IP VLNV: User_Company:VMC:DP32:1.0
-- IP Revision: 424533778

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

LIBRARY xil_defaultlib;
USE xil_defaultlib.dp32;

ENTITY design_lab02p3_DP32_0_0 IS
  PORT (
    en_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    in_x : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    rst_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    clk : IN STD_LOGIC;
    o_x1 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x10 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x11 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x12 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x13 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x14 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x15 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x16 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x2 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x3 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x4 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x5 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x6 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x7 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x8 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    o_x9 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0)
  );
END design_lab02p3_DP32_0_0;

ARCHITECTURE design_lab02p3_DP32_0_0_arch OF design_lab02p3_DP32_0_0 IS
  ATTRIBUTE DowngradeIPIdentifiedWarnings : STRING;
  ATTRIBUTE DowngradeIPIdentifiedWarnings OF design_lab02p3_DP32_0_0_arch: ARCHITECTURE IS "yes";
  COMPONENT dp32 IS
    PORT (
      en_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
      in_x : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
      rst_in : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
      clk : IN STD_LOGIC;
      o_x1 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x10 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x11 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x12 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x13 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x14 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x15 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x16 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x2 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x3 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x4 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x5 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x6 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x7 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x8 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
      o_x9 : OUT STD_LOGIC_VECTOR(35 DOWNTO 0)
    );
  END COMPONENT dp32;
  ATTRIBUTE X_CORE_INFO : STRING;
  ATTRIBUTE X_CORE_INFO OF design_lab02p3_DP32_0_0_arch: ARCHITECTURE IS "dp32,Vivado 2022.2";
  ATTRIBUTE CHECK_LICENSE_TYPE : STRING;
  ATTRIBUTE CHECK_LICENSE_TYPE OF design_lab02p3_DP32_0_0_arch : ARCHITECTURE IS "design_lab02p3_DP32_0_0,dp32,{}";
  ATTRIBUTE IP_DEFINITION_SOURCE : STRING;
  ATTRIBUTE IP_DEFINITION_SOURCE OF design_lab02p3_DP32_0_0_arch: ARCHITECTURE IS "sysgen";
  ATTRIBUTE X_INTERFACE_INFO : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER OF clk: SIGNAL IS "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_lab02p3_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF clk: SIGNAL IS "xilinx.com:signal:clock:1.0 clk CLK";
  ATTRIBUTE X_INTERFACE_PARAMETER OF en_in: SIGNAL IS "XIL_INTERFACENAME en_in, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF en_in: SIGNAL IS "xilinx.com:signal:data:1.0 en_in DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF in_x: SIGNAL IS "XIL_INTERFACENAME in_x, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} v" & 
"alue 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF in_x: SIGNAL IS "xilinx.com:signal:data:1.0 in_x DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x1: SIGNAL IS "XIL_INTERFACENAME o_x1, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x1: SIGNAL IS "xilinx.com:signal:data:1.0 o_x1 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x10: SIGNAL IS "XIL_INTERFACENAME o_x10, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}}" & 
" value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x10: SIGNAL IS "xilinx.com:signal:data:1.0 o_x10 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x11: SIGNAL IS "XIL_INTERFACENAME o_x11, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}}" & 
" value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x11: SIGNAL IS "xilinx.com:signal:data:1.0 o_x11 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x12: SIGNAL IS "XIL_INTERFACENAME o_x12, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}}" & 
" value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x12: SIGNAL IS "xilinx.com:signal:data:1.0 o_x12 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x13: SIGNAL IS "XIL_INTERFACENAME o_x13, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}}" & 
" value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x13: SIGNAL IS "xilinx.com:signal:data:1.0 o_x13 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x14: SIGNAL IS "XIL_INTERFACENAME o_x14, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}}" & 
" value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x14: SIGNAL IS "xilinx.com:signal:data:1.0 o_x14 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x15: SIGNAL IS "XIL_INTERFACENAME o_x15, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}}" & 
" value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x15: SIGNAL IS "xilinx.com:signal:data:1.0 o_x15 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x16: SIGNAL IS "XIL_INTERFACENAME o_x16, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}}" & 
" value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x16: SIGNAL IS "xilinx.com:signal:data:1.0 o_x16 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x2: SIGNAL IS "XIL_INTERFACENAME o_x2, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x2: SIGNAL IS "xilinx.com:signal:data:1.0 o_x2 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x3: SIGNAL IS "XIL_INTERFACENAME o_x3, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x3: SIGNAL IS "xilinx.com:signal:data:1.0 o_x3 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x4: SIGNAL IS "XIL_INTERFACENAME o_x4, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x4: SIGNAL IS "xilinx.com:signal:data:1.0 o_x4 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x5: SIGNAL IS "XIL_INTERFACENAME o_x5, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x5: SIGNAL IS "xilinx.com:signal:data:1.0 o_x5 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x6: SIGNAL IS "XIL_INTERFACENAME o_x6, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x6: SIGNAL IS "xilinx.com:signal:data:1.0 o_x6 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x7: SIGNAL IS "XIL_INTERFACENAME o_x7, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x7: SIGNAL IS "xilinx.com:signal:data:1.0 o_x7 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x8: SIGNAL IS "XIL_INTERFACENAME o_x8, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x8: SIGNAL IS "xilinx.com:signal:data:1.0 o_x8 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF o_x9: SIGNAL IS "XIL_INTERFACENAME o_x9, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 36} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} " & 
"value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF o_x9: SIGNAL IS "xilinx.com:signal:data:1.0 o_x9 DATA";
  ATTRIBUTE X_INTERFACE_PARAMETER OF rst_in: SIGNAL IS "XIL_INTERFACENAME rst_in, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}}" & 
" value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
  ATTRIBUTE X_INTERFACE_INFO OF rst_in: SIGNAL IS "xilinx.com:signal:data:1.0 rst_in DATA";
BEGIN
  U0 : dp32
    PORT MAP (
      en_in => en_in,
      in_x => in_x,
      rst_in => rst_in,
      clk => clk,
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
END design_lab02p3_DP32_0_0_arch;
