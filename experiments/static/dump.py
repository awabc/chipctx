"""Dump, per bug: driver features, line sets (for exact token scoring of any ordering),
root-cause mask, and the sound cones of up to 8 symptoms with causal distances."""
import os, sys, json, math, numpy as np, subprocess, traceback
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
from experiment import prepare, sh, REPO, hunks
from analyze import EXCLUDE
from chipctx.slice import Cone, line_tokens, file_lines

KINDS = ["assign", "comb", "ff", "port", "param", "fn", "inst", "latch"]
OUT = os.environ.get("DUMP", "results/dump4")


from concurrent.futures import ThreadPoolExecutor
from experiment import WORK


def blame_ages(parent, rels):
    """per (rel path) -> list of line ages in days relative to the parent commit (index = line-1)."""
    t0 = int(sh("git", "-C", REPO, "show", "-s", "--format=%ct", parent).stdout.strip())
    def one(rel):
        out = subprocess.run(["git", "-C", REPO, "blame", "--line-porcelain", parent, "--", rel],
                             capture_output=True, text=True).stdout
        ages = [(t0 - int(l.split()[1])) / 86400 for l in out.split("\n") if l.startswith("author-time ")]
        churn = sh("git", "-C", REPO, "rev-list", "--count", f"--since={t0 - 180 * 86400}", parent, "--", rel).stdout.strip()
        return rel, ages, int(churn or 0)
    with ThreadPoolExecutor(16) as ex:
        return {r: (a, c) for r, a, c in ex.map(one, rels)}


