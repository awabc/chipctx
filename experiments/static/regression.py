"""Change-window slicing for regressions.

CI knows the last version where a test passed (G) and the first where it fails (B).
If the bug was introduced in (G, B], some line of the root-cause driver changed in
that window, so  cone(symptom) ∩ changed(G, B]  still contains the root cause:
sound *under the regression assumption*, and usually tiny.

We reconstruct when each bug was introduced from blame at the buggy commit (SZZ:
the commit that last touched the lines the fix modifies), then simulate CI catching
it w days later: window = lines whose last change is in [intro - 1 day, intro + w].
"""
import os, sys, numpy as np, collections, warnings
warnings.filterwarnings("ignore")
import rank

rank.DUMP = os.environ.get("DUMP", "results/dump4")


def window_mask(c, a_intro, w):
    age = c["line_age"]
    return (age <= a_intro + 1.0) & (age >= a_intro - w)


def driver_hits(c, lines_mask):
    ptr, flat = c["ptr"], c["flat"]
    hit = lines_mask[flat].astype(np.int64)
    cs = np.concatenate([[0], np.cumsum(hit)])
    return (cs[ptr[1:]] - cs[ptr[:-1]]) > 0


def code_fix_ages(c):
    """Ages of lines the fix modified that are code lines of a root-cause driver."""
    F = c["fixlines"]
    if not len(F):
        return np.array([])
    ptr, flat = c["ptr"], c["flat"]
    rc_lines = set()
    for d in np.nonzero(c["mask"])[0]:
        rc_lines.update(flat[ptr[d]:ptr[d + 1]].tolist())
    F = np.array([x for x in F if x in rc_lines], np.int64)
    ages = c["line_age"][F] if len(F) else np.array([])
    return ages[ages < 19999]


SCEN = [("bisect: introducing commit only", "bisect"), ("CI nightly (1 day)", 1), ("CI weekly (7 days)", 7),
        ("last-good = before intro, found at fix time", "since")]


def run():
    cases = rank.load()
    res = collections.defaultdict(list); skipped = 0
    lat = []
    for c in cases:
        ages = code_fix_ages(c)
        if len(ages) == 0:
            skipped += 1; continue
        a = float(ages.min()); lat.append(a)
        des = c["meta"]["design_tokens"]; res["design"].append(des)
        hops_all = float(np.median([rank.tokens_until(c, s["order"]) for s in c["sym"]]))
        res["hops"].append(hops_all)
        for name, w in SCEN:
            age = c["line_age"]
            if w == "bisect":
                lm = np.abs(age - a) < 1e-3
            elif w == "since":
                lm = age <= a + 1e-3
            else:
                lm = (age <= a + 1e-3) & (age >= a - w)
            inW = driver_hits(c, lm)
            found, ctx, staged = [], [], []
            for s in c["sym"]:
                o = s["order"]; keep = o[inW[o]]; rest = o[~inW[o]]
                t = rank.tokens_until(c, keep)
                found.append(t is not None)
                ctx.append(rank.tokens_all(c, keep))
                # two-stage: read the window (hops order); if the fix is not there, continue with the rest
                staged.append(rank.tokens_until(c, np.concatenate([keep, rest])))
            res[(name, "recall")].append(np.mean(found))
            res[(name, "ctx")].append(float(np.median(ctx)))
            res[(name, "staged")].append(float(np.median(staged)))
    d = rank.gm(res["design"])
    print(f"bugs: {len(res['design'])} (skipped {skipped} pure-insertion fixes with no blamed line)")
    print(f"bug latency (intro -> fix): median {np.median(lat):.0f} days; <=1d {np.mean(np.array(lat)<=1):.0%}, <=7d {np.mean(np.array(lat)<=7):.0%}")
    print(f"  baseline sound cone, hops order: until-fix {rank.gm(res['hops']):7.0f} tok  ({d/rank.gm(res['hops']):5.1f}x)")
    for name, _ in SCEN:
        print(f"  {name:45} fix in window {np.mean(res[(name,'recall')]):4.0%} | window ctx {rank.gm(res[(name,'ctx')]):6.0f} tok ({d/rank.gm(res[(name,'ctx')]):5.0f}x)"
              f" | window-first, then rest (100% recall): until-fix {rank.gm(res[(name,'staged')]):6.0f} tok ({d/rank.gm(res[(name,'staged')]):5.1f}x)")
    return res


if __name__ == "__main__":
    run()
