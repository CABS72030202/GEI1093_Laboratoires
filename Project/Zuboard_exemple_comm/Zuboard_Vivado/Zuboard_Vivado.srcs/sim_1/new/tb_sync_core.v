// Banc d'essai de sync_core : verifie la periode du pas, l'interruption,
// le mode TEST (ia = numero du pas, echos wm -> vC et duty -> iL).
`timescale 1ns / 1ps

module tb_sync_core;
    reg clk = 0, resetn = 0;
    always #5 clk = ~clk;   // 100 MHz

    reg  [7:0]  awaddr = 0, araddr = 0;
    reg         awvalid = 0, wvalid = 0, bready = 1, arvalid = 0, rready = 1;
    reg  [31:0] wdata = 0;
    wire        awready, wready, bvalid, arready, rvalid;
    wire [1:0]  bresp, rresp;
    wire [31:0] rdata, wm_out, wl_out, duty_out;
    wire        step_tick, irq;

    sync_core #(.DEFAULT_PERIOD(1000)) dut (
        .clk(clk), .resetn(resetn),
        .s_axi_awaddr(awaddr), .s_axi_awvalid(awvalid), .s_axi_awready(awready),
        .s_axi_wdata(wdata), .s_axi_wstrb(4'hF), .s_axi_wvalid(wvalid), .s_axi_wready(wready),
        .s_axi_bresp(bresp), .s_axi_bvalid(bvalid), .s_axi_bready(bready),
        .s_axi_araddr(araddr), .s_axi_arvalid(arvalid), .s_axi_arready(arready),
        .s_axi_rdata(rdata), .s_axi_rresp(rresp), .s_axi_rvalid(rvalid), .s_axi_rready(rready),
        .ia_in(32'h3F800000), .il_in(32'd0), .vc_in(32'd0),
        .wm_out(wm_out), .wl_out(wl_out), .duty_out(duty_out),
        .step_tick(step_tick), .irq(irq));

    task axi_write(input [7:0] a, input [31:0] d);
        begin
            @(posedge clk); awaddr <= a; wdata <= d; awvalid <= 1; wvalid <= 1;
            wait (awready && wready); @(posedge clk); awvalid <= 0; wvalid <= 0;
            wait (bvalid); @(posedge clk);
        end
    endtask

    task axi_read(input [7:0] a, output [31:0] d);
        begin
            @(posedge clk); araddr <= a; arvalid <= 1;
            wait (arready); @(posedge clk); arvalid <= 0;
            wait (rvalid); d = rdata; @(posedge clk);
        end
    endtask

    integer errors = 0;
    reg [31:0] v, step, t_prev, t_now;
    integer n_irq = 0;
    always @(posedge irq) n_irq = n_irq + 1;

    initial begin
        repeat (5) @(posedge clk); resetn = 1;

        axi_read(8'h18, v);
        if (v !== 32'h53594E43) begin $display("ERREUR VERSION %h", v); errors = errors + 1; end

        axi_write(8'h00, 32'h3);                  // EN + TEST

        // Pas 1 : attendre le tick, verifier ia = 1, ecrire wm = 1 et duty = 1
        @(posedge step_tick); axi_read(8'h14, t_prev);
        axi_read(8'h20, v);
        if (v !== 32'd1) begin $display("ERREUR ia pas 1 = %0d", v); errors = errors + 1; end
        axi_write(8'h30, 32'd1);
        axi_write(8'h38, 32'd1);

        // Pas 2 : ia = 2, vC = echo wm = 1, iL = echo duty = 1, periode = 1000 cycles
        @(posedge step_tick); axi_read(8'h14, t_now);
        if (t_now - t_prev !== 32'd1000) begin $display("ERREUR periode = %0d", t_now - t_prev); errors = errors + 1; end
        axi_read(8'h20, v); if (v !== 32'd2) begin $display("ERREUR ia pas 2 = %0d", v); errors = errors + 1; end
        axi_read(8'h28, v); if (v !== 32'd1) begin $display("ERREUR echo wm = %0d", v); errors = errors + 1; end
        axi_read(8'h24, v); if (v !== 32'd1) begin $display("ERREUR echo duty = %0d", v); errors = errors + 1; end

        // Mode normal : ia doit suivre ia_in (1.0f)
        axi_write(8'h00, 32'h1);
        @(posedge step_tick); @(posedge clk);
        axi_read(8'h20, v); if (v !== 32'h3F800000) begin $display("ERREUR ia normal = %h", v); errors = errors + 1; end
        axi_read(8'h08, step);

        if (n_irq < 3) begin $display("ERREUR irq = %0d", n_irq); errors = errors + 1; end

        if (errors == 0) $display("SUCCES : tous les tests passent (%0d pas, %0d interruptions)", step, n_irq);
        else             $display("ECHEC : %0d erreur(s)", errors);
        $finish;
    end
endmodule
