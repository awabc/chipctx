"""y = previous a + 1, w = a + 1, cnt_o = edges since reset (mod 256)"""
from chipctx.spec import Failure, cv_of


class Spec:
    observes = {f"tb.d.{x}" for x in ("a", "y", "w", "cnt_o", "rst", "clk")}

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        g = lambda s, k: tr.int("tb.d." + s, k)
        n = None
        for k in range(1, k_end + 1):
            if g("w", k) != (g("a", k) + 1) & 255:
                return [Failure(k, "w != a + 1", [("tb.d.w", cv_of(8, (g("a", k) + 1) & 255))])]
            if g("y", k) != (g("a", k - 1) + 1) & 255:
                return [Failure(k, "y != a + 1", [("tb.d.y", cv_of(8, (g("a", k - 1) + 1) & 255))])]
            if g("rst", k - 1):
                n = 0
            elif n is not None:
                n = (n + 1) & 255
                if g("cnt_o", k) != n:
                    return [Failure(k, f"cnt_o is {g('cnt_o', k)}, expected {n}", [("tb.d.cnt_o", cv_of(8, n))])]
        return []


def checker():
    return Spec()
