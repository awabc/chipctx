// A failing test that stops early (tests/test_past_end.py: replay past the end of the recording): an LFSR feeds
// an accumulator; a self-check stops the simulation if the accumulator overflows its budget, and the
// test ends normally after 120 cycles. BUG: every step adds 600 too many, so the buggy run trips the
// self-check and its recording ends around cycle 85, before the fixed run would end.
module early_dut (input logic clk, rst, output logic [7:0] lfsr, output logic [15:0] acc, output logic [7:0] cnt,
                  output logic done);
  always_ff @(posedge clk)
    if (rst) begin
      lfsr <= 8'h1; acc <= '0; cnt <= '0;
    end else begin
      lfsr <= {lfsr[6:0], lfsr[7] ^ lfsr[5] ^ lfsr[4] ^ lfsr[3]};
`ifdef BUG
      acc <= acc + {8'd0, lfsr} + 16'd600;
`else
      acc <= acc + {8'd0, lfsr};
`endif
      cnt <= cnt + 8'd1;
    end
  assign done = cnt == 8'd120;
  always_ff @(posedge clk)
    if (!rst && acc > 16'hF000) $finish;      // self-check: overflow budget exceeded
endmodule

module tb;
  logic clk = 0, rst = 1;
  logic [7:0] lfsr, cnt; logic [15:0] acc; logic done;
  always #5 clk = ~clk;
  early_dut d (.*);
  initial begin
    $dumpfile(`VCDFILE); $dumpvars(0, tb);
    repeat (2) @(posedge clk); @(negedge clk); rst = 0;
  end
  always @(posedge clk) if (done) $finish;
endmodule
