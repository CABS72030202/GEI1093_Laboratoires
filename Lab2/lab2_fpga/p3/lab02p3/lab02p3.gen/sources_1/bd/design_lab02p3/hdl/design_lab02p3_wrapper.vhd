--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
--Date        : Mon Nov  2 15:44:02 2026
--Host        : Portable_Yohan running 64-bit major release  (build 9200)
--Command     : generate_target design_lab02p3_wrapper.bd
--Design      : design_lab02p3_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_lab02p3_wrapper is
end design_lab02p3_wrapper;

architecture STRUCTURE of design_lab02p3_wrapper is
  component design_lab02p3 is
  end component design_lab02p3;
begin
design_lab02p3_i: component design_lab02p3
 ;
end STRUCTURE;
