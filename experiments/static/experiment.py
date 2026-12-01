"""Where do real bug fixes sit inside the cone of influence of observable outputs?"""
import os, re, sys, json, subprocess, statistics, shutil, traceback
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
from chipctx.graph import build_graph
from chipctx.slice import Cone, forward_cycles, ordered_tokens_until, file_tokens, line_tokens
from chipctx.targets.ibex import ibex

REPO = os.environ.get("IBEX_REPO", os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "ext", "ibex"))
MODES = ["hops", "tokens", "fanin"]
WORK = os.environ.get("IBEX_WORK", "/tmp/ibex_versions")

def sh(*a, **kw):
    return subprocess.run(a, capture_output=True, text=True, **kw)

def checkout(rev):
    d = f"{WORK}/{rev[:10]}"
    if not os.path.isdir(d):
        os.makedirs(d)
        paths = [p for p in ["rtl", "vendor", "shared"] if sh("git", "-C", REPO, "cat-file", "-e", f"{rev}:{p}").returncode == 0]
        a = subprocess.run(["git", "-C", REPO, "archive", rev] + paths, capture_output=True)
        subprocess.run(["tar", "-x", "-C", d], input=a.stdout)
    return d

def hunks(parent, commit):
    """old-side changed lines and insertion points per rtl file."""
    out = sh("git", "-C", REPO, "diff", "-U0", parent, commit, "--", "rtl/").stdout
    changed, inserted, cur = {}, {}, None
    for line in out.split("\n"):
        if line.startswith("--- "):
            cur = None if line.endswith("/dev/null") else line[6:]
        m = re.match(r"@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@", line)
        if m and cur:
            s0, n0 = int(m.group(1)), int(m.group(2) or 1)
            if n0 == 0:
                inserted.setdefault(cur, set()).add(s0)
            else:
                changed.setdefault(cur, set()).update(range(s0, s0 + n0))
    return changed, inserted

def driver_spans(g):
    spans = {}
    for d in g.drivers:
        per = {}
        for f, l in d.lines:
            per.setdefault(f, []).append(l)
        for f, ls in per.items():
            spans.setdefault(f, []).append((min(ls), max(ls), d.id))
    return spans

def prepare(commit, parent, subject):
    root = checkout(parent)
    top = "ibex_top" if os.path.exists(f"{root}/rtl/ibex_top.sv") else "ibex_core"
    top, files, inc, defs, params = ibex(root, top)
    g = build_graph(top, files, inc, defs, params)
    rec = dict(commit=commit[:10], subject=subject, top=top, errors=g.n_errors, nodes=len(g.nodes), drivers=len(g.drivers))
    if g.n_errors or len(g.drivers) < 500:
        rec["status"] = "elab_failed"; rec["err"] = (g.errors or [""])[0][:200]; return rec
    changed, inserted = hunks(parent, commit)
    rec["patch_files"] = sorted(set(changed) | set(inserted))
    spans = driver_spans(g)
    rc, how = set(), {}
    real = lambda rel: os.path.realpath(f"{root}/{rel}")
    for rel, ls in changed.items():
        f = real(rel)
        for d in g.drivers:
            if any((f, l) in d.lines for l in ls):
                rc.add(d.id); how[d.id] = "changed"
        for n in g.nodes.values():
            if n.decl and n.decl[0] == f and n.decl[1] in ls:
                for did in g.drivers_of.get(n.key, []):
                    rc.add(did); how.setdefault(did, "decl")
    for rel, ls in inserted.items():
        f = real(rel)
        for l in ls:
            exact = [d.id for d in g.drivers if (f, l) in d.lines or (f, l + 1) in d.lines]
            if exact:
                for did in exact:
                    rc.add(did); how.setdefault(did, "inserted_into")
                continue
            # omission between non-code lines: nearest statement(s) within 6 lines
            best, bd = [], 99
            for d in g.drivers:
                for ff, ll in d.lines:
                    if ff == f:
                        dist = min(abs(ll - l), abs(ll - (l + 1)))
                        if dist < bd: best, bd = [d.id], dist
                        elif dist == bd: best.append(d.id)
            if bd <= 6:
                for did in set(best):
                    rc.add(did); how.setdefault(did, "nearby")
    # drop module-instance bindings that only matched because the patch was inside a huge instantiation span
    rec["rc_drivers"] = len(rc)
    rec["rc_how"] = sorted(set(how.values()))
    if not rc:
        rec["status"] = "unmapped"; return rec
    design_files = sorted(g.files)
    rec["design_tokens"] = sum(file_tokens(f) for f in design_files)
    rc_nodes = set().union(*(g.drivers[d].lhs for d in rc))
    fwd = forward_cycles(g, rc_nodes, limit=40)
    outs = [p for (_, dirn, p) in g.instances[top]["ports"] if dirn == "Out"]
    sym = [o for o in outs if any(t in o.rsplit(".", 1)[1] for t in ("rvfi_", "instr_", "data_"))]
    outs = sym or outs
    reach = {o: fwd[o] for o in outs if o in fwd}
    rec["n_outputs"] = len(outs); rec["n_reachable_outputs"] = len(reach)
    if not reach:
        rec["status"] = "no_observable_output"; return rec
    real_ = real
    rec["rc_file_tokens"] = sum(file_tokens(real_(f)) for f in rec["patch_files"] if os.path.exists(real_(f)))
    return rec, g, rc, reach


