"""Optimal-search ordering of a sound cone.

An agent reading a slice until it sees the root cause pays sum(cost) over every
driver shown before the fix. If driver i is the root cause with probability p_i
and costs c_i tokens, reading in decreasing p_i / c_i minimises expected tokens
(the classic sequential-search result). Soundness is untouched: the set is still
the full cycle-bounded cone; only the order changes.

p_i is a logistic model of "is this driver the root cause" from features that do
not depend on the fix: causal distance from the symptom, driver kind, fan-in,
size, and the module it lives in (a defect-history prior).
"""
import os, json, math, sys, numpy as np, collections
from sklearn.linear_model import LogisticRegression

DUMP = os.environ.get("DUMP", "results/dump4")
KINDS = ["assign", "comb", "ff", "port", "param", "fn", "inst", "latch"]


def load():
    metas = json.load(open(f"{DUMP}/meta.json"))
    cases = []
    for m in metas:
        z = np.load(f"{DUMP}/{m['commit']}.npz", allow_pickle=False)
        c = dict(meta=m, **{k: z[k] for k in z.files if not (k[0] == "s" and k[1:2].isdigit())})
        c["sym"] = [dict(order=z[f"s{i}_order"], cyc=z[f"s{i}_cyc"], hop=z[f"s{i}_hop"], out=o, k=k,
                         ctrl=z[f"s{i}_ctrl"] if f"s{i}_ctrl" in z.files else None,
                         dforder=z[f"s{i}_dforder"] if f"s{i}_dforder" in z.files else None)
                    for i, (o, k) in enumerate(m["symptoms"])]
        cases.append(c)
    return cases


def tokens_until(c, order):
    """Exact chipctx metric: new lines' tokens + 2 per new excerpt, until first root cause."""
    seen = np.zeros(len(c["line_tok"]) + 1, bool)
    ptr, flat, lt, mask = c["ptr"], c["flat"], c["line_tok"], c["mask"]
    tok = 0
    for d in order:
        ids = flat[ptr[d]:ptr[d + 1]]
        new = ids[~seen[ids]]
        if len(new):
            seen[new] = True
            tok += int(lt[new].sum()) + 2 * int((~seen[new - 1]).sum() + 0)
        if mask[d]:
            return tok
    return None


USE_CTRL = True
FEATS = {"hist", "lex"}          # optional feature groups (present only in dump3+)
_STOP = {"o", "i", "q", "d", "n", "ni", "rvfi", "ext", "ibex", "top", "id", "if", "ex", "wb"}


def _toks(name):
    return {t for t in name.lower().replace(".", "_").split("_") if t and t not in _STOP and not t.isdigit()}


def tokens_all(c, order):
    """Rendered tokens of an entire ordered driver list (same metric as tokens_until)."""
    ptr, flat, lt = c["ptr"], c["flat"], c["line_tok"]
    if len(order) == 0:
        return 0
    ids = np.unique(np.concatenate([flat[ptr[d]:ptr[d + 1]] for d in order]))
    if len(ids) == 0:
        return 0
    starts = 1 + int((np.diff(ids) > 1).sum())
    return int(lt[ids].sum()) + 2 * starts


def features(c, s, modules):
    o = s["order"]
    cyc = s["cyc"].astype(np.float32); hop = s["hop"].astype(np.float32)
    cols = [cyc, np.log1p(hop), np.log1p(c["f_cost"][o]), np.log1p(c["f_ndeps"][o]),
            np.log1p(c["f_nlhs"][o]), np.log1p(c["f_nlines"][o]), c["f_seq"][o], c["f_dead"][o],
            np.arange(len(o), dtype=np.float32) / max(1, len(o))]
    if "hist" in FEATS and "f_agemin" in c:
        a = c["f_agemin"][o]
        cols += [np.log1p(a), c["f_age30"][o], c["f_age365"][o], np.log1p(c["f_churn"][o]), (a < 90).astype(np.float32)]
    if "lex" in FEATS and "lhsnames" in c:
        st = _toks(s["out"].split(".")[-1])
        names = c["lhsnames"][o]
        cache = {}
        lex = np.array([cache.setdefault(nm, float(len(st & _toks(nm)))) for nm in names], np.float32)
        cols += [lex, (lex > 0).astype(np.float32)]
    if USE_CTRL and s.get("ctrl") is not None:
        ct = s["ctrl"].astype(np.float32)
        cols += [ct, (ct == 0).astype(np.float32)]
    k = c["kind"][o]
    cols += [(k == i).astype(np.float32) for i in range(len(KINDS))]
    mod = c["module"][o]
    cols += [(mod == m).astype(np.float32) for m in modules]
    return np.stack(cols, 1)


def train(cases, modules, C=0.3, neg_rate=0.05, seed=0):
    rng = np.random.default_rng(seed)
    X, y, w = [], [], []
    for c in cases:
        for s in c["sym"]:
            o = s["order"]; lab = c["mask"][o]
            npos = lab.sum()
            if npos == 0:
                continue
            keep = lab | (rng.random(len(o)) < neg_rate)
            F = features(c, s, modules)[keep]
            X.append(F); y.append(lab[keep])
            # each (bug, symptom) gets equal total positive weight; negatives re-weighted for subsampling
            w.append(np.where(lab[keep], 1.0 / npos, 1.0 / (neg_rate * len(o))))
    X, y, w = np.concatenate(X), np.concatenate(y), np.concatenate(w)
    mu, sd = X.mean(0), X.std(0) + 1e-6
    m = LogisticRegression(C=C, max_iter=2000)
    m.fit((X - mu) / sd, y, sample_weight=w)
    return m, mu, sd


def order_by(c, s, model=None, modules=None, use_cost=True):
    o = s["order"]
    if model is None:
        return o
    m, mu, sd = model
    p = m.predict_proba((features(c, s, modules) - mu) / sd)[:, 1]
    score = p / np.maximum(c["f_cost"][o], 1.0) if use_cost else p
    return o[np.argsort(-score, kind="stable")]


def modules_of(cases, min_bugs=1):
    cnt = collections.Counter()
    for c in cases:
        for m in set(c["module"][c["mask"]]):
            cnt[m] += 1
    return sorted(m for m, n in cnt.items() if n >= min_bugs)


def gm(v):
    v = [max(1, x) for x in v]
    return math.exp(sum(map(math.log, v)) / len(v))


def evaluate(test, model, modules, label):
    per = collections.defaultdict(list)
    for c in test:
        r = collections.defaultdict(list)
        for s in c["sym"]:
            r["hops"].append(tokens_until(c, order_by(c, s)))
            if model is not None:
                r["p/c"].append(tokens_until(c, order_by(c, s, model, modules, True)))
                r["p"].append(tokens_until(c, order_by(c, s, model, modules, False)))
        for k, v in r.items():
            per[k].append(float(np.median([x for x in v if x is not None])))
        per["design"].append(c["meta"]["design_tokens"]); per["fix_file(oracle)"].append(c["meta"]["rc_file_tokens"])
    print(f"== {label}: {len(test)} bugs")
    d = gm(per["design"])
    for k, v in per.items():
        print(f"   {k:18} geomean {gm(v):8.0f}  median {np.median(v):8.0f}   {d / gm(v):5.1f}x vs design")
    return per


if __name__ == "__main__":
    cases = load()
    dev = [c for c in cases if c["meta"]["date"] < "2021"]
    test = [c for c in cases if c["meta"]["date"] >= "2021"]
    mods = modules_of(dev)
    model = train(dev, mods)
    evaluate(dev, model, mods, "DEV (in-sample)")
    evaluate(test, model, mods, "TEST 2021-2026 (held out)")
