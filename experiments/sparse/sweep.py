"""Verdicts from partial recordings. For every mutant: reduce each of its recordings to state + inputs,
expand them again (chipctx.sparse), point the session at the expanded recordings, and re-validate every
recorded patch. The verdict must equal the one on the full recordings (results/<kind>2/validate).

  python3 experiments/sparse/sweep.py eth|ibex WORKER NWORKERS   -> results/sparse/<kind>_<worker>.jsonl"""
import glob, json, os, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT); sys.path.insert(0, HERE); sys.path.insert(0, os.path.join(ROOT, "experiments", "ibex"))
import recon
from chipctx.validate import validate_patch

kind, wid, nw = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
os.makedirs(os.path.join(ROOT, "results", "sparse"), exist_ok=True)
out_path = os.path.join(ROOT, "results", "sparse", f"{kind}_{wid}.jsonl")
done = set()
if os.path.exists(out_path):
    done = {(r["id"], r["patch"]) for r in map(json.loads, open(out_path))}
out = open(out_path, "a")
recdir = os.path.join(ROOT, "results", "eth2" if kind == "eth" else "ibex2", "validate")
ids = sorted(os.path.basename(p)[:-5] for p in glob.glob(f"{recdir}/*.json"))[wid::nw]
for mid in ids:
    rec = json.load(open(f"{recdir}/{mid}.json"))
    if all((mid, n) in done for n in rec["patches"]):
        continue
    s = recon.load(kind, mid)
    d = os.path.join(recon.EXT, "sparse", kind, mid)
    os.makedirs(d, exist_ok=True)
    exp, stats = {}, []
    for name, vcd in s.all_tests():
        e = os.path.join(d, os.path.basename(vcd)[:-4] + ".expanded.vcd")
        if not os.path.exists(e):
            _, e, st, _, _ = recon.reduce_and_expand(s, vcd, d)
            stats.append(dict(st, test=name))
        exp[vcd] = e
    s = recon.load(kind, mid)                        # fresh: nothing cached from the full recordings
    s.failing_vcd = exp[s.failing_vcd]
    s.tests = [dict(t, vcd=exp.get(t["vcd"], t["vcd"])) for t in s.tests]
    if kind == "eth":
        pd, kw = f"{recon.EXT}/eth2/mut/{mid}/patches", dict(stop_on_fail=True)
    else:
        pd, kw = f"{recon.EXT}/ibex2_patches/{mid}", dict(max_runs=600_000)
    for name, r0 in rec["patches"].items():
        if (mid, name) in done:
            continue
        pf = glob.glob(f"{pd}/{name}__*")
        if len(pf) != 1:
            print(mid, name, "no patch file", pf, flush=True)
            continue
        pf = pf[0]
        base = os.path.basename(pf).split("__", 1)[1]
        tgt = next(f for f in s.files if os.path.basename(f) == base)
        t0 = time.time()
        try:
            v = validate_patch(s, pf, target=tgt, **kw)["verdict"]
        except Exception as ex:
            v = f"ERROR {type(ex).__name__}: {ex}"[:200]
        row = dict(id=mid, patch=name, verdict=v, recorded=r0["verdict"], seconds=round(time.time() - t0, 2),
                   expansion=stats)
        stats = []
        out.write(json.dumps(row) + "\n"); out.flush()
        print(json.dumps({k: v for k, v in row.items() if k != "expansion"}), flush=True)
