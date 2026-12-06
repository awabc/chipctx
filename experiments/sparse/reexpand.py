"""Re-expand every reduced recording under $CHIPCTX_EXT/sparse with the current engine and check that the
result is identical, value for value, to the expanded recording the verdict sweep used (sweep.py).
  python3 experiments/sparse/reexpand.py eth|ibex WORKER NWORKERS   -> one JSON line per recording"""
import glob, json, os, sys, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(os.path.dirname(HERE))); sys.path.insert(0, HERE)
import recon
from chipctx import sparse
from chipctx.vcd import VCD


def same(a_path, b_path, e):
    """(values compared, differences) between two expanded recordings on engine e's timeline"""
    a, b = VCD(a_path, clock=None), VCD(b_path, clock=None)
    for v in (a, b):
        v.set_clocks(e.vcd.clocks)
        v.edges, v.ncycles = e.vcd.edges, e.vcd.ncycles
        if v._w is not None:
            v._w.set_edges(v.edges)
    n = d = 0
    for name in a.code_of:
        if name in e.vcd.code_of:
            continue                                     # recorded: copied, not rebuilt
        for k in range(-1, e.vcd.ncycles - 1):
            n += 1
            d += a.raw(name, k) != b.raw(name, k)
    return n, d + len(set(a.code_of) ^ set(b.code_of))


kind, wid, nw = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
for d in sorted(glob.glob(os.path.join(recon.EXT, "sparse", kind, "*")))[wid::nw]:
    mid = os.path.basename(d)
    s = recon.load(kind, mid)
    for red in sorted(glob.glob(os.path.join(d, "*.reduced.vcd"))):
        old = red.replace(".reduced.vcd", ".expanded.vcd")
        new = red.replace(".reduced.vcd", ".expanded_new.vcd")
        e = s.engine(red, fresh_vcd=True)
        t = time.time()
        st = sparse.expand(e, new)
        n, diff = same(old, new, e)
        print(json.dumps(dict(id=mid, rec=os.path.basename(red), values=n, differences=diff,
                              seconds=round(time.time() - t, 1), unit_runs=st["unit_runs"])), flush=True)
        os.remove(new)
