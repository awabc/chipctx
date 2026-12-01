// Fallback behavioural clock gate (used only when a checkout ships none).
module prim_clock_gating #(parameter bit NoFpgaGate = 1'b0, parameter bit FpgaBufGlobal = 1'b1) (
  input  logic clk_i, input logic en_i, input logic test_en_i, output logic clk_o);
  logic en_latch;
  always_latch if (!clk_i) en_latch = en_i | test_en_i;
  assign clk_o = en_latch & clk_i;
endmodule
