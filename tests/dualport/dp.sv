// Two clocked processes write one memory (two write ports, like a dual-port RAM); a third process
// reads it. BUG: port B stores data + 1. Replay must take each word from its LATEST write, whichever
// port made it, independently of any processing order.
module dp (
  input  logic       clk, rst,
  input  logic       a_we, b_we,
  input  logic [3:0] a_addr, b_addr, r_addr,
  input  logic [7:0] a_data, b_data,
  output logic [7:0] r_data
);
  logic [7:0] mem [0:15];
  always_ff @(posedge clk) if (a_we) mem[a_addr] <= a_data;
  always_ff @(posedge clk)
`ifdef BUG
    if (b_we) mem[b_addr] <= b_data + 8'd1;
`else
    if (b_we) mem[b_addr] <= b_data;
`endif
  always_ff @(posedge clk) if (rst) r_data <= '0; else r_data <= mem[r_addr];
endmodule

module tb;
  logic clk = 0, rst = 1, a_we = 0, b_we = 0;
  logic [3:0] a_addr = 0, b_addr = 0, r_addr = 0; logic [7:0] a_data = 0, b_data = 0, r_data;
  always #5 clk = ~clk;
  dp d (.*);
  integer i;
  initial begin
    $dumpfile(`VCDFILE); $dumpvars(0, tb);
    repeat (2) @(posedge clk); rst = 0;
    for (i = 0; i < 48; i = i + 1) begin
      @(negedge clk);
      a_we = ($urandom % 2); a_addr = 4'($urandom); a_data = 8'($urandom);
      b_we = ($urandom % 2); b_addr = 4'($urandom); b_data = 8'($urandom);
      if (a_we && b_we && a_addr == b_addr) b_we = 0;    // no write-write conflicts
      r_addr = 4'($urandom);
    end
    @(negedge clk); a_we = 0; b_we = 0;
    repeat (4) @(posedge clk); $finish;
  end
endmodule
