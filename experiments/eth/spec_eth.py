"""Correctness spec of the Ethernet testbench (tb_eth.sv v2), i.e. what its scoreboard checks, with
no golden RTL or reference run:
  - every frame sent into tx_axis comes out of rx_axis (XGMII loopback) in order, padded with zero
    bytes to the 60-byte Ethernet minimum, with rx_axis_tuser low on every last beat, and starts
    coming out within MAX_LATENCY edges of its last input beat;
  - frames corrupted on the loopback (+errinj mask, bit n = n-th frame) are flagged once each by
    rx_error_bad_fcs / rx_error_bad_frame / rx_fifo_bad_frame and dropped;
  - no other error or overflow flag ever rises."""
from chipctx.spec import StreamScoreboard, PulseCount, AllOf

MIN_PAYLOAD = 60
MAX_LATENCY = 400          # edges; observed on the reference design: 52-155
NEVER = ["tx_error_underflow", "tx_fifo_overflow", "tx_fifo_bad_frame", "rx_fifo_overflow"]
PER_INJECTED = ["rx_error_bad_fcs", "rx_error_bad_frame", "rx_fifo_bad_frame"]


def checker(dut="tb.dut", tb="tb", nframes=24):
    inp = dict(data=f"{tb}.tx_tdata", keep=f"{tb}.tx_tkeep", valid=f"{tb}.tx_tvalid", ready=f"{tb}.tx_tready",
               last=f"{tb}.tx_tlast")
    out = dict(data=f"{dut}.rx_axis_tdata", keep=f"{dut}.rx_axis_tkeep", valid=f"{dut}.rx_axis_tvalid",
               ready=f"{dut}.rx_axis_tready", last=f"{dut}.rx_axis_tlast", user=f"{dut}.rx_axis_tuser")
    sb = StreamScoreboard(inp, out, f"{dut}.logic_clk", max_latency=MAX_LATENCY)

    class Spec:
        observes = set(inp.values()) | set(out.values()) | {f"{dut}.{x}" for x in NEVER + PER_INJECTED} | {f"{tb}.inj_mask"}

        def __call__(self, tr, k_end=None, complete=True):
            m = (tr.int(f"{tb}.inj_mask", tr.k_end) or 0) & ((1 << nframes) - 1)   # set at time 0 by the testbench
            n_inj = bin(m).count("1")
            sb.expect = lambda n, f: None if m >> n & 1 else f + [0] * max(0, MIN_PAYLOAD - len(f))
            parts = [sb] + [PulseCount(f"{dut}.{x}") for x in NEVER] + \
                    [PulseCount(f"{dut}.{x}", lambda tr_, k_: n_inj) for x in PER_INJECTED]
            return AllOf(*parts)(tr, k_end, complete=complete)
    return Spec()
