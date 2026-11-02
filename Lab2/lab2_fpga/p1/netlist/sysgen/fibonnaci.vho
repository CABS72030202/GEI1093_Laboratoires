  sysgen_dut : entity xil_defaultlib.fibonnaci 
  port map (
    n => n,
    en => en,
    clk => clk,
    fibonnaci_output => fibonnaci_output
  );
