// Mostly combinational logic between one register and the outputs, for partial recordings
// (tests/test_sparse.py): a ripple-carry adder built bit by bit (each bit a separate writer; a loop
// at signal level, none at bit level), a function, a case decoder, a combinational unpacked array
// read through a computed index, two always_comb blocks writing different bits of one signal, and a
// submodule behind ports. BUG: op 2 computes a ^ b instead of a | b.
module swapper (input logic [7:0] x, output logic [7:0] y);
  logic [7:0] t;
  assign t = x ^ 8'h5a;
  assign y = {t[3:0], t[7:4]};
endmodule

module combo (input logic clk, rst, input logic [7:0] a, b, input logic [2:0] op, input logic [1:0] sel,
              output logic [7:0] y, output logic [3:0] flags);
  logic [7:0] acc, sum, alu, picked;
  logic [8:0] carry;
  logic [7:0] lane [0:3];
  logic [3:0] f;

  function automatic logic [7:0] rotl(input logic [7:0] x, input logic [2:0] n);
    return (x << n) | (x >> (4'd8 - {1'b0, n}));
  endfunction

  assign carry[0] = 1'b0;
  for (genvar i = 0; i < 8; i++) begin : g_add
    assign sum[i] = a[i] ^ acc[i] ^ carry[i];
    assign carry[i+1] = (a[i] & acc[i]) | (carry[i] & (a[i] ^ acc[i]));
  end

  always_comb begin
    lane[0] = a;
    lane[1] = b;
    lane[2] = acc;
    lane[3] = sum;
  end
  assign picked = lane[sel];

  always_comb begin
    case (op)
      3'd0: alu = sum;
`ifdef BUG
      3'd2: alu = a ^ b;
`else
      3'd2: alu = a | b;
`endif
      3'd1: alu = a & b;
      3'd3: alu = rotl(a, b[2:0]);
      3'd4: alu = a - b;
      default: alu = picked;
    endcase
  end

  always_comb begin f[0] = (alu == 8'd0); f[1] = alu[7]; end
  always_comb begin f[2] = carry[8]; f[3] = ^alu; end
  assign flags = f;

  swapper u_sw (.x(alu), .y(y));

  always_ff @(posedge clk) if (rst) acc <= '0; else acc <= alu;
endmodule

module tb;
  logic clk = 0, rst = 1; logic [7:0] a = 0, b = 0; logic [2:0] op = 0; logic [1:0] sel = 0;
  logic [7:0] y; logic [3:0] flags;
  always #5 clk = ~clk;
  combo d (.*);
  integer i;
  initial begin
    $dumpfile(`VCDFILE); $dumpvars(0, tb);
    repeat (2) @(posedge clk); @(negedge clk); rst = 0;
    for (i = 0; i < 80; i = i + 1) begin
      @(negedge clk); a = 8'($urandom); b = 8'($urandom); op = 3'($urandom); sel = 2'($urandom);
    end
    repeat (2) @(posedge clk); $finish;
  end
endmodule
