"""The native core (native/, chipctx._native) must give exactly the answers of the Python engine:
  1. the waveform store: every signal's value at every state, as chipctx.vcd's pure-Python reader;
  2. the unit VM: every lowered unit, executed on recorded values at every edge, writes the same keys,
     values and inexact keys as the reference evaluator (Run);
  3. whole patched replays: the identical change set, horizon, finish and verdict with the native core
     on and off.
Skipped (not failed) when the extension is not built."""
import os, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE)); sys.path.insert(0, HERE)
from chipctx.session import Session
from chipctx.dyn import Engine, Run
from chipctx.validate import changed_lines, materialize, validate_patch
from chipctx.vcd import VCD
from chipctx import native

CASES = {"handshake": "handshake/case_data.json", "dualport": "dualport/case.json", "limits": "limits/case.json",
         "packed2d": "packed2d/case.json", "combo": "combo/case.json"}
PATCHES = {   # (case, original text, patched text)
    "handshake": ("q <= in_data + 8'd2;", "q <= in_data + 8'd1;"),
    "dualport": ("b_data + 8'd1;", "b_data;"),
    "packed2d": ("q[i] <= wd + 8'd1;", "q[i] <= wd;"),
    "combo": ("3'd2: alu = a ^ b;", "3'd2: alu = a | b;"),
}


def python_only(fn):
    old = os.environ.get("CHIPCTX_NATIVE")
    os.environ["CHIPCTX_NATIVE"] = "0"
    try:
        return fn()
    finally:
        if old is None:
            del os.environ["CHIPCTX_NATIVE"]
        else:
            os.environ["CHIPCTX_NATIVE"] = old


def check_wave(path, clocks):
    n = VCD(path, clock=None)
    p = python_only(lambda: VCD(path, clock=None))
    assert n._w is not None and p._w is None
    assert n.code_of == p.code_of and n.width == p.width, path
    n.set_clocks(clocks); p.set_clocks(clocks)
    assert n.edges == p.edges and n.edge_of == p.edge_of, path
    some = sorted(n.code_of)[:3]
    n.early |= {n.code_of[x] for x in some}; p.early |= {p.code_of[x] for x in some}
    for name in n.code_of:
        for k in range(-2, n.ncycles + 1):
            assert n.raw(name, k) == p.raw(name, k), (path, name, k)
            assert n.at_edge(name, k) == p.at_edge(name, k), (path, name, k)
    return len(n.code_of)


def check_units(e):
    nat = native.get(e)
    runs = 0
    for uid, u in e.units.items():
        if u.get("rec"):
            continue
        i = nat.uidx[uid]
        for k in range(0, e.vcd.ncycles - 1):
            if u["seq"] and not e.ticks(uid, k + 1):
                continue
            ref = Run(e, uid, k)
            if ref.fallback:
                continue
            r = nat.n.run_unit(i, k)
            if r is None:                 # the VM declined (Python runs it in a replay)
                continue
            runs += 1
            assert set(ref.inexact_keys) == set(r[2]), (e._unit_name(uid), k)
            rv = {key: Engine._bits(v)[1] for key, v in ref.values.items()
                  if not e.is_automatic(key) and key in ref.final and key not in ref.inexact_keys}
            nv = {key: t[1] for key, t in r[1] if not e.is_automatic(key)}
            assert rv == nv, (e._unit_name(uid), k, {x for x in set(rv) | set(nv) if rv.get(x) != nv.get(x)})
            assert bool(ref.finished) == bool(r[0]), (e._unit_name(uid), k)
    return runs


def replay(s, patched, target, use_native):
    def go():
        pt = materialize(patched)
        e = s.engine(s.failing_vcd, files=[pt if f == target else f for f in s.files], fresh_vcd=True)
        e.native = use_native
        ch = e.replay({}, e.vcd.ncycles - 1, always=e.patched_units(pt, changed_lines(target, pt)), k_start=-1,
                      max_runs=10 ** 7)
        if use_native:
            assert type(ch).__name__ == "NativeChanges"
        return ({(k, key): Engine._bits(v) for k in ch for key, v in ch[k].items()},
                e.horizon, e.finished_at, e.replayed_through)
    return go() if use_native else python_only(go)


def main():
    if not native.available(type("E", (), {"vcd": VCD(os.path.join(HERE, "handshake/golden.vcd"))})()):
        print("native core not built (python3 setup.py build_ext --inplace): skipped")
        return
    nsig = 0
    for name, c in CASES.items():
        s = Session.from_case(os.path.join(HERE, c))
        e = s.engine()
        nsig += check_wave(s.failing_vcd, e.vcd.clocks)
        runs = check_units(e)
        assert runs > 0, name
        low = [u for u in e.units if not e.units[u].get("rec")]
        assert all(e._lowered.get(u) is not None for u in low), (name, e._lower_reasons)
    d = tempfile.mkdtemp()
    for name, (a, b) in PATCHES.items():
        s = Session.from_case(os.path.join(HERE, CASES[name])); src = s.files[0]
        p = os.path.join(d, os.path.basename(src))
        txt = open(src).read(); assert a in txt
        open(p, "w").write(txt.replace(a, b))
        assert replay(s, p, src, True) == replay(s, p, src, False), name
        v_n = validate_patch(s, p, target=src)["verdict"]
        v_p = python_only(lambda: validate_patch(s, p, target=src)["verdict"])
        assert v_n == v_p, (name, v_n, v_p)
    print(f"native core: waveform store identical ({nsig} signals, every state), every lowered unit agrees with "
          f"the reference at every edge, patched replays and verdicts identical")


if __name__ == "__main__":
    main()
