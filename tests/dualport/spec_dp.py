"""Spec of the dual-port test: r_data is what the memory held at r_addr one edge earlier, under the
reference semantics (port A stores a_data, port B stores b_data). Words never written read as 0."""
from chipctx.spec import Failure, cv_of


class Spec:
    observes = {f"tb.d.{x}" for x in ("a_we", "b_we", "a_addr", "b_addr", "r_addr", "a_data", "b_data", "r_data", "rst")}

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        mem, g = [0] * 16, lambda s, k: tr.int("tb.d." + s, k)
        for k in range(0, k_end):
            if not g("rst", k):
                want = mem[g("r_addr", k)]
                if g("r_data", k + 1) != want:
                    return [Failure(k + 1, f"r_data is {g('r_data', k + 1)}, the memory holds {want}", [("tb.d.r_data", cv_of(8, want))])]
            if g("a_we", k): mem[g("a_addr", k)] = g("a_data", k)
            if g("b_we", k): mem[g("b_addr", k)] = g("b_data", k)
        return []


def checker():
    return Spec()
