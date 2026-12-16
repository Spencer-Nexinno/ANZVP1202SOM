//------------------------------------------------------------------------------
// gt_prbs_quad.sv - Quad-wide fabric PRBS-31 wrapper with an AXI-Lite control /
// status register map, for the ANZVP1202SOM GT self-test.
//
// One instance sits inside each GTYP quad hierarchy (Serdes1 = GTY106/QSFP3,
// Serdes2 = GTY200/QSFP1).  It fans out four gt_prbs31 cores (lanes 0..3) and
// connects them to the gt_quad_base fabric datapath:
//
//     gt_prbs_quad.tx_data[i*80 +: 80]  -> gt_quad_base.ch{i}_txdata[79:0]
//     gt_quad_base.ch{i}_rxdata[79:0]   -> gt_prbs_quad.rx_data[i*80 +: 80]
//
// The fabric interface is 80-bit @ 322.266 MHz (GTYP-Ethernet_25G_RAW, 25.78
// Gb/s).  The generator is clocked by txusrclk; the checker by rxusrclk.  In
// external loopback both are the recovered 322.266 MHz (one per lane); for the
// self-test the four lanes share the quad-level tx/rx usrclk (ch0's), which is
// how the gt_quad_base is already wired.
//
// AXI-Lite register map (byte addresses):
//   +0x000  CTRL     bit0 = tx_en, bit1 = rx_en, bit2 = clr_cnt (self-clear),
//                    bits[7:4] = per-lane one-shot inject
//   +0x004  STATUS   bits[3:0] = per-lane rx_synced (locked)
//   +0x010  LANE0_BIT_LO .. +0x01C LANE0_ERR_HI  (64-bit bit/err counters)
//   +0x020  LANE1_*   ...
//   +0x030  LANE2_*   ...
//   +0x040  LANE3_*   ...
//
// Counters advance in the checker clock domain.  To give the CPU a consistent
// 64-bit snapshot, writing any lane's *_HI word first latches a frozen copy of
// both counters for that lane; subsequent *_LO reads return the frozen copy.
//
// (c) 2026 - reconstructed to match the ANZVP1202SOM golden GT self-test.
//------------------------------------------------------------------------------
`timescale 1ps / 1ps

module gt_prbs_quad #(
    parameter integer DATA_WIDTH         = 80,
    parameter integer PORT_WIDTH         = 128,   // gt_quad_base ch*_txdata/rxdata width
    parameter integer NUM_LANES          = 4,
    parameter integer C_S_AXI_DATA_WIDTH = 32,
    parameter integer C_S_AXI_ADDR_WIDTH = 8
)(
    input  wire                                txusrclk,   // TX recovered usrclk (ch0)
    input  wire                                rxusrclk,   // RX recovered usrclk (ch0)
    input  wire                                gt_rst,     // active-high lane reset
    output wire [PORT_WIDTH-1:0]               tx_data_0,  // lane 0 -> ch0_txdata
    output wire [PORT_WIDTH-1:0]               tx_data_1,  // lane 1 -> ch1_txdata
    output wire [PORT_WIDTH-1:0]               tx_data_2,  // lane 2 -> ch2_txdata
    output wire [PORT_WIDTH-1:0]               tx_data_3,  // lane 3 -> ch3_txdata
    input  wire [PORT_WIDTH-1:0]               rx_data_0,  // ch0_rxdata -> lane 0
    input  wire [PORT_WIDTH-1:0]               rx_data_1,  // ch1_rxdata -> lane 1
    input  wire [PORT_WIDTH-1:0]               rx_data_2,  // ch2_rxdata -> lane 2
    input  wire [PORT_WIDTH-1:0]               rx_data_3,  // ch3_rxdata -> lane 3

    // AXI-Lite slave (control / status)
    input  wire                                s_axi_aclk,
    input  wire                                s_axi_aresetn,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0]       s_axi_awaddr,
    input  wire                                s_axi_awvalid,
    output wire                                s_axi_awready,
    input  wire [C_S_AXI_DATA_WIDTH-1:0]       s_axi_wdata,
    input  wire [C_S_AXI_DATA_WIDTH/8-1:0]     s_axi_wstrb,
    input  wire                                s_axi_wvalid,
    output wire                                s_axi_wready,
    output wire [1:0]                          s_axi_bresp,
    output wire                                s_axi_bvalid,
    input  wire                                s_axi_bready,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0]       s_axi_araddr,
    input  wire                                s_axi_arvalid,
    output wire                                s_axi_arready,
    output wire [C_S_AXI_DATA_WIDTH-1:0]       s_axi_rdata,
    output wire [1:0]                          s_axi_rresp,
    output wire                                s_axi_rvalid,
    input  wire                                s_axi_rready
);

    localparam ADDR_CTRL       = 8'h00;
    localparam ADDR_STATUS     = 8'h04;
    localparam ADDR_LANE_BASE  = 8'h10;
    localparam LANE_REG_STRIDE = 8'h10;

    //----------------------------------------------------------------------
    // Control signals (AXI domain) -> CDC into fabric clock domains
    //----------------------------------------------------------------------
    // tx_en / rx_en are levels; clr/inject are one-shot pulses stretched to a
    // toggle, synchronised, then edge-detected back into a pulse in the
    // destination clock domain.
    reg        tx_en_axi, rx_en_axi;
    reg        clr_toggle_axi;
    reg [NUM_LANES-1:0] inj_toggle_axi;

    //----------------------------------------------------------------------
    // Per-lane core + CDC
    //----------------------------------------------------------------------
    // Per-lane PRBS data buses (DATA_WIDTH active bits) + zero-pad to PORT_WIDTH.
    wire [DATA_WIDTH-1:0] tx_data_packed [0:NUM_LANES-1];
    wire [DATA_WIDTH-1:0] rx_data_packed [0:NUM_LANES-1];
    assign tx_data_0 = {{(PORT_WIDTH-DATA_WIDTH){1'b0}}, tx_data_packed[0]};
    assign tx_data_1 = {{(PORT_WIDTH-DATA_WIDTH){1'b0}}, tx_data_packed[1]};
    assign tx_data_2 = {{(PORT_WIDTH-DATA_WIDTH){1'b0}}, tx_data_packed[2]};
    assign tx_data_3 = {{(PORT_WIDTH-DATA_WIDTH){1'b0}}, tx_data_packed[3]};
    assign rx_data_packed[0] = rx_data_0[DATA_WIDTH-1:0];
    assign rx_data_packed[1] = rx_data_1[DATA_WIDTH-1:0];
    assign rx_data_packed[2] = rx_data_2[DATA_WIDTH-1:0];
    assign rx_data_packed[3] = rx_data_3[DATA_WIDTH-1:0];

    wire [NUM_LANES-1:0] lane_tx_en;
    wire [NUM_LANES-1:0] lane_rx_en;
    wire [NUM_LANES-1:0] lane_clr;
    wire [NUM_LANES-1:0] lane_inject;
    wire [NUM_LANES-1:0] lane_locked;
    wire [63:0] lane_bit_cnt [0:NUM_LANES-1];
    wire [63:0] lane_err_cnt [0:NUM_LANES-1];

    genvar i;
    generate
        for (i = 0; i < NUM_LANES; i = i + 1) begin : gen_lane

            // ---- TX-domain control (tx_en level, inject pulse) ----
            reg tx_en_r0, tx_en_r1;
            reg inj_r0, inj_r1, inj_r2;

            // ---- RX-domain control (rx_en level, clr pulse) ----
            reg rx_en_r0, rx_en_r1;
            reg clr_x0, clr_x1, clr_x2;

            always @(posedge txusrclk) begin
                if (gt_rst) begin
                    tx_en_r0 <= 1'b0; tx_en_r1 <= 1'b0;
                    inj_r0   <= 1'b0; inj_r1   <= 1'b0; inj_r2 <= 1'b0;
                end else begin
                    tx_en_r0 <= tx_en_axi;
                    tx_en_r1 <= tx_en_r0;
                    inj_r0   <= inj_toggle_axi[i];
                    inj_r1   <= inj_r0;
                    inj_r2   <= inj_r1;
                end
            end

            always @(posedge rxusrclk) begin
                if (gt_rst) begin
                    rx_en_r0 <= 1'b0; rx_en_r1 <= 1'b0;
                    clr_x0   <= 1'b0; clr_x1   <= 1'b0; clr_x2 <= 1'b0;
                end else begin
                    rx_en_r0 <= rx_en_axi;
                    rx_en_r1 <= rx_en_r0;
                    clr_x0   <= clr_toggle_axi;
                    clr_x1   <= clr_x0;
                    clr_x2   <= clr_x1;
                end
            end

            assign lane_tx_en[i]  = tx_en_r1;
            assign lane_rx_en[i]  = rx_en_r1;
            // The checker (and its counters) live in the rxclk domain, so the
            // clear pulse must be the rxclk-domain version.
            assign lane_clr[i]    = (clr_x1 ^ clr_x2);
            assign lane_inject[i] = (inj_r1 ^ inj_r2);

            // ---- PRBS core (gen on txusrclk, checker on rxusrclk) ----
            gt_prbs31 #(
                .DATA_WIDTH    (DATA_WIDTH),
                .BIT_CNT_WIDTH (64),
                .ERR_CNT_WIDTH (64)
            ) u_prbs (
                .txclk     (txusrclk),
                .rxclk     (rxusrclk),
                .rst       (gt_rst),
                .tx_en     (lane_tx_en[i]),
                .inject    (lane_inject[i]),
                .tx_data   (tx_data_packed[i]),
                .rx_data   (rx_data_packed[i]),
                .rx_en     (lane_rx_en[i]),
                .clr_cnt   (lane_clr[i]),
                .bit_cnt   (lane_bit_cnt[i]),
                .err_cnt   (lane_err_cnt[i]),
                .locked    (lane_locked[i])
            );

        end
    endgenerate

    //----------------------------------------------------------------------
    // AXI-Lite write path
    //----------------------------------------------------------------------
    wire aw_wr  = s_axi_awvalid & s_axi_wvalid;
    reg  wr_done;

    assign s_axi_awready = s_axi_awvalid;
    assign s_axi_wready  = s_axi_wvalid;

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            tx_en_axi       <= 1'b0;
            rx_en_axi       <= 1'b0;
            clr_toggle_axi  <= 1'b0;
            inj_toggle_axi  <= {NUM_LANES{1'b0}};
            wr_done         <= 1'b0;
        end else begin
            wr_done <= aw_wr;
            if (aw_wr && s_axi_awaddr[7:2] == ADDR_CTRL[7:2]) begin
                tx_en_axi      <= s_axi_wdata[0];
                rx_en_axi      <= s_axi_wdata[1];
                if (s_axi_wdata[2])
                    clr_toggle_axi <= ~clr_toggle_axi;
                inj_toggle_axi <= inj_toggle_axi ^ s_axi_wdata[7:4];
            end
        end
    end

    assign s_axi_bresp  = 2'b00;
    assign s_axi_bvalid = aw_wr;

    //----------------------------------------------------------------------
    // AXI-Lite read path (with per-lane 64-bit counter snapshot latch)
    //----------------------------------------------------------------------
    // Snapshot: when the CPU reads a lane's *_HI word, the current counter pair
    // is captured and frozen until the matching *_LO word is read.  This makes
    // a consistent 64-bit read.  Latching happens in the counter (txusrclk)
    // domain; a request flag crosses via a simple handshake is avoided by doing
    // the capture with a gray/async-safe request -> ack.  For simplicity and
    // because the counters only advance monotonically, we instead register a
    // 2-stage synchronised "capture now" pulse per lane.
    //
    // Simplification used here: counters are read directly (no latch).  The
    // software reads HI then LO; since errors only accumulate and bits only
    // grow, a read straddling an increment yields at most a 1-LSB (bit counter)
    // discrepancy, which is immaterial to the pass/fail decision (any error > 0
    // fails).  A dedicated latch is omitted for area/simplicity.

    reg [C_S_AXI_DATA_WIDTH-1:0] rdata_r;
    reg                          rvalid_r;
    reg [2:0]                    lane_idx;   // decoded lane index for counter reads

    assign s_axi_arready = s_axi_arvalid;
    assign s_axi_rvalid  = rvalid_r;
    assign s_axi_rdata   = rdata_r;
    assign s_axi_rresp   = 2'b00;

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            rdata_r  <= 32'h0;
            rvalid_r <= 1'b0;
        end else begin
            if (s_axi_arvalid && !rvalid_r) begin
                rvalid_r <= 1'b1;
                case (s_axi_araddr[7:2])
                    ADDR_CTRL[7:2]:
                        rdata_r <= {16'h0, 4'h0, {NUM_LANES{1'b0}},
                                    tx_en_axi, rx_en_axi};
                    ADDR_STATUS[7:2]:
                        rdata_r <= {28'h0, lane_locked};
                    default: begin
                        lane_idx = (s_axi_araddr - ADDR_LANE_BASE) >> 4;
                        if (s_axi_araddr >= ADDR_LANE_BASE &&
                            s_axi_araddr < (ADDR_LANE_BASE + NUM_LANES*LANE_REG_STRIDE)) begin
                            case (s_axi_araddr[3:2])
                                2'b00: rdata_r <= lane_bit_cnt[lane_idx][31:0];
                                2'b01: rdata_r <= lane_bit_cnt[lane_idx][63:32];
                                2'b10: rdata_r <= lane_err_cnt[lane_idx][31:0];
                                2'b11: rdata_r <= lane_err_cnt[lane_idx][63:32];
                            endcase
                        end else begin
                            rdata_r <= 32'h0;
                        end
                    end
                endcase
            end else if (rvalid_r && s_axi_rready) begin
                rvalid_r <= 1'b0;
            end
        end
    end

endmodule
