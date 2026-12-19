// ============================================================================
// sync_core.v  -  GEI-1093 Projet de session - Partie 2
// Base de temps commune + registres d'echange FPGA <-> A53 <-> R5
//
//  * Genere un "debut de pas" toutes les PERIOD cycles (1000 @ 100 MHz = 10 us)
//      - step_tick : impulsion 1 cycle (pour le modele FPGA / la MLI - Partie 1)
//      - irq       : impulsion etiree (160 ns) vers pl_ps_irq0 -> GIC A53 et R5
//  * Fige (snapshot) ia, iL, vC au debut de chaque pas : l'A53 et le R5 lisent
//    exactement les memes valeurs pendant tout le pas (determinisme).
//  * Registres ecrits par les coeurs : wm, wL (A53) et duty (R5).
//  * Compteur libre 64 bits pour mesurer les latences (resolution 10 ns).
//  * Mode TEST : ia = numero du pas, iL = echo de duty, vC = echo de wm
//    -> permet de tout valider SANS le modele de la Partie 1.
//
// Carte des registres (offset en octets) :
//  0x00 CTRL      RW  bit0 EN (demarre la base de temps), bit1 TEST
//  0x04 PERIOD    RW  cycles PL par pas (defaut 1000)
//  0x08 STEP_CNT  RO  numero du pas courant
//  0x0C TIME_LO   RO  compteur libre [31:0] (la lecture fige TIME_HI)
//  0x10 TIME_HI   RO  compteur libre [63:32] (valeur figee)
//  0x14 TICK_TIME RO  compteur libre [31:0] au moment du dernier debut de pas
//  0x18 VERSION   RO  0x53594E43 ("SYNC")
//  0x20 IA        RO  ia  fige au debut du pas (float32 venant de la Partie 1)
//  0x24 IL        RO  iL  fige
//  0x28 VC        RO  vC  fige
//  0x30 WM        RW  vitesse rotor  (float32, ecrit par l'A53)
//  0x34 WL        RW  vitesse charge (float32, ecrit par l'A53)
//  0x38 DUTY      RW  rapport cyclique (entier 0..PWM_PERIOD, ecrit par le R5)
// ============================================================================
`timescale 1ns / 1ps

module sync_core #(
    parameter integer C_ADDR_WIDTH   = 8,
    parameter integer DEFAULT_PERIOD = 1000
)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET resetn" *)
    input  wire                     clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 resetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input  wire                     resetn,

    // ---------------- AXI4-Lite esclave ----------------
    input  wire [C_ADDR_WIDTH-1:0]  s_axi_awaddr,
    input  wire                     s_axi_awvalid,
    output reg                      s_axi_awready,
    input  wire [31:0]              s_axi_wdata,
    input  wire [3:0]               s_axi_wstrb,
    input  wire                     s_axi_wvalid,
    output reg                      s_axi_wready,
    output reg  [1:0]               s_axi_bresp,
    output reg                      s_axi_bvalid,
    input  wire                     s_axi_bready,
    input  wire [C_ADDR_WIDTH-1:0]  s_axi_araddr,
    input  wire                     s_axi_arvalid,
    output reg                      s_axi_arready,
    output reg  [31:0]              s_axi_rdata,
    output reg  [1:0]               s_axi_rresp,
    output reg                      s_axi_rvalid,
    input  wire                     s_axi_rready,

    // ---------------- Vers / depuis le modele (Partie 1) ----------------
    input  wire [31:0]              ia_in,
    input  wire [31:0]              il_in,
    input  wire [31:0]              vc_in,
    output wire [31:0]              wm_out,
    output wire [31:0]              wl_out,
    output wire [31:0]              duty_out,
    output wire                     step_tick,

    // ---------------- Interruption vers le PS ----------------
    (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 irq INTERRUPT" *)
    (* X_INTERFACE_PARAMETER = "SENSITIVITY EDGE_RISING" *)
    output wire                     irq
);

    localparam [31:0] VERSION_VALUE = 32'h53594E43;
    localparam [31:0] MIN_PERIOD    = 32'd16;

    // ------------------------------------------------------------------
    // Registres
    // ------------------------------------------------------------------
    reg [31:0] ctrl_reg, period_reg, wm_reg, wl_reg, duty_reg;
    reg [31:0] ia_snap, il_snap, vc_snap;
    reg [31:0] div_cnt, step_cnt, tick_time, time_hi_latch;
    reg [63:0] time_cnt;
    reg        tick_r;
    reg [3:0]  irq_stretch;

    wire en_bit   = ctrl_reg[0];
    wire test_bit = ctrl_reg[1];
    wire [31:0] period_eff = (period_reg < MIN_PERIOD) ? MIN_PERIOD : period_reg;

    function [31:0] apply_wstrb(input [31:0] old_v, input [31:0] new_v, input [3:0] strb);
        integer b;
        begin
            for (b = 0; b < 4; b = b + 1)
                apply_wstrb[b*8 +: 8] = strb[b] ? new_v[b*8 +: 8] : old_v[b*8 +: 8];
        end
    endfunction

    // ------------------------------------------------------------------
    // AXI-Lite : canal d'ecriture
    // ------------------------------------------------------------------
    wire wr_en = s_axi_awready & s_axi_awvalid & s_axi_wready & s_axi_wvalid;

    always @(posedge clk) begin
        if (!resetn) begin
            s_axi_awready <= 1'b0;
            s_axi_wready  <= 1'b0;
            s_axi_bvalid  <= 1'b0;
            s_axi_bresp   <= 2'b00;
        end else begin
            if (!s_axi_awready && s_axi_awvalid && s_axi_wvalid && !s_axi_bvalid) begin
                s_axi_awready <= 1'b1;
                s_axi_wready  <= 1'b1;
            end else begin
                s_axi_awready <= 1'b0;
                s_axi_wready  <= 1'b0;
            end

            if (wr_en) begin
                s_axi_bvalid <= 1'b1;
                s_axi_bresp  <= 2'b00;
            end else if (s_axi_bvalid && s_axi_bready) begin
                s_axi_bvalid <= 1'b0;
            end
        end
    end

    always @(posedge clk) begin
        if (!resetn) begin
            ctrl_reg   <= 32'd0;
            period_reg <= DEFAULT_PERIOD;
            wm_reg     <= 32'd0;
            wl_reg     <= 32'd0;
            duty_reg   <= 32'd0;
        end else if (wr_en) begin
            case (s_axi_awaddr[7:2])
                6'h00: ctrl_reg   <= apply_wstrb(ctrl_reg,   s_axi_wdata, s_axi_wstrb);
                6'h01: period_reg <= apply_wstrb(period_reg, s_axi_wdata, s_axi_wstrb);
                6'h0C: wm_reg     <= apply_wstrb(wm_reg,     s_axi_wdata, s_axi_wstrb);
                6'h0D: wl_reg     <= apply_wstrb(wl_reg,     s_axi_wdata, s_axi_wstrb);
                6'h0E: duty_reg   <= apply_wstrb(duty_reg,   s_axi_wdata, s_axi_wstrb);
                default: ;
            endcase
        end
    end

    // ------------------------------------------------------------------
    // AXI-Lite : canal de lecture
    // ------------------------------------------------------------------
    always @(posedge clk) begin
        if (!resetn) begin
            s_axi_arready <= 1'b0;
            s_axi_rvalid  <= 1'b0;
            s_axi_rresp   <= 2'b00;
            s_axi_rdata   <= 32'd0;
            time_hi_latch <= 32'd0;
        end else begin
            if (!s_axi_arready && s_axi_arvalid && !s_axi_rvalid)
                s_axi_arready <= 1'b1;
            else
                s_axi_arready <= 1'b0;

            if (s_axi_arready && s_axi_arvalid) begin
                s_axi_rvalid <= 1'b1;
                s_axi_rresp  <= 2'b00;
                case (s_axi_araddr[7:2])
                    6'h00: s_axi_rdata <= ctrl_reg;
                    6'h01: s_axi_rdata <= period_reg;
                    6'h02: s_axi_rdata <= step_cnt;
                    6'h03: begin
                               s_axi_rdata   <= time_cnt[31:0];
                               time_hi_latch <= time_cnt[63:32];
                           end
                    6'h04: s_axi_rdata <= time_hi_latch;
                    6'h05: s_axi_rdata <= tick_time;
                    6'h06: s_axi_rdata <= VERSION_VALUE;
                    6'h08: s_axi_rdata <= ia_snap;
                    6'h09: s_axi_rdata <= il_snap;
                    6'h0A: s_axi_rdata <= vc_snap;
                    6'h0C: s_axi_rdata <= wm_reg;
                    6'h0D: s_axi_rdata <= wl_reg;
                    6'h0E: s_axi_rdata <= duty_reg;
                    default: s_axi_rdata <= 32'd0;
                endcase
            end else if (s_axi_rvalid && s_axi_rready) begin
                s_axi_rvalid <= 1'b0;
            end
        end
    end

    // ------------------------------------------------------------------
    // Base de temps : compteur libre, debut de pas, snapshot, interruption
    // ------------------------------------------------------------------
    always @(posedge clk) begin
        if (!resetn) begin
            time_cnt    <= 64'd0;
            div_cnt     <= 32'd0;
            step_cnt    <= 32'd0;
            tick_time   <= 32'd0;
            tick_r      <= 1'b0;
            irq_stretch <= 4'd0;
            ia_snap     <= 32'd0;
            il_snap     <= 32'd0;
            vc_snap     <= 32'd0;
        end else begin
            time_cnt <= time_cnt + 64'd1;
            tick_r   <= 1'b0;

            if (en_bit) begin
                if (div_cnt >= period_eff - 1) begin
                    div_cnt     <= 32'd0;
                    tick_r      <= 1'b1;
                    step_cnt    <= step_cnt + 32'd1;
                    tick_time   <= time_cnt[31:0];
                    irq_stretch <= 4'd15;
                    if (test_bit) begin
                        ia_snap <= step_cnt + 32'd1;  // = numero du nouveau pas
                        il_snap <= duty_reg;          // echo R5 -> FPGA -> R5
                        vc_snap <= wm_reg;            // echo A53 -> FPGA -> A53
                    end else begin
                        ia_snap <= ia_in;
                        il_snap <= il_in;
                        vc_snap <= vc_in;
                    end
                end else begin
                    div_cnt <= div_cnt + 32'd1;
                    if (irq_stretch != 4'd0)
                        irq_stretch <= irq_stretch - 4'd1;
                end
            end else begin
                div_cnt     <= 32'd0;
                irq_stretch <= 4'd0;
            end
        end
    end

    assign irq       = (irq_stretch != 4'd0);
    assign step_tick = tick_r;
    assign wm_out    = wm_reg;
    assign wl_out    = wl_reg;
    assign duty_out  = duty_reg;

endmodule
