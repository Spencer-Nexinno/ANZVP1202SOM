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
// Checker: self-synchronising.  It seeds its (DATA_WIDTH+31)-bit window from
// two consecutive received words (80 + 31 bits), then compares each received
// word against the 80 NEWEST bits of the stepped window.  The error count is a
// popcount of the per-bit compare added into a 64-bit accumulator.
//
// Error injection: a one-cycle inject pulse XORs bit 0 of the transmitted word
// (pure output XOR - no combinational loop).
//
// The generator runs on txclk (TXUSRCLK); the checker on rxclk (RXUSRCLK).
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

    always @(posedge txclk) begin
        if (rst) begin
            tx_sr     <= PRBS31_WINDOW;
            tx_data_r <= {DATA_WIDTH{1'b0}};
        end else if (tx_en) begin
            tx_sr     <= tx_sr_next;
            tx_data_r <= tx_sr[DATA_WIDTH-1:0];
        end
    end

    assign tx_data = tx_data_r ^ {{(DATA_WIDTH-1){1'b0}}, inject};

    //======================================================================
    // RX CHECKER (rxclk domain, self-synchronising)
    //
    // In external loopback rx_data = tx_data, so rx_data[i] = b[80k + i]
    // (bit 0 = oldest) for received word k.  The checker rebuilds the same
    // 111-bit window and, once synchronised, compares each received word
    // against the 80 NEWEST bits of the stepped window (b[111..190], i.e.
    // rx_sr_next[31:110]).
    //
    // Self-synchronisation (two-word seed): a valid 111-bit window needs 111
    // consecutive received bits, but a word carries only 80.  The checker
    // latches word0, then on word1 seeds
    //     sr[79:0]   = word0        = b[0..79]
    //     sr[110:80] = word1[30:0]  = b[80..110]
    // and marks itself synchronised.  From word2 onward the compare word is
    //     cmp[48:0]  = prev[79:31]  = b[111..159]   (49 bits)
    //     cmp[79:49] = cur[30:0]    = b[160..190]   (31 bits)
    // i.e. cmp[i] = b[111+i], compared against pred[i] = rx_sr_next[31+i].
    //======================================================================
    reg [SHIFT_LEN-1:0] rx_sr;
    reg                  rx_synced;
    reg [BIT_CNT_WIDTH-1:0] bit_cnt_r;
    reg [ERR_CNT_WIDTH-1:0] err_cnt_r;

    reg [DATA_WIDTH-1:0] rx_word_prev;   // previous received word (for seeding + compare)
    reg                  rx_sr_seed_phase; // toggles: word0 (load prev) -> word1 (seed)

    reg [SHIFT_LEN-1:0] rx_sr_next;
    integer ri;

    always @* begin
        for (ri = 0; ri < 31; ri = ri + 1)
            rx_sr_next[ri] = rx_sr[ri + DATA_WIDTH];
        for (ri = 31; ri < SHIFT_LEN; ri = ri + 1)
            rx_sr_next[ri] = rx_sr_next[ri - 31] ^ rx_sr_next[ri - 28];
    end

    // Compare word: 49 bits from the previous word (low half), 31 from the
    // current word (high half).  cmp[0] = b[111] (oldest), cmp[79] = b[190].
    reg [DATA_WIDTH-1:0] rx_cmp_word;
    always @* begin
        rx_cmp_word[48:0]  = rx_word_prev[79:31];
        rx_cmp_word[79:49] = rx_data[30:0];
    end

    // Per-bit compare against the predicted word.  pred[0] = rx_sr_next[31] is
    // the oldest new bit (b[111]); pred[79] = rx_sr_next[110] is newest (b[190]).
    // $countones synthesises to a balanced reduction tree (~7 logic levels) and
    // feeds the 64-bit accumulator directly (no extra latency stage).
    reg [DATA_WIDTH-1:0] rx_err_vec;
    reg [6:0] rx_errs_comb;

    always @* begin
        for (ri = 0; ri < DATA_WIDTH; ri = ri + 1)
            rx_err_vec[ri] = (rx_cmp_word[ri] != rx_sr_next[31 + ri]);
        rx_errs_comb = $countones(rx_err_vec);
    end

    always @(posedge rxclk) begin
        if (rst) begin
            rx_sr            <= PRBS31_WINDOW;
            rx_word_prev     <= {DATA_WIDTH{1'b0}};
            rx_synced        <= 1'b0;
            rx_sr_seed_phase <= 1'b0;
            bit_cnt_r        <= {BIT_CNT_WIDTH{1'b0}};
            err_cnt_r        <= {ERR_CNT_WIDTH{1'b0}};
        end else begin
            if (clr_cnt) begin
                bit_cnt_r        <= {BIT_CNT_WIDTH{1'b0}};
                err_cnt_r        <= {ERR_CNT_WIDTH{1'b0}};
                rx_synced        <= 1'b0;
                rx_sr_seed_phase <= 1'b0;
            end

            if (rx_en) begin
                if (!rx_synced) begin
                    // Two-word seed.  rx_sr_seed_phase toggles so that word0 is
                    // first latched into rx_word_prev, then word1 completes the
                    // 111-bit window and asserts rx_synced.
                    if (rx_sr_seed_phase) begin
                        rx_sr[79:0]   <= rx_word_prev;
                        rx_sr[110:80] <= rx_data[30:0];
                        rx_synced     <= 1'b1;
                    end
                    rx_word_prev     <= rx_data;
                    rx_sr_seed_phase <= ~rx_sr_seed_phase;
                end else begin
                    // Advance the window and accumulate this word's error count.
                    rx_sr        <= rx_sr_next;
                    rx_word_prev <= rx_data;
                    err_cnt_r    <= err_cnt_r + {{(ERR_CNT_WIDTH-7){1'b0}}, rx_errs_comb};
                    bit_cnt_r    <= bit_cnt_r + DATA_WIDTH;
                end
            end
        end
    end

    assign bit_cnt = bit_cnt_r;
    assign err_cnt = err_cnt_r;
    assign locked  = rx_synced;

endmodule
