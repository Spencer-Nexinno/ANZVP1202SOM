//------------------------------------------------------------------------------
// tb_gt_prbs31.sv - Simulation testbench for the corrected fabric PRBS-31
// generator + self-synchronising checker (external-loopback model).
//
// Drives the TX with txclk, loops tx_data straight back into rx_data (external
// loopback), and checks:
//   1. the checker locks from the first word after rx_en,
//   2. the error counter stays at zero over many words,
//   3. a single-bit inject produces exactly one counted error.
//
// rx_en is asserted a few cycles after tx_en (as the firmware does) so the
// checker does not seed on the reset value before the TX datapath is running.
//------------------------------------------------------------------------------
`timescale 1ps / 1ps

module tb_gt_prbs31;

    localparam DATA_WIDTH = 80;

    logic               txclk;
    logic               rxclk;
    logic               rst;
    logic               tx_en;
    logic               inject;
    logic [DATA_WIDTH-1:0] tx_data;
    logic [DATA_WIDTH-1:0] rx_data;
    logic               rx_en;
    logic               clr_cnt;
    logic [63:0]        bit_cnt;
    logic [63:0]        err_cnt;
    logic               locked;

    gt_prbs31 #(
        .DATA_WIDTH    (DATA_WIDTH),
        .BIT_CNT_WIDTH (64),
        .ERR_CNT_WIDTH (64)
    ) dut (
        .txclk   (txclk),
        .rxclk   (rxclk),
        .rst     (rst),
        .tx_en   (tx_en),
        .inject  (inject),
        .tx_data (tx_data),
        .rx_data (rx_data),
        .rx_en   (rx_en),
        .clr_cnt (clr_cnt),
        .bit_cnt (bit_cnt),
        .err_cnt (err_cnt),
        .locked  (locked)
    );

    // External loopback (same word back into the checker).
    assign rx_data = tx_data;

    // 322.266 MHz recovered clock (period ~3.103 ns); use a round number.
    localparam real CLK_PERIOD = 3103.0;   // ps

    always begin
        txclk = 1'b0;
        #(CLK_PERIOD/2.0);
        txclk = 1'b1;
        #(CLK_PERIOD/2.0);
    end

    always begin
        rxclk = 1'b0;
        #(CLK_PERIOD/2.0);
        rxclk = 1'b1;
        #(CLK_PERIOD/2.0);
    end

    integer fails;

    task automatic check(input int cond, input string msg);
        begin
            if (!cond) begin
                $display("FAIL: %s", msg);
                fails = fails + 1;
            end else begin
                $display("PASS: %s", msg);
            end
        end
    endtask

    initial begin
        fails = 0;

        // ---- reset phase ----
        rst   = 1'b1;
        tx_en = 1'b0;
        rx_en = 1'b0;
        inject = 1'b0;
        clr_cnt = 1'b0;
        repeat (10) @(posedge txclk);
        rst = 1'b0;

        // ---- enable TX first, then RX after a few words ----
        tx_en = 1'b1;
        repeat (5) @(posedge txclk);
        rx_en = 1'b1;

        // wait for lock (one-word seed + settle)
        repeat (20) @(posedge txclk);

        check(locked === 1'b1, "checker locks after seed");

        // snapshot error count, run a long clean window
        repeat (500) @(posedge txclk);
        check(err_cnt === 64'd0, "zero errors over clean window");

        // ---- inject a single bit error ----
        @(posedge txclk);
        inject = 1'b1;
        @(posedge txclk);
        inject = 1'b0;

        // settle and check error count increment
        repeat (20) @(posedge txclk);
        check(err_cnt === 64'd1, "single injected bit -> exactly 1 error");

        // ---- verify bit counter advanced ----
        check(bit_cnt > 64'd0, "bit counter advanced");

        $display("TB complete, fails = %0d", fails);
        if (fails != 0) $fatal(1, "TESTBENCH FAILED");
        $finish;
    end

    // Timeout guard
    initial begin
        #10000000;
        $display("TIMEOUT");
        $fatal(1, "TIMEOUT");
    end

endmodule
