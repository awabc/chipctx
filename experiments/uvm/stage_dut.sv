// valid/ready stage: out = in * 3 + 1, one-cycle latency, stalls when the sink is not ready
module stage (input logic clk, rst, input logic in_valid, input logic [7:0] in_data, output logic in_ready,
              output logic out_valid, output logic [9:0] out_data, input logic out_ready);
  assign in_ready = !out_valid || out_ready;
  always_ff @(posedge clk)
    if (rst) out_valid <= 0;
    else if (in_ready) begin
      out_valid <= in_valid;
`ifdef BUG
      if (in_valid) out_data <= {2'b0, in_data} * 10'd3;
`else
      if (in_valid) out_data <= {2'b0, in_data} * 10'd3 + 10'd1;
`endif
    end
endmodule
