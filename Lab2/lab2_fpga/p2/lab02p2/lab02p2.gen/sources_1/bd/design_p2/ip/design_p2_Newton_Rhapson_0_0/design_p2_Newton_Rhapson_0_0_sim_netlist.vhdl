-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Mon Nov  2 15:23:32 2026
-- Host        : Portable_Yohan running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/yoyol/lab02p2/lab02p2.gen/sources_1/bd/design_p2/ip/design_p2_Newton_Rhapson_0_0/design_p2_Newton_Rhapson_0_0_sim_netlist.vhdl
-- Design      : design_p2_Newton_Rhapson_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu1cg-sbva484-1-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1\ is
  port (
    o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    logical_y_net : in STD_LOGIC;
    i : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1\ : entity is "single_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1\ is
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[10].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[10].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[11].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[11].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[12].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[12].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[13].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[13].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[14].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[14].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[15].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[15].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[16].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[16].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[17].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[17].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[18].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[18].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[19].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[19].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[1].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[1].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[20].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[20].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[21].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[21].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[22].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[22].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[23].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[23].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[24].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[24].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[25].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[25].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[26].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[26].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[27].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[27].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[28].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[28].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[29].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[29].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[2].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[2].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[30].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[30].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[31].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[31].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[3].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[3].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[4].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[4].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[5].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[5].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[6].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[6].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[7].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[7].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[8].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[8].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[9].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[9].bit_is_0.fdre_comp\ : label is "TRUE";
begin
\fd_prim_array[0].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(0),
      Q => o(0),
      R => '0'
    );
\fd_prim_array[10].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(10),
      Q => o(10),
      R => '0'
    );
\fd_prim_array[11].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(11),
      Q => o(11),
      R => '0'
    );
\fd_prim_array[12].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(12),
      Q => o(12),
      R => '0'
    );
\fd_prim_array[13].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(13),
      Q => o(13),
      R => '0'
    );
\fd_prim_array[14].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(14),
      Q => o(14),
      R => '0'
    );
\fd_prim_array[15].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(15),
      Q => o(15),
      R => '0'
    );
\fd_prim_array[16].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(16),
      Q => o(16),
      R => '0'
    );
\fd_prim_array[17].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(17),
      Q => o(17),
      R => '0'
    );
\fd_prim_array[18].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(18),
      Q => o(18),
      R => '0'
    );
\fd_prim_array[19].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(19),
      Q => o(19),
      R => '0'
    );
\fd_prim_array[1].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(1),
      Q => o(1),
      R => '0'
    );
\fd_prim_array[20].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(20),
      Q => o(20),
      R => '0'
    );
\fd_prim_array[21].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(21),
      Q => o(21),
      R => '0'
    );
\fd_prim_array[22].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(22),
      Q => o(22),
      R => '0'
    );
\fd_prim_array[23].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(23),
      Q => o(23),
      R => '0'
    );
\fd_prim_array[24].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(24),
      Q => o(24),
      R => '0'
    );
\fd_prim_array[25].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(25),
      Q => o(25),
      R => '0'
    );
\fd_prim_array[26].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(26),
      Q => o(26),
      R => '0'
    );
\fd_prim_array[27].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(27),
      Q => o(27),
      R => '0'
    );
\fd_prim_array[28].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(28),
      Q => o(28),
      R => '0'
    );
\fd_prim_array[29].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(29),
      Q => o(29),
      R => '0'
    );
\fd_prim_array[2].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(2),
      Q => o(2),
      R => '0'
    );
\fd_prim_array[30].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(30),
      Q => o(30),
      R => '0'
    );
\fd_prim_array[31].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(31),
      Q => o(31),
      R => '0'
    );
\fd_prim_array[3].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(3),
      Q => o(3),
      R => '0'
    );
\fd_prim_array[4].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(4),
      Q => o(4),
      R => '0'
    );
\fd_prim_array[5].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(5),
      Q => o(5),
      R => '0'
    );
\fd_prim_array[6].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(6),
      Q => o(6),
      R => '0'
    );
\fd_prim_array[7].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(7),
      Q => o(7),
      R => '0'
    );
\fd_prim_array[8].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(8),
      Q => o(8),
      R => '0'
    );
\fd_prim_array[9].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(9),
      Q => o(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_10\ is
  port (
    o : out STD_LOGIC_VECTOR ( 32 downto 0 );
    logical_y_net : in STD_LOGIC;
    i : in STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_10\ : entity is "single_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_10\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_10\ is
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[10].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[10].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[11].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[11].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[12].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[12].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[13].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[13].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[14].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[14].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[15].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[15].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[16].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[16].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[17].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[17].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[18].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[18].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[19].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[19].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[1].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[1].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[20].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[20].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[21].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[21].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[22].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[22].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[23].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[23].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[24].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[24].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[25].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[25].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[26].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[26].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[27].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[27].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[28].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[28].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[29].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[29].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[2].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[2].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[30].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[30].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[31].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[31].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[32].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[32].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[3].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[3].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[4].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[4].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[5].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[5].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[6].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[6].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[7].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[7].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[8].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[8].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[9].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[9].bit_is_0.fdre_comp\ : label is "TRUE";
begin
\fd_prim_array[0].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(0),
      Q => o(0),
      R => '0'
    );
\fd_prim_array[10].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(10),
      Q => o(10),
      R => '0'
    );
\fd_prim_array[11].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(11),
      Q => o(11),
      R => '0'
    );
\fd_prim_array[12].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(12),
      Q => o(12),
      R => '0'
    );
\fd_prim_array[13].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(13),
      Q => o(13),
      R => '0'
    );
\fd_prim_array[14].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(14),
      Q => o(14),
      R => '0'
    );
\fd_prim_array[15].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(15),
      Q => o(15),
      R => '0'
    );
\fd_prim_array[16].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(16),
      Q => o(16),
      R => '0'
    );
\fd_prim_array[17].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(17),
      Q => o(17),
      R => '0'
    );
\fd_prim_array[18].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(18),
      Q => o(18),
      R => '0'
    );
\fd_prim_array[19].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(19),
      Q => o(19),
      R => '0'
    );
\fd_prim_array[1].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(1),
      Q => o(1),
      R => '0'
    );
\fd_prim_array[20].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(20),
      Q => o(20),
      R => '0'
    );
\fd_prim_array[21].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(21),
      Q => o(21),
      R => '0'
    );
\fd_prim_array[22].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(22),
      Q => o(22),
      R => '0'
    );
\fd_prim_array[23].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(23),
      Q => o(23),
      R => '0'
    );
\fd_prim_array[24].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(24),
      Q => o(24),
      R => '0'
    );
\fd_prim_array[25].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(25),
      Q => o(25),
      R => '0'
    );
\fd_prim_array[26].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(26),
      Q => o(26),
      R => '0'
    );
\fd_prim_array[27].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(27),
      Q => o(27),
      R => '0'
    );
\fd_prim_array[28].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(28),
      Q => o(28),
      R => '0'
    );
\fd_prim_array[29].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(29),
      Q => o(29),
      R => '0'
    );
\fd_prim_array[2].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(2),
      Q => o(2),
      R => '0'
    );
\fd_prim_array[30].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(30),
      Q => o(30),
      R => '0'
    );
\fd_prim_array[31].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(31),
      Q => o(31),
      R => '0'
    );
\fd_prim_array[32].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(32),
      Q => o(32),
      R => '0'
    );
\fd_prim_array[3].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(3),
      Q => o(3),
      R => '0'
    );
\fd_prim_array[4].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(4),
      Q => o(4),
      R => '0'
    );
\fd_prim_array[5].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(5),
      Q => o(5),
      R => '0'
    );
\fd_prim_array[6].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(6),
      Q => o(6),
      R => '0'
    );
\fd_prim_array[7].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(7),
      Q => o(7),
      R => '0'
    );
\fd_prim_array[8].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(8),
      Q => o(8),
      R => '0'
    );
\fd_prim_array[9].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => logical_y_net,
      D => i(9),
      Q => o(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_6\ is
  port (
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 );
    ce : in STD_LOGIC;
    i : in STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_6\ : entity is "single_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_6\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_6\ is
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[10].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[10].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[11].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[11].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[12].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[12].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[13].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[13].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[14].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[14].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[15].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[15].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[16].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[16].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[17].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[17].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[18].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[18].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[19].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[19].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[1].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[1].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[20].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[20].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[21].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[21].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[22].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[22].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[23].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[23].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[24].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[24].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[25].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[25].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[26].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[26].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[27].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[27].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[28].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[28].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[29].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[29].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[2].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[2].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[30].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[30].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[31].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[31].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[32].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[32].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[3].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[3].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[4].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[4].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[5].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[5].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[6].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[6].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[7].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[7].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[8].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[8].bit_is_0.fdre_comp\ : label is "TRUE";
  attribute fpga_dont_touch of \fd_prim_array[9].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box of \fd_prim_array[9].bit_is_0.fdre_comp\ : label is "TRUE";
begin
\fd_prim_array[0].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(0),
      Q => gateway_out(0),
      R => '0'
    );
\fd_prim_array[10].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(10),
      Q => gateway_out(10),
      R => '0'
    );
\fd_prim_array[11].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(11),
      Q => gateway_out(11),
      R => '0'
    );
\fd_prim_array[12].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(12),
      Q => gateway_out(12),
      R => '0'
    );
\fd_prim_array[13].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(13),
      Q => gateway_out(13),
      R => '0'
    );
\fd_prim_array[14].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(14),
      Q => gateway_out(14),
      R => '0'
    );
\fd_prim_array[15].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(15),
      Q => gateway_out(15),
      R => '0'
    );
\fd_prim_array[16].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(16),
      Q => gateway_out(16),
      R => '0'
    );
\fd_prim_array[17].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(17),
      Q => gateway_out(17),
      R => '0'
    );
\fd_prim_array[18].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(18),
      Q => gateway_out(18),
      R => '0'
    );
\fd_prim_array[19].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(19),
      Q => gateway_out(19),
      R => '0'
    );
\fd_prim_array[1].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(1),
      Q => gateway_out(1),
      R => '0'
    );
\fd_prim_array[20].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(20),
      Q => gateway_out(20),
      R => '0'
    );
\fd_prim_array[21].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(21),
      Q => gateway_out(21),
      R => '0'
    );
\fd_prim_array[22].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(22),
      Q => gateway_out(22),
      R => '0'
    );
\fd_prim_array[23].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(23),
      Q => gateway_out(23),
      R => '0'
    );
\fd_prim_array[24].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(24),
      Q => gateway_out(24),
      R => '0'
    );
\fd_prim_array[25].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(25),
      Q => gateway_out(25),
      R => '0'
    );
\fd_prim_array[26].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(26),
      Q => gateway_out(26),
      R => '0'
    );
\fd_prim_array[27].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(27),
      Q => gateway_out(27),
      R => '0'
    );
\fd_prim_array[28].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(28),
      Q => gateway_out(28),
      R => '0'
    );
\fd_prim_array[29].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(29),
      Q => gateway_out(29),
      R => '0'
    );
\fd_prim_array[2].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(2),
      Q => gateway_out(2),
      R => '0'
    );
\fd_prim_array[30].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(30),
      Q => gateway_out(30),
      R => '0'
    );
\fd_prim_array[31].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(31),
      Q => gateway_out(31),
      R => '0'
    );
\fd_prim_array[32].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(32),
      Q => gateway_out(32),
      R => '0'
    );
\fd_prim_array[3].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(3),
      Q => gateway_out(3),
      R => '0'
    );
\fd_prim_array[4].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(4),
      Q => gateway_out(4),
      R => '0'
    );
\fd_prim_array[5].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(5),
      Q => gateway_out(5),
      R => '0'
    );
\fd_prim_array[6].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(6),
      Q => gateway_out(6),
      R => '0'
    );
\fd_prim_array[7].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(7),
      Q => gateway_out(7),
      R => '0'
    );
\fd_prim_array[8].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(8),
      Q => gateway_out(8),
      R => '0'
    );
\fd_prim_array[9].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => ce,
      D => i(9),
      Q => gateway_out(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3\ is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    d : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3\ : entity is "single_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3\ is
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "TRUE";
begin
\fd_prim_array[0].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => d(0),
      D => '1',
      Q => CE,
      R => SINIT
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3_8\ is
  port (
    register3_q_net : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    q : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3_8\ : entity is "single_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3_8\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3_8\ is
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \fd_prim_array[0].bit_is_0.fdre_comp\ : label is "TRUE";
begin
\fd_prim_array[0].bit_is_0.fdre_comp\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => q(0),
      D => '1',
      Q => register3_q_net,
      R => SINIT
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_srlc33e is
  port (
    q : out STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_srlc33e : entity is "srlc33e";
end design_p2_Newton_Rhapson_0_0_srlc33e;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_srlc33e is
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \reg_array[0].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[0].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \reg_array[0].fde_used.u2\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \reg_array[0].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[10].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[10].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[10].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[10].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[11].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[11].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[11].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[11].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[12].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[12].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[12].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[12].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[13].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[13].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[13].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[13].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[14].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[14].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[14].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[14].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[15].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[15].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[15].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[15].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[16].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[16].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[16].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[16].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[17].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[17].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[17].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[17].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[18].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[18].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[18].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[18].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[19].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[19].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[19].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[19].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[1].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[1].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[1].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[1].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[20].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[20].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[20].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[20].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[21].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[21].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[21].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[21].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[22].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[22].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[22].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[22].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[23].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[23].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[23].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[23].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[24].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[24].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[24].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[24].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[25].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[25].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[25].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[25].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[26].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[26].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[26].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[26].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[27].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[27].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[27].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[27].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[28].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[28].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[28].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[28].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[29].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[29].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[29].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[29].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[2].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[2].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[2].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[2].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[30].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[30].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[30].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[30].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[31].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[31].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[31].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[31].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[3].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[3].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[3].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[3].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[4].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[4].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[4].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[4].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[5].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[5].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[5].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[5].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[6].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[6].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[6].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[6].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[7].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[7].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[7].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[7].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[8].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[8].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[8].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[8].fde_used.u2\ : label is "TRUE";
  attribute XILINX_LEGACY_PRIM of \reg_array[9].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[9].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch of \reg_array[9].fde_used.u2\ : label is "true";
  attribute syn_black_box of \reg_array[9].fde_used.u2\ : label is "TRUE";
begin
\reg_array[0].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(0),
      Q => q(0),
      R => '0'
    );
\reg_array[10].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(10),
      Q => q(10),
      R => '0'
    );
\reg_array[11].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(11),
      Q => q(11),
      R => '0'
    );
\reg_array[12].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(12),
      Q => q(12),
      R => '0'
    );
\reg_array[13].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(13),
      Q => q(13),
      R => '0'
    );
\reg_array[14].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(14),
      Q => q(14),
      R => '0'
    );
\reg_array[15].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(15),
      Q => q(15),
      R => '0'
    );
\reg_array[16].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(16),
      Q => q(16),
      R => '0'
    );
\reg_array[17].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(17),
      Q => q(17),
      R => '0'
    );
\reg_array[18].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(18),
      Q => q(18),
      R => '0'
    );
\reg_array[19].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(19),
      Q => q(19),
      R => '0'
    );
\reg_array[1].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(1),
      Q => q(1),
      R => '0'
    );
\reg_array[20].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(20),
      Q => q(20),
      R => '0'
    );
\reg_array[21].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(21),
      Q => q(21),
      R => '0'
    );
\reg_array[22].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(22),
      Q => q(22),
      R => '0'
    );
\reg_array[23].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(23),
      Q => q(23),
      R => '0'
    );
\reg_array[24].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(24),
      Q => q(24),
      R => '0'
    );
\reg_array[25].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(25),
      Q => q(25),
      R => '0'
    );
\reg_array[26].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(26),
      Q => q(26),
      R => '0'
    );
\reg_array[27].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(27),
      Q => q(27),
      R => '0'
    );
\reg_array[28].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(28),
      Q => q(28),
      R => '0'
    );
\reg_array[29].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(29),
      Q => q(29),
      R => '0'
    );
\reg_array[2].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(2),
      Q => q(2),
      R => '0'
    );
\reg_array[30].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(30),
      Q => q(30),
      R => '0'
    );
\reg_array[31].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(31),
      Q => q(31),
      R => '0'
    );
\reg_array[3].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(3),
      Q => q(3),
      R => '0'
    );
\reg_array[4].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(4),
      Q => q(4),
      R => '0'
    );
\reg_array[5].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(5),
      Q => q(5),
      R => '0'
    );
\reg_array[6].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(6),
      Q => q(6),
      R => '0'
    );
\reg_array[7].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(7),
      Q => q(7),
      R => '0'
    );
\reg_array[8].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(8),
      Q => q(8),
      R => '0'
    );
\reg_array[9].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => i_b(9),
      Q => q(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_srlc33e__parameterized1\ is
  port (
    q : out STD_LOGIC_VECTOR ( 0 to 0 );
    d : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_srlc33e__parameterized1\ : entity is "srlc33e";
end \design_p2_Newton_Rhapson_0_0_srlc33e__parameterized1\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_srlc33e__parameterized1\ is
  signal srlc32_out : STD_LOGIC;
  signal \NLW_reg_array[0].srlc32_used.u1_Q31_UNCONNECTED\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \reg_array[0].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[0].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \reg_array[0].fde_used.u2\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \reg_array[0].fde_used.u2\ : label is "TRUE";
  attribute fpga_dont_touch of \reg_array[0].srlc32_used.u1\ : label is "true";
  attribute srl_bus_name : string;
  attribute srl_bus_name of \reg_array[0].srlc32_used.u1\ : label is "U0/\newton_rhapson_struct/delay/srl_delay.synth_reg_srl_inst/partial_one.last_srlc33e/reg_array ";
  attribute srl_name : string;
  attribute srl_name of \reg_array[0].srlc32_used.u1\ : label is "U0/\newton_rhapson_struct/delay/srl_delay.synth_reg_srl_inst/partial_one.last_srlc33e/reg_array[0].srlc32_used.u1 ";
  attribute syn_black_box of \reg_array[0].srlc32_used.u1\ : label is "TRUE";
begin
\reg_array[0].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => srlc32_out,
      Q => q(0),
      R => '0'
    );
\reg_array[0].srlc32_used.u1\: unisim.vcomponents.SRLC32E
     port map (
      A(4 downto 0) => B"00011",
      CE => '1',
      CLK => clk,
      D => d(0),
      Q => srlc32_out,
      Q31 => \NLW_reg_array[0].srlc32_used.u1_Q31_UNCONNECTED\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_srlc33e__parameterized3\ is
  port (
    q : out STD_LOGIC_VECTOR ( 0 to 0 );
    d : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_srlc33e__parameterized3\ : entity is "srlc33e";
end \design_p2_Newton_Rhapson_0_0_srlc33e__parameterized3\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_srlc33e__parameterized3\ is
  signal srlc32_out : STD_LOGIC;
  signal \NLW_reg_array[0].srlc32_used.u1_Q31_UNCONNECTED\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \reg_array[0].fde_used.u2\ : label is "FDE";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \reg_array[0].fde_used.u2\ : label is "GND:R";
  attribute fpga_dont_touch : string;
  attribute fpga_dont_touch of \reg_array[0].fde_used.u2\ : label is "true";
  attribute syn_black_box : string;
  attribute syn_black_box of \reg_array[0].fde_used.u2\ : label is "TRUE";
  attribute fpga_dont_touch of \reg_array[0].srlc32_used.u1\ : label is "true";
  attribute srl_bus_name : string;
  attribute srl_bus_name of \reg_array[0].srlc32_used.u1\ : label is "U0/\newton_rhapson_struct/delay1/srl_delay.synth_reg_srl_inst/partial_one.last_srlc33e/reg_array ";
  attribute srl_name : string;
  attribute srl_name of \reg_array[0].srlc32_used.u1\ : label is "U0/\newton_rhapson_struct/delay1/srl_delay.synth_reg_srl_inst/partial_one.last_srlc33e/reg_array[0].srlc32_used.u1 ";
  attribute syn_black_box of \reg_array[0].srlc32_used.u1\ : label is "TRUE";
begin
\reg_array[0].fde_used.u2\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => srlc32_out,
      Q => q(0),
      R => '0'
    );
\reg_array[0].srlc32_used.u1\: unisim.vcomponents.SRLC32E
     port map (
      A(4 downto 0) => B"00000",
      CE => '1',
      CLK => clk,
      D => d(0),
      Q => srlc32_out,
      Q31 => \NLW_reg_array[0].srlc32_used.u1_Q31_UNCONNECTED\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9 is
  port (
    inverter_op_net : out STD_LOGIC;
    \op_mem_22_20_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9 : entity is "sysgen_inverter_9a72c429f9";
end design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9 is
begin
\op_mem_22_20_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \op_mem_22_20_reg[0]_0\,
      Q => inverter_op_net,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_3 is
  port (
    inverter_op_net : out STD_LOGIC;
    \op_mem_22_20_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_3 : entity is "sysgen_inverter_9a72c429f9";
end design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_3;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_3 is
begin
\op_mem_22_20_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \op_mem_22_20_reg[0]_0\,
      Q => inverter_op_net,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_4 is
  port (
    inverter_op_net : out STD_LOGIC;
    d : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_4 : entity is "sysgen_inverter_9a72c429f9";
end design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_4;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_4 is
  signal internal_ip_12_1_bitnot : STD_LOGIC;
  signal \^inverter_op_net\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \op_mem_22_20[0]_i_1__0\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \reg_array[0].srlc32_used.u1_i_1__0\ : label is "soft_lutpair18";
begin
  inverter_op_net <= \^inverter_op_net\;
\op_mem_22_20[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => i_en(0),
      O => internal_ip_12_1_bitnot
    );
\op_mem_22_20_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => internal_ip_12_1_bitnot,
      Q => \^inverter_op_net\,
      R => '0'
    );
\reg_array[0].srlc32_used.u1_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => i_en(0),
      I1 => \^inverter_op_net\,
      O => d(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57 is
begin
xpm_memory_base_inst_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_11 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_11 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_11;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_11 is
begin
xpm_memory_base_inst_i_10: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_12 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_12 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_12;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_12 is
begin
xpm_memory_base_inst_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_13 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_13 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_13;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_13 is
begin
xpm_memory_base_inst_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_14 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_14 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_14;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_14 is
begin
xpm_memory_base_inst_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_15 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_15 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_15;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_15 is
begin
xpm_memory_base_inst_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_16 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_16 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_16;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_16 is
begin
xpm_memory_base_inst_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_17 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_17 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_17;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_17 is
begin
xpm_memory_base_inst_i_7: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_18 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_18 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_18;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_18 is
begin
xpm_memory_base_inst_i_8: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_19 is
  port (
    addra : out STD_LOGIC_VECTOR ( 0 to 0 );
    i_b : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_19 : entity is "sysgen_logical_064326dc57";
end design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_19;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_19 is
begin
xpm_memory_base_inst_i_9: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => i_b(2),
      I1 => i_b(1),
      I2 => i_b(0),
      O => addra(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_sysgen_mux_771dc69294 is
  port (
    i : out STD_LOGIC_VECTOR ( 32 downto 0 );
    P : in STD_LOGIC_VECTOR ( 32 downto 0 );
    out1 : in STD_LOGIC_VECTOR ( 32 downto 0 );
    register3_q_net : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_sysgen_mux_771dc69294 : entity is "sysgen_mux_771dc69294";
end design_p2_Newton_Rhapson_0_0_sysgen_mux_771dc69294;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_sysgen_mux_771dc69294 is
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \fd_prim_array[0].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \fd_prim_array[10].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \fd_prim_array[11].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \fd_prim_array[12].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \fd_prim_array[13].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \fd_prim_array[14].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \fd_prim_array[15].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \fd_prim_array[16].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \fd_prim_array[17].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \fd_prim_array[18].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \fd_prim_array[19].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \fd_prim_array[1].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \fd_prim_array[20].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \fd_prim_array[21].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \fd_prim_array[22].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \fd_prim_array[23].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \fd_prim_array[24].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \fd_prim_array[25].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \fd_prim_array[26].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \fd_prim_array[27].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \fd_prim_array[28].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \fd_prim_array[29].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \fd_prim_array[2].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \fd_prim_array[30].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \fd_prim_array[31].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \fd_prim_array[3].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \fd_prim_array[4].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \fd_prim_array[5].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \fd_prim_array[6].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \fd_prim_array[7].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \fd_prim_array[8].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \fd_prim_array[9].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair6";
begin
\fd_prim_array[0].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(0),
      I1 => out1(0),
      I2 => register3_q_net,
      O => i(0)
    );
\fd_prim_array[10].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(10),
      I1 => out1(10),
      I2 => register3_q_net,
      O => i(10)
    );
\fd_prim_array[11].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(11),
      I1 => out1(11),
      I2 => register3_q_net,
      O => i(11)
    );
\fd_prim_array[12].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(12),
      I1 => out1(12),
      I2 => register3_q_net,
      O => i(12)
    );
\fd_prim_array[13].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(13),
      I1 => out1(13),
      I2 => register3_q_net,
      O => i(13)
    );
\fd_prim_array[14].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(14),
      I1 => out1(14),
      I2 => register3_q_net,
      O => i(14)
    );
\fd_prim_array[15].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(15),
      I1 => out1(15),
      I2 => register3_q_net,
      O => i(15)
    );
\fd_prim_array[16].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(16),
      I1 => out1(16),
      I2 => register3_q_net,
      O => i(16)
    );
\fd_prim_array[17].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(17),
      I1 => out1(17),
      I2 => register3_q_net,
      O => i(17)
    );
