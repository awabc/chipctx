"""acc = the sum of the LFSR sequence since reset (the test ends when cnt reaches 120)"""
from chipctx.spec import Failure, cv_of


class Spec:
    observes = {f"tb.d.{x}" for x in ("rst", "acc")}

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        g = lambda s, k: tr.int("tb.d." + s, k)
        lfsr, acc = 1, 0
        for k in range(1, k_end + 1):
            if g("rst", k - 1):
                lfsr, acc = 1, 0
            else:
                acc = (acc + lfsr) & 0xFFFF
                lfsr = ((lfsr << 1) & 0xFF) | (((lfsr >> 7) ^ (lfsr >> 5) ^ (lfsr >> 4) ^ (lfsr >> 3)) & 1)
            if g("acc", k) != acc:
                return [Failure(k, f"acc is {g('acc', k)}, expected {acc}", [("tb.d.acc", cv_of(16, acc))])]
        return []


def checker():
    return Spec()
