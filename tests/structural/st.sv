// Structural patches: the fix is a parameter value, a generate condition, or a declaration width,
// so no procedural statement changes. Spec: y = a (previous edge) + 1, w = a + 1, cnt counts edges
// since reset (mod 256).
module st #(
`ifdef BUG_PARAM
  parameter logic [7:0] OFFSET = 8'd2
`else
  parameter logic [7:0] OFFSET = 8'd1
`endif
) (
  input  logic       clk, rst,
  input  logic [7:0] a,
  output logic [7:0] y, w, cnt_o
);
  localparam int MODE = 1;
  always_ff @(posedge clk) y <= a + OFFSET;
`ifdef BUG_GEN
  if (MODE != 1) begin : g_inc
`else
  if (MODE == 1) begin : g_inc
`endif
    assign w = a + 8'd1;
  end else begin : g_dec
    assign w = a - 8'd1;
  end
`ifdef BUG_WIDTH
  logic [3:0] cnt;
`else
  logic [7:0] cnt;
`endif
  always_ff @(posedge clk) if (rst) cnt <= '0; else cnt <= cnt + 1'b1;
  assign cnt_o = 8'(cnt);
endmodule

module tb;
  logic clk = 0, rst = 1; logic [7:0] a = 0; logic [7:0] y, w, cnt_o;
  always #5 clk = ~clk;
  st d (.*);
  integer i;
  initial begin
    $dumpfile(`VCDFILE); $dumpvars(0, tb);
    repeat (2) @(posedge clk); @(negedge clk); rst = 0;
    for (i = 0; i < 40; i = i + 1) begin @(negedge clk); a = 8'($urandom); end
    repeat (2) @(posedge clk); $finish;
  end
endmodule
