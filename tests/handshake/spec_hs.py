"""Spec of the handshake testbench: output beat n carries input beat n + 1 (mod 256), none lost."""
from chipctx.spec import Failure, cv_of


class Spec:
    def __init__(self, tb="tb", dut="tb.d"):
        self.tb, self.dut = tb, dut
        self.observes = {f"{dut}.{x}" for x in ("in_valid", "in_ready", "in_data", "out_valid", "out_ready", "out_data", "clk")}

    def beats(self, tr, v, r, data, k_end):
        return [(k - 1, tr.int(data, k - 1)) for k in range(1, k_end + 1)
                if tr.ticks(f"{self.dut}.clk", k) and tr.int(v, k - 1) == 1 and tr.int(r, k - 1) == 1]

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        d = self.dut
        ins = self.beats(tr, f"{d}.in_valid", f"{d}.in_ready", f"{d}.in_data", k_end)
        outs = self.beats(tr, f"{d}.out_valid", f"{d}.out_ready", f"{d}.out_data", k_end)
        for n, (k, v) in enumerate(outs):
            if n >= len(ins):
                return [Failure(k, f"output beat {n} has no input", [(f"{d}.out_valid", cv_of(1, 0))])]
            want = (ins[n][1] + 1) & 0xFF
            if v != want:
                return [Failure(k, f"output beat {n} is {v}, expected {want}", [(f"{d}.out_data", cv_of(8, want))])]
        if complete and len(outs) < len(ins):
            return [Failure(k_end, f"{len(ins) - len(outs)} input beats never came out", [])]
        return []


def checker():
    return Spec()
