import numpy as np, rank, warnings, math
warnings.filterwarnings("ignore")
from scipy.stats import binomtest
import sys
rank.FEATS = set(sys.argv[1].split(",")) if len(sys.argv) > 1 and sys.argv[1] != "none" else set()
print("FEATS", rank.FEATS)
cases = rank.load()
def run(train_cases, eval_cases, mods):
    model = rank.train(train_cases, mods, C=0.3)
    out = []
    for c in eval_cases:
        v = []
        for s in c["sym"]:
            m, mu, sd = model
            p = m.predict_proba((rank.features(c, s, mods) - mu) / sd)[:, 1]
            o = s["order"]; sc = p / np.maximum(c["f_cost"][o], 1.0) ** 0.5
            v.append(rank.tokens_until(c, o[np.argsort(-sc, kind="stable")]))
        out.append(float(np.median(v)))
    return out
hops = [float(np.median([rank.tokens_until(c, s["order"]) for s in c["sym"]])) for c in cases]
des = [c["meta"]["design_tokens"] for c in cases]; ora = [c["meta"]["rc_file_tokens"] for c in cases]
def report(name, learned, idx):
    r = np.log(np.array([hops[i] for i in idx])) - np.log(np.array(learned))
    rng = np.random.default_rng(0)
    bs = [np.exp(rng.choice(r, len(r)).mean()) for _ in range(5000)]
    wins = int((r > 0).sum()); ties = int((r == 0).sum())
    p = binomtest(wins, len(r) - ties, 0.5).pvalue
    d = rank.gm([des[i] for i in idx])
    print(f"{name}: n={len(r)}  learned {d/rank.gm(learned):.1f}x vs design, hops {d/rank.gm([hops[i] for i in idx]):.1f}x  |  "
          f"gain over hops {np.exp(r.mean()):.2f}x  95% CI [{np.percentile(bs,2.5):.2f}, {np.percentile(bs,97.5):.2f}]  wins {wins}/{len(r)-ties}  sign-test p={p:.3f}"
          f"  | beats oracle fix-file {sum(l < ora[i] for l, i in zip(learned, idx))}/{len(r)}")
# 1. temporal split (train old, test new)
dev = [i for i, c in enumerate(cases) if c["meta"]["date"] < "2021"]; tst = [i for i, c in enumerate(cases) if c["meta"]["date"] >= "2021"]
report("temporal held-out 2021-26", run([cases[i] for i in dev], [cases[i] for i in tst], rank.modules_of([cases[i] for i in dev])), tst)
# 2. 10-fold grouped CV over all 61 bugs, 3 seeds
for seed in range(3):
    rng = np.random.default_rng(seed); idx = rng.permutation(len(cases)); folds = np.array_split(idx, 10)
    learned = [None] * len(cases)
    for f in folds:
        fs = set(f.tolist()); tr = [cases[i] for i in range(len(cases)) if i not in fs]
        for i, x in zip(f, run(tr, [cases[i] for i in f], rank.modules_of(tr))): learned[i] = x
    report(f"10-fold CV seed {seed}       ", learned, list(range(len(cases))))
