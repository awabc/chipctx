// Handshake test for testbench-in-the-loop replay: a 1-entry valid/ready stage (out = in + 1) and a
// reactive testbench (the stimulus waits on in_ready). Two bugs:
//   BUG_DATA   wrong data, same handshake timing: a fix never changes what the testbench sees
//   BUG_READY  in_ready ignores "full": a fix changes in_ready, which the stimulus process reads
module hs (
  input  logic       clk, rst,
  input  logic [7:0] in_data,
  input  logic       in_valid,
  output logic       in_ready,
  output logic [7:0] out_data,
  output logic       out_valid,
  input  logic       out_ready
);
  logic full;
  logic [7:0] q;
  assign out_valid = full;
  assign out_data = q;
`ifdef BUG_READY
  assign in_ready = 1'b1;
`else
  assign in_ready = !full || out_ready;
`endif
  always_ff @(posedge clk)
    if (rst) full <= 1'b0;
    else if (in_valid && in_ready) begin
      full <= 1'b1;
`ifdef BUG_DATA
      q <= in_data + 8'd2;
`else
      q <= in_data + 8'd1;
`endif
    end else if (out_ready) full <= 1'b0;
endmodule

module tb;
  logic clk = 0, rst = 1;
  logic [7:0] in_data = 0; logic in_valid = 0, out_ready = 0;
  logic in_ready, out_valid; logic [7:0] out_data;
  always #5 clk = ~clk;
  hs d (.*);
  always @(negedge clk) out_ready <= ($urandom % 3) != 0;     // random backpressure
  integer i;
  initial begin
    $dumpfile(`VCDFILE); $dumpvars(0, tb);
    repeat (3) @(posedge clk); rst = 0;
    for (i = 0; i < 40; i = i + 1) begin
      @(negedge clk); in_data = 8'($urandom); in_valid = 1;
      do @(posedge clk); while (!in_ready);
    end
    @(negedge clk); in_valid = 0;
    repeat (10) @(posedge clk); $finish;
  end
endmodule
