"""Ethernet v2: reference-free automatic repair (repair_search.search_session): edits along the why-slice
from the spec's symptom, each judged by testbench-in-the-loop replay of all four tests; stop at the
first CERTIFIED edit. Measures whether sound validation removes the overfitting seen with golden-run validation.
  python3 experiments/eth/eth2_repair.py WID NW FAMILIES   -> results/eth2/repair/<id>_<families>.json"""
import glob, json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
from chipctx.session import Session
from chipctx.repair_search import search_session
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
OUT = os.path.join(ROOT, "results", "eth2", "repair")


def main(wid, nw, fam):
    os.makedirs(OUT, exist_ok=True)
    kills = json.load(open(os.path.join(ROOT, "results", "eth2", "kills.json")))
    for mid in sorted(k for k, v in kills.items() if v["status"] == "killed")[wid::nw]:
        out = f"{OUT}/{mid}_{fam.replace(',', '+')}.json"
        if os.path.exists(out):
            continue
        d = f"{EXT}/eth2/mut/{mid}"
        m = json.load(open(f"{d}/done.json"))
        s = Session.from_case(f"{d}/case.json")
        r = search_session(s, tuple(fam.split(",")), max_lines=12, max_checks=120,
                           workdir=f"{EXT}/eth2/repair_work/{mid}")
        r.update(id=mid, true_file=os.path.basename(m["mutated_file"]), true_line=m["line"])
        r["at_true_line"] = bool(r.get("found")) and r.get("file") == r["true_file"] and r.get("line") == m["line"]
        if r.get("found"):
            r["restores_original"] = r["edit"].strip() == m["before"].strip()
        json.dump(r, open(out, "w"), indent=1, default=str)
        print(mid, "found" if r.get("found") else "not found", r.get("file"), r.get("line"), "| at mutated line:", r["at_true_line"],
              "| checks", r.get("checks"), "| verdicts", r.get("verdicts"), "|", r.get("seconds"), "s", flush=True)


if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]), sys.argv[3])
