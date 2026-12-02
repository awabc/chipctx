// Packed multidimensional arrays: per-entry writes by generate-loop processes, a slice copy
// (rf[N-1:1] = q[N-1:1]) and an indexed read, as in a flop-based register file.
module p2 (input logic clk, rst, input logic we, input logic [1:0] wa, ra, input logic [7:0] wd, output logic [7:0] rd);
  localparam int N = 4;
  logic [N-1:0][7:0] q, rf;
  for (genvar i = 1; i < N; i++) begin : g_e
    always_ff @(posedge clk) if (rst) q[i] <= '0; else if (we && wa == i)
`ifdef BUG
      q[i] <= wd + 8'd1;
`else
      q[i] <= wd;
`endif
  end
  assign rf[0] = '0;
  assign rf[N-1:1] = q[N-1:1];
  assign rd = rf[ra];
endmodule

module tb;
  logic clk = 0, rst = 1, we = 0; logic [1:0] wa = 0, ra = 0; logic [7:0] wd = 0, rd;
  always #5 clk = ~clk;
  p2 d (.*);
  integer i;
  initial begin
    $dumpfile(`VCDFILE); $dumpvars(0, tb);
    repeat (2) @(posedge clk); @(negedge clk); rst = 0;
    for (i = 0; i < 40; i = i + 1) begin @(negedge clk); we = $urandom % 2; wa = 2'($urandom); ra = 2'($urandom); wd = 8'($urandom); end
    repeat (2) @(posedge clk); $finish;
  end
endmodule