def analyze(commit, parent, subject):
    out = prepare(commit, parent, subject)
    if isinstance(out, dict):
        return out
    rec, g, rc, reach = out
    per = []
    for o, kc in sorted(reach.items()):
        c = Cone(g, [o], kc)
        hit = c.drivers & rc
        if not hit:
            per.append(dict(out=o, k=kc, sound=False)); continue
        fl = c.lines()
        cone_tok = sum(line_tokens(f, l) for f, ls in fl.items() for l in ls)
        otok, rank = ordered_tokens_until(g, c, rc)
        modes = {}
        for mode in MODES:
            cm = Cone(g, [o], kc, mode=mode)
            modes[mode] = ordered_tokens_until(g, cm, rc)[0]
        first = min(hit, key=lambda d: c.driver_dist[d])
        path = c.path_to(first)
        pfiles = {f for did in path for f, _ in g.drivers[did].lines}
        per.append(dict(out=o, k=kc, sound=True, cone_tokens=cone_tok, ordered_tokens=otok, rank=rank, modes=modes,
                        cone_drivers=len(c.drivers), path_len=len(path), path_files=len(pfiles),
                        path_file_tokens=sum(file_tokens(f) for f in pfiles)))
    rec["per_output"] = per
    rec["status"] = "ok"
    return rec

if __name__ == "__main__":
    lines = [l.strip().split("|", 2) for l in open("/tmp/fixes.txt")]
    limit = int(sys.argv[1]) if len(sys.argv) > 1 else len(lines)
    out = open(os.environ.get("OUT", "results/ibex_fixes.jsonl"), "w")
    for h, date, subj in lines[:limit]:
        parent = sh("git", "-C", REPO, "rev-parse", f"{h}^").stdout.strip()
        try:
            r = analyze(h, parent, subj)
        except Exception as e:
            r = dict(commit=h[:10], subject=subj, status="crash", err=traceback.format_exc()[-300:])
        r["date"] = date
        out.write(json.dumps(r) + "\n"); out.flush()
        po = [p for p in r.get("per_output", []) if p.get("sound")]
        best = min(po, key=lambda p: p["cone_tokens"]) if po else None
        print(f"{date} {h[:8]} {r['status']:22} rc={r.get('rc_drivers','-')!s:>4} "
              + (f"reach={r['n_reachable_outputs']:3} best_k={best['k']} cone={best['cone_tokens']:7} ordered={best['ordered_tokens']:7} design={r['design_tokens']}" if best else r.get('err','')[:90].replace('\n',' ')),
              flush=True)
