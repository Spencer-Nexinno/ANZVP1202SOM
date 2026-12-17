//------------------------------------------------------------------------------
// gt_prbs31.sv - Fabric PRBS-31 generator + self-synchronizing checker for the
// Versal GTYP PRBS self-test (matches the golden reference "fabric PRBS" /
// "mode FAB" approach, which uses fabric logic rather than the GT's built-in
// txprbssel/rxprbssel generator/checker).
//
// PRBS-31 polynomial:  x^31 + x^28 + 1   (OIF / ITU-T standard PRBS31).
//
// TIMING-FRIENDLY SHIFT-REGISTER IMPLEMENTATION:
// A naively written "advance the 31-bit LFSR DATA_WIDTH times in a for loop"
// creates an 80-deep combinational XOR chain that cannot close timing at the
// 322.266 MHz recovered clock.  Instead this module models the LFSR as a long
// shift register of (DATA_WIDTH + 31) bits that directly holds the running
// serial PRBS sequence.  Each cycle it emits DATA_WIDTH consecutive sequence
// bits and shifts in DATA_WIDTH new bits; every new bit is a single 2-input
// XOR of two taps, so the generator's combinational depth is only ~2 LUT
// levels regardless of DATA_WIDTH.
//
// Sequence model: a PRBS31 Fibonacci sequence b[n] obeys
//     b[n] = b[n-31] ^ b[n-28].
// We keep a (DATA_WIDTH+31)-bit register 'sr' where sr[0] is the OLDEST held
// bit and sr[DATA_WIDTH+30] is the NEWEST held bit.  The window must itself be
// a valid slice of the sequence: b[n] = b[n-31]^b[n-28] must hold for every
// n in [31, DATA_WIDTH+30].
//
// SEEDING (correct): the 31-bit seed is the OLDEST 31 bits sr[30:0], and
// sr[DATA_WIDTH+30:31] is generated FORWARD from the recurrence at reset.
// Because PRBS31_SEED is a constant, the whole 111-bit reset value is constant-
// folded by synthesis (no logic, no timing cost).  This guarantees the window
// is valid from the very first cycle, so the emitted serial stream is a clean
// PRBS31 sequence with zero startup corruption.
//
// Checker: self-synchronising from the FIRST received word after rx_en.  An
// 80-bit word is already wide enough to contain the 31-bit PRBS state (its
// top 31 bits), so the checker loads sr[79:0] from that first word and
// generates sr[110:80] forward from the recurrence.  Every following word is
// compared against the 80-bit continuation rx_sr_next[79:0].  It must NOT wait
// for the second word to seed, otherwise it locks to the wrong pattern and
// reports errors even on a healthy link.
//
// Error injection: a one-cycle inject pulse XORs bit 0 of the transmitted word
// (pure output XOR - no combinational loop).
//
// Reset is asynchronous because txclk/rxclk are recovered clocks that STOP
// while the GT PLL/reset is asserted.  A clocked init flag loads the PRBS
// window on the first clock edge after reset release, so the logic still
// initialises correctly even though no clock was present during reset.
//
// (c) 2026 - reconstructed to match the ANZVP1202SOM golden GT self-test.
//------------------------------------------------------------------------------
`timescale 1ps / 1ps

module gt_prbs31 #(
    parameter integer DATA_WIDTH     = 80,
    parameter integer BIT_CNT_WIDTH  = 64,
    parameter integer ERR_CNT_WIDTH  = 64
)(
    input  wire                    txclk,
    input  wire                    rxclk,
    input  wire                    rst,

    input  wire                    tx_en,
    input  wire                    inject,
    output wire [DATA_WIDTH-1:0]   tx_data,

    input  wire [DATA_WIDTH-1:0]   rx_data,
    input  wire                    rx_en,
    input  wire                    clr_cnt,

    output wire [BIT_CNT_WIDTH-1:0] bit_cnt,
    output wire [ERR_CNT_WIDTH-1:0] err_cnt,
    output wire                    locked
);

    localparam integer SHIFT_LEN = DATA_WIDTH + 31;   // 111
    localparam logic [30:0] PRBS31_SEED = 31'h7fffffff;

    // Constant-folded valid initial window: sr[30:0] = seed, sr[110:31] =
    // forward recurrence.  Computed with a function so the module stays clean.
    function automatic logic [SHIFT_LEN-1:0] make_seed_window();
        logic [SHIFT_LEN-1:0] w;
        integer k;
        begin
            w = {SHIFT_LEN{1'b0}};
            for (k = 0; k < 31; k = k + 1)
                w[k] = PRBS31_SEED[k];
            for (k = 31; k < SHIFT_LEN; k = k + 1)
                w[k] = w[k-31] ^ w[k-28];
            make_seed_window = w;
        end
    endfunction

    localparam logic [SHIFT_LEN-1:0] PRBS31_WINDOW = make_seed_window();

    //======================================================================
    // TX GENERATOR (txclk domain) — shift-register based
    //   sr[0] = oldest bit, sr[SHIFT_LEN-1] = newest bit.
    //   Emitted word = sr[DATA_WIDTH-1:0] (b[0] in bit 0, b[79] in bit 79).
    //   New window: sr'[k] = sr[k+DATA_WIDTH] for k=0..30 (old high bits move
    //   down), and sr'[k] = sr'[k-31] ^ sr'[k-28] for k=31..SHIFT_LEN-1.
    //======================================================================
    reg [SHIFT_LEN-1:0] tx_sr;
    reg [DATA_WIDTH-1:0] tx_data_r;
    reg                  tx_init_done;

    integer ti;
    reg [SHIFT_LEN-1:0] tx_sr_next;

    always @* begin
        // Move the old high 31 bits (the state) down to the bottom.
        for (ti = 0; ti < 31; ti = ti + 1)
            tx_sr_next[ti] = tx_sr[ti + DATA_WIDTH];
        // Generate the DATA_WIDTH new bits at the top from the recurrence.
        for (ti = 31; ti < SHIFT_LEN; ti = ti + 1)
            tx_sr_next[ti] = tx_sr_next[ti - 31] ^ tx_sr_next[ti - 28];
    end

    // Asynchronous reset (clock may be stopped) + synchronous first-cycle init.
    always @(posedge txclk or posedge rst) begin
        if (rst) begin
            tx_init_done <= 1'b0;
            tx_data_r    <= {DATA_WIDTH{1'b0}};
        end else if (!tx_init_done) begin
            tx_init_done <= 1'b1;
            tx_sr        <= PRBS31_WINDOW;
            tx_data_r    <= {DATA_WIDTH{1'b0}};
        end else if (tx_en) begin
            tx_sr     <= tx_sr_next;
            tx_data_r <= tx_sr[DATA_WIDTH-1:0];
        end
    end

    assign tx_data = tx_data_r ^ {{(DATA_WIDTH-1){1'b0}}, inject};

    //======================================================================
    // RX CHECKER (rxclk domain, self-synchronising from the first word)
    //
    // First word after rx_en: load sr[79:0] = rx_data and generate
    // sr[110:80] forward with the recurrence.  This uses the 31-bit state
    // contained in the top of that single word.
    // Subsequent words: compare rx_data against the 80-bit continuation
    // rx_sr_next[79:0], accumulate popcount errors and advance rx_sr.
    //======================================================================
    reg [SHIFT_LEN-1:0] rx_sr;
    reg                 rx_init_done;
    reg                 rx_synced;
    reg [BIT_CNT_WIDTH-1:0] bit_cnt_r;
    reg [ERR_CNT_WIDTH-1:0] err_cnt_r;

    // Next 111-bit window after one more DATA_WIDTH bits.
    reg [SHIFT_LEN-1:0] rx_sr_next;
    integer ri;

    always @* begin
        for (ri = 0; ri < 31; ri = ri + 1)
            rx_sr_next[ri] = rx_sr[ri + DATA_WIDTH];
        for (ri = 31; ri < SHIFT_LEN; ri = ri + 1)
            rx_sr_next[ri] = rx_sr_next[ri - 31] ^ rx_sr_next[ri - 28];
    end

    // One-word seed window: w[DATA_WIDTH-1:0] = rx_data, w[110:80]
    // generated forward from the recurrence.
    reg [SHIFT_LEN-1:0] rx_seed_window;
    integer si;

    always @* begin
        rx_seed_window = {SHIFT_LEN{1'b0}};
        rx_seed_window[DATA_WIDTH-1:0] = rx_data;
        for (si = DATA_WIDTH; si < SHIFT_LEN; si = si + 1)
            rx_seed_window[si] = rx_seed_window[si - 31] ^
                                 rx_seed_window[si - 28];
    end

    //----------------------------------------------------------------------
    // Error counting pipeline (3 stages) so the rxusrclk path meets 322 MHz:
    //   stage 1: capture rx_data ^ expected (single XOR into a register)
    //   stage 2: popcount(rx_err_vec_r) into a 7-bit register
    //   stage 3: add the 7-bit count into the 64-bit error counter
    // Previously the XOR + 80-bit popcount + 64-bit carry chain were all in
    // one cycle (~18 logic levels, failing setup by ~0.4 ns).  Error counts
    // are therefore reported two cycles after the bad word; the measurement
    // window is milliseconds so this does not affect the test.
    //----------------------------------------------------------------------
    reg [DATA_WIDTH-1:0] rx_err_vec_r;
    reg [6:0]            rx_errs_r;
    reg                  rx_err_v1, rx_err_v2;

    always @(posedge rxclk or posedge rst) begin
        if (rst) begin
            rx_init_done <= 1'b0;
            rx_synced    <= 1'b0;
            bit_cnt_r    <= {BIT_CNT_WIDTH{1'b0}};
            err_cnt_r    <= {ERR_CNT_WIDTH{1'b0}};
            rx_err_vec_r <= {DATA_WIDTH{1'b0}};
            rx_errs_r    <= 7'd0;
            rx_err_v1    <= 1'b0;
            rx_err_v2    <= 1'b0;
        end else if (!rx_init_done) begin
            rx_init_done <= 1'b1;
            rx_sr        <= PRBS31_WINDOW;
            rx_synced    <= 1'b0;
            bit_cnt_r    <= {BIT_CNT_WIDTH{1'b0}};
            err_cnt_r    <= {ERR_CNT_WIDTH{1'b0}};
            rx_err_vec_r <= {DATA_WIDTH{1'b0}};
            rx_errs_r    <= 7'd0;
            rx_err_v1    <= 1'b0;
            rx_err_v2    <= 1'b0;
        end else if (clr_cnt) begin
            bit_cnt_r <= {BIT_CNT_WIDTH{1'b0}};
            err_cnt_r <= {ERR_CNT_WIDTH{1'b0}};
            rx_synced <= 1'b0;
            rx_err_vec_r <= {DATA_WIDTH{1'b0}};
            rx_errs_r    <= 7'd0;
            rx_err_v1    <= 1'b0;
            rx_err_v2    <= 1'b0;
        end else begin
            // Stage 3: add the popcount of the previous checked word.
            rx_err_v2 <= rx_err_v1;
            if (rx_err_v2) begin
                err_cnt_r <= err_cnt_r +
                             {{(ERR_CNT_WIDTH-7){1'b0}}, rx_errs_r};
            end

            // Stage 2: popcount of the captured per-bit error vector.
            if (rx_err_v1) begin
                rx_errs_r <= $countones(rx_err_vec_r);
            end else begin
                rx_errs_r <= 7'd0;
            end

            // Stage 1: capture each word's difference after the seed word.
            rx_err_v1 <= 1'b0;
            if (rx_en) begin
                if (!rx_synced) begin
                    // Seed from the FIRST word received after enable.
                    rx_sr     <= rx_seed_window;
                    rx_synced <= 1'b1;
                end else begin
                    rx_sr        <= rx_sr_next;
                    bit_cnt_r    <= bit_cnt_r + DATA_WIDTH;
                    rx_err_vec_r <= rx_data ^
                                    rx_sr_next[DATA_WIDTH-1:0];
                    rx_err_v1    <= 1'b1;
                end
            end
        end
    end

    assign bit_cnt = bit_cnt_r;
    assign err_cnt = err_cnt_r;
    assign locked  = rx_synced;

endmodule
