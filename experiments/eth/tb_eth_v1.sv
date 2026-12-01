// v1 (kept to reproduce results/ethmut, ethpatch, ethrepair). BUG: each beat stays valid across two
// rising edges, so the DUT accepts every beat twice. Fixed in tb_eth.sv (v2).
// Testbench for verilog-ethernet eth_mac_10g_fifo: XGMII loopback, two async clocks,
// random frames in, random backpressure out. Deterministic ($urandom, default seed).
`timescale 1ns/1ps
module tb;
  reg logic_clk = 0, tx_clk = 0;
  reg logic_rst = 1, tx_rst = 1;
  always #3.2 logic_clk = ~logic_clk;
  always #3.0 tx_clk = ~tx_clk;

  reg  [63:0] tx_tdata = 0; reg [7:0] tx_tkeep = 0; reg tx_tvalid = 0, tx_tlast = 0;
  wire        tx_tready;
  wire [63:0] rx_tdata; wire [7:0] rx_tkeep; wire rx_tvalid, rx_tlast, rx_tuser;
  reg         rx_tready = 1;
  wire [63:0] txd; wire [7:0] txc;
  wire [8:0]  st;

  eth_mac_10g_fifo dut (
    .rx_clk(tx_clk), .rx_rst(tx_rst), .tx_clk(tx_clk), .tx_rst(tx_rst),
    .logic_clk(logic_clk), .logic_rst(logic_rst), .ptp_sample_clk(1'b0),
    .tx_axis_tdata(tx_tdata), .tx_axis_tkeep(tx_tkeep), .tx_axis_tvalid(tx_tvalid),
    .tx_axis_tready(tx_tready), .tx_axis_tlast(tx_tlast), .tx_axis_tuser(1'b0),
    .m_axis_tx_ptp_ts_96(), .m_axis_tx_ptp_ts_tag(), .m_axis_tx_ptp_ts_valid(), .m_axis_tx_ptp_ts_ready(1'b1),
    .rx_axis_tdata(rx_tdata), .rx_axis_tkeep(rx_tkeep), .rx_axis_tvalid(rx_tvalid),
    .rx_axis_tready(rx_tready), .rx_axis_tlast(rx_tlast), .rx_axis_tuser(rx_tuser),
    .xgmii_rxd(txd), .xgmii_rxc(txc), .xgmii_txd(txd), .xgmii_txc(txc),
    .tx_error_underflow(st[0]), .tx_fifo_overflow(st[1]), .tx_fifo_bad_frame(st[2]), .tx_fifo_good_frame(st[3]),
    .rx_error_bad_frame(st[4]), .rx_error_bad_fcs(st[5]), .rx_fifo_overflow(st[6]),
    .rx_fifo_bad_frame(st[7]), .rx_fifo_good_frame(st[8]),
    .ptp_ts_96(96'd0), .ptp_ts_step(1'b0), .cfg_ifg(8'd12), .cfg_tx_enable(1'b1), .cfg_rx_enable(1'b1));

  // receive-side random backpressure
  always @(negedge logic_clk) rx_tready <= ($urandom % 4) != 0;

  initial begin #40000; $finish; end      // watchdog: a mutant may stall the handshake forever

  integer f, i, n, len, gap;
  initial begin
    $dumpfile(`VCDFILE);
    $dumpvars(0, tb);
    repeat (6) @(posedge tx_clk); tx_rst = 0;
    repeat (6) @(posedge logic_clk); logic_rst = 0;
    repeat (20) @(posedge logic_clk);
    for (f = 0; f < `NFRAMES; f = f + 1) begin
      len = 46 + ($urandom % 140);
      for (i = 0; i < len; i = i + 8) begin
        @(negedge logic_clk);
        n = (len - i) >= 8 ? 8 : (len - i);
        tx_tdata = {$urandom, $urandom};
        tx_tkeep = 8'hff >> (8 - n);
        tx_tlast = (i + 8 >= len);
        tx_tvalid = 1;
        @(negedge logic_clk);                 // tready is registered: stable at negedge
        while (!tx_tready) @(negedge logic_clk);
        @(posedge logic_clk);                 // beat transfers on this edge
      end
      @(negedge logic_clk); tx_tvalid = 0; tx_tlast = 0;
      gap = $urandom % 6;
      repeat (gap) @(negedge logic_clk);
    end
    repeat (`TAIL) @(posedge logic_clk);
    $finish;
  end
endmodule
