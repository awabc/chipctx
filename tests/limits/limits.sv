// Limits test: two async clocks, a 1024-entry dual-clock RAM (never traced), a latch.
module dut (
  input  logic       clk_a, clk_b, rst,
  input  logic       we,
  input  logic [9:0] waddr, raddr,
  input  logic [7:0] din,
  input  logic       en,
  output logic [7:0] out_q
);
  logic [7:0] mem [0:1023];
  logic [7:0] wdata;
  logic [7:0] scramble;
  always_comb begin
    scramble = din + 8'h11;
`ifdef BUG
    wdata = din[7] ? (scramble ^ 8'h04) : scramble;   // BUG: corrupts words whose din[7] is set
`else
    wdata = scramble;
`endif
  end
  always_ff @(posedge clk_a) if (we) mem[waddr] <= wdata;

  logic [7:0] rd_q;
  always_ff @(posedge clk_b) rd_q <= mem[raddr];

  logic [7:0] lat;
  always_latch if (en) lat = rd_q;

  always_ff @(posedge clk_b or posedge rst)
    if (rst) out_q <= '0; else out_q <= lat;
endmodule

module tb;
  logic clk_a = 0, clk_b = 0, rst = 1, we = 0, en = 0;
  logic [9:0] waddr = 0, raddr = 0; logic [7:0] din = 0;
  logic [7:0] out_q;
  always #2.5 clk_a = ~clk_a;
  always #3.5 clk_b = ~clk_b;
  dut d (.*);
  integer i;
  initial begin
    $dumpfile(`VCDFILE); $dumpvars(0, tb);
    repeat (3) @(posedge clk_a); rst = 0;
    for (i = 0; i < 200; i = i + 1) begin        // domain A: write 200 words
      @(negedge clk_a); we = 1; waddr = 10'(i * 5); din = 8'($urandom);
    end
    @(negedge clk_a); we = 0;
    for (i = 0; i < 200; i = i + 1) begin        // domain B: read back, latch opens 2 of 3 cycles
      @(negedge clk_b); raddr = 10'(i * 5); en = (i % 3) != 2;
    end
    repeat (5) @(posedge clk_b); $finish;
  end
endmodule
