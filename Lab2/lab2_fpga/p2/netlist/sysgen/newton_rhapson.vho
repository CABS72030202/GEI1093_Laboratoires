  sysgen_dut : entity xil_defaultlib.newton_rhapson 
  port map (
    i_a => i_a,
    i_b => i_b,
    i_en => i_en,
    nbite => nbite,
    clk => clk,
    gateway_out => gateway_out
  );