def dump_case(rec, g, rc, reach, parent=None):
    files = sorted({f for d in g.drivers for f, _ in d.lines} | {n.decl[0] for n in g.nodes.values() if n.decl})
    off, base = {}, 0
    for f in files:
        off[f] = base; base += len(file_lines(f)) + 2        # +2 gap so runs never span files
    line_tok = np.zeros(base, np.int32)
    line_age = np.full(base, 20000.0, np.float32)
    line_churn = np.zeros(base, np.float32)
    for f in files:
        for l in range(1, len(file_lines(f)) + 1):
            line_tok[off[f] + l] = line_tokens(f, l)
    if parent:
        root = os.path.realpath(f"{WORK}/{parent[:10]}") + "/"
        rel = {f: f[len(root):] for f in files if f.startswith(root)}
        info = blame_ages(parent, sorted(set(rel.values())))
        for f, r in rel.items():
            ages, churn = info.get(r, ([], 0))
            for i, a in enumerate(ages[:len(file_lines(f))]):
                line_age[off[f] + i + 1] = a
            line_churn[off[f]:off[f] + len(file_lines(f)) + 1] = churn
    ptr, flat = [0], []
    n = len(g.drivers)
    feats = {k: np.zeros(n, np.float32) for k in ["cost", "ndeps", "nlhs", "nlines", "seq", "dead"]}
    kind = np.zeros(n, np.int8); module = []; lhsnames = []
    age_min = np.zeros(n, np.float32); age_f30 = np.zeros(n, np.float32); age_f365 = np.zeros(n, np.float32); churn = np.zeros(n, np.float32)
    for d in g.drivers:
        ls = set(d.lines)
        for x in d.lhs:
            info = g.nodes.get(x)
            if info and info.decl:
                ls.add(info.decl)
        ids = sorted(off[f] + l for f, l in ls if f in off)
        flat += ids; ptr.append(len(flat))
        feats["cost"][d.id] = float(line_tok[ids].sum()) if ids else 0
        own = sorted(off[f] + l for f, l in d.lines if f in off)
        if own:
            a = line_age[own]
            age_min[d.id] = a.min(); age_f30[d.id] = (a < 30).mean(); age_f365[d.id] = (a < 365).mean()
            churn[d.id] = line_churn[own].max()
        else:
            age_min[d.id] = 20000
        lhsnames.append(" ".join(sorted({x.split(".")[-1].split("|")[0] for x in d.lhs})))
        feats["ndeps"][d.id] = len(d.deps); feats["nlhs"][d.id] = len(d.lhs)
        feats["nlines"][d.id] = len(d.lines); feats["seq"][d.id] = d.seq; feats["dead"][d.id] = d.dead
        kind[d.id] = KINDS.index(d.kind) if d.kind in KINDS else 0
        m = g.instances.get(d.inst, {}).get("module")
        if m is None and d.kind == "fn":
            m = "fn:" + d.inst.split("::")[0].split(".")[-1]
        module.append(m or "?")
    mask = np.zeros(n, bool); mask[list(rc)] = True
    fixlines = []
    if parent:
        changed, _ins = hunks(parent, rec["commit_full"])
        root = os.path.realpath(f"{WORK}/{parent[:10]}") + "/"
        for relp, ls in changed.items():
            f = os.path.realpath(root + relp)
            if f in off:
                fixlines += [off[f] + l for l in ls if l <= len(file_lines(f))]
    outs = sorted(reach.items(), key=lambda kv: (kv[1], kv[0]))
    pick = [outs[i] for i in sorted({round(j * (len(outs) - 1) / 7) for j in range(8)})] if len(outs) > 8 else outs
    sym = []
    for o, k in pick:
        c = Cone(g, [o], k, mode="hops")
        cd = Cone(g, [o], k, mode="dataflow")
        order = np.array(c.order, np.int32)
        ctrl = np.array([cd.ctrl.get(i, 9) for i in c.order], np.int16)
        dforder = np.array(cd.order, np.int32)
        cyc = np.array([c.driver_dist[i][0] for i in c.order], np.int16)
        hop = np.array([c.driver_dist[i][1] for i in c.order], np.int16)
        sym.append(dict(out=o, k=k, order=order, cyc=cyc, hop=hop, ctrl=ctrl, dforder=dforder))
    path = f"{OUT}/{rec['commit']}.npz"
    arrays = dict(line_tok=line_tok, ptr=np.array(ptr, np.int64), flat=np.array(flat, np.int32), kind=kind,
                  mask=mask, module=np.array(module), lhsnames=np.array(lhsnames),
                  line_age=line_age, fixlines=np.array(fixlines, np.int32),
                  f_agemin=age_min, f_age30=age_f30, f_age365=age_f365, f_churn=churn,
                  **{f"f_{k}": v for k, v in feats.items()})
    for i, s in enumerate(sym):
        arrays[f"s{i}_order"] = s["order"]; arrays[f"s{i}_cyc"] = s["cyc"]; arrays[f"s{i}_hop"] = s["hop"]
        arrays[f"s{i}_ctrl"] = s["ctrl"]; arrays[f"s{i}_dforder"] = s["dforder"]
    np.savez_compressed(path, **arrays)
    meta = dict(commit=rec["commit"], date=rec["date"], subject=rec["subject"], design_tokens=rec["design_tokens"],
                rc_file_tokens=rec["rc_file_tokens"], symptoms=[(s["out"], s["k"]) for s in sym], n_drivers=n)
    return meta


if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    R = [json.loads(l) for l in open("results/ibex_fixes_v3.jsonl")]
    todo = [r for r in R if r["status"] == "ok" and r["commit"] not in EXCLUDE]
    metas = []
    for r in todo:
        full = sh("git", "-C", REPO, "rev-parse", r["commit"]).stdout.strip()
        parent = sh("git", "-C", REPO, "rev-parse", f"{full}^").stdout.strip()
        try:
            out = prepare(full, parent, r["subject"])
            if isinstance(out, dict):
                print("skip", r["commit"], out.get("status")); continue
            rec, g, rc, reach = out
            rec["date"] = r["date"]; rec["commit_full"] = full
            metas.append(dump_case(rec, g, rc, reach, parent))
            print("dumped", r["commit"], r["date"], len(metas[-1]["symptoms"]), flush=True)
        except Exception:
            print("crash", r["commit"], traceback.format_exc()[-300:], flush=True)
    json.dump(metas, open(f"{OUT}/meta.json", "w"), indent=1)
