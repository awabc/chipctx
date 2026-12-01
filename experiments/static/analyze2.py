import json, statistics as S, sys
from analyze import EXCLUDE
R=[json.loads(l) for l in open(sys.argv[1])]
ok=[r for r in R if r["status"]=="ok" and r["commit"] not in EXCLUDE]
def med(x): return S.median(x)
def gm(x):
    import math; return math.exp(sum(math.log(max(v,1)) for v in x)/len(x))
for split,sel in [("DEV 2019-2020",lambda r:r["date"]<"2021"),("TEST 2021-2026 (held out)",lambda r:r["date"]>="2021"),("ALL",lambda r:True)]:
    rs=[r for r in ok if sel(r)]
    print(f"== {split}: {len(rs)} bugs")
    agg={}
    for r in rs:
        po=[p for p in r["per_output"] if p["sound"]]
        # symptom-averaged: median over reachable symptoms for each bug
        vals={"design":r["design_tokens"],"fix_file(oracle)":r["rc_file_tokens"],
              "path_files":med([p["path_file_tokens"] for p in po]),
              "static_cone":med([p["cone_tokens"] for p in po]),
              "bfs":med([p["ordered_tokens"] for p in po])}
        for m in po[0]["modes"]: vals[m]=med([p["modes"][m] for p in po])
        for k,v in vals.items(): agg.setdefault(k,[]).append(v)
    for k,v in agg.items():
        print(f"   {k:18} median {med(v):8.0f}   geomean {gm(v):8.0f}   x-vs-design(geo) {gm(agg['design'])/gm(v):5.1f}")
