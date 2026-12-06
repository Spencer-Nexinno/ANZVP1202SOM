
module bd_system_clk_wizard_0_0_clocking_Synchronizer3 
  (
    output logic q,
    input logic d, si, se, ck, rn
  );

  timeunit 1ns;
  timeprecision 1ps;


 // RTL model used only for external company  use
    reg [2:0] sync_reg;
    logic  din;
    logic rn_rst;
    
// scan mux logic
     assign din = se ? si : d;

    always @(posedge ck or negedge rn_rst) begin
      if (!rn_rst) begin
        sync_reg <=  3'h0;
      end else begin
        sync_reg <=  {sync_reg[1],sync_reg[0], din};
      end
    end

xpm_cdc_async_rst #(
      .DEST_SYNC_FF(4),    // DECIMAL; range: 2-10
      .INIT_SYNC_FF(0),    // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
      .RST_ACTIVE_HIGH(0)  // DECIMAL; 0=active low reset, 1=active high reset
   )
   xpm_cdc_async_rst_inst (
      .dest_arst(rn_rst), // 1-bit output: src_arst asynchronous reset signal synchronized to destination clock domain. This output is registered.
                             // NOTE: Signal asserts asynchronously but deasserts synchronously to dest_clk. Width of the reset signal is at least
                             // (DEST_SYNC_FF*dest_clk) period.

      .dest_clk(ck),   // 1-bit input: Destination clock.
      .src_arst(rn)    // 1-bit input: Source asynchronous reset signal.
   ); 





  assign q = sync_reg[2];
endmodule
