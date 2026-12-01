module leaf (input logic clk_i, input logic rst_ni, input logic [3:0] a_i, input logic en_i, output logic [3:0] q_o);
  logic [3:0] q_q;
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni)   q_q <= '0;
    else if (en_i) q_q <= a_i;
  end
  assign q_o = q_q;
endmodule

module top (input logic clk_i, input logic rst_ni, input logic [3:0] x_i, input logic [3:0] y_i,
            input logic sel_i, input logic go_i, output logic [3:0] out_o, output logic [3:0] unrelated_o);
  logic [3:0] mux, stage1, s_struct_a;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } pair_t;
  pair_t pr;
  always_comb begin
    mux = y_i;
    if (sel_i) mux = x_i;
  end
  assign pr.a = mux;
  assign pr.b = ~y_i;
  leaf u_leaf (.clk_i, .rst_ni, .a_i(pr.a), .en_i(go_i), .q_o(stage1));
  assign out_o = stage1 + 4'd1;
  assign unrelated_o = y_i ^ 4'hF;
endmodule
