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
// NOTE: txusrclk/rxusrclk are recovered clocks that only run when the GT PLL
// is locked.  All registers in those domains therefore use asynchronous reset
// so a reset pulse applied while the clocks are stopped is not lost.
//
// AXI-Lite register map (byte addresses):
//   +0x000  CTRL       bit0 = tx_en, bit1 = rx_en, bit2 = clr_cnt (self-clear),
//                      bits[7:4] = per-lane one-shot inject
//   +0x004  STATUS     bits[3:0] = per-lane rx_synced (locked)
//   +0x008  GT_STATUS0 bit0 = gtpowergood, bits[2:1] = lcpll1/0 lock,
//                      bits[4:3] = rpll1/0 lock
//   +0x00C  GT_STATUS1 bits[3:0] = ch0..3 txresetdone,
//                      bits[7:4] = ch0..3 rxresetdone,
//                      bits[11:8] = ch0..3 txmstresetdone,
//                      bits[15:12] = ch0..3 rxmstresetdone
//   +0x010  LANE0_BIT_LO .. +0x01C LANE0_ERR_HI  (64-bit snapshotted counters)
//   +0x020  LANE1_* ... +0x04C LANE3_ERR_HI
//   +0x050  TXCLK_CNT  32-bit snapshotted txusrclk cycle counter
//   +0x054  SNAPSHOT   write bit0 = request snapshot (toggle);
//                      read bit0 = busy, bit1 = req, bit2 = ack_rx,
//                      bit3 = ack_tx
//
// Counter snapshot: the PRBS counters live in the rxusrclk domain and TXCLK_CNT
// in the txusrclk domain.  A toggle handshake transfers a request into each
// domain; the destination captures all counters and returns an acknowledge
// toggle.  AXI reads return the frozen copy only after both acknowledgements
// match, so 64-bit counter pairs are always coherent and there is no direct
// multi-bit CDC path.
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

    // GT link status (synchronised internally into s_axi_aclk)
    input  wire                                gt_powergood,
    input  wire                                gt_lcpll0_lock,
    input  wire                                gt_lcpll1_lock,
    input  wire                                gt_rpll0_lock,
    input  wire                                gt_rpll1_lock,
    input  wire                                gt_txresetdone_0,
    input  wire                                gt_txresetdone_1,
    input  wire                                gt_txresetdone_2,
    input  wire                                gt_txresetdone_3,
    input  wire                                gt_rxresetdone_0,
    input  wire                                gt_rxresetdone_1,
    input  wire                                gt_rxresetdone_2,
    input  wire                                gt_rxresetdone_3,
    input  wire                                gt_txmstresetdone_0,
    input  wire                                gt_txmstresetdone_1,
    input  wire                                gt_txmstresetdone_2,
    input  wire                                gt_txmstresetdone_3,
    input  wire                                gt_rxmstresetdone_0,
    input  wire                                gt_rxmstresetdone_1,
    input  wire                                gt_rxmstresetdone_2,
    input  wire                                gt_rxmstresetdone_3,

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
    localparam ADDR_GT_STATUS0 = 8'h08;
    localparam ADDR_GT_STATUS1 = 8'h0C;
    localparam ADDR_LANE_BASE  = 8'h10;
    localparam LANE_REG_STRIDE = 8'h10;
    localparam ADDR_TXCLK_CNT  = 8'h50;
    localparam ADDR_SNAPSHOT   = 8'h54;

    //----------------------------------------------------------------------
    // Control signals (AXI domain) -> CDC into fabric clock domains
    //----------------------------------------------------------------------
    // tx_en / rx_en are levels; clr/inject are one-shot pulses stretched to a
    // toggle, synchronised, then edge-detected back into a pulse in the
    // destination clock domain.
    reg        tx_en_axi, rx_en_axi;
    reg        clr_toggle_axi;
    reg [NUM_LANES-1:0] inj_toggle_axi;
    reg        snap_req_axi;

    //----------------------------------------------------------------------
    // Status synchronisers (GT status pins -> s_axi_aclk)
    //----------------------------------------------------------------------
    wire [1:0] gt_lcpll_lock_bus = {gt_lcpll1_lock, gt_lcpll0_lock};
    wire [1:0] gt_rpll_lock_bus = {gt_rpll1_lock, gt_rpll0_lock};
    wire [3:0] gt_txrd_bus = {gt_txresetdone_3, gt_txresetdone_2,
                              gt_txresetdone_1, gt_txresetdone_0};
    wire [3:0] gt_rxrd_bus = {gt_rxresetdone_3, gt_rxresetdone_2,
                              gt_rxresetdone_1, gt_rxresetdone_0};
    wire [3:0] gt_txmrd_bus = {gt_txmstresetdone_3, gt_txmstresetdone_2,
                               gt_txmstresetdone_1, gt_txmstresetdone_0};
    wire [3:0] gt_rxmrd_bus = {gt_rxmstresetdone_3, gt_rxmstresetdone_2,
                               gt_rxmstresetdone_1, gt_rxmstresetdone_0};

    reg        pgood_s0, pgood_s1;
    reg [1:0]  lcpll_s0, lcpll_s1;
    reg [1:0]  rpll_s0, rpll_s1;
    reg [3:0]  txrd_s0, txrd_s1;
    reg [3:0]  rxrd_s0, rxrd_s1;
    reg [3:0]  txmrd_s0, txmrd_s1;
    reg [3:0]  rxmrd_s0, rxmrd_s1;

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            pgood_s0 <= 1'b0; pgood_s1 <= 1'b0;
            lcpll_s0 <= 2'b0; lcpll_s1 <= 2'b0;
            rpll_s0  <= 2'b0; rpll_s1  <= 2'b0;
            txrd_s0  <= 4'b0; txrd_s1  <= 4'b0;
            rxrd_s0  <= 4'b0; rxrd_s1  <= 4'b0;
            txmrd_s0 <= 4'b0; txmrd_s1 <= 4'b0;
            rxmrd_s0 <= 4'b0; rxmrd_s1 <= 4'b0;
        end else begin
            pgood_s0 <= gt_powergood;    pgood_s1 <= pgood_s0;
            lcpll_s0 <= gt_lcpll_lock_bus; lcpll_s1 <= lcpll_s0;
            rpll_s0  <= gt_rpll_lock_bus;  rpll_s1  <= rpll_s0;
            txrd_s0  <= gt_txrd_bus;  txrd_s1  <= txrd_s0;
            rxrd_s0  <= gt_rxrd_bus;  rxrd_s1  <= rxrd_s0;
            txmrd_s0 <= gt_txmrd_bus; txmrd_s1 <= txmrd_s0;
            rxmrd_s0 <= gt_rxmrd_bus; rxmrd_s1 <= rxmrd_s0;
        end
    end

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

            always @(posedge txusrclk or posedge gt_rst) begin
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

            always @(posedge rxusrclk or posedge gt_rst) begin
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
    // TXUSRCLK frequency measurement counter (txusrclk domain)
    //----------------------------------------------------------------------
    reg [31:0] txclk_cnt;
    always @(posedge txusrclk or posedge gt_rst) begin
        if (gt_rst)
            txclk_cnt <= 32'h0;
        else
            txclk_cnt <= txclk_cnt + 32'h1;
    end

    //----------------------------------------------------------------------
    // Counter snapshot CDC (toggle request/acknowledge)
    //----------------------------------------------------------------------
    // RX-domain snapshot of all four lane counters.
    reg        snap_req_rx_s0, snap_req_rx_s1, ack_rx;
    reg [63:0] snap_bit [0:NUM_LANES-1];
    reg [63:0] snap_err [0:NUM_LANES-1];
    integer    sk;

    always @(posedge rxusrclk or posedge gt_rst) begin
        if (gt_rst) begin
            snap_req_rx_s0 <= 1'b0;
            snap_req_rx_s1 <= 1'b0;
            ack_rx         <= 1'b0;
            for (sk = 0; sk < NUM_LANES; sk = sk + 1) begin
                snap_bit[sk] <= 64'h0;
                snap_err[sk] <= 64'h0;
            end
        end else begin
            snap_req_rx_s0 <= snap_req_axi;
            snap_req_rx_s1 <= snap_req_rx_s0;
            // All four lane counters share rxusrclk, so one capture is coherent.
            if (snap_req_rx_s1 != ack_rx) begin
                for (sk = 0; sk < NUM_LANES; sk = sk + 1) begin
                    snap_bit[sk] <= lane_bit_cnt[sk];
                    snap_err[sk] <= lane_err_cnt[sk];
                end
                ack_rx <= snap_req_rx_s1;
            end
        end
    end

    // TX-domain snapshot of the free-running txusrclk counter.
    reg        snap_req_tx_s0, snap_req_tx_s1, ack_tx;
    reg [31:0] snap_txclk;

    always @(posedge txusrclk or posedge gt_rst) begin
        if (gt_rst) begin
            snap_req_tx_s0 <= 1'b0;
            snap_req_tx_s1 <= 1'b0;
            ack_tx         <= 1'b0;
            snap_txclk     <= 32'h0;
        end else begin
            snap_req_tx_s0 <= snap_req_axi;
            snap_req_tx_s1 <= snap_req_tx_s0;
            if (snap_req_tx_s1 != ack_tx) begin
                snap_txclk <= txclk_cnt;
                ack_tx     <= snap_req_tx_s1;
            end
        end
    end

    // Acknowledge synchronisers into the AXI clock domain.
    reg ack_rx_s0, ack_rx_s1;
    reg ack_tx_s0, ack_tx_s1;

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            ack_rx_s0 <= 1'b0; ack_rx_s1 <= 1'b0;
            ack_tx_s0 <= 1'b0; ack_tx_s1 <= 1'b0;
        end else begin
            ack_rx_s0 <= ack_rx; ack_rx_s1 <= ack_rx_s0;
            ack_tx_s0 <= ack_tx; ack_tx_s1 <= ack_tx_s0;
        end
    end

    wire snap_busy = (snap_req_axi != ack_rx_s1) |
                     (snap_req_axi != ack_tx_s1);

    //----------------------------------------------------------------------
    // AXI-Lite write path (proper independent AW/W capture and held BVALID)
    //----------------------------------------------------------------------
    reg [C_S_AXI_ADDR_WIDTH-1:0] awaddr_r;
    reg [C_S_AXI_DATA_WIDTH-1:0] wdata_r;
    reg                          aw_pending, w_pending;
    reg                          bvalid_r;

    assign s_axi_awready = ~bvalid_r & ~aw_pending;
    assign s_axi_wready  = ~bvalid_r & ~w_pending;

    wire aw_accept = s_axi_awvalid & s_axi_awready;
    wire w_accept  = s_axi_wvalid  & s_axi_wready;
    wire aw_have   = aw_pending | aw_accept;
    wire w_have    = w_pending  | w_accept;

    wire [C_S_AXI_ADDR_WIDTH-1:0] wr_addr_w =
        aw_pending ? awaddr_r : s_axi_awaddr;
    wire [C_S_AXI_DATA_WIDTH-1:0] wr_data_w =
        w_pending ? wdata_r : s_axi_wdata;

    wire wr_commit = ~bvalid_r & aw_have & w_have;

    assign s_axi_bresp  = 2'b00;
    assign s_axi_bvalid = bvalid_r;

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            awaddr_r        <= {C_S_AXI_ADDR_WIDTH{1'b0}};
            wdata_r         <= {C_S_AXI_DATA_WIDTH{1'b0}};
            aw_pending      <= 1'b0;
            w_pending       <= 1'b0;
            bvalid_r        <= 1'b0;
            tx_en_axi       <= 1'b0;
            rx_en_axi       <= 1'b0;
            clr_toggle_axi  <= 1'b0;
            inj_toggle_axi  <= {NUM_LANES{1'b0}};
            snap_req_axi    <= 1'b0;
        end else begin
            if (aw_accept)
                awaddr_r <= s_axi_awaddr;
            if (w_accept)
                wdata_r <= s_axi_wdata;

            if (wr_commit) begin
                bvalid_r   <= 1'b1;
                aw_pending <= 1'b0;
                w_pending  <= 1'b0;

                if (wr_addr_w[7:2] == ADDR_CTRL[7:2]) begin
                    tx_en_axi <= wr_data_w[0];
                    rx_en_axi <= wr_data_w[1];
                    if (wr_data_w[2])
                        clr_toggle_axi <= ~clr_toggle_axi;
                    inj_toggle_axi <= inj_toggle_axi ^ wr_data_w[7:4];
                end else if (wr_addr_w[7:2] == ADDR_SNAPSHOT[7:2]) begin
                    if (wr_data_w[0])
                        snap_req_axi <= ~snap_req_axi;
                end
            end else if (!bvalid_r) begin
                if (aw_accept)
                    aw_pending <= 1'b1;
                if (w_accept)
                    w_pending <= 1'b1;
            end else if (s_axi_bready) begin
                bvalid_r <= 1'b0;
            end
        end
    end

    //----------------------------------------------------------------------
    // AXI-Lite read path (ARREADY only when idle, RVALID held until RREADY)
    //----------------------------------------------------------------------
    reg [C_S_AXI_DATA_WIDTH-1:0] rdata_r;
    reg                          rvalid_r;

    wire [7:0] rd_addr     = s_axi_araddr[7:0];
    wire [7:0] rd_lane_off = rd_addr - ADDR_LANE_BASE;
    wire [1:0] rd_lane     = rd_lane_off[5:4];

    assign s_axi_arready = ~rvalid_r;
    assign s_axi_rvalid  = rvalid_r;
    assign s_axi_rdata   = rdata_r;
    assign s_axi_rresp   = 2'b00;

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            rdata_r  <= {C_S_AXI_DATA_WIDTH{1'b0}};
            rvalid_r <= 1'b0;
        end else begin
            if (!rvalid_r && s_axi_arvalid) begin
                rvalid_r <= 1'b1;
                case (s_axi_araddr[7:2])
                    ADDR_CTRL[7:2]:
                        rdata_r <= {30'h0, rx_en_axi, tx_en_axi};
                    ADDR_STATUS[7:2]:
                        rdata_r <= {{(32-NUM_LANES){1'b0}}, lane_locked};
                    ADDR_GT_STATUS0[7:2]:
                        rdata_r <= {27'h0, rpll_s1, lcpll_s1, pgood_s1};
                    ADDR_GT_STATUS1[7:2]:
                        rdata_r <= {16'h0, rxmrd_s1, txmrd_s1,
                                    rxrd_s1, txrd_s1};
                    ADDR_TXCLK_CNT[7:2]:
                        rdata_r <= snap_txclk;
                    ADDR_SNAPSHOT[7:2]:
                        rdata_r <= {28'h0, ack_tx_s1, ack_rx_s1,
                                    snap_req_axi, snap_busy};
                    default: begin
                        if (rd_addr >= ADDR_LANE_BASE &&
                            rd_addr < (ADDR_LANE_BASE +
                                       NUM_LANES * LANE_REG_STRIDE)) begin
                            case (s_axi_araddr[3:2])
                                2'b00: rdata_r <= snap_bit[rd_lane][31:0];
                                2'b01: rdata_r <= snap_bit[rd_lane][63:32];
                                2'b10: rdata_r <= snap_err[rd_lane][31:0];
                                2'b11: rdata_r <= snap_err[rd_lane][63:32];
                            endcase
                        end else begin
                            rdata_r <= {C_S_AXI_DATA_WIDTH{1'b0}};
                        end
                    end
                endcase
            end else if (rvalid_r && s_axi_rready) begin
                rvalid_r <= 1'b0;
            end
        end
    end

endmodule
