"""rd = the value last written to entry ra (entry 0 reads 0)"""
from chipctx.spec import Failure, cv_of


class Spec:
    observes = {f"tb.d.{x}" for x in ("we", "wa", "ra", "wd", "rd", "rst")}

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        g = lambda s, k: tr.int("tb.d." + s, k)
        m = [0, 0, 0, 0]
        for k in range(1, k_end + 1):
            if g("rst", k - 1):
                m = [0, 0, 0, 0]
            elif g("we", k - 1) and g("wa", k - 1):
                m[g("wa", k - 1)] = g("wd", k - 1)
            if not g("rst", k) and g("rd", k) != m[g("ra", k)]:
                return [Failure(k, f"rd is {g('rd', k)}, expected {m[g('ra', k)]}", [("tb.d.rd", cv_of(8, m[g('ra', k)]))])]
        return []


def checker():
    return Spec()
