"""Replay-based patch validation on Ethernet-MAC mutants.
For each killed mutant: true fix (original line restored) should PASS; a wrong patch (another
single-token edit of the same line, applied to the buggy file) should FAIL."""
import json, glob, os, sys, random, time
from concurrent.futures import ProcessPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT); sys.path.insert(0, os.path.join(ROOT, "experiments", "ibex"))
from chipctx.patchcheck import check_patch, check_on_reference
from chipctx.edits import ops_for
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext"))); GOLD = f"{EXT}/eth/golden/sim.vcd"; OUT = f"{ROOT}/results/ethpatch"


def one(rec):
    d = f"{EXT}/ethmut/{rec['id']}"
    files = [l.strip() for l in open(f"{d}/files.f") if l.strip()]
    buggy = rec["mutated_file"]
    L = open(buggy).read().split("\n")
    res = dict(id=rec["id"], op=rec["op"])
    # true fix: restore the original line
    T = list(L); T[rec["line"] - 1] = rec["before"]
    pt = f"{d}/fix_true_{os.path.basename(buggy)}"; open(pt, "w").write("\n".join(T))
    res["true"] = check_patch(files, "eth_mac_10g_fifo", "tb.dut", GOLD, f"{d}/sim/sim.vcd", pt, buggy)
    ref_files = [l.strip() for l in open(f"{HERE}/files_golden.f") if l.strip()]
    res["true_ref"] = check_on_reference(ref_files, "eth_mac_10g_fifo", "tb.dut", GOLD, pt, rec["file"])
    # the buggy design itself, as a "patch" (sanity: must be rejected by (B))
    res["buggy_ref"] = check_on_reference(ref_files, "eth_mac_10g_fifo", "tb.dut", GOLD, buggy, rec["file"])
    # wrong fix: a different single-token edit of the (buggy) line
    ops = [o for o in ops_for(L[rec["line"] - 1])]
    R = random.Random(rec["id"])
    R.shuffle(ops)
    for op in ops:
        if op[1] <= rec["start"] + len(rec["new"]) and op[2] >= rec["start"]:
            continue                          # touches the mutated span: could just undo the bug
        W = list(L); s = W[rec["line"] - 1]
        new = s[:op[1]] + op[3] + s[op[2]:]
        if new.strip() == rec["before"].strip() or new == s:
            continue
        W[rec["line"] - 1] = new
        pw = f"{d}/fix_wrong_{os.path.basename(buggy)}"; open(pw, "w").write("\n".join(W))
        res["wrong"] = check_patch(files, "eth_mac_10g_fifo", "tb.dut", GOLD, f"{d}/sim/sim.vcd", pw, buggy)
        res["wrong_ref"] = check_on_reference(ref_files, "eth_mac_10g_fifo", "tb.dut", GOLD, pw, rec["file"])
        res["wrong_edit"] = new.strip()
        break
    if "wrong" not in res:
        # no other edit on this line: mutate a different nearby statement of the buggy file
        for dl in (1, -1, 2, -2, 3, -3):
            ln = rec["line"] + dl
            if not (0 < ln <= len(L)):
                continue
            ops = ops_for(L[ln - 1])
            if not ops:
                continue
            op = ops[0]
            W = list(L); s = W[ln - 1]; W[ln - 1] = s[:op[1]] + op[3] + s[op[2]:]
            pw = f"{d}/fix_wrong_{os.path.basename(buggy)}"; open(pw, "w").write("\n".join(W))
            res["wrong"] = check_patch(files, "eth_mac_10g_fifo", "tb.dut", GOLD, f"{d}/sim/sim.vcd", pw, buggy)
            res["wrong_ref"] = check_on_reference(ref_files, "eth_mac_10g_fifo", "tb.dut", GOLD, pw, rec["file"])
            res["wrong_edit"] = f"line {ln}: " + W[ln - 1].strip()
            break
    json.dump(res, open(f"{OUT}/{rec['id']}.json", "w"), indent=1)
    return res


if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    recs = [json.load(open(f)) for f in sorted(glob.glob(f"{ROOT}/results/ethmut/e???.json"))]
    recs = [r for r in recs if r["status"] == "killed"]
    with ProcessPoolExecutor(int(sys.argv[1]) if len(sys.argv) > 1 else 4) as ex:
        res = list(ex.map(one, recs))
    tp = sum(r["true"]["ok"] and r["true_ref"]["ok"] for r in res); wr = [r for r in res if "wrong" in r]
    tn = sum(not (r["wrong"]["ok"] and r["wrong_ref"]["ok"]) for r in wr)
    bn = sum(not r["buggy_ref"]["ok"] for r in res)
    print(f"buggy design rejected by reference replay: {bn}/{len(res)}")
    secs = sorted(r["true"]["seconds"] for r in res)
    print(f"true fix accepted: {tp}/{len(res)} | wrong patch rejected: {tn}/{len(wr)} | "
          f"median check time {secs[len(secs)//2]} s (max {secs[-1]} s)")
    for r in res:
        if not (r["true"]["ok"] and r["true_ref"]["ok"]):
            print("  TRUE REJECTED", r["id"], r["op"], r["true"].get("first_mismatch") or r["true"].get("reason"))
        if "wrong" in r and r["wrong"]["ok"] and r["wrong_ref"]["ok"]:
            print("  WRONG ACCEPTED", r["id"], r.get("wrong_edit"))
