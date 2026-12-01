import numpy as np, rank, itertools, collections, warnings
warnings.filterwarnings("ignore")
cases = rank.load()
dev = [c for c in cases if c["meta"]["date"] < "2021"]; test = [c for c in cases if c["meta"]["date"] >= "2021"]
def score(train_cases, eval_cases, use_mod, C, cost_pow):
    mods = rank.modules_of(train_cases) if use_mod else []
    model = rank.train(train_cases, mods, C=C)
    out = []
    for c in eval_cases:
        v = []
        for s in c["sym"]:
            m, mu, sd = model
            p = m.predict_proba((rank.features(c, s, mods) - mu) / sd)[:, 1]
            o = s["order"]; sc = p / np.maximum(c["f_cost"][o], 1.0) ** cost_pow
            v.append(rank.tokens_until(c, o[np.argsort(-sc, kind="stable")]))
        out.append(float(np.median(v)))
    return out
rng = np.random.default_rng(1); idx = rng.permutation(len(dev)); folds = np.array_split(idx, 5)
hops_dev = [float(np.median([rank.tokens_until(c, s["order"]) for s in c["sym"]])) for c in dev]
print(f"dev hops geomean {rank.gm(hops_dev):.0f}")
res = {}
import sys
rank.USE_CTRL = (sys.argv[1] == "ctrl") if len(sys.argv) > 1 else True
rank.FEATS = set(sys.argv[2].split(",")) if len(sys.argv) > 2 and sys.argv[2] != "none" else set()
print("FEATS", rank.FEATS)
print("USE_CTRL", rank.USE_CTRL)
df_dev = [float(np.median([rank.tokens_until(c, s["dforder"]) for s in c["sym"]])) for c in dev] if dev[0]["sym"][0]["dforder"] is not None else None
if df_dev: print(f"dev dataflow-first geomean {rank.gm(df_dev):.0f}")
for use_mod, C, cp in itertools.product([False, True], [0.3, 3.0], [0.5, 1.0]):
    v = [None] * len(dev)
    for f in folds:
        tr = [dev[i] for i in range(len(dev)) if i not in set(f)]
        for i, x in zip(f, score(tr, [dev[i] for i in f], use_mod, C, cp)): v[i] = x
    res[(use_mod, C, cp)] = rank.gm(v)
    print(f"module={use_mod!s:5} C={C:<5} cost^{cp}: dev 5-fold CV geomean {rank.gm(v):8.0f}  ({rank.gm(hops_dev)/rank.gm(v):.2f}x better than hops)")
best = min(res, key=res.get); print("selected", best)
t = score(dev, test, *best)
hops_t = [float(np.median([rank.tokens_until(c, s["order"]) for s in c["sym"]])) for c in test]
des = [c["meta"]["design_tokens"] for c in test]; ora=[c["meta"]["rc_file_tokens"] for c in test]
print(f"TEST (held out, scored once): hops {rank.gm(hops_t):.0f} ({rank.gm(des)/rank.gm(hops_t):.1f}x)  learned {rank.gm(t):.0f} ({rank.gm(des)/rank.gm(t):.1f}x)  oracle file {rank.gm(ora):.0f}")
if test[0]["sym"][0]["dforder"] is not None:
    df_t = [float(np.median([rank.tokens_until(c, s["dforder"]) for s in c["sym"]])) for c in test]
    print(f"TEST dataflow-first (no learning): {rank.gm(df_t):.0f} ({rank.gm(des)/rank.gm(df_t):.1f}x)")
print("per-bug test: learned better in", sum(a < b for a, b in zip(t, hops_t)), "of", len(t), "; beats oracle file in", sum(a < b for a, b in zip(t, ora)))