\fd_prim_array[18].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(18),
      I1 => out1(18),
      I2 => register3_q_net,
      O => i(18)
    );
\fd_prim_array[19].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(19),
      I1 => out1(19),
      I2 => register3_q_net,
      O => i(19)
    );
\fd_prim_array[1].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(1),
      I1 => out1(1),
      I2 => register3_q_net,
      O => i(1)
    );
\fd_prim_array[20].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(20),
      I1 => out1(20),
      I2 => register3_q_net,
      O => i(20)
    );
\fd_prim_array[21].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(21),
      I1 => out1(21),
      I2 => register3_q_net,
      O => i(21)
    );
\fd_prim_array[22].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(22),
      I1 => out1(22),
      I2 => register3_q_net,
      O => i(22)
    );
\fd_prim_array[23].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(23),
      I1 => out1(23),
      I2 => register3_q_net,
      O => i(23)
    );
\fd_prim_array[24].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(24),
      I1 => out1(24),
      I2 => register3_q_net,
      O => i(24)
    );
\fd_prim_array[25].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(25),
      I1 => out1(25),
      I2 => register3_q_net,
      O => i(25)
    );
\fd_prim_array[26].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(26),
      I1 => out1(26),
      I2 => register3_q_net,
      O => i(26)
    );
\fd_prim_array[27].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(27),
      I1 => out1(27),
      I2 => register3_q_net,
      O => i(27)
    );
\fd_prim_array[28].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(28),
      I1 => out1(28),
      I2 => register3_q_net,
      O => i(28)
    );
\fd_prim_array[29].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(29),
      I1 => out1(29),
      I2 => register3_q_net,
      O => i(29)
    );
\fd_prim_array[2].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(2),
      I1 => out1(2),
      I2 => register3_q_net,
      O => i(2)
    );
\fd_prim_array[30].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(30),
      I1 => out1(30),
      I2 => register3_q_net,
      O => i(30)
    );
\fd_prim_array[31].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(31),
      I1 => out1(31),
      I2 => register3_q_net,
      O => i(31)
    );
\fd_prim_array[32].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(32),
      I1 => out1(32),
      I2 => register3_q_net,
      O => i(32)
    );
\fd_prim_array[3].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(3),
      I1 => out1(3),
      I2 => register3_q_net,
      O => i(3)
    );
\fd_prim_array[4].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(4),
      I1 => out1(4),
      I2 => register3_q_net,
      O => i(4)
    );
\fd_prim_array[5].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(5),
      I1 => out1(5),
      I2 => register3_q_net,
      O => i(5)
    );
\fd_prim_array[6].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(6),
      I1 => out1(6),
      I2 => register3_q_net,
      O => i(6)
    );
\fd_prim_array[7].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(7),
      I1 => out1(7),
      I2 => register3_q_net,
      O => i(7)
    );
\fd_prim_array[8].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(8),
      I1 => out1(8),
      I2 => register3_q_net,
      O => i(8)
    );
\fd_prim_array[9].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => P(9),
      I1 => out1(9),
      I2 => register3_q_net,
      O => i(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_xpm_memory_base is
  port (
    sleep : in STD_LOGIC;
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    regcea : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 0 to 0 );
    addra : in STD_LOGIC_VECTOR ( 10 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 32 downto 0 );
    injectsbiterra : in STD_LOGIC;
    injectdbiterra : in STD_LOGIC;
    douta : out STD_LOGIC_VECTOR ( 32 downto 0 );
    sbiterra : out STD_LOGIC;
    dbiterra : out STD_LOGIC;
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    regceb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 0 to 0 );
    addrb : in STD_LOGIC_VECTOR ( 10 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 32 downto 0 );
    injectsbiterrb : in STD_LOGIC;
    injectdbiterrb : in STD_LOGIC;
    doutb : out STD_LOGIC_VECTOR ( 32 downto 0 );
    sbiterrb : out STD_LOGIC;
    dbiterrb : out STD_LOGIC
  );
  attribute ADDR_WIDTH_A : integer;
  attribute ADDR_WIDTH_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 11;
  attribute ADDR_WIDTH_B : integer;
  attribute ADDR_WIDTH_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 11;
  attribute AUTO_SLEEP_TIME : integer;
  attribute AUTO_SLEEP_TIME of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute BYTE_WRITE_WIDTH_A : integer;
  attribute BYTE_WRITE_WIDTH_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute BYTE_WRITE_WIDTH_B : integer;
  attribute BYTE_WRITE_WIDTH_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute CASCADE_HEIGHT : integer;
  attribute CASCADE_HEIGHT of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute CLOCKING_MODE : integer;
  attribute CLOCKING_MODE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute ECC_BIT_RANGE : string;
  attribute ECC_BIT_RANGE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "[7:0]";
  attribute ECC_MODE : integer;
  attribute ECC_MODE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute ECC_TYPE : string;
  attribute ECC_TYPE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "NONE";
  attribute IGNORE_INIT_SYNTH : integer;
  attribute IGNORE_INIT_SYNTH of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute MAX_NUM_CHAR : integer;
  attribute MAX_NUM_CHAR of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute MEMORY_INIT_FILE : string;
  attribute MEMORY_INIT_FILE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "xpm_bc3bbe_vivado.mem";
  attribute MEMORY_INIT_PARAM : string;
  attribute MEMORY_INIT_PARAM of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "";
  attribute MEMORY_OPTIMIZATION : string;
  attribute MEMORY_OPTIMIZATION of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "true";
  attribute MEMORY_PRIMITIVE : integer;
  attribute MEMORY_PRIMITIVE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 2;
  attribute MEMORY_SIZE : integer;
  attribute MEMORY_SIZE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 67584;
  attribute MEMORY_TYPE : integer;
  attribute MEMORY_TYPE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 3;
  attribute MESSAGE_CONTROL : integer;
  attribute MESSAGE_CONTROL of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute NUM_CHAR_LOC : integer;
  attribute NUM_CHAR_LOC of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "xpm_memory_base";
  attribute P_ECC_MODE : string;
  attribute P_ECC_MODE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "no_ecc";
  attribute P_ENABLE_BYTE_WRITE_A : integer;
  attribute P_ENABLE_BYTE_WRITE_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute P_ENABLE_BYTE_WRITE_B : integer;
  attribute P_ENABLE_BYTE_WRITE_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute P_MAX_DEPTH_DATA : integer;
  attribute P_MAX_DEPTH_DATA of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 2048;
  attribute P_MEMORY_OPT : string;
  attribute P_MEMORY_OPT of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "yes";
  attribute P_MEMORY_PRIMITIVE : string;
  attribute P_MEMORY_PRIMITIVE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "block";
  attribute P_MIN_WIDTH_DATA : integer;
  attribute P_MIN_WIDTH_DATA of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute P_MIN_WIDTH_DATA_A : integer;
  attribute P_MIN_WIDTH_DATA_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute P_MIN_WIDTH_DATA_B : integer;
  attribute P_MIN_WIDTH_DATA_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute P_MIN_WIDTH_DATA_ECC : integer;
  attribute P_MIN_WIDTH_DATA_ECC of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute P_MIN_WIDTH_DATA_LDW : integer;
  attribute P_MIN_WIDTH_DATA_LDW of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 4;
  attribute P_MIN_WIDTH_DATA_SHFT : integer;
  attribute P_MIN_WIDTH_DATA_SHFT of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute P_NUM_COLS_WRITE_A : integer;
  attribute P_NUM_COLS_WRITE_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute P_NUM_COLS_WRITE_B : integer;
  attribute P_NUM_COLS_WRITE_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute P_NUM_ROWS_READ_A : integer;
  attribute P_NUM_ROWS_READ_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute P_NUM_ROWS_READ_B : integer;
  attribute P_NUM_ROWS_READ_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute P_NUM_ROWS_WRITE_A : integer;
  attribute P_NUM_ROWS_WRITE_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute P_NUM_ROWS_WRITE_B : integer;
  attribute P_NUM_ROWS_WRITE_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute P_SDP_WRITE_MODE : string;
  attribute P_SDP_WRITE_MODE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "yes";
  attribute P_WIDTH_ADDR_LSB_READ_A : integer;
  attribute P_WIDTH_ADDR_LSB_READ_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute P_WIDTH_ADDR_LSB_READ_B : integer;
  attribute P_WIDTH_ADDR_LSB_READ_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute P_WIDTH_ADDR_LSB_WRITE_A : integer;
  attribute P_WIDTH_ADDR_LSB_WRITE_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute P_WIDTH_ADDR_LSB_WRITE_B : integer;
  attribute P_WIDTH_ADDR_LSB_WRITE_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute P_WIDTH_ADDR_READ_A : integer;
  attribute P_WIDTH_ADDR_READ_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 11;
  attribute P_WIDTH_ADDR_READ_B : integer;
  attribute P_WIDTH_ADDR_READ_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 11;
  attribute P_WIDTH_ADDR_WRITE_A : integer;
  attribute P_WIDTH_ADDR_WRITE_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 11;
  attribute P_WIDTH_ADDR_WRITE_B : integer;
  attribute P_WIDTH_ADDR_WRITE_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 11;
  attribute P_WIDTH_COL_WRITE_A : integer;
  attribute P_WIDTH_COL_WRITE_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute P_WIDTH_COL_WRITE_B : integer;
  attribute P_WIDTH_COL_WRITE_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute READ_DATA_WIDTH_A : integer;
  attribute READ_DATA_WIDTH_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute READ_DATA_WIDTH_B : integer;
  attribute READ_DATA_WIDTH_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute READ_LATENCY_A : integer;
  attribute READ_LATENCY_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute READ_LATENCY_B : integer;
  attribute READ_LATENCY_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute READ_RESET_VALUE_A : string;
  attribute READ_RESET_VALUE_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "0";
  attribute READ_RESET_VALUE_B : string;
  attribute READ_RESET_VALUE_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "0";
  attribute RST_MODE_A : string;
  attribute RST_MODE_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "SYNC";
  attribute RST_MODE_B : string;
  attribute RST_MODE_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "SYNC";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute USE_EMBEDDED_CONSTRAINT : integer;
  attribute USE_EMBEDDED_CONSTRAINT of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute USE_MEM_INIT : integer;
  attribute USE_MEM_INIT of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute USE_MEM_INIT_MMI : integer;
  attribute USE_MEM_INIT_MMI of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute VERSION : integer;
  attribute VERSION of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute WAKEUP_TIME : integer;
  attribute WAKEUP_TIME of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 0;
  attribute WRITE_DATA_WIDTH_A : integer;
  attribute WRITE_DATA_WIDTH_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute WRITE_DATA_WIDTH_B : integer;
  attribute WRITE_DATA_WIDTH_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 33;
  attribute WRITE_MODE_A : integer;
  attribute WRITE_MODE_A of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute WRITE_MODE_B : integer;
  attribute WRITE_MODE_B of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute WRITE_PROTECT : integer;
  attribute WRITE_PROTECT of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 1;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "TRUE";
  attribute keep_hierarchy : string;
  attribute keep_hierarchy of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is "soft";
  attribute rsta_loop_iter : integer;
  attribute rsta_loop_iter of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 36;
  attribute rstb_loop_iter : integer;
  attribute rstb_loop_iter of design_p2_Newton_Rhapson_0_0_xpm_memory_base : entity is 36;
end design_p2_Newton_Rhapson_0_0_xpm_memory_base;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_xpm_memory_base is
  signal \<const0>\ : STD_LOGIC;
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASOUTDBITERR_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASOUTSBITERR_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DBITERR_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_SBITERR_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTA_UNCONNECTED\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTB_UNCONNECTED\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTPA_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTPB_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTADOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 31 downto 16 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTBDOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTPADOUTP_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTPBDOUTP_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_ECCPARITY_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_RDADDRECC_UNCONNECTED\ : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASOUTDBITERR_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASOUTSBITERR_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DBITERR_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_SBITERR_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTA_UNCONNECTED\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTB_UNCONNECTED\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTPA_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTPB_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTADOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 31 downto 15 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTBDOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTPADOUTP_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTPBDOUTP_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_ECCPARITY_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_RDADDRECC_UNCONNECTED\ : STD_LOGIC_VECTOR ( 8 downto 0 );
  attribute \MEM.PORTA.ADDRESS_BEGIN\ : integer;
  attribute \MEM.PORTA.ADDRESS_BEGIN\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 0;
  attribute \MEM.PORTA.ADDRESS_END\ : integer;
  attribute \MEM.PORTA.ADDRESS_END\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 2047;
  attribute \MEM.PORTA.DATA_BIT_LAYOUT\ : string;
  attribute \MEM.PORTA.DATA_BIT_LAYOUT\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is "p2_d16";
  attribute \MEM.PORTA.DATA_LSB\ : integer;
  attribute \MEM.PORTA.DATA_LSB\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 0;
  attribute \MEM.PORTA.DATA_MSB\ : integer;
  attribute \MEM.PORTA.DATA_MSB\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 17;
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is "{SYNTH-6 {cell *THIS*}}";
  attribute RDADDR_COLLISION_HWCONFIG : string;
  attribute RDADDR_COLLISION_HWCONFIG of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is "PERFORMANCE";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 67584;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is "U0/newton_rhapson_struct/reductor_for_x0/rom/xpm_memory_sprom_inst/xpm_memory_base_inst/gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is "RAM_SP";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 2047;
  attribute ram_offset : integer;
  attribute ram_offset of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\ : label is 17;
  attribute \MEM.PORTA.ADDRESS_BEGIN\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 0;
  attribute \MEM.PORTA.ADDRESS_END\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 2047;
  attribute \MEM.PORTA.DATA_BIT_LAYOUT\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is "p0_d15";
  attribute \MEM.PORTA.DATA_LSB\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 18;
  attribute \MEM.PORTA.DATA_MSB\ of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 32;
  attribute METHODOLOGY_DRC_VIOS of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is "{SYNTH-6 {cell *THIS*}}";
  attribute RDADDR_COLLISION_HWCONFIG of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is "PERFORMANCE";
  attribute RTL_RAM_BITS of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 67584;
  attribute RTL_RAM_NAME of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is "U0/newton_rhapson_struct/reductor_for_x0/rom/xpm_memory_sprom_inst/xpm_memory_base_inst/gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1";
  attribute RTL_RAM_TYPE of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is "RAM_SP";
  attribute ram_addr_begin of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 0;
  attribute ram_addr_end of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 2047;
  attribute ram_offset of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 0;
  attribute ram_slice_begin of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 18;
  attribute ram_slice_end of \gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\ : label is 32;
begin
  dbiterra <= \<const0>\;
  dbiterrb <= \<const0>\;
  doutb(32) <= \<const0>\;
  doutb(31) <= \<const0>\;
  doutb(30) <= \<const0>\;
  doutb(29) <= \<const0>\;
  doutb(28) <= \<const0>\;
  doutb(27) <= \<const0>\;
  doutb(26) <= \<const0>\;
  doutb(25) <= \<const0>\;
  doutb(24) <= \<const0>\;
  doutb(23) <= \<const0>\;
  doutb(22) <= \<const0>\;
  doutb(21) <= \<const0>\;
  doutb(20) <= \<const0>\;
  doutb(19) <= \<const0>\;
  doutb(18) <= \<const0>\;
  doutb(17) <= \<const0>\;
  doutb(16) <= \<const0>\;
  doutb(15) <= \<const0>\;
  doutb(14) <= \<const0>\;
  doutb(13) <= \<const0>\;
  doutb(12) <= \<const0>\;
  doutb(11) <= \<const0>\;
  doutb(10) <= \<const0>\;
  doutb(9) <= \<const0>\;
  doutb(8) <= \<const0>\;
  doutb(7) <= \<const0>\;
  doutb(6) <= \<const0>\;
  doutb(5) <= \<const0>\;
  doutb(4) <= \<const0>\;
  doutb(3) <= \<const0>\;
  doutb(2) <= \<const0>\;
  doutb(1) <= \<const0>\;
  doutb(0) <= \<const0>\;
  sbiterra <= \<const0>\;
  sbiterrb <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
\gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0\: unisim.vcomponents.RAMB36E2
    generic map(
      CASCADE_ORDER_A => "NONE",
      CASCADE_ORDER_B => "NONE",
      CLOCK_DOMAINS => "INDEPENDENT",
      DOA_REG => 0,
      DOB_REG => 0,
      ENADDRENA => "FALSE",
      ENADDRENB => "FALSE",
      EN_ECC_PIPE => "FALSE",
      EN_ECC_READ => "FALSE",
      EN_ECC_WRITE => "FALSE",
      INITP_00 => X"000000000000000000000000000000000000000000000001FFFFFFFC00BC3000",
      INITP_01 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_02 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_03 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_04 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_05 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_06 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_07 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_08 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_09 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_00 => X"03801C0ECA51E38EE4FA03F0E0100000E0701C721F820000E38E000000000000",
      INIT_01 => X"000E0070031F038218E5194A1C0D1C72DC24DC9FE002E07EFB83FC02FF800000",
      INIT_02 => X"FB83FB84FB92FB94FBFEFC00FC0EFC10FF6EFF70FF7EFF80FFEEFFF0FFFE0000",
      INIT_03 => X"E000E002E00CE00EE062E064E06FE070E31BE31DE328E329E380E382E38DE38E",
      INIT_04 => X"1FEE1FEE1FEE1FEE1FF01FF01FF01FF01FFE1FFE1FFE1FFE2000200020002000",
      INIT_05 => X"1F701F701F711F711F721F721F721F721F801F801F801F801F821F821F821F82",
      INIT_06 => X"1C631C631C641C641C651C651C651C651C701C701C701C701C721C721C721C72",
      INIT_07 => X"1C001C001C001C001C021C021C021C021C0C1C0C1C0C1C0C1C0E1C0E1C0E1C0E",
      INIT_08 => X"0400040004000400040004000400040004000400040004000400040004000400",
      INIT_09 => X"03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE03FE",
      INIT_0A => X"03F003F003F003F003F003F003F003F003F003F003F003F003F003F003F003F0",
      INIT_0B => X"03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE03EE",
      INIT_0C => X"038E038E038E038E038E038E038E038E038E038E038E038E038E038E038E038E",
      INIT_0D => X"038C038C038C038C038C038C038C038C038D038D038D038D038D038D038D038D",
      INIT_0E => X"0382038203820382038203820382038203820382038203820382038203820382",
      INIT_0F => X"0380038003800380038003800380038003800380038003800380038003800380",
      INIT_10 => X"0080008000800080008000800080008000800080008000800080008000800080",
      INIT_11 => X"0080008000800080008000800080008000800080008000800080008000800080",
      INIT_12 => X"0080008000800080008000800080008000800080008000800080008000800080",
      INIT_13 => X"0080008000800080008000800080008000800080008000800080008000800080",
      INIT_14 => X"007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E",
      INIT_15 => X"007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E",
      INIT_16 => X"007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E",
      INIT_17 => X"007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E007E",
      INIT_18 => X"0072007200720072007200720072007200720072007200720072007200720072",
      INIT_19 => X"0072007200720072007200720072007200720072007200720072007200720072",
      INIT_1A => X"0072007200720072007200720072007200720072007200720072007200720072",
      INIT_1B => X"0072007200720072007200720072007200720072007200720072007200720072",
      INIT_1C => X"0070007000700070007000700070007000700070007000700070007000700070",
      INIT_1D => X"0070007000700070007000700070007000700070007000700070007000700070",
      INIT_1E => X"0070007000700070007000700070007000700070007000700070007000700070",
      INIT_1F => X"0070007000700070007000700070007000700070007000700070007000700070",
      INIT_20 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_21 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_22 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_23 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_24 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_25 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_26 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_27 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_28 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_29 => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_2A => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_2B => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_2C => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_2D => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_2E => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_2F => X"0010001000100010001000100010001000100010001000100010001000100010",
      INIT_30 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_31 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_32 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_33 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_34 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_35 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_36 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_37 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_38 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_39 => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_3A => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_3B => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_3C => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_3D => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_3E => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_3F => X"000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E000E",
      INIT_40 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_41 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_42 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_43 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_44 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_45 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_46 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_47 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_48 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_49 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_4A => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_4B => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_4C => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_4D => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_4E => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_4F => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_50 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_51 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_52 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_53 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_54 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_55 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_56 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_57 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_58 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_59 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_5A => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_5B => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_5C => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_5D => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_5E => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_5F => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_60 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_61 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_62 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_63 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_64 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_65 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_66 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_67 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_68 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_69 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_6A => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_6B => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_6C => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_6D => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_6E => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_6F => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_70 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_71 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_72 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_73 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_74 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_75 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_76 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_77 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_78 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_79 => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_7A => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_7B => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_7C => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_7D => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_7E => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_7F => X"0002000200020002000200020002000200020002000200020002000200020002",
      INIT_A => X"000000000",
      INIT_B => X"000000000",
      INIT_FILE => "NONE",
      RDADDRCHANGEA => "FALSE",
      RDADDRCHANGEB => "FALSE",
      READ_WIDTH_A => 18,
      READ_WIDTH_B => 0,
      RSTREG_PRIORITY_A => "RSTREG",
      RSTREG_PRIORITY_B => "RSTREG",
      SIM_COLLISION_CHECK => "ALL",
      SLEEP_ASYNC => "FALSE",
      SRVAL_A => X"000000000",
      SRVAL_B => X"000000000",
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      WRITE_WIDTH_A => 18,
      WRITE_WIDTH_B => 0
    )
        port map (
      ADDRARDADDR(14 downto 4) => addra(10 downto 0),
      ADDRARDADDR(3 downto 0) => B"0000",
      ADDRBWRADDR(14 downto 0) => B"111111111111111",
      ADDRENA => '1',
      ADDRENB => '1',
      CASDIMUXA => '0',
      CASDIMUXB => '0',
      CASDINA(31 downto 0) => B"00000000000000000000000000000000",
      CASDINB(31 downto 0) => B"00000000000000000000000000000000",
      CASDINPA(3 downto 0) => B"0000",
      CASDINPB(3 downto 0) => B"0000",
      CASDOMUXA => '0',
      CASDOMUXB => '0',
      CASDOMUXEN_A => '1',
      CASDOMUXEN_B => '1',
      CASDOUTA(31 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTA_UNCONNECTED\(31 downto 0),
      CASDOUTB(31 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTB_UNCONNECTED\(31 downto 0),
      CASDOUTPA(3 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTPA_UNCONNECTED\(3 downto 0),
      CASDOUTPB(3 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASDOUTPB_UNCONNECTED\(3 downto 0),
      CASINDBITERR => '0',
      CASINSBITERR => '0',
      CASOREGIMUXA => '0',
      CASOREGIMUXB => '0',
      CASOREGIMUXEN_A => '1',
      CASOREGIMUXEN_B => '1',
      CASOUTDBITERR => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASOUTDBITERR_UNCONNECTED\,
      CASOUTSBITERR => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_CASOUTSBITERR_UNCONNECTED\,
      CLKARDCLK => clka,
      CLKBWRCLK => '0',
      DBITERR => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DBITERR_UNCONNECTED\,
      DINADIN(31 downto 0) => B"00000000000000001111111111111111",
      DINBDIN(31 downto 0) => B"11111111111111111111111111111111",
      DINPADINP(3 downto 0) => B"0011",
      DINPBDINP(3 downto 0) => B"1111",
      DOUTADOUT(31 downto 16) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTADOUT_UNCONNECTED\(31 downto 16),
      DOUTADOUT(15 downto 0) => douta(15 downto 0),
      DOUTBDOUT(31 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTBDOUT_UNCONNECTED\(31 downto 0),
      DOUTPADOUTP(3 downto 2) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTPADOUTP_UNCONNECTED\(3 downto 2),
      DOUTPADOUTP(1 downto 0) => douta(17 downto 16),
      DOUTPBDOUTP(3 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_DOUTPBDOUTP_UNCONNECTED\(3 downto 0),
      ECCPARITY(7 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_ECCPARITY_UNCONNECTED\(7 downto 0),
      ECCPIPECE => '1',
      ENARDEN => '1',
      ENBWREN => '0',
      INJECTDBITERR => '0',
      INJECTSBITERR => '0',
      RDADDRECC(8 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_RDADDRECC_UNCONNECTED\(8 downto 0),
      REGCEAREGCE => '1',
      REGCEB => '1',
      RSTRAMARSTRAM => '0',
      RSTRAMB => '0',
      RSTREGARSTREG => '0',
      RSTREGB => '0',
      SBITERR => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_0_SBITERR_UNCONNECTED\,
      SLEEP => '0',
      WEA(3 downto 0) => B"0000",
      WEBWE(7 downto 0) => B"00000000"
    );
\gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1\: unisim.vcomponents.RAMB36E2
    generic map(
      CASCADE_ORDER_A => "NONE",
      CASCADE_ORDER_B => "NONE",
      CLOCK_DOMAINS => "INDEPENDENT",
      DOA_REG => 0,
      DOB_REG => 0,
      ENADDRENA => "FALSE",
      ENADDRENB => "FALSE",
      EN_ECC_PIPE => "FALSE",
      EN_ECC_READ => "FALSE",
      EN_ECC_WRITE => "FALSE",
      INITP_00 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_01 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_02 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_03 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_04 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_05 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_06 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_07 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_08 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_09 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INITP_0F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_00 => X"000E000E000E000E000F000F000F001000700071007E0080038E040020000000",
      INIT_01 => X"0001000100010001000100010001000100010001000100010001000100010002",
      INIT_02 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_03 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_04 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_05 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_06 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_07 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_08 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_09 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_0F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_10 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_11 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_12 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_13 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_14 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_15 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_16 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_17 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_18 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_19 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_1F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_20 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_21 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_22 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_23 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_24 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_25 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_26 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_27 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_28 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_29 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_2F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_30 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_31 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_32 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_33 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_34 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_35 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_36 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_37 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_38 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_39 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_3F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_40 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_41 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_42 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_43 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_44 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_45 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_46 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_47 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_48 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_49 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_4F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_50 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_51 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_52 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_53 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_54 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_55 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_56 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_57 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_58 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_59 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_5F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_60 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_61 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_62 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_63 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_64 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_65 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_66 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_67 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_68 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_69 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_6F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_70 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_71 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_72 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_73 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_74 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_75 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_76 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_77 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_78 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_79 => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7A => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7B => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7C => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7D => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7E => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_7F => X"0000000000000000000000000000000000000000000000000000000000000000",
      INIT_A => X"000000000",
      INIT_B => X"000000000",
      INIT_FILE => "NONE",
      RDADDRCHANGEA => "FALSE",
      RDADDRCHANGEB => "FALSE",
      READ_WIDTH_A => 18,
      READ_WIDTH_B => 0,
      RSTREG_PRIORITY_A => "RSTREG",
      RSTREG_PRIORITY_B => "RSTREG",
      SIM_COLLISION_CHECK => "ALL",
      SLEEP_ASYNC => "FALSE",
      SRVAL_A => X"000000000",
      SRVAL_B => X"000000000",
      WRITE_MODE_A => "WRITE_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      WRITE_WIDTH_A => 18,
      WRITE_WIDTH_B => 0
    )
        port map (
      ADDRARDADDR(14 downto 4) => addra(10 downto 0),
      ADDRARDADDR(3 downto 0) => B"0000",
      ADDRBWRADDR(14 downto 0) => B"111111111111111",
      ADDRENA => '1',
      ADDRENB => '1',
      CASDIMUXA => '0',
      CASDIMUXB => '0',
      CASDINA(31 downto 0) => B"00000000000000000000000000000000",
      CASDINB(31 downto 0) => B"00000000000000000000000000000000",
      CASDINPA(3 downto 0) => B"0000",
      CASDINPB(3 downto 0) => B"0000",
      CASDOMUXA => '0',
      CASDOMUXB => '0',
      CASDOMUXEN_A => '1',
      CASDOMUXEN_B => '1',
      CASDOUTA(31 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTA_UNCONNECTED\(31 downto 0),
      CASDOUTB(31 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTB_UNCONNECTED\(31 downto 0),
      CASDOUTPA(3 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTPA_UNCONNECTED\(3 downto 0),
      CASDOUTPB(3 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASDOUTPB_UNCONNECTED\(3 downto 0),
      CASINDBITERR => '0',
      CASINSBITERR => '0',
      CASOREGIMUXA => '0',
      CASOREGIMUXB => '0',
      CASOREGIMUXEN_A => '1',
      CASOREGIMUXEN_B => '1',
      CASOUTDBITERR => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASOUTDBITERR_UNCONNECTED\,
      CASOUTSBITERR => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_CASOUTSBITERR_UNCONNECTED\,
      CLKARDCLK => clka,
      CLKBWRCLK => '0',
      DBITERR => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DBITERR_UNCONNECTED\,
      DINADIN(31 downto 0) => B"00000000000000000111111111111111",
      DINBDIN(31 downto 0) => B"11111111111111111111111111111111",
      DINPADINP(3 downto 0) => B"0000",
      DINPBDINP(3 downto 0) => B"1111",
      DOUTADOUT(31 downto 15) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTADOUT_UNCONNECTED\(31 downto 15),
      DOUTADOUT(14 downto 0) => douta(32 downto 18),
      DOUTBDOUT(31 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTBDOUT_UNCONNECTED\(31 downto 0),
      DOUTPADOUTP(3 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTPADOUTP_UNCONNECTED\(3 downto 0),
      DOUTPBDOUTP(3 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_DOUTPBDOUTP_UNCONNECTED\(3 downto 0),
      ECCPARITY(7 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_ECCPARITY_UNCONNECTED\(7 downto 0),
      ECCPIPECE => '1',
      ENARDEN => '1',
      ENBWREN => '0',
      INJECTDBITERR => '0',
      INJECTSBITERR => '0',
      RDADDRECC(8 downto 0) => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_RDADDRECC_UNCONNECTED\(8 downto 0),
      REGCEAREGCE => '1',
      REGCEB => '1',
      RSTRAMARSTRAM => '0',
      RSTRAMB => '0',
      RSTREGARSTREG => '0',
      RSTREGB => '0',
      SBITERR => \NLW_gen_rd_a.gen_rd_a_synth_template.gen_rf_narrow_reg.douta_reg_reg_1_SBITERR_UNCONNECTED\,
      SLEEP => '0',
      WEA(3 downto 0) => B"0000",
      WEBWE(7 downto 0) => B"00000000"
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
c/wA5liyV/LPsKRmFzwxOzMM9n38OKoskM2eV12+p8ymcpS5TSWtutYPfQvZnGZZfd8i/h93sskE
aYtyaj9r82ZsRS//wjee3CGcJ96gsie1s/zVMyvtQwl06PGFCfBpzauOVKiMwENeLpUT1RKqAXkx
Yl5ZRwDQye7scTEiJ00=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pvq46JXLahp5XPx+a/0qqI+q3DAS5hdJHtrc58f+wKPIWSonA73Ry+sA2G22W5m9gcLjdutlrO3Z
tCFoOk9903pekANOyDnxNVC3XokdoOx60qR9SkTdoRSoFtoxsXGHf/DcXUII9M+W0bO/CDmYDcNo
r7aqLbU+SA6OqBOCM8rMYE4IRqWsN0B39RVdHWhmWVgQBS2mZk+30c3XYyN7rnCOE6eaGwaVtnwH
VfWH9pTe4g8uibOl93VQ7HnnI1im9xFEv0e1HXGZooWf4JBBcPjWG2olWoMegh1BWyXPDYsLai8q
DiMBE0Qcpk5n0TNTCsarWZUuaxcDrGxLdPdlKQ==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
mB8YWCR0O9x0T00SavylLJzD4EOwijo0xEcicZ6cVxQZWuyWbx+k/ZiPXGZlw54BI2rUVCcV2BLI
4gUw7aTkHqyMqWOZpc4RgAwB2x7+FB4EO/gBeGyMowJrid6yIiuOU1eXMIJlEudw057p9X069359
VOBwC7cPvZI8vSf4TAU=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
Q3No/YDkVIy0FiweeVvn76i7Ri3EOYVbYAiHi2wWauttiokshnXqj8dkiKMFGvPocjMgQabi5r+y
aL7TsVpBMAiOxtVu1Mt6MAqN751M3k7qrb0Z0nLX3H/YHpXC7njMit3jmOHIafYANCF1YyMgR06C
lsmoPymvHm7N9d9Bj92VCkDOO0UYArO9YpQYzlUCe4iN6Bawbjge00kwpPm06b+LF85F+tlqlAxx
ntSor+XsBKxptIxSH+4BJafJ02+0JVXsdURVaycuWGCJsvUAbWNiRoPeN2woA3V/7ZIp551OSSJA
FHwaGLDcmtxipE0tjMmg/fMt8sEatgUs9amLcA==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
jnx7WBfdUta1DP+YRTT3fGRtjq857NO8Wcmmz63XNNB7mnqRUarhreRnndqogngF5poSxm+Fp9Qe
5/N64PQhcrXe7INbzX7GqJBCYQaDzLlx56Ezocscr/wB/94g1XHh5C7L+OaGsz73/C6nTrTx+qoO
vYXsLhOATbupH15I0QqrflKRn191h77YQ6O9D2LbiFJLiBIlQibYncy/VYCVBL3bZwpru4o+gy64
EClBbsC0+k/WEH0aCsQDlF37rB3VMvcwl0smwqdm6RZ2gzh2ohWxtz+8yh604ISRnvEqw+NQyZQf
QshGn3q1u43MADSpPe9C5Gl4T6pk+LZ/JSs3lw==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
S4JCYpvS357WfAEsQX/qUC4UZCr/A2YWWyJiXN9E8HjVpOdVBXoy9Yw4qqWt5SAZDrW3fpCiU6Xk
I3QWXZAsQv0gGfjq5c+nhZBf5SZ75y594X6JmZur+YdJk/D0QxsIXGWxZsRjfV5PXynYs9YZuxMc
PY5DzwXE9IIacOBWm31qWbCIhMpZwoDkmkU6+q8bWNbhSwGwr+XN9yy9KdFMwoQUPjQ7CL0HdF+o
DYz5SXrTzlc+1BZNT82zYZqGwxDcghaR33/vWKZMzqeR3ZpnIUUZBKJIroCkx+oEaeczxK5/DBcc
t7cgRzglxN2qg60fApXAf3SDcJ/+weCZKL1nGw==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
Vjtlu8KNjnlNuUIE5zPRhhb8tB0OK/vR9xaBOqOYDrP2jeqyxMSFwVjyddbpvhJa4cs7tpaKRfqn
s4JFJ7oeyKOadS9yc/j1irJpOQQ4riipe4vewDCIq71FwpXqXOnRlt26x0r5rH9Y5eNCMItZs5II
8VnEtl8vauM5POdGNhFUGryFciFJg/7/xFV29uZxlno+WssvhIerE0b6i4Yj6PdEVf4KX2tMA8l9
g+sUhj5pwuErpZh8WwZYeve4N9FuVSUYlMmxJgpjPBPRdHXOtONBerkAJMxrr/1DhwILKg0RB3sm
rGYB7e6AiN9fJHD89spJ4K1S4h200ROiEbpNug==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
G43T8ZCfcyBws9KaAojYCDvIQxBJSUDk3BWoc7oxKs/Bh7fzJ8yxhRl3C4UER8pby+YR52a1OhxH
Gpcoj3PHLWs8FpQkDOgIbp7KEdqdbJ/7IjPbOWyn+Mjgni7Jk9ZsKLq023EGhEwxyz8KR492uBhP
y2S7Pkb9myeTsa6kHt6qseaYyHJG4Tt6iwEaQSFLscOQwGw2eNnH3Bm6v4ZEqL0W0iIpBqYvpeiE
GJApSzBSZ30dACWN2sN0OuBC0/IXNmR+syVqSB+PO/GN1n1p9E+ltyzmOgWeWiqBwxJhstmViafi
01TSaGccEU1yzCSNTWINZ7UhLf+0zGvHXdPZRblwHA91uxGramDe4ElhhYOLpbY8aKN1Tvst37Lw
Ev1cq+WJTrArjWnNufDZAxwO0huX9sDiT19/v28kSfYeTzFRxcyjCSRSjUxhmYMR+EM8DNfpvWFu
V2tqwwoQ35phMEIidKsu81KHd6hjUph5Ii3jbgSuDXYqHydSoflU4FZT

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
LTVGG4EqxAN35+EjEQ5dQgqkhUon8FKa6+oaA5F3/XQpOpJaz5NletAny4izGuEj/Rcko5Mb15Sv
55lokHX4MQDMfJEvj/xRT2uEHXNljDKmKN8zikxCTdy9H1PdStFfNS1CWujTtex7/zc9dxqgOd67
QcK7WbgKgh04q+osXEo4VG7R4xmwNDdiprgPhEOw+q0jLkLX9kdvNuzZ4KkdTBFHG2q2Ho4epXzg
wTRR/KDnf9ffxfSFCsxB49EOByzVzzdO2bud/VCR5VKw5dgQ3uTI6BTBEGKOe0igY+nZ2l6VtFv3
OL3+xEJUZheoPKRNA62H+2zw/prkdd2r+oBWOA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
GYIUU+oeYipI+167KOumjvJh5Sqpje+9mOHCPoLWIiCVxAfrquQwvu9CkR9SpVdvNuHEq/odqwfr
LlJ1q9+kL5lowqCX0fuMSXJJ6kPnJOFQsVNnIImbqpuBTXTOoAPZFJgadxjJ0bYB8JdJVX94qgx/
e0JBCT1U5JHe1xH6VxagYg4CpoPUbx3qbEoHwYoqA64Sffl9My0HEU+qjZ9NJyjuG0zSrzJ7Zzdo
kB61rLibTBgXLiyXAOE6tqWBCcCJoMKqgsdeui2xcukLWAVvhVPEvlkRbIzGtqY8KhT/ozAag1Dt
yAfGucr5vmp8NZVxH59iHio/4Lnw/SzGlhrH4A==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
PzjDn0ionqzEy9TFEgLHU5pBlCJZe/lVRMLe0krH8DTie5EaWgLWUREpjE1oyiUeEMFXUA/acAw5
+5Kt4AfAZ2lwU4DxqySxTZvYgiYJaRGEl84+bQc51M9Go+M3HoZqPAgmEyYoWB/+dq5G2zdBh/5b
yvx+nwqWkRchSnkkWal+lqLXJvJRFlsw24umNvsihLUdk5eVNqriAg63sv/nwBdINveGIp+FfIDA
36gQ9K94MDdlNuoEQoHLxu9oYXJcYGavu5MCQ53Gc03sk352ejMtDW0Sktuey36mtf4Um70CqT1L
c4wvyG7jRd5QhHm39CEHG+GgtAlBgBw3/CoKGA==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 32240)
`protect data_block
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
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem is
  port (
    inverter_op_net : out STD_LOGIC;
    d : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem : entity is "newton_rhapson_subsystem";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem is
begin
inverter: entity work.design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_4
     port map (
      clk => clk,
      d(0) => d(0),
      i_en(0) => i_en(0),
      inverter_op_net => inverter_op_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem1 is
  port (
    inverter_op_net : out STD_LOGIC;
    \op_mem_22_20_reg[0]\ : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem1 : entity is "newton_rhapson_subsystem1";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem1;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem1 is
begin
inverter: entity work.design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9_3
     port map (
      clk => clk,
      inverter_op_net => inverter_op_net,
      \op_mem_22_20_reg[0]_0\ => \op_mem_22_20_reg[0]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem2 is
  port (
    inverter_op_net : out STD_LOGIC;
    \op_mem_22_20_reg[0]\ : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem2 : entity is "newton_rhapson_subsystem2";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem2;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem2 is
begin
inverter: entity work.design_p2_Newton_Rhapson_0_0_sysgen_inverter_9a72c429f9
     port map (
      clk => clk,
      inverter_op_net => inverter_op_net,
      \op_mem_22_20_reg[0]_0\ => \op_mem_22_20_reg[0]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_synth_reg is
  port (
    q : out STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_synth_reg : entity is "synth_reg";
end design_p2_Newton_Rhapson_0_0_synth_reg;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_synth_reg is
begin
\partial_one.last_srlc33e\: entity work.design_p2_Newton_Rhapson_0_0_srlc33e
     port map (
      clk => clk,
      i_b(31 downto 0) => i_b(31 downto 0),
      q(31 downto 0) => q(31 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_synth_reg__parameterized1\ is
  port (
    q : out STD_LOGIC_VECTOR ( 0 to 0 );
    d : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_synth_reg__parameterized1\ : entity is "synth_reg";
end \design_p2_Newton_Rhapson_0_0_synth_reg__parameterized1\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_synth_reg__parameterized1\ is
begin
\partial_one.last_srlc33e\: entity work.\design_p2_Newton_Rhapson_0_0_srlc33e__parameterized1\
     port map (
      clk => clk,
      d(0) => d(0),
      q(0) => q(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_synth_reg__parameterized3\ is
  port (
    q : out STD_LOGIC_VECTOR ( 0 to 0 );
    d : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_synth_reg__parameterized3\ : entity is "synth_reg";
end \design_p2_Newton_Rhapson_0_0_synth_reg__parameterized3\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_synth_reg__parameterized3\ is
begin
\partial_one.last_srlc33e\: entity work.\design_p2_Newton_Rhapson_0_0_srlc33e__parameterized3\
     port map (
      clk => clk,
      d(0) => d(0),
      q(0) => q(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1\ is
  port (
    o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    logical_y_net : in STD_LOGIC;
    i : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1\ : entity is "synth_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1\
     port map (
      clk => clk,
      i(31 downto 0) => i(31 downto 0),
      logical_y_net => logical_y_net,
      o(31 downto 0) => o(31 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_5\ is
  port (
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 );
    ce : in STD_LOGIC;
    i : in STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_5\ : entity is "synth_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_5\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_5\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_6\
     port map (
      ce => ce,
      clk => clk,
      gateway_out(32 downto 0) => gateway_out(32 downto 0),
      i(32 downto 0) => i(32 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_9\ is
  port (
    o : out STD_LOGIC_VECTOR ( 32 downto 0 );
    logical_y_net : in STD_LOGIC;
    i : in STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_9\ : entity is "synth_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_9\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_9\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized1_10\
     port map (
      clk => clk,
      i(32 downto 0) => i(32 downto 0),
      logical_y_net => logical_y_net,
      o(32 downto 0) => o(32 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3\ is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    d : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3\ : entity is "synth_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3\
     port map (
      CE => CE,
      SINIT => SINIT,
      clk => clk,
      d(0) => d(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3_7\ is
  port (
    register3_q_net : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    q : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3_7\ : entity is "synth_reg_w_init";
end \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3_7\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3_7\ is
begin
\latency_gt_0.fd_array[1].reg_comp\: entity work.\design_p2_Newton_Rhapson_0_0_single_reg_w_init__parameterized3_8\
     port map (
      SINIT => SINIT,
      clk => clk,
      q(0) => q(0),
      register3_q_net => register3_q_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_xpm_memory_sprom is
  port (
    out1 : out STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC;
    addra : in STD_LOGIC_VECTOR ( 9 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_xpm_memory_sprom : entity is "xpm_memory_sprom";
end design_p2_Newton_Rhapson_0_0_xpm_memory_sprom;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_xpm_memory_sprom is
  signal logical11_y_net : STD_LOGIC;
  signal NLW_xpm_memory_base_inst_dbiterra_UNCONNECTED : STD_LOGIC;
  signal NLW_xpm_memory_base_inst_dbiterrb_UNCONNECTED : STD_LOGIC;
  signal NLW_xpm_memory_base_inst_sbiterra_UNCONNECTED : STD_LOGIC;
  signal NLW_xpm_memory_base_inst_sbiterrb_UNCONNECTED : STD_LOGIC;
  signal NLW_xpm_memory_base_inst_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 32 downto 0 );
  attribute ADDR_WIDTH_A : integer;
  attribute ADDR_WIDTH_A of xpm_memory_base_inst : label is 11;
  attribute ADDR_WIDTH_B : integer;
  attribute ADDR_WIDTH_B of xpm_memory_base_inst : label is 11;
  attribute AUTO_SLEEP_TIME : integer;
  attribute AUTO_SLEEP_TIME of xpm_memory_base_inst : label is 0;
  attribute BYTE_WRITE_WIDTH_A : integer;
  attribute BYTE_WRITE_WIDTH_A of xpm_memory_base_inst : label is 33;
  attribute BYTE_WRITE_WIDTH_B : integer;
  attribute BYTE_WRITE_WIDTH_B of xpm_memory_base_inst : label is 33;
  attribute CASCADE_HEIGHT : integer;
  attribute CASCADE_HEIGHT of xpm_memory_base_inst : label is 0;
  attribute CLOCKING_MODE : integer;
  attribute CLOCKING_MODE of xpm_memory_base_inst : label is 0;
  attribute ECC_BIT_RANGE : string;
  attribute ECC_BIT_RANGE of xpm_memory_base_inst : label is "[7:0]";
  attribute ECC_MODE : integer;
  attribute ECC_MODE of xpm_memory_base_inst : label is 0;
  attribute ECC_TYPE : string;
  attribute ECC_TYPE of xpm_memory_base_inst : label is "NONE";
  attribute IGNORE_INIT_SYNTH : integer;
  attribute IGNORE_INIT_SYNTH of xpm_memory_base_inst : label is 0;
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of xpm_memory_base_inst : label is "soft";
  attribute MAX_NUM_CHAR : integer;
  attribute MAX_NUM_CHAR of xpm_memory_base_inst : label is 0;
  attribute \MEM.ADDRESS_SPACE\ : boolean;
  attribute \MEM.ADDRESS_SPACE\ of xpm_memory_base_inst : label is std.standard.true;
  attribute \MEM.ADDRESS_SPACE_BEGIN\ : integer;
  attribute \MEM.ADDRESS_SPACE_BEGIN\ of xpm_memory_base_inst : label is 0;
  attribute \MEM.ADDRESS_SPACE_DATA_LSB\ : integer;
  attribute \MEM.ADDRESS_SPACE_DATA_LSB\ of xpm_memory_base_inst : label is 0;
  attribute \MEM.ADDRESS_SPACE_DATA_MSB\ : integer;
  attribute \MEM.ADDRESS_SPACE_DATA_MSB\ of xpm_memory_base_inst : label is 32;
  attribute \MEM.ADDRESS_SPACE_END\ : integer;
  attribute \MEM.ADDRESS_SPACE_END\ of xpm_memory_base_inst : label is 2047;
  attribute \MEM.CORE_MEMORY_WIDTH\ : integer;
  attribute \MEM.CORE_MEMORY_WIDTH\ of xpm_memory_base_inst : label is 33;
  attribute MEMORY_INIT_FILE : string;
  attribute MEMORY_INIT_FILE of xpm_memory_base_inst : label is "xpm_bc3bbe_vivado.mem";
  attribute MEMORY_INIT_PARAM : string;
  attribute MEMORY_INIT_PARAM of xpm_memory_base_inst : label is "";
  attribute MEMORY_OPTIMIZATION : string;
  attribute MEMORY_OPTIMIZATION of xpm_memory_base_inst : label is "true";
  attribute MEMORY_PRIMITIVE : integer;
  attribute MEMORY_PRIMITIVE of xpm_memory_base_inst : label is 2;
  attribute MEMORY_SIZE : integer;
  attribute MEMORY_SIZE of xpm_memory_base_inst : label is 67584;
  attribute MEMORY_TYPE : integer;
  attribute MEMORY_TYPE of xpm_memory_base_inst : label is 3;
  attribute MESSAGE_CONTROL : integer;
  attribute MESSAGE_CONTROL of xpm_memory_base_inst : label is 0;
  attribute NUM_CHAR_LOC : integer;
  attribute NUM_CHAR_LOC of xpm_memory_base_inst : label is 0;
  attribute P_ECC_MODE : string;
  attribute P_ECC_MODE of xpm_memory_base_inst : label is "no_ecc";
  attribute P_ENABLE_BYTE_WRITE_A : integer;
  attribute P_ENABLE_BYTE_WRITE_A of xpm_memory_base_inst : label is 0;
  attribute P_ENABLE_BYTE_WRITE_B : integer;
  attribute P_ENABLE_BYTE_WRITE_B of xpm_memory_base_inst : label is 0;
  attribute P_MAX_DEPTH_DATA : integer;
  attribute P_MAX_DEPTH_DATA of xpm_memory_base_inst : label is 2048;
  attribute P_MEMORY_OPT : string;
  attribute P_MEMORY_OPT of xpm_memory_base_inst : label is "yes";
  attribute P_MEMORY_PRIMITIVE : string;
  attribute P_MEMORY_PRIMITIVE of xpm_memory_base_inst : label is "block";
  attribute P_MIN_WIDTH_DATA : integer;
  attribute P_MIN_WIDTH_DATA of xpm_memory_base_inst : label is 33;
  attribute P_MIN_WIDTH_DATA_A : integer;
  attribute P_MIN_WIDTH_DATA_A of xpm_memory_base_inst : label is 33;
  attribute P_MIN_WIDTH_DATA_B : integer;
  attribute P_MIN_WIDTH_DATA_B of xpm_memory_base_inst : label is 33;
  attribute P_MIN_WIDTH_DATA_ECC : integer;
  attribute P_MIN_WIDTH_DATA_ECC of xpm_memory_base_inst : label is 33;
  attribute P_MIN_WIDTH_DATA_LDW : integer;
  attribute P_MIN_WIDTH_DATA_LDW of xpm_memory_base_inst : label is 4;
  attribute P_MIN_WIDTH_DATA_SHFT : integer;
  attribute P_MIN_WIDTH_DATA_SHFT of xpm_memory_base_inst : label is 33;
  attribute P_NUM_COLS_WRITE_A : integer;
  attribute P_NUM_COLS_WRITE_A of xpm_memory_base_inst : label is 1;
  attribute P_NUM_COLS_WRITE_B : integer;
  attribute P_NUM_COLS_WRITE_B of xpm_memory_base_inst : label is 1;
  attribute P_NUM_ROWS_READ_A : integer;
  attribute P_NUM_ROWS_READ_A of xpm_memory_base_inst : label is 1;
  attribute P_NUM_ROWS_READ_B : integer;
  attribute P_NUM_ROWS_READ_B of xpm_memory_base_inst : label is 1;
  attribute P_NUM_ROWS_WRITE_A : integer;
  attribute P_NUM_ROWS_WRITE_A of xpm_memory_base_inst : label is 1;
  attribute P_NUM_ROWS_WRITE_B : integer;
  attribute P_NUM_ROWS_WRITE_B of xpm_memory_base_inst : label is 1;
  attribute P_SDP_WRITE_MODE : string;
  attribute P_SDP_WRITE_MODE of xpm_memory_base_inst : label is "yes";
  attribute P_WIDTH_ADDR_LSB_READ_A : integer;
  attribute P_WIDTH_ADDR_LSB_READ_A of xpm_memory_base_inst : label is 0;
  attribute P_WIDTH_ADDR_LSB_READ_B : integer;
  attribute P_WIDTH_ADDR_LSB_READ_B of xpm_memory_base_inst : label is 0;
  attribute P_WIDTH_ADDR_LSB_WRITE_A : integer;
  attribute P_WIDTH_ADDR_LSB_WRITE_A of xpm_memory_base_inst : label is 0;
  attribute P_WIDTH_ADDR_LSB_WRITE_B : integer;
  attribute P_WIDTH_ADDR_LSB_WRITE_B of xpm_memory_base_inst : label is 0;
  attribute P_WIDTH_ADDR_READ_A : integer;
  attribute P_WIDTH_ADDR_READ_A of xpm_memory_base_inst : label is 11;
  attribute P_WIDTH_ADDR_READ_B : integer;
  attribute P_WIDTH_ADDR_READ_B of xpm_memory_base_inst : label is 11;
  attribute P_WIDTH_ADDR_WRITE_A : integer;
  attribute P_WIDTH_ADDR_WRITE_A of xpm_memory_base_inst : label is 11;
  attribute P_WIDTH_ADDR_WRITE_B : integer;
  attribute P_WIDTH_ADDR_WRITE_B of xpm_memory_base_inst : label is 11;
  attribute P_WIDTH_COL_WRITE_A : integer;
  attribute P_WIDTH_COL_WRITE_A of xpm_memory_base_inst : label is 33;
  attribute P_WIDTH_COL_WRITE_B : integer;
  attribute P_WIDTH_COL_WRITE_B of xpm_memory_base_inst : label is 33;
  attribute READ_DATA_WIDTH_A : integer;
  attribute READ_DATA_WIDTH_A of xpm_memory_base_inst : label is 33;
  attribute READ_DATA_WIDTH_B : integer;
  attribute READ_DATA_WIDTH_B of xpm_memory_base_inst : label is 33;
  attribute READ_LATENCY_A : integer;
  attribute READ_LATENCY_A of xpm_memory_base_inst : label is 1;
  attribute READ_LATENCY_B : integer;
  attribute READ_LATENCY_B of xpm_memory_base_inst : label is 1;
  attribute READ_RESET_VALUE_A : string;
  attribute READ_RESET_VALUE_A of xpm_memory_base_inst : label is "0";
  attribute READ_RESET_VALUE_B : string;
  attribute READ_RESET_VALUE_B of xpm_memory_base_inst : label is "0";
  attribute RST_MODE_A : string;
  attribute RST_MODE_A of xpm_memory_base_inst : label is "SYNC";
  attribute RST_MODE_B : string;
  attribute RST_MODE_B of xpm_memory_base_inst : label is "SYNC";
  attribute SIM_ASSERT_CHK : integer;
  attribute SIM_ASSERT_CHK of xpm_memory_base_inst : label is 0;
  attribute USE_EMBEDDED_CONSTRAINT : integer;
  attribute USE_EMBEDDED_CONSTRAINT of xpm_memory_base_inst : label is 0;
  attribute USE_MEM_INIT : integer;
  attribute USE_MEM_INIT of xpm_memory_base_inst : label is 1;
  attribute USE_MEM_INIT_MMI : integer;
  attribute USE_MEM_INIT_MMI of xpm_memory_base_inst : label is 0;
  attribute VERSION : integer;
  attribute VERSION of xpm_memory_base_inst : label is 0;
  attribute WAKEUP_TIME : integer;
  attribute WAKEUP_TIME of xpm_memory_base_inst : label is 0;
  attribute WRITE_DATA_WIDTH_A : integer;
  attribute WRITE_DATA_WIDTH_A of xpm_memory_base_inst : label is 33;
  attribute WRITE_DATA_WIDTH_B : integer;
  attribute WRITE_DATA_WIDTH_B of xpm_memory_base_inst : label is 33;
  attribute WRITE_MODE_A : integer;
  attribute WRITE_MODE_A of xpm_memory_base_inst : label is 1;
  attribute WRITE_MODE_B : integer;
  attribute WRITE_MODE_B of xpm_memory_base_inst : label is 1;
  attribute WRITE_PROTECT : integer;
  attribute WRITE_PROTECT of xpm_memory_base_inst : label is 1;
  attribute XPM_MODULE : string;
  attribute XPM_MODULE of xpm_memory_base_inst : label is "TRUE";
  attribute rsta_loop_iter : integer;
  attribute rsta_loop_iter of xpm_memory_base_inst : label is 36;
  attribute rstb_loop_iter : integer;
  attribute rstb_loop_iter of xpm_memory_base_inst : label is 36;
begin
xpm_memory_base_inst: entity work.design_p2_Newton_Rhapson_0_0_xpm_memory_base
     port map (
      addra(10 downto 1) => addra(9 downto 0),
      addra(0) => logical11_y_net,
      addrb(10 downto 0) => B"00000000000",
      clka => clk,
      clkb => '0',
      dbiterra => NLW_xpm_memory_base_inst_dbiterra_UNCONNECTED,
      dbiterrb => NLW_xpm_memory_base_inst_dbiterrb_UNCONNECTED,
      dina(32 downto 0) => B"000000000000000000000000000000000",
      dinb(32 downto 0) => B"000000000000000000000000000000000",
      douta(32 downto 0) => out1(32 downto 0),
      doutb(32 downto 0) => NLW_xpm_memory_base_inst_doutb_UNCONNECTED(32 downto 0),
      ena => '1',
      enb => '0',
      injectdbiterra => '0',
      injectdbiterrb => '0',
      injectsbiterra => '0',
      injectsbiterrb => '0',
      regcea => '1',
      regceb => '0',
      rsta => '0',
      rstb => '0',
      sbiterra => NLW_xpm_memory_base_inst_sbiterra_UNCONNECTED,
      sbiterrb => NLW_xpm_memory_base_inst_sbiterrb_UNCONNECTED,
      sleep => '0',
      wea(0) => '0',
      web(0) => '0'
    );
xpm_memory_base_inst_i_11: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => i_b(1),
      I1 => i_b(0),
      O => logical11_y_net
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
Nyn9brmULPvy4LNDzOant0oZPO2x6xf+g+y7HAiKeovisLvuCmPA41+4gTdtO9BGW+UgFCPFLNdD
ewAL2tInJFLuqEWw/LKrMHbcRDVy5W2mIWOtzaRWI2vnKetJMTqxDwz2gc6vmPSNkxoReWhD1o3K
3yQI8P03CE3kB9Nup5ToMRd+ZXpl2WSW3VAy/2ZyhINHP4DoNXrxqkMXX6LzKM2nRDl+8M6YlPX/
95dQhMJ9w/J1ItI1TAUYFE3bwa5qBMOmnLsp8nN79CRRhj3OAf4Z56JoGvy+jWTpUlAOkOkR977n
G47KF2URQC9hkhKr7XdXx8dMHhzyDGgL/c/WtQ==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
JlPFriqW+di5LzkdoPggtmWlSWPFt7hr3jJp8LbGmUSfm5ZEjp1PsHCzDycfiGsbNkSskNflRx95
e8v/LbPLi+f9TEJ2isEhr65n8qW0IonGvtsMj8wxuqrMCnU0xwQm9JXVAuMUnA1OOR4EKxuSkQCF
OsUIm/qV2QBYkbBVDM6cpL3aXOa5mCNcffTLq5YUmcUQZZLYZaOAhwYRUdC02DCYexbA0oNXiO7t
/QKpNw+1A5hiYljzJcMTqhXLFzNVhNsGflBQdjlgLaljqVhcCyUCGlTEkIxGT4/wnSSKBsL3Pa8O
C0Qx5XZCo04ntPt8cjpC9+FsuzkRm017SJg0Ow==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 137296)
`protect data_block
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
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xlconvert is
  port (
    q : out STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlconvert : entity is "newton_rhapson_xlconvert";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xlconvert;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlconvert is
begin
\latency_test.reg\: entity work.design_p2_Newton_Rhapson_0_0_synth_reg
     port map (
      clk => clk,
      i_b(31 downto 0) => i_b(31 downto 0),
      q(31 downto 0) => q(31 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay is
  port (
    q : out STD_LOGIC_VECTOR ( 0 to 0 );
    d : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay : entity is "newton_rhapson_xldelay";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay is
begin
\srl_delay.synth_reg_srl_inst\: entity work.\design_p2_Newton_Rhapson_0_0_synth_reg__parameterized1\
     port map (
      clk => clk,
      d(0) => d(0),
      q(0) => q(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay__parameterized0\ is
  port (
    q : out STD_LOGIC_VECTOR ( 0 to 0 );
    d : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay__parameterized0\ : entity is "newton_rhapson_xldelay";
end \design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay__parameterized0\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay__parameterized0\ is
begin
\srl_delay.synth_reg_srl_inst\: entity work.\design_p2_Newton_Rhapson_0_0_synth_reg__parameterized3\
     port map (
      clk => clk,
      d(0) => d(0),
      q(0) => q(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister is
  port (
    o : out STD_LOGIC_VECTOR ( 32 downto 0 );
    logical_y_net : in STD_LOGIC;
    i : in STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister : entity is "newton_rhapson_xlregister";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister is
begin
synth_reg_inst: entity work.\design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_9\
     port map (
      clk => clk,
      i(32 downto 0) => i(32 downto 0),
      logical_y_net => logical_y_net,
      o(32 downto 0) => o(32 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_0 is
  port (
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 );
    ce : in STD_LOGIC;
    i : in STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_0 : entity is "newton_rhapson_xlregister";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_0;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_0 is
begin
synth_reg_inst: entity work.\design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1_5\
     port map (
      ce => ce,
      clk => clk,
      gateway_out(32 downto 0) => gateway_out(32 downto 0),
      i(32 downto 0) => i(32 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_2 is
  port (
    o : out STD_LOGIC_VECTOR ( 31 downto 0 );
    logical_y_net : in STD_LOGIC;
    i : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_2 : entity is "newton_rhapson_xlregister";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_2;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_2 is
begin
synth_reg_inst: entity work.\design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized1\
     port map (
      clk => clk,
      i(31 downto 0) => i(31 downto 0),
      logical_y_net => logical_y_net,
      o(31 downto 0) => o(31 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0\ is
  port (
    register3_q_net : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    q : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0\ : entity is "newton_rhapson_xlregister";
end \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0\ is
begin
synth_reg_inst: entity work.\design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3_7\
     port map (
      SINIT => SINIT,
      clk => clk,
      q(0) => q(0),
      register3_q_net => register3_q_net
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0_1\ is
  port (
    CE : out STD_LOGIC;
    SINIT : in STD_LOGIC;
    d : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0_1\ : entity is "newton_rhapson_xlregister";
end \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0_1\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0_1\ is
begin
synth_reg_inst: entity work.\design_p2_Newton_Rhapson_0_0_synth_reg_w_init__parameterized3\
     port map (
      CE => CE,
      SINIT => SINIT,
      clk => clk,
      d(0) => d(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xlsprom is
  port (
    out1 : out STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC;
    addra : in STD_LOGIC_VECTOR ( 9 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlsprom : entity is "newton_rhapson_xlsprom";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xlsprom;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlsprom is
begin
xpm_memory_sprom_inst: entity work.design_p2_Newton_Rhapson_0_0_xpm_memory_sprom
     port map (
      addra(9 downto 0) => addra(9 downto 0),
      clk => clk,
      i_b(1 downto 0) => i_b(1 downto 0),
      out1(32 downto 0) => out1(32 downto 0)
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
W0lHHopfyAgfIoPtGb0W5v+OtPv8THlJrmml9HsDc9SGzaw1X7B9U3NhJ6CAWdg0dbMSLGyvymx/
EKcmayd+Gn2A/v01hquLvqeru1WyWylnG78ZgdzEKHItyRaue+oo7v2QMBIGCH5K86tUtT4OLYUC
mCCRqj9rj+mXHCc8SmY6ZYU+ftQUlSvuX3bMbSWG1Am8Bo8G4VSdRll+fDZNe/2CNAYFJNVqXl5l
XYmK+1aRcZRm5P38QaDmtc/AvPgw7TR6pA/nbR3hp5Ks2hnZ/XO9K/UuoUgEAvL7j/73WvYZpyx7
aCAuiIJt0xVasyGiIfY2MvNZFaIuTxNTz+Eqkg==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
2v9aNCq0k5uB8rKJbs4HHQQU+0u9hCDoK9GWhJnt4HueokHqedRLhBe3kNRIf34Gy+6gQSuFvZCz
k+2wwdJvjvvbM4vBmwq65HlbZKR3vT2BxN4fQO75jtxLb2HZLAeLzXFtZpP48np7YD2Zk7pnE9ce
2FuVFqHrwI0W0+yxTTXwgIKGwHkSkMrUdxfsllfEtIZE15WXoHmAKnLsDEBOXG11jV4KDEo4tUEp
Kee/0pjMYwYtrGeKJRKl723vpWk0eVzGG5u/bYhc41S+hSJuZyG6izD946a6NP+lKSuvTX46gN9s
NsRbUkF/+vPIXdzPBMRYUWyFb7qlINugUGL7PQ==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 23760)
`protect data_block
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
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_reductor_for_x0 is
  port (
    out1 : out STD_LOGIC_VECTOR ( 32 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_reductor_for_x0 : entity is "newton_rhapson_reductor_for_x0";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_reductor_for_x0;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_reductor_for_x0 is
  signal logical10_y_net : STD_LOGIC;
  signal logical1_y_net : STD_LOGIC;
  signal logical2_y_net : STD_LOGIC;
  signal logical3_y_net : STD_LOGIC;
  signal logical4_y_net : STD_LOGIC;
  signal logical5_y_net : STD_LOGIC;
  signal logical6_y_net : STD_LOGIC;
  signal logical7_y_net : STD_LOGIC;
  signal logical8_y_net : STD_LOGIC;
  signal logical9_y_net : STD_LOGIC;
begin
logical1: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57
     port map (
      addra(0) => logical1_y_net,
      i_b(2 downto 0) => i_b(28 downto 26)
    );
logical10: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_11
     port map (
      addra(0) => logical10_y_net,
      i_b(2 downto 0) => i_b(4 downto 2)
    );
logical2: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_12
     port map (
      addra(0) => logical2_y_net,
      i_b(2 downto 0) => i_b(25 downto 23)
    );
logical3: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_13
     port map (
      addra(0) => logical3_y_net,
      i_b(2 downto 0) => i_b(31 downto 29)
    );
logical4: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_14
     port map (
      addra(0) => logical4_y_net,
      i_b(2 downto 0) => i_b(22 downto 20)
    );
logical5: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_15
     port map (
      addra(0) => logical5_y_net,
      i_b(2 downto 0) => i_b(19 downto 17)
    );
logical6: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_16
     port map (
      addra(0) => logical6_y_net,
      i_b(2 downto 0) => i_b(16 downto 14)
    );
logical7: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_17
     port map (
      addra(0) => logical7_y_net,
      i_b(2 downto 0) => i_b(13 downto 11)
    );
logical8: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_18
     port map (
      addra(0) => logical8_y_net,
      i_b(2 downto 0) => i_b(10 downto 8)
    );
logical9: entity work.design_p2_Newton_Rhapson_0_0_sysgen_logical_064326dc57_19
     port map (
      addra(0) => logical9_y_net,
      i_b(2 downto 0) => i_b(7 downto 5)
    );
rom: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xlsprom
     port map (
      addra(9) => logical3_y_net,
      addra(8) => logical1_y_net,
      addra(7) => logical2_y_net,
      addra(6) => logical4_y_net,
      addra(5) => logical5_y_net,
      addra(4) => logical6_y_net,
      addra(3) => logical7_y_net,
      addra(2) => logical8_y_net,
      addra(1) => logical9_y_net,
      addra(0) => logical10_y_net,
      clk => clk,
      i_b(1 downto 0) => i_b(1 downto 0),
      out1(32 downto 0) => out1(32 downto 0)
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
O173OeXY/GVxwbS/Ddy8CLDYXKLtdSDV6d4yIiLI79ae5xCDfE5QEQNn5tJIYYVJQfmQXqJE5jWA
UNnAUvM3coxSHGrHWtLz2YvWpsuR/2gDHH7yXUVAX8kqKqx9sX7NPyyxZrjS84fl7mIakwYatB9i
5iqfghOJCm6iPLWYPcVMEvNe3Burx69GuXfQ1GaTur8feP4UpnGrx98EX/XFzk+EVJlZzd83NbWc
yU7/U9PqUx8mPZDL2G38NqEaay4j5SGH0m+NHfwhNLH1mqbRXcx//OyEZlwnSz+fnN0bbmSstf7b
8eBzWcgZZzYCzfVOqjMqdaHxqWsSNRmb6yzKGQ==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
Cles1w9wPtOIHPk9NVbMB9rUhMDorDXxhARkQ8wBrh5GcFdFPVstt2takQI45KSpNbjFMCpFYYpc
vHP8Z8W7Kl4uUvP486jUDz0uZ4LAEABHUFUblinu0O8IwL8PGEj30uoGD4qSf2PW7IRmcOOri29S
gTq3BfI86dkd+C+t3GNJ8y2f7L/Rg6Mhbw9bgK2jdSFj9XiECOWIRaKIg3Yc/geQbdRrfdiWlu4x
64swoUwUyPZuORo+HYbzwplX7AyFHOKDgpqVAjN18IkJ7l6554w/g3EaItWyrdE+G4mHf0Kpzb+k
+PyZhgGbCrnytcOQTEr/T42lRs4g7aNXawzm+Q==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 28496)
`protect data_block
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
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0 is
  port (
    CLK : in STD_LOGIC;
    A : in STD_LOGIC_VECTOR ( 32 downto 0 );
    B : in STD_LOGIC_VECTOR ( 32 downto 0 );
    CE : in STD_LOGIC;
    SCLR : in STD_LOGIC;
    P : out STD_LOGIC_VECTOR ( 65 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0 : entity is "newton_rhapson_mult_gen_v12_0_i0,mult_gen_v12_0_18,{}";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0 : entity is "newton_rhapson_mult_gen_v12_0_i0";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0 : entity is "mult_gen_v12_0_18,Vivado 2022.2";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^p\ : STD_LOGIC_VECTOR ( 48 downto 16 );
  signal NLW_U0_P_UNCONNECTED : STD_LOGIC_VECTOR ( 65 downto 0 );
  signal NLW_U0_PCASC_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_U0_ZERO_DETECT_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute C_CCM_IMP : integer;
  attribute C_CCM_IMP of U0 : label is 0;
  attribute C_CE_OVERRIDES_SCLR : integer;
  attribute C_CE_OVERRIDES_SCLR of U0 : label is 1;
  attribute C_HAS_CE : integer;
  attribute C_HAS_CE of U0 : label is 1;
  attribute C_HAS_SCLR : integer;
  attribute C_HAS_SCLR of U0 : label is 1;
  attribute C_HAS_ZERO_DETECT : integer;
  attribute C_HAS_ZERO_DETECT of U0 : label is 0;
  attribute C_MODEL_TYPE : integer;
  attribute C_MODEL_TYPE of U0 : label is 0;
  attribute C_MULT_TYPE : integer;
  attribute C_MULT_TYPE of U0 : label is 1;
  attribute C_OPTIMIZE_GOAL : integer;
  attribute C_OPTIMIZE_GOAL of U0 : label is 1;
  attribute C_OUT_HIGH : integer;
  attribute C_OUT_HIGH of U0 : label is 65;
  attribute C_OUT_LOW : integer;
  attribute C_OUT_LOW of U0 : label is 0;
  attribute C_ROUND_OUTPUT : integer;
  attribute C_ROUND_OUTPUT of U0 : label is 0;
  attribute C_ROUND_PT : integer;
  attribute C_ROUND_PT of U0 : label is 0;
  attribute C_VERBOSITY : integer;
  attribute C_VERBOSITY of U0 : label is 0;
  attribute C_XDEVICEFAMILY : string;
  attribute C_XDEVICEFAMILY of U0 : label is "zynquplus";
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of U0 : label is "soft";
  attribute c_a_type : integer;
  attribute c_a_type of U0 : label is 1;
  attribute c_a_width : integer;
  attribute c_a_width of U0 : label is 33;
  attribute c_b_type : integer;
  attribute c_b_type of U0 : label is 0;
  attribute c_b_value : string;
  attribute c_b_value of U0 : label is "10000001";
  attribute c_b_width : integer;
  attribute c_b_width of U0 : label is 33;
  attribute c_latency : integer;
  attribute c_latency of U0 : label is 2;
  attribute downgradeipidentifiedwarnings of U0 : label is "yes";
  attribute is_du_within_envelope : string;
  attribute is_du_within_envelope of U0 : label is "true";
  attribute x_interface_info : string;
  attribute x_interface_info of CE : signal is "xilinx.com:signal:clockenable:1.0 ce_intf CE";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of CE : signal is "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH";
  attribute x_interface_info of CLK : signal is "xilinx.com:signal:clock:1.0 clk_intf CLK";
  attribute x_interface_parameter of CLK : signal is "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:b_intf:a_intf, ASSOCIATED_RESET sclr, ASSOCIATED_CLKEN ce, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of SCLR : signal is "xilinx.com:signal:reset:1.0 sclr_intf RST";
  attribute x_interface_parameter of SCLR : signal is "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute x_interface_info of A : signal is "xilinx.com:signal:data:1.0 a_intf DATA";
  attribute x_interface_parameter of A : signal is "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef";
  attribute x_interface_info of B : signal is "xilinx.com:signal:data:1.0 b_intf DATA";
  attribute x_interface_parameter of B : signal is "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef";
  attribute x_interface_info of P : signal is "xilinx.com:signal:data:1.0 p_intf DATA";
  attribute x_interface_parameter of P : signal is "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef";
begin
  P(65) <= \<const0>\;
  P(64) <= \<const0>\;
  P(63) <= \<const0>\;
  P(62) <= \<const0>\;
  P(61) <= \<const0>\;
  P(60) <= \<const0>\;
  P(59) <= \<const0>\;
  P(58) <= \<const0>\;
  P(57) <= \<const0>\;
  P(56) <= \<const0>\;
  P(55) <= \<const0>\;
  P(54) <= \<const0>\;
  P(53) <= \<const0>\;
  P(52) <= \<const0>\;
  P(51) <= \<const0>\;
  P(50) <= \<const0>\;
  P(49) <= \<const0>\;
  P(48 downto 16) <= \^p\(48 downto 16);
  P(15) <= \<const0>\;
  P(14) <= \<const0>\;
  P(13) <= \<const0>\;
  P(12) <= \<const0>\;
  P(11) <= \<const0>\;
  P(10) <= \<const0>\;
  P(9) <= \<const0>\;
  P(8) <= \<const0>\;
  P(7) <= \<const0>\;
  P(6) <= \<const0>\;
  P(5) <= \<const0>\;
  P(4) <= \<const0>\;
  P(3) <= \<const0>\;
  P(2) <= \<const0>\;
  P(1) <= \<const0>\;
  P(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_p2_Newton_Rhapson_0_0_mult_gen_v12_0_18
     port map (
      A(32) => '0',
      A(31 downto 0) => A(31 downto 0),
      B(32 downto 0) => B(32 downto 0),
      CE => '1',
      CLK => CLK,
      P(65 downto 49) => NLW_U0_P_UNCONNECTED(65 downto 49),
      P(48 downto 16) => \^p\(48 downto 16),
      P(15 downto 0) => NLW_U0_P_UNCONNECTED(15 downto 0),
      PCASC(47 downto 0) => NLW_U0_PCASC_UNCONNECTED(47 downto 0),
      SCLR => '0',
      ZERO_DETECT(1 downto 0) => NLW_U0_ZERO_DETECT_UNCONNECTED(1 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1 is
  port (
    CLK : in STD_LOGIC;
    A : in STD_LOGIC_VECTOR ( 33 downto 0 );
    B : in STD_LOGIC_VECTOR ( 32 downto 0 );
    CE : in STD_LOGIC;
    SCLR : in STD_LOGIC;
    P : out STD_LOGIC_VECTOR ( 66 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1 : entity is "newton_rhapson_mult_gen_v12_0_i1,mult_gen_v12_0_18,{}";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1 : entity is "newton_rhapson_mult_gen_v12_0_i1";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1 : entity is "mult_gen_v12_0_18,Vivado 2022.2";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1 is
  signal \<const0>\ : STD_LOGIC;
  signal \^p\ : STD_LOGIC_VECTOR ( 48 downto 16 );
  signal NLW_U0_P_UNCONNECTED : STD_LOGIC_VECTOR ( 66 downto 0 );
  signal NLW_U0_PCASC_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_U0_ZERO_DETECT_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute C_CCM_IMP : integer;
  attribute C_CCM_IMP of U0 : label is 0;
  attribute C_CE_OVERRIDES_SCLR : integer;
  attribute C_CE_OVERRIDES_SCLR of U0 : label is 1;
  attribute C_HAS_CE : integer;
  attribute C_HAS_CE of U0 : label is 1;
  attribute C_HAS_SCLR : integer;
  attribute C_HAS_SCLR of U0 : label is 1;
  attribute C_HAS_ZERO_DETECT : integer;
  attribute C_HAS_ZERO_DETECT of U0 : label is 0;
  attribute C_MODEL_TYPE : integer;
  attribute C_MODEL_TYPE of U0 : label is 0;
  attribute C_MULT_TYPE : integer;
  attribute C_MULT_TYPE of U0 : label is 1;
  attribute C_OPTIMIZE_GOAL : integer;
  attribute C_OPTIMIZE_GOAL of U0 : label is 1;
  attribute C_OUT_HIGH : integer;
  attribute C_OUT_HIGH of U0 : label is 66;
  attribute C_OUT_LOW : integer;
  attribute C_OUT_LOW of U0 : label is 0;
  attribute C_ROUND_OUTPUT : integer;
  attribute C_ROUND_OUTPUT of U0 : label is 0;
  attribute C_ROUND_PT : integer;
  attribute C_ROUND_PT of U0 : label is 0;
  attribute C_VERBOSITY : integer;
  attribute C_VERBOSITY of U0 : label is 0;
  attribute C_XDEVICEFAMILY : string;
  attribute C_XDEVICEFAMILY of U0 : label is "zynquplus";
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of U0 : label is "soft";
  attribute c_a_type : integer;
  attribute c_a_type of U0 : label is 0;
  attribute c_a_width : integer;
  attribute c_a_width of U0 : label is 34;
  attribute c_b_type : integer;
  attribute c_b_type of U0 : label is 0;
  attribute c_b_value : string;
  attribute c_b_value of U0 : label is "10000001";
  attribute c_b_width : integer;
  attribute c_b_width of U0 : label is 33;
  attribute c_latency : integer;
  attribute c_latency of U0 : label is 2;
  attribute downgradeipidentifiedwarnings of U0 : label is "yes";
  attribute is_du_within_envelope : string;
  attribute is_du_within_envelope of U0 : label is "true";
  attribute x_interface_info : string;
  attribute x_interface_info of CE : signal is "xilinx.com:signal:clockenable:1.0 ce_intf CE";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of CE : signal is "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH";
  attribute x_interface_info of CLK : signal is "xilinx.com:signal:clock:1.0 clk_intf CLK";
  attribute x_interface_parameter of CLK : signal is "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:b_intf:a_intf, ASSOCIATED_RESET sclr, ASSOCIATED_CLKEN ce, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of SCLR : signal is "xilinx.com:signal:reset:1.0 sclr_intf RST";
  attribute x_interface_parameter of SCLR : signal is "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute x_interface_info of A : signal is "xilinx.com:signal:data:1.0 a_intf DATA";
  attribute x_interface_parameter of A : signal is "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef";
  attribute x_interface_info of B : signal is "xilinx.com:signal:data:1.0 b_intf DATA";
  attribute x_interface_parameter of B : signal is "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef";
  attribute x_interface_info of P : signal is "xilinx.com:signal:data:1.0 p_intf DATA";
  attribute x_interface_parameter of P : signal is "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef";
begin
  P(66) <= \<const0>\;
  P(65) <= \<const0>\;
  P(64) <= \<const0>\;
  P(63) <= \<const0>\;
  P(62) <= \<const0>\;
  P(61) <= \<const0>\;
  P(60) <= \<const0>\;
  P(59) <= \<const0>\;
  P(58) <= \<const0>\;
  P(57) <= \<const0>\;
  P(56) <= \<const0>\;
  P(55) <= \<const0>\;
  P(54) <= \<const0>\;
  P(53) <= \<const0>\;
  P(52) <= \<const0>\;
  P(51) <= \<const0>\;
  P(50) <= \<const0>\;
  P(49) <= \<const0>\;
  P(48 downto 16) <= \^p\(48 downto 16);
  P(15) <= \<const0>\;
  P(14) <= \<const0>\;
  P(13) <= \<const0>\;
  P(12) <= \<const0>\;
  P(11) <= \<const0>\;
  P(10) <= \<const0>\;
  P(9) <= \<const0>\;
  P(8) <= \<const0>\;
  P(7) <= \<const0>\;
  P(6) <= \<const0>\;
  P(5) <= \<const0>\;
  P(4) <= \<const0>\;
  P(3) <= \<const0>\;
  P(2) <= \<const0>\;
  P(1) <= \<const0>\;
  P(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.\design_p2_Newton_Rhapson_0_0_mult_gen_v12_0_18__parameterized1\
     port map (
      A(33 downto 0) => A(33 downto 0),
      B(32 downto 0) => B(32 downto 0),
      CE => '1',
      CLK => CLK,
      P(66 downto 49) => NLW_U0_P_UNCONNECTED(66 downto 49),
      P(48 downto 16) => \^p\(48 downto 16),
      P(15 downto 0) => NLW_U0_P_UNCONNECTED(15 downto 0),
      PCASC(47 downto 0) => NLW_U0_PCASC_UNCONNECTED(47 downto 0),
      SCLR => '0',
      ZERO_DETECT(1 downto 0) => NLW_U0_ZERO_DETECT_UNCONNECTED(1 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2 is
  port (
    CLK : in STD_LOGIC;
    A : in STD_LOGIC_VECTOR ( 32 downto 0 );
    B : in STD_LOGIC_VECTOR ( 31 downto 0 );
    CE : in STD_LOGIC;
    SCLR : in STD_LOGIC;
    P : out STD_LOGIC_VECTOR ( 64 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2 : entity is "newton_rhapson_mult_gen_v12_0_i2,mult_gen_v12_0_18,{}";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2 : entity is "newton_rhapson_mult_gen_v12_0_i2";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2 : entity is "mult_gen_v12_0_18,Vivado 2022.2";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2 is
  signal \<const0>\ : STD_LOGIC;
  signal \^p\ : STD_LOGIC_VECTOR ( 48 downto 16 );
  signal NLW_U0_P_UNCONNECTED : STD_LOGIC_VECTOR ( 64 downto 0 );
  signal NLW_U0_PCASC_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_U0_ZERO_DETECT_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute C_CCM_IMP : integer;
  attribute C_CCM_IMP of U0 : label is 0;
  attribute C_CE_OVERRIDES_SCLR : integer;
  attribute C_CE_OVERRIDES_SCLR of U0 : label is 1;
  attribute C_HAS_CE : integer;
  attribute C_HAS_CE of U0 : label is 1;
  attribute C_HAS_SCLR : integer;
  attribute C_HAS_SCLR of U0 : label is 1;
  attribute C_HAS_ZERO_DETECT : integer;
  attribute C_HAS_ZERO_DETECT of U0 : label is 0;
  attribute C_MODEL_TYPE : integer;
  attribute C_MODEL_TYPE of U0 : label is 0;
  attribute C_MULT_TYPE : integer;
  attribute C_MULT_TYPE of U0 : label is 1;
  attribute C_OPTIMIZE_GOAL : integer;
  attribute C_OPTIMIZE_GOAL of U0 : label is 1;
  attribute C_OUT_HIGH : integer;
  attribute C_OUT_HIGH of U0 : label is 64;
  attribute C_OUT_LOW : integer;
  attribute C_OUT_LOW of U0 : label is 0;
  attribute C_ROUND_OUTPUT : integer;
  attribute C_ROUND_OUTPUT of U0 : label is 0;
  attribute C_ROUND_PT : integer;
  attribute C_ROUND_PT of U0 : label is 0;
  attribute C_VERBOSITY : integer;
  attribute C_VERBOSITY of U0 : label is 0;
  attribute C_XDEVICEFAMILY : string;
  attribute C_XDEVICEFAMILY of U0 : label is "zynquplus";
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of U0 : label is "soft";
  attribute c_a_type : integer;
  attribute c_a_type of U0 : label is 0;
  attribute c_a_width : integer;
  attribute c_a_width of U0 : label is 33;
  attribute c_b_type : integer;
  attribute c_b_type of U0 : label is 0;
  attribute c_b_value : string;
  attribute c_b_value of U0 : label is "10000001";
  attribute c_b_width : integer;
  attribute c_b_width of U0 : label is 32;
  attribute c_latency : integer;
  attribute c_latency of U0 : label is 2;
  attribute downgradeipidentifiedwarnings of U0 : label is "yes";
  attribute is_du_within_envelope : string;
  attribute is_du_within_envelope of U0 : label is "true";
  attribute x_interface_info : string;
  attribute x_interface_info of CE : signal is "xilinx.com:signal:clockenable:1.0 ce_intf CE";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of CE : signal is "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH";
  attribute x_interface_info of CLK : signal is "xilinx.com:signal:clock:1.0 clk_intf CLK";
  attribute x_interface_parameter of CLK : signal is "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF p_intf:b_intf:a_intf, ASSOCIATED_RESET sclr, ASSOCIATED_CLKEN ce, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of SCLR : signal is "xilinx.com:signal:reset:1.0 sclr_intf RST";
  attribute x_interface_parameter of SCLR : signal is "XIL_INTERFACENAME sclr_intf, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute x_interface_info of A : signal is "xilinx.com:signal:data:1.0 a_intf DATA";
  attribute x_interface_parameter of A : signal is "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef";
  attribute x_interface_info of B : signal is "xilinx.com:signal:data:1.0 b_intf DATA";
  attribute x_interface_parameter of B : signal is "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef";
  attribute x_interface_info of P : signal is "xilinx.com:signal:data:1.0 p_intf DATA";
  attribute x_interface_parameter of P : signal is "XIL_INTERFACENAME p_intf, LAYERED_METADATA undef";
begin
  P(64) <= \<const0>\;
  P(63) <= \<const0>\;
  P(62) <= \<const0>\;
  P(61) <= \<const0>\;
  P(60) <= \<const0>\;
  P(59) <= \<const0>\;
  P(58) <= \<const0>\;
  P(57) <= \<const0>\;
  P(56) <= \<const0>\;
  P(55) <= \<const0>\;
  P(54) <= \<const0>\;
  P(53) <= \<const0>\;
  P(52) <= \<const0>\;
  P(51) <= \<const0>\;
  P(50) <= \<const0>\;
  P(49) <= \<const0>\;
  P(48 downto 16) <= \^p\(48 downto 16);
  P(15) <= \<const0>\;
  P(14) <= \<const0>\;
  P(13) <= \<const0>\;
  P(12) <= \<const0>\;
  P(11) <= \<const0>\;
  P(10) <= \<const0>\;
  P(9) <= \<const0>\;
  P(8) <= \<const0>\;
  P(7) <= \<const0>\;
  P(6) <= \<const0>\;
  P(5) <= \<const0>\;
  P(4) <= \<const0>\;
  P(3) <= \<const0>\;
  P(2) <= \<const0>\;
  P(1) <= \<const0>\;
  P(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.\design_p2_Newton_Rhapson_0_0_mult_gen_v12_0_18__parameterized3\
     port map (
      A(32 downto 0) => A(32 downto 0),
      B(31 downto 0) => B(31 downto 0),
      CE => '1',
      CLK => CLK,
      P(64 downto 49) => NLW_U0_P_UNCONNECTED(64 downto 49),
      P(48 downto 16) => \^p\(48 downto 16),
      P(15 downto 0) => NLW_U0_P_UNCONNECTED(15 downto 0),
      PCASC(47 downto 0) => NLW_U0_PCASC_UNCONNECTED(47 downto 0),
      SCLR => '0',
      ZERO_DETECT(1 downto 0) => NLW_U0_ZERO_DETECT_UNCONNECTED(1 downto 0)
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
IQnoqlaVqVTWmY4THUc4QKEMqHTAUTYDItxWIG8EPjhgTjrvzF5A2BHoQfw3fhopD6FArigkEcib
s9tejkToSzWgXSlfD/FaWxzYK9Cbslcx3e9z2v9QLspgWT33cbMeGXuNG0S1Pcu4A2dpU4KnUFCZ
VAwT+oETOnZC5iCZ8FgHWgNbrMmFfOm5M4rWNfIAN8MkbWZSMX2UKsHdGAqV8UcX/v+gNHml/lyc
0KB0kdx+7RZOmdGTQ5fvRUFeYHybM359NQ6TS/7gsYYr6B+SyS0dOEsligH4jb25C7YbdyDf9Rid
ods7Fe64U8P/AkzW7scdn5R4seBkI5+gQmb37g==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
bHRrhwMo4vmmv/Njgzn/rA2uOSkfw6NJ1slEMVhO1ciXjrXyUQZdFvLWxs/D4p1iPbgLW7ZS4FDq
BlX58JYUTuHD7DPGjM53ZhH1nrl2poVBO8CliNksMxQTPHxHJvv16AyKBUuR5SJnVKdS4xRKQ0b7
eJJWI8k7Mlab2St2uWruI9686g0EQew87f16MhqXv+H2AbN/vDWff0NNQrxk5qXao7vKXjZx4u/q
ntJIcacLGooo1018NoSk+/3qJ7sIvz2DNhgOXI5SxgeVNS/rBnVF6VFL6Uvk1q98Z+IkfDebIASH
pUvjVVlFZlEk8Zrwe0yPSK4hWMjICE/rtc0DcQ==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 7088)
`protect data_block
tiYhMLoFMeHDEYBsjIFIb40HSUHlD9kGdeMg4FeMes4LGCK1ALDRcaZ0HnK/xyeAcg05z66qGu8T
G1i3GsDiEoBVqb4GqEYe3IA9qkdBhKf1ERVI3BrRZC98smuBkQz48FpBwMAqFV4uz7cPI6WG7rwB
Uq7TEpEEZCLd/7UhgRzL9/mkBxpKjfg2bk8O79ergkQuBl4XHb0QVCvH81ESsHAnIhkBar8tIjUy
Hr27jRevQh+dFi1W1fsHFfk5HSQ94AnTHqcTIgafsTnYHYK6dtfNet3l7oAEm0X9FYC0ol6r3uDT
bA1if5aWbnqQhwxc1TQuJAqFvLwiPKgyHkLt1wfkLFmoc8WwGFg7oI8LhQUidmI+FG4u04aMeNRA
H/w2DKHO235HtONlCGTKiLQeaT5RLV1Xzn0zB5sGUB3iO2kvWOv2dpBp0Td+l5ehhX0GlfiNpNjG
zz0DSqUkjU1XbpN5LUfxCywsvWMPlr0fq0NtinvQxQYEoK3pb180uch0YCxj02lPOu/Numm+gZd1
OqjKQkD7RjQAG8jo+9JvI0QhAE/I+92+dSWZT6H9ws8Z3NCnMDuqTy7aPZC5CuRlWGTDWl31Druy
78z6SCNZ1RalonOMTofzRruL6ZMNSgrJ1TaqVDZzxgCcdL7S4jH59G/TfiyschW2y6tuJgAr2jNP
z5o7k2yCMJZJFzkiHbOWZMZ17NMiRKH+1xK8dse4tfusu4yu4GZzYOWv4kqkFHJxCDMUZIvfvrHA
e/b9LmI5JB0afmxxjGHPdTgeJ2BqUqcBzWBJpk1RDqys91gK1yCBMam7GCR0A41PYim7A5n16oE0
9pO43fGZQY0frB06kBL44yx2yYkk0elNfB8ApLHXsVMDuj3oEcZLnatd4uxio4HZLkcyt74pdyHE
m77mS8WzSuZl3VQmmUeIZJxa7wUmABNJsK3xILINvrrtEOW5ouWCMbxYpWqmzj9b2NjT29HduGoo
GM1X41suqbe2rGYX5x5U048I9pt1n0XMT14rWJp8l7yGFcIN9+vMUCEGO8jxEIUMG5T3VCdQJNlQ
ZDGB03AqOheGexBGzTcltyaiXe1KQjBNjS60evDU7+q2qxmnU+9N3j50p1KrAYu7TEVc9B4Nlle+
pKn/BXW1aerMt3dvqeh93nxH9raS7mEnUKwFCGonuAXXw1OVhZ0Axx/ZgQEy6L5g3owSA8fnJBQZ
gril1Woifr4AVLbHE8giV5TfkHyOxylMibWv+qN9fYHukPZD96a43JeRMu48yCUnMvnTfRUaARzj
g+DEzAoTecz/kqsj2yxJcVoFjcNAAwvX24UbDX1NL5tyk7R1L5R3KMqe71u7FHlugs2mo+buDMg/
UNXF3nQatmQ8VJQnTWclNzyn95qVpUWgWl61LuQbBU8uzc/VUFDX+irFZWOXUvhljYbxtjf5sg16
fTPUuyxbYfNmoDHotI20kUfyHvLKYWT4WS6oQGoZKflFiHGWI9lEuk1xtcLCsxL2VOwhmasNUiBP
o+wJrLd8fdnguef95HyFXpQvfVDQ/U41SDi//wRjplnG34dM5APVyOr84Mqb8uUX4MhnDE9IcITT
aG9BrQIcGPcDXRh3WYJ+rSH+fyaROeym0bJg0pDlkZRLJ1YuuYodwlIQpvSjf6nCsBi29v5qKaaE
H6YMUPgDA0OTnK4uZ1bg1vU5Je3NPwfcO1kXiqMIMiqeo9SJobqhK8Ishk44bag8scMLBdhZ1JhI
3XRQ/FbtP5Qz6x9gSuk0KNBn0Y1p1txkeM7Kmp5ajmMGS2LjzsgxlhDCqVVxAESV3MDzwDJtM8mK
s6ifsZU5H9MTItLsbwHUfuXtJhbH+mG0XJIV2lt0nZS/+rg4LOVDdaQI3nCb0I7+BUBUB4w01EZE
qjt75BxB5OckApBPAYT7Xnc/zzGDcbpNn2sM2waupUEjnbS7bc1ANqQm3fTVpZWMdUuja3nuMV3B
s68cEsObqtAGvrEsYpC2YZGJqASJMq1EdmWrmgM2iktqLEAxLrkwG4DvQkXcfHvKivfpgewzeRUB
C9StEg/f3v0uQS2j4oys6FfbwMdFVAxhj6K+46aTB052lvxzssWxInvUDWbjJ48XKy1B1X8GrVpn
SA8YKit6e/r3LOAKrgRgYw3DCUtF1XtozuWibDXKvDqhlORLBVfPSka+fyjszs6pio9X3EjSLtiG
w3nfzeJVOS+sA8ij5cgo5p0AmMDyDBIy3LjhOWg43kobEU0Icjr0Do7fuj0CA+1ncqkT/kSqBDKt
Ocxk7qXILE4rqnAZfGn1ubtwcHHYzQMpOxEhE3ALfaWp00cdQdlogOYjTqKUQS327M+2r0ihNfHx
c93lzY6/4Z57PUVd+ypzlKjLbAVEB0dICLMY7HbZpXviupORrwzzJcVqWPln3maBhd/T/dpXM+e+
eHlaQa5y3uNvXvRvswUq4gpfx55rJ1KR+T/QFfrE40hoDeX4CuHBh0X/xKOKOfJN6ZhmVyF8IJeb
T/Cf5fkpRun47V4b4g5R809/zEb7qMh73nDmDdNUaEmSo8L8vw0truKqCIXOPpS76svuZhyI95Fd
2Ehzzmf9+0Z943A6nJITMoYZOgliws6cspT6Kxq6EsDRl0O4WTjsR86UQQpr5W/sUPcPi5ejOnV+
z/p59kh1HAupQeAzknI+tRJnOdBRmLoYPsB0zm+cbbSVtQg5fJ6NpX4lshxajEVf7i7nX7/dZTEn
EOa4Mqm1EMs93bzPilv13flKXmXMInFJX7uxdff5EhemoReWapJmhQPHIFpPXEtCn50p+Q4N4TSH
W1aKqEO/Bb9xlvS+Dfk8PKzZlRtqGz351M1hq4g9qYsIF+N3uqOio+BQXgt+9PRoxOPgPte9Y6nO
2fvKIZJEv9G6hMYwMLv9AIJjdFT8pT8nodwmrsf58+Je1vv/clqvhs9nSATw+tza/JIybcbeQ5Rr
WsocReyMb8ERUWxcXQRMyUxVr/++rlsKZFYk7DsOh1yCZ9B8B/h8hkZG15UKsbFNx04KJQ0bS5Hf
Jrv7I84fh45WkSGYmGXubZlhrwl9orCbd0fvwaSVjMCoaJ6uI2RTm6P7Frc8zZjYGJjukgzZ/iaX
QS7ybD1Nb3anmdUm77coiw4IfxhvVxBrEbgeDJJvqPUN9j0h2YdRJjqtTq4iWc+BRv2X0NYk/3zF
EF+5v65VYvda4AG2gt0GFjWy8uqPsG31gDOm8B3AWsw+rfBCVf0QxiUtLX6NrPxXow7DDpKKqf9m
rWrWZsiMkOg10MKYSKGPfPirGHsciCu3alKNUEb6kiicAWI9H0SyRjc7Ndv9BADT6ChIKtKRc+NF
EkslVdV7l4kXnWvHj8DUQ1CGQhm215t4JXJzj8en60bZd9q672iNTsblR24pQ/Q3UlmnB7H7cVeE
88x44rBVV3FXjewvyx/kqgk4dN8aYnaIVP9vnQnri1BmahP5wGKTEHmC8syyHz1LkyTLKO4OwoiT
yRUNGJG/4oMxomNeaR/QxJx8jMmBprSbCtNvrJjjsfiq+JlTxzi27cazFID7SfFVB0aL1jzNtm+h
S9Uu1Tq9bHDd8W0pzlPgHjZ3K/BnuBOjhtVzgnNE6kQ7ZbfSAor5pCIeKzkZz89rJbZ+NbYfpvkT
bNyLAAsoxyfEaYgMlysxou2Hf9MBXZHUKR86sYH49ogOuqqLHI41PXKEE1Jdb+7umG7Z45m1dugG
Ea5ptlQK+r/dPwwRcsYItzsEirLb59cBJtVUTmm41GpXP5K4NsSCrWLNoD+iU0cqPUf+qxjNap1b
NKwYeWqrcrn5L0H37U9AGn14vuqfFwmbT6UCc1k3xfVy5N2aMA6AYS/qXAdkVpuwQ6EE3qoSb+Mo
mwlC3fqybAXecV0UJG40pIhmYjfxhQoFZnAO6jB3oRui4Zr5RzKHjj/cXO6MIQ/VwTNk1w8V+xx+
aPlTA/gDS+ERRpcuhKZRxUpcBHMqO+FiY3IKwC6UHynEJiIE3syQ4mP8E9wifc7JwLc3XeyzSYp0
WOMklUPPASiHZl6FLg1E6/HafVrewILxbvABBIkZUNhFOic5HPz7gu6EEbiUCk+lQQj8C1pBCUBV
9rdVVW++a8cG1u8/XJm+UWZ0p/BgRqxezlbOgIIA69i5Rm//pLhZng3FwtVcFSEzCpWNWNWQXWaH
bYzXTPEHogaG5aK4MzejYjwKlnHWl2MelDl9BCNBiyZqk5gAAPyaoj6W8nzxw7+ZFDOww7F1+fS/
WQJ94FBBR6rtiZta+3SpXFOSLUpOLTEFNdMMR37n3WtxcGQpdPgKN4NdGuO7YBmybK3URjR+SBN7
1Z9JRrZJU3wEv0/+ekQM6GYHyyCSwWgyh7+AzARwkC6DyC2gewz3OBdnGEwLmJRBr+9Qt8qkob0T
M2eZeRhIj4lCPKPiRL3u8lgboIL4nHLtNpBAabcEX86WMqIFHEFoWI3Up7G43/4ZELYKisGCWIti
BN7HxjBfBWlQD2cYkeLxf4geo1jdvcd+qgted8rvLZ+vHY0R61HrDV3kZJq1JEs8L6YAKKNcqj+i
Ri0Lw9tUgLbPMW5uXRMYlBz9UJf3ZxwoHUCyuJ1yJkMzXDUoI/JYX4SsVHgx9qOXAQQdqDdwvcNj
CD2/2KIyroda6WAAZOtHpsBEYvSFEFecaL0rO6+cAcLULzzm1zXOdG00ba0m60pW0MBs6BUz+beT
dkk3h69RphVchYWfEREaDHIdCPg1RAdCy2boonQt9BebvKuZxqkbz984QMxbXHVV13Sts8rCwfWG
yvopClTqRH3ialD7GoO+GQU/EtXuCeyDAuiwF2a5SqPjr+jsALZXDSmbpFgELdW6Inue03tGY6KT
HWCzabS76Zz1CRVvO/uJiIAZ8cog2LtX4rnwo0LBbZiUsWwa5VXiHthqelCWq9STypqLjE3bxkt4
SeLUdBiNNYKuCYVakyZy2bMKZvBxaq7dIzz+h4G2Vr924/TzoEJbE8CDr87X9H7J1SSyhIHfaK8r
LxcuzTfFhA/BhrBEOQ7TfEWk0R8FOQNn6nB9zxL8bdqTF5j5L9taH8FnLSpVXeMm5mWEGxBfKxz7
xdIhWi44Pn0vHD33mp9yJgocC54G0+fOLR4ReIUl7n+oOMTXu3dmjsq8NZoKD0vtndhxC/g6dNgJ
LCpNSeZz3MpvCbiHAheuwKqfJYkMPeg1ABbZWIjvjI3u97W0vvGwnCaf8MUqY25JAggPy58UXTtK
0pJ1Rc45iuMdito824XDt+rDuhjI0FAeNPL+MmLBUY9Z5h8yaoRhZq7yLL+27Chp2H6H42Fn93vY
/FDtjCA/Qo5kUpHCAlQUUrWGWXwO0ZvdQGKRJylqi0pM4mrosIUQ0H0WxT5GyRy1uJbUA6r12qh1
SnNBf3MBU5Hu49bwrtAyShxvmQP+QDocx7IAsQbHpRzJkNPSC+3F9XugLGOE4F1dGZ3CBqiycB6x
C79BUwXu4q1H0ussquJAkxWlXFrSjwLD9UQagqiRoj9ASztwlUC8dykcxzMidXFiwFy247HZOaf7
MbAI6P3FTPKE3/kA1wdz1dPYUm9G8i37X5p08JWT+Y6tO4dS0tHhoSZKUilSUieCjvC3R5uC7lht
qhPPKw2e5ZTl/SASmtiIBeuYm+QXYgbBhpoMxb6G2U1FjHgMMXl30FrWiUE+VzwlVKgQlcN5D1Rw
dD54hfjeptcplPJCEt/bCRKylDj/ZpQU7qW+ZP+Rhh5tRkWLPwiFD7F3hfESJwKdPxpkRIaW0dAq
hcsBYvxRnGjR9ZGQaNx5ap7YEzyJA9mIHrOh+MLGHUXsHn7qidYFWYOhB9gtaBrgidcjS84jIX+E
aOC7nV8rDi+zV0hdA5IP2H+fMb3s4l3RWBrSOGzo8m6WWdAZ3T+0TV3xAAlARzTZdfQEOd9Qdrh/
N+6vDCyD/H6xx1S4gnI9PRAOzTMjrSpSZOA30lA5Hlt4AgPv2ijnIYX/GuY+PG54rjRbYhPtl1uP
nDgcrMGnFmjvSQcJHejmd+/KuazDPnLJjJZxBNanyGs/klreac/OspsWsR9t6UOR770mmHfIxX3/
DaY+9RGYnayUOxpSd0ECnTZ0w7JOjvJs1Rqk9HjVJ81TdaZBu2O/Xgbe+MTQySLXDmPG3TBOWAZ6
2tqTl9wWP+rLvd9ndaIzZtmHc35aSnnjbOwY7D8JerOTTTMHZaA9G7rybp47xQO8O5NMvqiENR91
4lsxuJBrkiyfEzT6ei3QtXhoWcXnW9n3407I3zDQ0MoEFQgBPAtFaEOU680Gp9ZYZaXMg7sDjZyT
yX8SfMwujPTi3Kkee0jTPEL1cN0C+sEZ/8G6xjBQ+UXkd+vhDxQw8vEqrUvVXGY9qCtKFvUuZWAJ
qk5D2TDLl4TxFKxUicqHwJOui+8WD0XB0FGXrYvQWWirXmaWdZaDyATEbMxT4NLrJldldJEjYadN
IYzbFYp0/efUaQ+5vtIle9UG9kZ5y+w1lHAgqv67jjezhLTUxYGA+WujlWeLpk/kiBYdUdxxtSjl
MoXpWTQkUlPOZXmmbl6Z6R3BThZdl+hZAfDJPOV6zCpK521dtelHFG+YXu7XOFKUO/MtfH2W2i1L
PguW/3I/HKZXSpWRYHIj0MgOngpR7VZIGFXEIKgZocab60sBecIw+9MVW2sFi8ZMAFvx/P0FghKp
rkDAl+27qkyVy7U1E1IdIR+/bbAWexF8n8jiXDtGlOnkP433t9dZoQmXzvLOKXyle4HsrZ+6hLFt
VyGhzOulnXU+nv2SROgZOiC5wrmmSPPq6KZ7DZfIDTjlJ7M2dB72hekdDUS6Yf4uekCVGtmNCtDQ
ms8Z88aG9En8+ZEVteL18HvSiJ3gf0r8dMYJ/wmDAlAAT73ukLomnRIT9PBogv562mRLKVaAL5T4
WZaFP06tWa9V2pmBOZQCZ95B6hNnhSfUQCurDOiBBimdlxBHutuKq8hLUVHWdKcgpienDK5BlrTb
JKYCMAXo9yO1HfV2m5U4rOgp8niiz9r0LR5S6s/4FnfOfOb49MNuffQUEEpg9/7rsOfPJtPbPvAp
FjvBCpuXFGNnMIQSrCPWmvm9iiJxoM/tbC0CDtdVmctwuTsOctXmBmIWwwTY+hCh5ljUuPifygJK
bsXrQmLf501S7Cyi3KP8bKEVm8ZHPYI6PJEDssggkuEhLhcjGv6spspiWTPCTL2hVvil6pHg1KP4
75q7c2mLMEHpxtJeovBl9/0A5+bzRdfXbdFoyh1xnLGfJY6UtVLy/JJmqHBdC+aLpVlh+3Uu3QyL
MceU6YVMau7LlAPs5KP0AeMF5zEls1OP3ch3M98iyDJjV2ZM39ACeUnIJdepB+FNeimtZdrjJaNp
3mlqopucN96F807guSW/+ACa5Xjuq5XpqKZuN43T/JRuERzEKXEqh/hlAvLpozO+BT45dYWNgW8T
1Lc7byYyqsneFfeS7GW1EytLPf+7K2et9HmnBApM39mtlZWW9Z3VPBDlK3tQHse6DtBG1wkT8da4
N5gjoR9I2PWig7JAtC4cnmfyxYBQtKy41BrW7T56WrTsIHqrou3O9Fue6RIYwcCfwheUzIyZjzQt
zpkcLY4fFDNNmKBAA9dw8Zu2WEuOLiswcK8yB+Yn7H7XklRBUPCFDg+3kCsGeuM0catcos/WU/d+
0VDLja/MHrtr0mg6yKFmO1m7IUPn1T1j8+la49U/ApiN2y4LvOR3fi0KuDugkHej42PMtnbj8q14
nTH4eUDEC5FlUHmfYiQJFVwqK3sFAMERQ0AoB0lGeNK9Lzz3oWyeNhecHdfF19XmhnjqkzAr2wrL
wi7dDh/7ed4WrJaWdN4QgpA00vN6Vt9/QkuiBbinUwu1KuFCVSwUJrKQ/DkUEE0PayYiYO+CrcPt
d3WTylfm8QPxCXq/AQYXCHQMxjgJ5qSHIIzcACgUF88mqLEKHy7h5KaK+kf2h/5tEIr4snPDihcG
cUid2VGyx71Hwu8yvpq4L/2FG2A4QFl/S7tpeoFp/zGNBpfkB6jJUGrQwIXc/LDd12k1Qp+2mJbD
7syVgdI6l9UI8pBAm89luR9ItCo1NqOgNq9gMZ2MCvQablkSaxNV/ztdqseLERtDfVSNuNhTLvTq
Yyn+B+4q1jt3LaMbVDkw7UO2pe9ZmfbOQf+29KdmGZL9Y//Z2WobX6P8nvGET7M1nsSclVStqyQP
SIna2LyBuX/6bneNahlGcegv/MN+r2l3qJnaHnHzrPJQGApRsWMM2Bsbut6jMBsWWwn5E/aWpQ86
8SX1WOqxVNBAPe9H8GlAPDBTLCGc5vnoFRoKNM4Ri0a3Zxp/p7okm+kYxO3wbWzyHBfv7ERTqysj
rJegPcl0uKWOsAL/rw9qkAqcR/WlLweIsal4zBSJd8fLAVVJeaRJqhwTEQ0osiYEO78ZgcEX702j
tpRpHtX9DszKwdIVWI4QRayxFyoq0Es1u9gYvzcpE1VDy1Cf8TS3FM6AtEWaWMnWVOe5STysZdBG
9EgtiU3dvTm9XKYEHwgrYHtGAAbTc2j5uLOVd235H7U9HcgLHyb2ggm9HNPabG3Uc6+PGzdWhh+g
KMS4f2E2zCgWs8CTsfgsKeX9BQhCwF8r1Thi8PCR5ExGl54A75cZcoWRQhfgZ05poN77MoZYY1rh
r9aTqCtRxG6a5qJQhI3r8ljlSYMNAavm0OZEAJX9MFRC9f4/O9pYL1qpcw/oqwuEWWMGs3li4OPa
NuKCpTOHIVTxZtuFwJb2Tll5EjW2U96CjvYJvk6QlvarKNglRyvp1I+5f8dJy3/cCTx9DJzTbtNy
t4RU/M7sAx6c7iG17bg3iSW49wLo2h4kTPW3ECdIyE5zfEZUQB24imI2ANszL2OAR9g7pD4tKN7m
1yncP2yVEnb7AFAh/rA3cdL9dGDXvxHAuKy5g9pb5ZSYIi40ejZYvxdAuKFhWSMpkIMVLhNEIDjV
amymSxk+gvlAXE0+yflRNUFOrGuiaeXzVvRDECs00x1CwJ3RNy0YjdF0SVph3gJUgiEs/JbxvE5l
iunambCUuGMoI3n36ZnC3CmhSNmVlNzpVugDbtV2JHoaW9UMxshvMj/ERG/KxxD9RfIdnh9oQl99
+PHF2bFnU1pJ5mzmLYZ9ps9mdfQuQAjc9HlBPfKmlRdHRXAZA0lUC77cIpm+Rx2ZZDuqVvA5XN6E
kNmGcix1uAH7DOJB5ubdrzcvv68rhQAz+O7BTCXcSmqO41D7JdSfOTxP7wvmqzGFzWuN3i00VLQ8
1kG2WnjVzCyZArb3IKN4qyG1On6tQX/z3/PNGCuaZLkdtEU7/pgsIv15IG9IV4uJu0HLSgMRq+gl
5vdbmYm7ejkDvJBjXuFQXaiZvhQvDBuIcheWQ2u+JezZYU+zOBEmW5DKo8cHixxjxAHSpJvpA8OI
ipwGp6+i9xIZV8f5lIafWLcBPQI=
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult is
  port (
    P : out STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC;
    o : in STD_LOGIC_VECTOR ( 31 downto 0 );
    DSP_ALU_INST : in STD_LOGIC_VECTOR ( 32 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult : entity is "newton_rhapson_xlmult";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult is
  signal \NLW_comp0.core_instance0_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 65 downto 0 );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \comp0.core_instance0\ : label is "newton_rhapson_mult_gen_v12_0_i0,mult_gen_v12_0_18,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \comp0.core_instance0\ : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \comp0.core_instance0\ : label is "mult_gen_v12_0_18,Vivado 2022.2";
begin
\comp0.core_instance0\: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i0
     port map (
      A(32) => '0',
      A(31 downto 0) => o(31 downto 0),
      B(32 downto 0) => DSP_ALU_INST(32 downto 0),
      CE => '1',
      CLK => clk,
      P(65 downto 49) => \NLW_comp0.core_instance0_P_UNCONNECTED\(65 downto 49),
      P(48 downto 16) => P(32 downto 0),
      P(15 downto 0) => \NLW_comp0.core_instance0_P_UNCONNECTED\(15 downto 0),
      SCLR => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized0\ is
  port (
    P : out STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC;
    S : in STD_LOGIC_VECTOR ( 33 downto 0 );
    o : in STD_LOGIC_VECTOR ( 32 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized0\ : entity is "newton_rhapson_xlmult";
end \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized0\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized0\ is
  signal \NLW_comp1.core_instance1_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 66 downto 0 );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \comp1.core_instance1\ : label is "newton_rhapson_mult_gen_v12_0_i1,mult_gen_v12_0_18,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \comp1.core_instance1\ : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \comp1.core_instance1\ : label is "mult_gen_v12_0_18,Vivado 2022.2";
begin
\comp1.core_instance1\: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i1
     port map (
      A(33 downto 0) => S(33 downto 0),
      B(32 downto 0) => o(32 downto 0),
      CE => '1',
      CLK => clk,
      P(66 downto 49) => \NLW_comp1.core_instance1_P_UNCONNECTED\(66 downto 49),
      P(48 downto 16) => P(32 downto 0),
      P(15 downto 0) => \NLW_comp1.core_instance1_P_UNCONNECTED\(15 downto 0),
      SCLR => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized1\ is
  port (
    i : out STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC;
    P : in STD_LOGIC_VECTOR ( 32 downto 0 );
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized1\ : entity is "newton_rhapson_xlmult";
end \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized1\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized1\ is
  signal \NLW_comp2.core_instance2_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 64 downto 0 );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \comp2.core_instance2\ : label is "newton_rhapson_mult_gen_v12_0_i2,mult_gen_v12_0_18,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \comp2.core_instance2\ : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \comp2.core_instance2\ : label is "mult_gen_v12_0_18,Vivado 2022.2";
begin
\comp2.core_instance2\: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_mult_gen_v12_0_i2
     port map (
      A(32 downto 0) => P(32 downto 0),
      B(31 downto 0) => i_a(31 downto 0),
      CE => '1',
      CLK => clk,
      P(64 downto 49) => \NLW_comp2.core_instance2_P_UNCONNECTED\(64 downto 49),
      P(48 downto 16) => i(32 downto 0),
      P(15 downto 0) => \NLW_comp2.core_instance2_P_UNCONNECTED\(15 downto 0),
      SCLR => '0'
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
KdkdvVsuosc8qR9X5PxQ/ghTeTrEz4qKVuenhDR9wRSL/BO/mhSwQtiFj74UO0sGv0zvjAntaq/3
l2/v8gOiVKmM666gbk/2UCISA4OFA3FDR9jYmiXdNXb2qHeS1ywQz5n/sTR5iu4KFEfwrl3IXtQw
aEiGegL+CQMaovJsto4=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
pZCj3qT3VD1SCS5RiZExsqqu16KpMtHXilQL9p5/eBl7qrfQjT1VhFtVbYUusepbChjsCCmCn7hr
72SuHmOmDWG78UARN7MLdO/+sePuyS06ak4nAw5xwjT0g+9970uMWYKvTeeYqoz2i+k+zX60Cuvu
iwBfxWM22DqukHlYzbEFWhNyXIkgJe71p67vGdXBmqu4/2wmlwGApqBxlwR+alwZ9UGHlxNQS4N5
z1wHu3Cp8LwGRjlaXjElcY8RDpvyz5l59ey8ar5HXR9Zqf6e1unE2NdhzHhEGRerRFXoKZppk1HB
6kIEY4EHAWz+HvPcqoP9eoYKDazoAGkJRVP6YA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
gLgm7VvY3cNcNvdXvikCQd2nRniE4ae4hePOcAUlPDMoHDzQAD7Ngo12MGFns9JNPcCaUXfAmxL2
JNGojjrDRUWrv8FPV6FOEbDHs96fef8+gqLF4OqLck4kWpKhnJwaJjjzQirvXEzZxP+GsBKnkSp8
ceVlZJwP0F6XRv+RpQA=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
GeZP242oKQSNuofqDs4oIIXZEufPhRVrlFFeRSLY4VCxhMEMwfPrNXe33xO0zIEBoPW2X9mvUoTY
izdWQEtWImFzjzPCjkSLhEdIMmUBH02Y+Tw3eW5x23T0cK96pmoV2MH8kl99I27MN6stVd977fuB
Mjao5MnSXIGZ/uXGtgfUO9Zjs4/2wGmsI2/lANN2WOL9Sz4xeA8k40c2dNYgxgHoCwx8Ya/RYIZS
Cpuvzq4ZyFSNT/kMXnUmqj75/flpXT3mmyW+frexux3j9PxpKHmxAE9crvDx85rMamGiA4ftl+ac
H0FtL2cBqdlP60x+FjqleWCJoN6AYdxA0YZaeg==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
URmEGftuxvv0+tViRUdsFNnPXucZlVDfUQpjjXkpOA38QUzsIL9j1pGGp9doC4jcg/9MD149BTSw
vAG8684a3k+Tx/8sFGl/viK1q8ty9nktEABSahv8Etm5ZJVAzQJT7EaOzrYqyywSwabogvGUmN/7
DE3eOn6+sMCiMl6BLUhYyK39ntTWNFYVPiheclbBb36V1vzMOQl0mvPuS4hDXqba/+qBZXhqeYWK
ceNfwci6SsRRef6hLF/1S+20r2uBxJeYJjyfWGGFEGfxlAOz1MiYUUR/bEHWnbjwIcJTBHQNRdq4
4Ryb+iPuKcsXU/8ApD14i6ScW+VBPWSqnH9w+A==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
NtQgA3rUKfJt+21sTot44yr4gmte57FoFl8Q/327tsRJeEyNAiwWZaZN2mbo2NFcvyN2GhDw6avJ
NsF1Oxs36P8shoqOOiloWWrdTcyAdMhdk+UjeZgKcNSqd4Js87w/5LVQTwjB2mcBDfe1jrivv+IW
ZRBC8NvlW5z/1wF7+vzXRMziLQYeOkLB0OkpIY+eT5cZXDKuZ+4l0FMPjd+El96JGAEHG7Q0qS3F
OEApYEp8+nSZnragoytq4pkhVJEC22ye0hBhoBClJpszCcg0u+Ugf+mYZsj8BC2uqSY6Hh/gpjjw
enQ7aEYBaUR7GCwQN7fZmNhZYtBkyvNqydRQcA==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
CpIFM8Y8dBmpjtOVnOKcfppEFV+c1cRgsQtewNUe+5apiLDoRCdMyTqoCay7nz+Xagc0OvfZDg/Y
jSTsDjKVcEIyxOfix7iwjKW8Rz+a5wBIatI8wfCo7uLtuucz9otOWWI7BFQ2gn4VdQ73HJJlZMMY
OyEOd33tGjNSjxz3W07knDr1FwTE3BOfhq+Qj2ErnuV1dQbrTb3MiQMTnHaTCwtz6ip0pD6b5G4K
kBRUYe+UNXCMvSfNIN9MPSmolO4MjNwM5gnZZqLcR1hGuzH/Yeb/jPnhsZ7jFvlTT3nsM9JzMRAE
QwlzVuulHKQDS2I96arFosYPYMsalmn6CQW0gg==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
qinIxHFISC9r9LS7OKOuYVGM5EBkuuQNV1nDRui+QVNLn2QFCrWPeEClQIlNViKOt8MX9urHvu4e
l2L+eZKw6+St9cW9yUsYu36yoB4LqwG+vKvfR9CW82LGPyMAxdgk/p3n+F0Xp9Y2HaERwWDL99tW
V7cDvLLhyIwz7w4rI0BWWV+KMjXP2F5MNgykzZn7tzV8oY6MxOykFqRdI8DLAdlYGAs90wjJ3x84
S3fHciSox97FYpDi64v31Vb4RmRrwueXcvCc3w8gzjuwg7qraWLMYyPB+mERB2v1htX80PsWWVHE
QXkWiHWYvvrXEykUS04MmLNHpV8ZgBXO/NBEGn7mrITDEswk3u1Yviqy7CW2wLPQBoo5xW+uiu2e
8YZV/E+bAt+P/EH5RsC9alBgtuVKU1s9DaiEH8eUPEgJQ/TXwQW01pg8ECTYgiBS+IQSbld23aq3
goVo0ZMzRu/SA00Jmwt7upvsMkh9Q+2732ahu1FmlSNmyNGB1+bYf782

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
T1jqx5hmzZZMhPApzUC1oZLMAkHma8Ki4b2CvLNqxSn+MNWoTPomvQ775DMBEDai/gahYALsohdX
0f/e6LuPqt4zYtyAzmH+nRgOG/tilS1J674KsaHxudAfo4sM3awB/C4Q3VdYsO9FgvPQylnYKSGE
gJ46W+1Y789VQqPbt4dpnprhix6sLlwfww7We6cq2wu4PilFzovejouUBZqNMZHYi4suKcMcenp3
C7QRKloo8IF9yKrhGPcRJLQt2nus3bI0Q3ICxRk13Nrfhh/z4cdm0OGXz42q44snFEVy1lLxPOs7
W9tSe5ag3923oCT4NGGgK/gMTx5qXxFhV2MJUw==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
d3ChsfLXwKWaiS039UHEpzZiuJuwukIus8lCW+hgyeiFN21wpolZ14iPMVlmY6vg5S17SnFDW4PI
tGF7w1m/7R79acMj0P1HKE0ACgB1+E3F68GWeHWUkOE/G4Lq5koUMke//KYIw7qnShkLH5xQsLF+
hoaq1Z4fZOYmYGfN6meGMWuA7a/YvKAnwf0acGHojZdJd/ByWus0vTmhnsxPx/kmGXmvakB4c3Lj
xGXTRF7VnS857lbjanVzV7JM7Gsnpy5qJ7TDEZSozn8JZTe9n9Ob2LDSdKrD2lsOAovBB91AexnK
o/Ah1OvY1IZ+pNPwxB1md95YcWepsMnhfMIqLQ==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
4LGBsMx7RgqXVGmylLU8N37yXFW0JNfTXrfCNiipG7+Azd8Qc7AzjdGO3C2C9yS8YSfORWQSet4T
7IEdlKM7zdBVDUyJvMJuDRibA18cWGbmDAL1BBsNzhfS3yOgOx+ZxAcJ9ICFw5P0s5ggJULfsYti
grj01rBU3/cc1vxAZ//ETQ8B+ZFRf96OqPb4W9jFx7DSJct36H6B4GiBZ9nTBeEQtRVXMe53KhJS
PpB2LdFIKbXde7w9n7tYkOUGusl6MHKcNtLs/hrbI46dakQ4VsgIbcb1tzEEGIocw8haY4+bXsVi
23MbRp1foqlAi8UG5abnnoZhqjWdWhIawgY7Ww==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 17296)
`protect data_block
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
b3JoWVnLwoRJnf1OQTmckXvqlarGOlTepw==
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0 is
  port (
    A : in STD_LOGIC_VECTOR ( 33 downto 0 );
    B : in STD_LOGIC_VECTOR ( 33 downto 0 );
    CLK : in STD_LOGIC;
    CE : in STD_LOGIC;
    S : out STD_LOGIC_VECTOR ( 33 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0 : entity is "newton_rhapson_c_addsub_v12_0_i0,c_addsub_v12_0_14,{}";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0 : entity is "newton_rhapson_c_addsub_v12_0_i0";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0 : entity is "c_addsub_v12_0_14,Vivado 2022.2";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0 is
  signal NLW_U0_C_OUT_UNCONNECTED : STD_LOGIC;
  attribute C_AINIT_VAL : string;
  attribute C_AINIT_VAL of U0 : label is "0";
  attribute C_BORROW_LOW : integer;
  attribute C_BORROW_LOW of U0 : label is 1;
  attribute C_CE_OVERRIDES_BYPASS : integer;
  attribute C_CE_OVERRIDES_BYPASS of U0 : label is 1;
  attribute C_CE_OVERRIDES_SCLR : integer;
  attribute C_CE_OVERRIDES_SCLR of U0 : label is 0;
  attribute C_HAS_CE : integer;
  attribute C_HAS_CE of U0 : label is 1;
  attribute C_HAS_SCLR : integer;
  attribute C_HAS_SCLR of U0 : label is 0;
  attribute C_HAS_SINIT : integer;
  attribute C_HAS_SINIT of U0 : label is 0;
  attribute C_HAS_SSET : integer;
  attribute C_HAS_SSET of U0 : label is 0;
  attribute C_IMPLEMENTATION : integer;
  attribute C_IMPLEMENTATION of U0 : label is 0;
  attribute C_SCLR_OVERRIDES_SSET : integer;
  attribute C_SCLR_OVERRIDES_SSET of U0 : label is 1;
  attribute C_SINIT_VAL : string;
  attribute C_SINIT_VAL of U0 : label is "0";
  attribute C_VERBOSITY : integer;
  attribute C_VERBOSITY of U0 : label is 0;
  attribute C_XDEVICEFAMILY : string;
  attribute C_XDEVICEFAMILY of U0 : label is "zynquplus";
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of U0 : label is "soft";
  attribute c_a_type : integer;
  attribute c_a_type of U0 : label is 0;
  attribute c_a_width : integer;
  attribute c_a_width of U0 : label is 34;
  attribute c_add_mode : integer;
  attribute c_add_mode of U0 : label is 1;
  attribute c_b_constant : integer;
  attribute c_b_constant of U0 : label is 0;
  attribute c_b_type : integer;
  attribute c_b_type of U0 : label is 0;
  attribute c_b_value : string;
  attribute c_b_value of U0 : label is "0000000000000000000000000000000000";
  attribute c_b_width : integer;
  attribute c_b_width of U0 : label is 34;
  attribute c_bypass_low : integer;
  attribute c_bypass_low of U0 : label is 0;
  attribute c_has_bypass : integer;
  attribute c_has_bypass of U0 : label is 0;
  attribute c_has_c_in : integer;
  attribute c_has_c_in of U0 : label is 0;
  attribute c_has_c_out : integer;
  attribute c_has_c_out of U0 : label is 0;
  attribute c_latency : integer;
  attribute c_latency of U0 : label is 1;
  attribute c_out_width : integer;
  attribute c_out_width of U0 : label is 34;
  attribute downgradeipidentifiedwarnings of U0 : label is "yes";
  attribute is_du_within_envelope : string;
  attribute is_du_within_envelope of U0 : label is "true";
  attribute x_interface_info : string;
  attribute x_interface_info of CE : signal is "xilinx.com:signal:clockenable:1.0 ce_intf CE";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of CE : signal is "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH";
  attribute x_interface_info of CLK : signal is "xilinx.com:signal:clock:1.0 clk_intf CLK";
  attribute x_interface_parameter of CLK : signal is "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF s_intf:c_out_intf:sinit_intf:sset_intf:bypass_intf:c_in_intf:add_intf:b_intf:a_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of A : signal is "xilinx.com:signal:data:1.0 a_intf DATA";
  attribute x_interface_parameter of A : signal is "XIL_INTERFACENAME a_intf, LAYERED_METADATA undef";
  attribute x_interface_info of B : signal is "xilinx.com:signal:data:1.0 b_intf DATA";
  attribute x_interface_parameter of B : signal is "XIL_INTERFACENAME b_intf, LAYERED_METADATA undef";
  attribute x_interface_info of S : signal is "xilinx.com:signal:data:1.0 s_intf DATA";
  attribute x_interface_parameter of S : signal is "XIL_INTERFACENAME s_intf, LAYERED_METADATA undef";
begin
U0: entity work.design_p2_Newton_Rhapson_0_0_c_addsub_v12_0_14
     port map (
      A(33 downto 0) => B"0000000000000000100000000000000000",
      ADD => '1',
      B(33) => '0',
      B(32 downto 0) => B(32 downto 0),
      BYPASS => '0',
      CE => '1',
      CLK => CLK,
      C_IN => '0',
      C_OUT => NLW_U0_C_OUT_UNCONNECTED,
      S(33 downto 0) => S(33 downto 0),
      SCLR => '0',
      SINIT => '0',
      SSET => '0'
    );
end STRUCTURE;
`protect begin_protected
`protect version = 1
`protect encrypt_agent = "XILINX"
`protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
S6UzRfhx3274ydlzuOLCdykmr9M1TmksfeBZZeoqduSL7eyFEaN+idKmvaIZikwgiBqa8HatTitr
ml3kb4nl6hplm1szVV7alhIZyDfQMEpHqvzetEEgpYMFzV9HXy6+2b9TSQtWdO4D55ahCvbzf3F4
rkP4meNNgA4O7/SRSPA=

`protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
m7/naMetu4HfqrX6CREOQqHQkTYtll5voARmXRln+f6is9Ugg4h7d28KPWz9P3lr02JEkQ8uqi1m
svowtujQMhCR6AFSV4jtQGMxTc7BpEx8VukjZf6bxU/sFQ+lGSOSSJtPqIYeJgZqxnuSY+sqSGMi
MTVNgR8nlqYEZp/gR90pRcXFAFGsSyvYTAr3zyx8+1IAP5DthXASkWBaiKFuNLpcWK56zX/Cxvpo
Pg6u2+FpDh9y7sF/ZrF3CPHmNLjUzzttiW4mpGvZoRMf8aH/mYGc9BxHja84rB+J8Y/F6cwwRNG6
Dltzeh0Rf0PO2QtfDdZzfc8KGnwVp4/mBVcPWA==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`protect key_block
b2inIkWroSErG1X9h909RAC/HxTDukwTtZUDaWOAHFt+34615IqkDO8qMUE2BIiVuDlHyHnhEX7H
6fefq27pR1z9Ydc5uHKjaNywARIlHjJnXzcZ5r109CWqSTZuR6RKwbRojITrUvkpwaVILMKib4o1
DwhLG7nPwrxUSXXW0I0=

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
mwDYeqa55/TRo6YvnRnoIj1N4Du1eBLr+9n/oD81FdYM21x4x0AWWjIZmMf6imTcZXJuNxwaugGQ
Uh8uFybuF6iD6caG4mvdO8/yDCSa2ZqBMkx/nNfIlEhHnaQsZRdTq9hCPI3yQCtmT8/+xf938cks
jNZlnhXoKoH5OStiQmiuIY/yCRsDyipTV8BrhtpDlx9GRWA7skcmn+f3aMOMgYXSfU259ty/33m/
VYT3PAUvOe2uH6ParnWMFHlSdQpC1gqrDQLhkQjE9FyPU/0UILwmI4F+eq7nPilVDlMRCB+hf6X9
4MTWxuyMheHHSsHhSkbQyQZ5ql/+vAe6QzohMA==

`protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
l+yC2mgPyz9bAllYryHGah4jqoZUB/GI+USFgadtz5RcklUs2TAEpTzUXuWgF7RwZblSiTApz/MS
j5FKYmGFC8vOA/cF0d51UfZPxs0KYuqTFrQ7jYYVgxMW/CVY5XW3u1kTZfXxAQLbELCM+HPdXKVg
BlX8HFz/xPVpB8GA8uHK/mHV/FK5orBscDcaB90Jo/ka/AfoEU9+kcu4nHNMoUtHHipYBgcnJ9ab
aieiXAe0REUjfo+bD4DIs+TbYONoCc8Ju+uZ6V+5TLBNxgMLtghYPTuh7pNRG4Xx4BSc5ihrtytS
p65NzlDh/Fh2xtFTskOlfJQJ2PoZG1UkKoIL1A==

`protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
RePJv2RfjKCeYucJ15cIdrHZI2VczWWTB+BYCa4P6spe4XF5c1qTWXZkThVdzQqtqK93Y0W3Wmh3
WJE06xG4y40wyhZka8BNMnCnIpXkfQHsiR2kkmQUGbcLe1cFUWCzuyUatu97jXHcKUNnmjSCyf0J
kPynjGZg15lZJz+CDT1Bw2c9K8uIctSsudqgizW3OJqJVbP+hO3G2hQny3MeK4wc8t4r2cYPQxJZ
80xpg2HCehweq7vTcsRNR1tDaoRokzZp68mY+H/RqgD5Gk7D3ey3u0Vu8cvhU+xhaecQG6GEYCUj
8UlAcSD9daw45MS8JUXXOE7iHFgckCsFMOTkNQ==

`protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
DzFMXKmHXJyY7C54+oCZpWaoaMZi620q+tTS0JeNLUKZQ+hLuHZDBSFTFsreaxW77HgFUND5BzBP
m4XbnVvxHhmUggzv+4V3+32ChIUObxGIlCwFmja5ld42QvxZ0bIhst4p15PaJ5WDyAjvwtDmmhjY
mXPMRbzOh1/8QajYYibmJCh4Y1TPwKsSC1Mv3C+EevyscEyJrUBAVT7e6/DBVlnxnkN336P1ZbKh
CDgCtLaPGyvtoPrfUObdhdzFm6NfNMVrAEvkw+iye88YsyNC2pZh9ImUfGz5Scf8PfqXOwhv7Jeq
s+mc/nI63J56NXmXjCXzP/TZo6rR7Jc+E8+M8Q==

`protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`protect key_block
fNc0k3TU1Vwhd//SRqkdnB6wzquSt6XpfV6hCW8oLbaFOHvLMNQtd0qMXb/vErUL7zwfEBFgqq5l
QyWWD6/ap22dv2e8Pk6kbpRvdXjkgxnMXynIgsXe7NaN7hhZ0eqHr7w+zKm4i22FLv9fGQJw10qi
DV6yao2A9ZDq3F01WfsuSVbkH62GAt3MMnHZnfgLzD5EYH1u4IJOvQb6NtcsPwsPQmK8DShdTyad
Qvg/of+Pb32pxedW/S7inw9ZOBv9o7kHIAVg93VXVEZ+HDffWvfg83r2rJZS8O18BAw3vAqQgSo5
x1GRR12CpVSQgTtdD2tQPcvqunpOuzD07A0WA1b3Sy0S2DFQUTmQVDg3N0J+HICtzmJ1P0yXaxjt
aTABAR5Woku3MZgJc4PcAJaphF+fAKpqS8im3wL3L8RHWvJQoWNiW1EZgfeGL4ma2RxYn1zHbetz
t+hqHkSMQ8QuuID1Sn3mrnAs9+6I1W0yoItZQPjP2d1FqS1ZPUoVARjM

`protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
KUxDIVK7d2apeQKOI0gGdqXXN7vpcq00BY1tk43olrswU4CwSGrZutADHxWB2OhGGfUa42uEmTQb
gL0w2J4SQx3IoFcaGwhvvbmOGXrwjPHWuwsmMeuzM448gTJlTKaB67vBhR+11m4lu6dGoL64sJ0b
gt8gpxoEQzVeejP/Cm9PFE9AAakyZMbWAu8vQhO9R+YygtAHthcfwScVU6a4sy61aG6zv+NUh61p
ZYCju+E6dyq9sGP1KUEGQlQPG8O3AYdZ3n2mxFDxYbKDPZez9a85nFzjggEPFvtaVm6rC2LWcIL9
E/r1ytz9MmjVJFEZxwHx1eTl257U/Pz1Tp5TJQ==

`protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
hgMVHnzjXweCePWMqqFTUliCbbgMTMeGSZ8AtbqARLeNIlj/rE0mEZ6XNPa4oSmj7DwB3ie8zFRf
x3JMvPyee9SqLe8x/Fi9yicv5MKIIaZueyZoZpTkePz8nwyJGvVwkUg53NMy3ZhL4aJAlS38GZVg
00nserAWPltPrjZz/lQ/xlaNACyFQHFptkHRkZ8jmYoWPpoTzNNEgjLK/I9/FmzMJxHVB/oJU90I
coTmobRmGiBnWlTPEfVHw5a26L1TD7/Mk/GxBuANArr8C3KscE2/tf5wrim2fgO+bCOELNcfPT0m
ZMtmtokyugbd6j2uBPFcaz8J+d/vhcxklea/sQ==

`protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`protect key_block
XKWPPxCCT1lmvB8bAk53IqCFfmOreY5/W8vXGVo7B+GC+LC6Cnp9EEhqZrVuhoV5fGImdmiqvSoG
U7U8dm2j4w1vRkThCmGgxgYWE7CGk7apsYVkOSFMUQXyyjM2jM+f25jEewlbwuW2BMrgFo/5ZNGk
4jKftUbQonbtEaWSwVPBpMzXcP62D31C9y6+sMOnpYpL8BT1Z1Yxkz7znSDos8Y1SNf+tMkTeY4y
h3OT9fh8n1J0nCzpReut9TxPX5CM9TP3cIarHWdtdgLs2LMdpCsiOwFjRowBUxJ81Dvxg0Y9V9Bf
I6elJt0t+6kMp0qDx9B9SdBm0DEoWsxEqPssfw==

`protect data_method = "AES128-CBC"
`protect encoding = (enctype = "BASE64", line_length = 76, bytes = 12928)
`protect data_block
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
`protect end_protected
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0 is
  port (
    CLK : in STD_LOGIC;
    CE : in STD_LOGIC;
    SINIT : in STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0 : entity is "newton_rhapson_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0 : entity is "newton_rhapson_c_counter_binary_v12_0_i0";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0 : entity is "c_counter_binary_v12_0_15,Vivado 2022.2";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0 is
  signal NLW_U0_THRESH0_UNCONNECTED : STD_LOGIC;
  attribute C_AINIT_VAL : string;
  attribute C_AINIT_VAL of U0 : label is "0";
  attribute C_CE_OVERRIDES_SYNC : integer;
  attribute C_CE_OVERRIDES_SYNC of U0 : label is 0;
  attribute C_FB_LATENCY : integer;
  attribute C_FB_LATENCY of U0 : label is 0;
  attribute C_HAS_CE : integer;
  attribute C_HAS_CE of U0 : label is 1;
  attribute C_HAS_SCLR : integer;
  attribute C_HAS_SCLR of U0 : label is 0;
  attribute C_HAS_SINIT : integer;
  attribute C_HAS_SINIT of U0 : label is 1;
  attribute C_HAS_SSET : integer;
  attribute C_HAS_SSET of U0 : label is 0;
  attribute C_IMPLEMENTATION : integer;
  attribute C_IMPLEMENTATION of U0 : label is 0;
  attribute C_SCLR_OVERRIDES_SSET : integer;
  attribute C_SCLR_OVERRIDES_SSET of U0 : label is 1;
  attribute C_SINIT_VAL : string;
  attribute C_SINIT_VAL of U0 : label is "0";
  attribute C_VERBOSITY : integer;
  attribute C_VERBOSITY of U0 : label is 0;
  attribute C_XDEVICEFAMILY : string;
  attribute C_XDEVICEFAMILY of U0 : label is "zynquplus";
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of U0 : label is "soft";
  attribute c_count_by : string;
  attribute c_count_by of U0 : label is "1";
  attribute c_count_mode : integer;
  attribute c_count_mode of U0 : label is 0;
  attribute c_count_to : string;
  attribute c_count_to of U0 : label is "1";
  attribute c_has_load : integer;
  attribute c_has_load of U0 : label is 0;
  attribute c_has_thresh0 : integer;
  attribute c_has_thresh0 of U0 : label is 0;
  attribute c_latency : integer;
  attribute c_latency of U0 : label is 1;
  attribute c_load_low : integer;
  attribute c_load_low of U0 : label is 0;
  attribute c_restrict_count : integer;
  attribute c_restrict_count of U0 : label is 0;
  attribute c_thresh0_value : string;
  attribute c_thresh0_value of U0 : label is "1";
  attribute c_width : integer;
  attribute c_width of U0 : label is 8;
  attribute downgradeipidentifiedwarnings of U0 : label is "yes";
  attribute is_du_within_envelope : string;
  attribute is_du_within_envelope of U0 : label is "true";
  attribute x_interface_info : string;
  attribute x_interface_info of CE : signal is "xilinx.com:signal:clockenable:1.0 ce_intf CE";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of CE : signal is "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH";
  attribute x_interface_info of CLK : signal is "xilinx.com:signal:clock:1.0 clk_intf CLK";
  attribute x_interface_parameter of CLK : signal is "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:thresh0_intf:l_intf:load_intf:up_intf:sinit_intf:sset_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of SINIT : signal is "xilinx.com:signal:data:1.0 sinit_intf DATA";
  attribute x_interface_parameter of SINIT : signal is "XIL_INTERFACENAME sinit_intf, LAYERED_METADATA undef";
  attribute x_interface_info of Q : signal is "xilinx.com:signal:data:1.0 q_intf DATA";
  attribute x_interface_parameter of Q : signal is "XIL_INTERFACENAME q_intf, LAYERED_METADATA undef";
begin
U0: entity work.design_p2_Newton_Rhapson_0_0_c_counter_binary_v12_0_15
     port map (
      CE => CE,
      CLK => CLK,
      L(7 downto 0) => B"00000000",
      LOAD => '0',
      Q(7 downto 0) => Q(7 downto 0),
      SCLR => '0',
      SINIT => SINIT,
      SSET => '0',
      THRESH0 => NLW_U0_THRESH0_UNCONNECTED,
      UP => '1'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1\ is
  port (
    CLK : in STD_LOGIC;
    CE : in STD_LOGIC;
    SINIT : in STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1\ : entity is "newton_rhapson_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1\ : entity is "newton_rhapson_c_counter_binary_v12_0_i0";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1\ : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1\ : entity is "c_counter_binary_v12_0_15,Vivado 2022.2";
end \design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1\;

architecture STRUCTURE of \design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1\ is
  signal NLW_U0_THRESH0_UNCONNECTED : STD_LOGIC;
  attribute C_AINIT_VAL : string;
  attribute C_AINIT_VAL of U0 : label is "0";
  attribute C_CE_OVERRIDES_SYNC : integer;
  attribute C_CE_OVERRIDES_SYNC of U0 : label is 0;
  attribute C_FB_LATENCY : integer;
  attribute C_FB_LATENCY of U0 : label is 0;
  attribute C_HAS_CE : integer;
  attribute C_HAS_CE of U0 : label is 1;
  attribute C_HAS_SCLR : integer;
  attribute C_HAS_SCLR of U0 : label is 0;
  attribute C_HAS_SINIT : integer;
  attribute C_HAS_SINIT of U0 : label is 1;
  attribute C_HAS_SSET : integer;
  attribute C_HAS_SSET of U0 : label is 0;
  attribute C_IMPLEMENTATION : integer;
  attribute C_IMPLEMENTATION of U0 : label is 0;
  attribute C_SCLR_OVERRIDES_SSET : integer;
  attribute C_SCLR_OVERRIDES_SSET of U0 : label is 1;
  attribute C_SINIT_VAL : string;
  attribute C_SINIT_VAL of U0 : label is "0";
  attribute C_VERBOSITY : integer;
  attribute C_VERBOSITY of U0 : label is 0;
  attribute C_XDEVICEFAMILY : string;
  attribute C_XDEVICEFAMILY of U0 : label is "zynquplus";
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of U0 : label is "soft";
  attribute c_count_by : string;
  attribute c_count_by of U0 : label is "1";
  attribute c_count_mode : integer;
  attribute c_count_mode of U0 : label is 0;
  attribute c_count_to : string;
  attribute c_count_to of U0 : label is "1";
  attribute c_has_load : integer;
  attribute c_has_load of U0 : label is 0;
  attribute c_has_thresh0 : integer;
  attribute c_has_thresh0 of U0 : label is 0;
  attribute c_latency : integer;
  attribute c_latency of U0 : label is 1;
  attribute c_load_low : integer;
  attribute c_load_low of U0 : label is 0;
  attribute c_restrict_count : integer;
  attribute c_restrict_count of U0 : label is 0;
  attribute c_thresh0_value : string;
  attribute c_thresh0_value of U0 : label is "1";
  attribute c_width : integer;
  attribute c_width of U0 : label is 8;
  attribute downgradeipidentifiedwarnings of U0 : label is "yes";
  attribute is_du_within_envelope : string;
  attribute is_du_within_envelope of U0 : label is "true";
  attribute x_interface_info : string;
  attribute x_interface_info of CE : signal is "xilinx.com:signal:clockenable:1.0 ce_intf CE";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of CE : signal is "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH";
  attribute x_interface_info of CLK : signal is "xilinx.com:signal:clock:1.0 clk_intf CLK";
  attribute x_interface_parameter of CLK : signal is "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:thresh0_intf:l_intf:load_intf:up_intf:sinit_intf:sset_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 10000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of SINIT : signal is "xilinx.com:signal:data:1.0 sinit_intf DATA";
  attribute x_interface_parameter of SINIT : signal is "XIL_INTERFACENAME sinit_intf, LAYERED_METADATA undef";
  attribute x_interface_info of Q : signal is "xilinx.com:signal:data:1.0 q_intf DATA";
  attribute x_interface_parameter of Q : signal is "XIL_INTERFACENAME q_intf, LAYERED_METADATA undef";
begin
U0: entity work.\design_p2_Newton_Rhapson_0_0_c_counter_binary_v12_0_15__1\
     port map (
      CE => CE,
      CLK => CLK,
      L(7 downto 0) => B"00000000",
      LOAD => '0',
      Q(7 downto 0) => Q(7 downto 0),
      SCLR => '0',
      SINIT => SINIT,
      SSET => '0',
      THRESH0 => NLW_U0_THRESH0_UNCONNECTED,
      UP => '1'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xladdsub is
  port (
    S : out STD_LOGIC_VECTOR ( 33 downto 0 );
    P : in STD_LOGIC_VECTOR ( 32 downto 0 );
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xladdsub : entity is "newton_rhapson_xladdsub";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xladdsub;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xladdsub is
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \comp0.core_instance0\ : label is "newton_rhapson_c_addsub_v12_0_i0,c_addsub_v12_0_14,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \comp0.core_instance0\ : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \comp0.core_instance0\ : label is "c_addsub_v12_0_14,Vivado 2022.2";
begin
\comp0.core_instance0\: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_c_addsub_v12_0_i0
     port map (
      A(33 downto 0) => B"0000000000000000100000000000000000",
      B(33) => '0',
      B(32 downto 0) => P(32 downto 0),
      CE => '1',
      CLK => clk,
      S(33 downto 0) => S(33 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_free is
  port (
    SINIT : out STD_LOGIC;
    \i_no_async_controls.output_reg[7]\ : out STD_LOGIC;
    clk : in STD_LOGIC;
    \i_no_async_controls.output_reg[1]\ : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC;
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_free : entity is "newton_rhapson_xlcounter_free";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_free;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_free is
  signal \^sinit\ : STD_LOGIC;
  signal \comp0.core_instance0_i_3_n_0\ : STD_LOGIC;
  signal \comp0.core_instance0_i_4_n_0\ : STD_LOGIC;
  signal \comp0.core_instance0_i_5_n_0\ : STD_LOGIC;
  signal counter1_op_net : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \comp0.core_instance0\ : label is "newton_rhapson_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \comp0.core_instance0\ : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \comp0.core_instance0\ : label is "c_counter_binary_v12_0_15,Vivado 2022.2";
begin
  SINIT <= \^sinit\;
\comp0.core_instance0\: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0
     port map (
      CE => \i_no_async_controls.output_reg[1]\,
      CLK => clk,
      Q(7 downto 0) => counter1_op_net(7 downto 0),
      SINIT => \^sinit\
    );
\comp0.core_instance0_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => \comp0.core_instance0_i_3_n_0\,
      I1 => \comp0.core_instance0_i_4_n_0\,
      I2 => \comp0.core_instance0_i_5_n_0\,
      I3 => inverter_op_net,
      O => \^sinit\
    );
\comp0.core_instance0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => counter1_op_net(0),
      I1 => nbite(0),
      I2 => nbite(2),
      I3 => counter1_op_net(2),
      I4 => nbite(1),
      I5 => counter1_op_net(1),
      O => \comp0.core_instance0_i_3_n_0\
    );
\comp0.core_instance0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => counter1_op_net(3),
      I1 => nbite(3),
      I2 => nbite(5),
      I3 => counter1_op_net(5),
      I4 => nbite(4),
      I5 => counter1_op_net(4),
      O => \comp0.core_instance0_i_4_n_0\
    );
\comp0.core_instance0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6FF6"
    )
        port map (
      I0 => counter1_op_net(6),
      I1 => nbite(6),
      I2 => counter1_op_net(7),
      I3 => nbite(7),
      O => \comp0.core_instance0_i_5_n_0\
    );
\op_mem_22_20[0]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FF7FFFFFFFF7FF7"
    )
        port map (
      I0 => \comp0.core_instance0_i_3_n_0\,
      I1 => \comp0.core_instance0_i_4_n_0\,
      I2 => counter1_op_net(6),
      I3 => nbite(6),
      I4 => counter1_op_net(7),
      I5 => nbite(7),
      O => \i_no_async_controls.output_reg[7]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_limit is
  port (
    \i_no_async_controls.output_reg[7]\ : out STD_LOGIC;
    \i_no_async_controls.output_reg[8]\ : out STD_LOGIC;
    logical_y_net : out STD_LOGIC;
    d : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    CE : in STD_LOGIC;
    inverter_op_net : in STD_LOGIC;
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    inverter_op_net_0 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_limit : entity is "newton_rhapson_xlcounter_limit";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_limit;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_limit is
  signal SINIT : STD_LOGIC;
  signal \comp0.core_instance0_i_2_n_0\ : STD_LOGIC;
  signal counter_op_net : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \op_mem_22_20[0]_i_2_n_0\ : STD_LOGIC;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of \comp0.core_instance0\ : label is "newton_rhapson_c_counter_binary_v12_0_i0,c_counter_binary_v12_0_15,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of \comp0.core_instance0\ : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of \comp0.core_instance0\ : label is "c_counter_binary_v12_0_15,Vivado 2022.2";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \comp0.core_instance0_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \comp0.core_instance0_i_1__0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \fd_prim_array[0].bit_is_0.fdre_comp_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \reg_array[0].srlc32_used.u1_i_1\ : label is "soft_lutpair0";
begin
\comp0.core_instance0\: entity work.\design_p2_Newton_Rhapson_0_0_newton_rhapson_c_counter_binary_v12_0_i0__1\
     port map (
      CE => CE,
      CLK => clk,
      Q(7 downto 0) => counter_op_net(7 downto 0),
      SINIT => SINIT
    );
\comp0.core_instance0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => counter_op_net(7),
      I1 => \comp0.core_instance0_i_2_n_0\,
      I2 => counter_op_net(6),
      I3 => inverter_op_net,
      O => \i_no_async_controls.output_reg[8]\
    );
\comp0.core_instance0_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => counter_op_net(7),
      I1 => \comp0.core_instance0_i_2_n_0\,
      I2 => counter_op_net(6),
      I3 => CE,
      O => SINIT
    );
\comp0.core_instance0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001000"
    )
        port map (
      I0 => counter_op_net(4),
      I1 => counter_op_net(3),
      I2 => counter_op_net(2),
      I3 => counter_op_net(0),
      I4 => counter_op_net(1),
      I5 => counter_op_net(5),
      O => \comp0.core_instance0_i_2_n_0\
    );
\fd_prim_array[0].bit_is_0.fdre_comp_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88888F88"
    )
        port map (
      I0 => i_en(0),
      I1 => inverter_op_net_0,
      I2 => counter_op_net(6),
      I3 => \comp0.core_instance0_i_2_n_0\,
      I4 => counter_op_net(7),
      O => logical_y_net
    );
\op_mem_22_20[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => counter_op_net(6),
      I1 => \op_mem_22_20[0]_i_2_n_0\,
      I2 => counter_op_net(7),
      O => \i_no_async_controls.output_reg[7]\
    );
\op_mem_22_20[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFEFFF"
    )
        port map (
      I0 => counter_op_net(4),
      I1 => counter_op_net(3),
      I2 => counter_op_net(0),
      I3 => counter_op_net(2),
      I4 => counter_op_net(1),
      I5 => counter_op_net(5),
      O => \op_mem_22_20[0]_i_2_n_0\
    );
\reg_array[0].srlc32_used.u1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => counter_op_net(6),
      I1 => \comp0.core_instance0_i_2_n_0\,
      I2 => counter_op_net(7),
      O => d(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson_struct is
  port (
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC;
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson_struct : entity is "newton_rhapson_struct";
end design_p2_Newton_Rhapson_0_0_newton_rhapson_struct;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson_struct is
  signal b : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal b_x : STD_LOGIC_VECTOR ( 32 downto 0 );
  signal convert_dout_net : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal counter1_n_1 : STD_LOGIC;
  signal counter_n_0 : STD_LOGIC;
  signal delay1_q_net : STD_LOGIC;
  signal delay_q_net : STD_LOGIC;
  signal inverter_op_net : STD_LOGIC;
  signal inverter_op_net_0 : STD_LOGIC;
  signal logical1_y_net : STD_LOGIC;
  signal logical1_y_net_x0 : STD_LOGIC;
  signal logical1_y_net_x1 : STD_LOGIC;
  signal logical_y_net : STD_LOGIC;
  signal mult2_p_net : STD_LOGIC_VECTOR ( 32 downto 0 );
  signal mux_y_net : STD_LOGIC_VECTOR ( 32 downto 0 );
  signal register3_q_net : STD_LOGIC;
  signal register5_q_net : STD_LOGIC;
  signal relational_op_net : STD_LOGIC;
  signal rom_data_net : STD_LOGIC_VECTOR ( 32 downto 0 );
  signal \subsystem3/inverter_op_net\ : STD_LOGIC;
  signal x : STD_LOGIC_VECTOR ( 32 downto 0 );
  signal x2_b_x : STD_LOGIC_VECTOR ( 33 downto 0 );
  signal x_2_b_x : STD_LOGIC_VECTOR ( 32 downto 0 );
begin
addsub: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xladdsub
     port map (
      P(32 downto 0) => b_x(32 downto 0),
      S(33 downto 0) => x2_b_x(33 downto 0),
      clk => clk
    );
convert: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xlconvert
     port map (
      clk => clk,
      i_b(31 downto 0) => i_b(31 downto 0),
      q(31 downto 0) => convert_dout_net(31 downto 0)
    );
counter: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_limit
     port map (
      CE => register5_q_net,
      clk => clk,
      d(0) => relational_op_net,
      i_en(0) => i_en(0),
      \i_no_async_controls.output_reg[7]\ => counter_n_0,
      \i_no_async_controls.output_reg[8]\ => logical1_y_net_x1,
      inverter_op_net => inverter_op_net,
      inverter_op_net_0 => \subsystem3/inverter_op_net\,
      logical_y_net => logical_y_net
    );
counter1: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xlcounter_free
     port map (
      SINIT => logical1_y_net_x0,
      clk => clk,
      \i_no_async_controls.output_reg[1]\ => logical1_y_net_x1,
      \i_no_async_controls.output_reg[7]\ => counter1_n_1,
      inverter_op_net => inverter_op_net_0,
      nbite(7 downto 0) => nbite(7 downto 0)
    );
delay: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay
     port map (
      clk => clk,
      d(0) => logical1_y_net,
      q(0) => delay_q_net
    );
delay1: entity work.\design_p2_Newton_Rhapson_0_0_newton_rhapson_xldelay__parameterized0\
     port map (
      clk => clk,
      d(0) => relational_op_net,
      q(0) => delay1_q_net
    );
mult: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult
     port map (
      DSP_ALU_INST(32 downto 0) => x(32 downto 0),
      P(32 downto 0) => b_x(32 downto 0),
      clk => clk,
      o(31 downto 0) => b(31 downto 0)
    );
mult1: entity work.\design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized0\
     port map (
      P(32 downto 0) => x_2_b_x(32 downto 0),
      S(33 downto 0) => x2_b_x(33 downto 0),
      clk => clk,
      o(32 downto 0) => x(32 downto 0)
    );
mult2: entity work.\design_p2_Newton_Rhapson_0_0_newton_rhapson_xlmult__parameterized1\
     port map (
      P(32 downto 0) => x_2_b_x(32 downto 0),
      clk => clk,
      i(32 downto 0) => mult2_p_net(32 downto 0),
      i_a(31 downto 0) => i_a(31 downto 0)
    );
mux: entity work.design_p2_Newton_Rhapson_0_0_sysgen_mux_771dc69294
     port map (
      P(32 downto 0) => x_2_b_x(32 downto 0),
      i(32 downto 0) => mux_y_net(32 downto 0),
      out1(32 downto 0) => rom_data_net(32 downto 0),
      register3_q_net => register3_q_net
    );
reductor_for_x0: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_reductor_for_x0
     port map (
      clk => clk,
      i_b(31 downto 0) => i_b(31 downto 0),
      out1(32 downto 0) => rom_data_net(32 downto 0)
    );
register2: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister
     port map (
      clk => clk,
      i(32 downto 0) => mux_y_net(32 downto 0),
      logical_y_net => logical_y_net,
      o(32 downto 0) => x(32 downto 0)
    );
register3: entity work.\design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0\
     port map (
      SINIT => logical1_y_net_x0,
      clk => clk,
      q(0) => delay_q_net,
      register3_q_net => register3_q_net
    );
register4: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_0
     port map (
      ce => delay1_q_net,
      clk => clk,
      gateway_out(32 downto 0) => gateway_out(32 downto 0),
      i(32 downto 0) => mult2_p_net(32 downto 0)
    );
register5: entity work.\design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister__parameterized0_1\
     port map (
      CE => register5_q_net,
      SINIT => logical1_y_net_x0,
      clk => clk,
      d(0) => logical1_y_net
    );
register_x0: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_xlregister_2
     port map (
      clk => clk,
      i(31 downto 0) => convert_dout_net(31 downto 0),
      logical_y_net => logical_y_net,
      o(31 downto 0) => b(31 downto 0)
    );
subsystem: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem
     port map (
      clk => clk,
      d(0) => logical1_y_net,
      i_en(0) => i_en(0),
      inverter_op_net => \subsystem3/inverter_op_net\
    );
subsystem1: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem1
     port map (
      clk => clk,
      inverter_op_net => inverter_op_net,
      \op_mem_22_20_reg[0]\ => counter_n_0
    );
subsystem2: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_subsystem2
     port map (
      clk => clk,
      inverter_op_net => inverter_op_net_0,
      \op_mem_22_20_reg[0]\ => counter1_n_1
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0_newton_rhapson is
  port (
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_p2_Newton_Rhapson_0_0_newton_rhapson : entity is "newton_rhapson";
end design_p2_Newton_Rhapson_0_0_newton_rhapson;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0_newton_rhapson is
begin
newton_rhapson_struct: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson_struct
     port map (
      clk => clk,
      gateway_out(32 downto 0) => gateway_out(32 downto 0),
      i_a(31 downto 0) => i_a(31 downto 0),
      i_b(31 downto 0) => i_b(31 downto 0),
      i_en(0) => i_en(0),
      nbite(7 downto 0) => nbite(7 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_p2_Newton_Rhapson_0_0 is
  port (
    i_a : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_b : in STD_LOGIC_VECTOR ( 31 downto 0 );
    i_en : in STD_LOGIC_VECTOR ( 0 to 0 );
    nbite : in STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    gateway_out : out STD_LOGIC_VECTOR ( 32 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_p2_Newton_Rhapson_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_p2_Newton_Rhapson_0_0 : entity is "design_p2_Newton_Rhapson_0_0,newton_rhapson,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_p2_Newton_Rhapson_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_p2_Newton_Rhapson_0_0 : entity is "sysgen";
  attribute x_core_info : string;
  attribute x_core_info of design_p2_Newton_Rhapson_0_0 : entity is "newton_rhapson,Vivado 2022.2";
end design_p2_Newton_Rhapson_0_0;

architecture STRUCTURE of design_p2_Newton_Rhapson_0_0 is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_p2_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  attribute x_interface_info of gateway_out : signal is "xilinx.com:signal:data:1.0 gateway_out DATA";
  attribute x_interface_parameter of gateway_out : signal is "XIL_INTERFACENAME gateway_out, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 33} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute x_interface_info of i_a : signal is "xilinx.com:signal:data:1.0 i_a DATA";
  attribute x_interface_parameter of i_a : signal is "XIL_INTERFACENAME i_a, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 32} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value true}}}}}}";
  attribute x_interface_info of i_b : signal is "xilinx.com:signal:data:1.0 i_b DATA";
  attribute x_interface_parameter of i_b : signal is "XIL_INTERFACENAME i_b, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 32} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 16} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
  attribute x_interface_info of i_en : signal is "xilinx.com:signal:data:1.0 i_en DATA";
  attribute x_interface_parameter of i_en : signal is "XIL_INTERFACENAME i_en, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 1} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
  attribute x_interface_info of nbite : signal is "xilinx.com:signal:data:1.0 nbite DATA";
  attribute x_interface_parameter of nbite : signal is "XIL_INTERFACENAME nbite, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value {}} bitwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 8} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} real {fixed {fractwidth {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}}}}";
begin
U0: entity work.design_p2_Newton_Rhapson_0_0_newton_rhapson
     port map (
      clk => clk,
      gateway_out(32 downto 0) => gateway_out(32 downto 0),
      i_a(31 downto 0) => i_a(31 downto 0),
      i_b(31 downto 0) => i_b(31 downto 0),
      i_en(0) => i_en(0),
      nbite(7 downto 0) => nbite(7 downto 0)
    );
end STRUCTURE;
