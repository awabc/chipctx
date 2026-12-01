module fields (input logic clk_i, input logic [3:0] x_i, input logic [3:0] y_i, input logic [3:0] z_i,
               input logic [1:0] idx_i,
               output logic [3:0] fa_o, output logic [3:0] whole_o, output logic [3:0] arr2_o,
               output logic [3:0] arrv_o, output logic mixed_o, output logic [3:0] wf_o, output logic [3:0] ff_o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } pair_t;
  pair_t p, w, q_q, mx;
  logic [3:0] arr [4];
  assign p.a = x_i;
  assign p.b = y_i;
  assign fa_o = p.a;                         // must NOT depend on y_i
  assign whole_o = p[7:4] ^ p[3:0];          // range select of whole: depends on both
  for (genvar i = 0; i < 4; i++) begin : g_arr
    if (i == 2) begin : g2
      assign arr[i] = z_i;
    end else begin : gn
      assign arr[i] = y_i;
    end
  end
  assign arr2_o = arr[2];                    // must depend on z_i only
  assign arrv_o = arr[idx_i];                // variable index: all elements
  assign mx[0] = z_i[0];                     // bit select of packed struct
  assign mx[7:1] = '0;
  assign mixed_o = mx.b[0];                  // mixed member/bit: conservative -> z_i
  assign w = {x_i, y_i};                     // whole write
  assign wf_o = w.a;                         // field read of whole write -> x_i, y_i
  always_ff @(posedge clk_i) q_q.a <= x_i;
  always_ff @(posedge clk_i) q_q.b <= y_i;
  assign ff_o = q_q.b;                       // k=1: y_i only
endmodule
