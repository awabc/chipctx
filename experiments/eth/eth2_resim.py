"""Ethernet v2: ground truth for the replay verdicts. Rebuild each patched design with Verilator, run the
four tests, apply the same spec to the new recordings, and compare with the replay verdict.
Every REJECTED must fail and every CERTIFIED must pass (soundness); OPEN verdicts get decided.
  python3 experiments/eth/eth2_resim.py WID NW      -> results/eth2/resim/<id>.json"""
import glob, json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
from chipctx.session import Session
from chipctx.validate import resimulate
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
OUT = os.path.join(ROOT, "results", "eth2", "resim")


def main(wid, nw):
    os.makedirs(OUT, exist_ok=True)
    for f in sorted(glob.glob(os.path.join(ROOT, "results", "eth2", "validate", "e*.json")))[wid::nw]:
        v = json.load(open(f)); mid = v["id"]
        if os.path.exists(f"{OUT}/{mid}.json"):
            continue
        d = f"{EXT}/eth2/mut/{mid}"
        s = Session.from_case(f"{d}/case.json")
        res = dict(id=mid, patches={})
        for name, r in v["patches"].items():
            if name == "unpatched" or r["verdict"] == "INVALID":
                continue
            pf = [p for p in glob.glob(f"{d}/patches/{name}__*")]
            if not pf:
                continue
            fname = os.path.basename(pf[0]).split("__", 1)[1]
            tgt = next(x for x in s.files if os.path.basename(x) == fname)
            rs = resimulate(s, pf[0], tgt)
            import shutil; shutil.rmtree(rs.pop("dir"), ignore_errors=True)
            truth = "pass" if rs["ok"] else "fail"
            agree = {"REJECTED": truth == "fail", "CERTIFIED": truth == "pass"}.get(r["verdict"])
            res["patches"][name] = dict(replay=r["verdict"], resim=truth, agree=agree, resim_seconds=rs["seconds"], tests=rs["tests"])
            print(mid, name, "replay", r["verdict"], "| resim", truth, "| agree" if agree else ("| DISAGREE" if agree is False else "| (open decided)"), flush=True)
        json.dump(res, open(f"{OUT}/{mid}.json", "w"), indent=1, default=str)


if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]))
