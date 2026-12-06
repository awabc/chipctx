"""y and flags as a function of the inputs and the accumulator (acc <= alu every cycle)"""
from chipctx.spec import Failure, cv_of


def rotl(x, n):
    return ((x << n) | (x >> (8 - n))) & 0xFF


def alu(a, b, op, sel, acc):
    s = (a + acc) & 0xFF
    picked = [a, b, acc, s][sel]
    return {0: s, 1: a & b, 2: a | b, 3: rotl(a, b & 7), 4: (a - b) & 0xFF}.get(op, picked), (a + acc) >> 8


class Spec:
    observes = {f"tb.d.{x}" for x in ("a", "b", "op", "sel", "rst", "y", "flags")}

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        g = lambda s, k: tr.int("tb.d." + s, k)
        acc = 0
        for k in range(1, k_end + 1):
            ins = lambda kk: (g("a", kk), g("b", kk), g("op", kk), g("sel", kk))
            acc = 0 if g("rst", k - 1) else alu(*ins(k - 1), acc)[0]
            if g("rst", k):
                continue
            v, c = alu(*ins(k), acc)
            t = v ^ 0x5A
            y = ((t & 0xF) << 4) | (t >> 4)
            fl = int(v == 0) | ((v >> 7) << 1) | (c << 2) | ((bin(v).count("1") & 1) << 3)
            if g("y", k) != y:
                return [Failure(k, f"y is {g('y', k)}, expected {y}", [("tb.d.y", cv_of(8, y))])]
            if g("flags", k) != fl:
                return [Failure(k, f"flags is {g('flags', k)}, expected {fl}", [("tb.d.flags", cv_of(4, fl))])]
        return []


def checker():
    return Spec()
