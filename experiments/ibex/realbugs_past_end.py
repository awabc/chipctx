"""The 5 real Ibex bugs again, with replay past the end of the recording ("after_recording": "hold"):
every real fix and wrong variant re-validated, and every replayed real fix (including the part past
the end) compared with the fixed revision's real recording. Compares with results/ibex_real/eval/*.json.

  python3 experiments/ibex/realbugs_past_end.py     -> results/ibex_real/past_end.jsonl"""
import sys, os, json, time, glob
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT); sys.path.insert(0, HERE)
import realbugs_eval as rb
from realbugs_eval import EXT
from chipctx.validate import validate_patch
OUT = open(os.path.join(ROOT, "results", "ibex_real", "past_end.jsonl"), "w")
for path in sorted(glob.glob(f"{ROOT}/results/ibex_real/eval/*.json")):
    old = json.load(open(path)); F = old["commit"]
    rec = json.load(open(f"{ROOT}/results/ibex_real/{F}.json"))
    tag = old["config"]; keep = f"{EXT}/ibex_real/{F}_{tag}"; prog = old["program"]
    s, files = rb.session(keep, prog, old["rvfi_top"])
    s.after_recording = "hold"
    pd = f"{EXT}/ibex_real_patches/{F}"
    pm = {}
    for pf in rec["patch_files"]:
        tgt = [f for f in files if f.endswith("/" + pf)]
        p = os.path.join(pd, "true", os.path.basename(pf))
        if len(tgt) == 1 and os.path.exists(p):
            pm[tgt[0]] = p
    t = time.time(); r = validate_patch(s, pm, max_runs=800000); ts = round(time.time() - t, 2)
    out = dict(commit=F, true=r["verdict"], true_recorded=old["true"]["verdict"], seconds=ts, recorded_seconds=old["true"].get("seconds"))
    gv = f"{EXT}/ibex_real_gold/{F}/{prog}.vcd"
    if os.path.exists(gv):
        t = time.time(); ex = rb.exactness_multi(s, pm, gv, past_end=True)
        out["exactness"] = {k: ex.get(k) for k in ("edges", "mismatches", "register_mismatches")}
        out["exactness_recorded"] = {k: old["exactness"].get(k) for k in ("edges", "mismatches", "register_mismatches")}
        out["exactness_seconds"] = round(time.time() - t, 2)
    out["wrong"] = []
    for i, w0 in enumerate(old.get("wrong", [])):
        wm = dict(pm)
        for tgt in pm:
            wp = os.path.join(pd, f"wrong{i}", os.path.basename(tgt))
            if os.path.exists(wp):
                wm[tgt] = wp
        t = time.time(); r = validate_patch(s, wm, max_runs=800000)
        out["wrong"].append((r["verdict"], w0["verdict"], round(time.time() - t, 2), w0.get("seconds")))
    print(json.dumps(out), flush=True)
    OUT.write(json.dumps(out) + "\n"); OUT.flush()
