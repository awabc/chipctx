"""Reference-free patch validation by replay, with a proven validity horizon.

For every recording of the design (the failing run and any other tests), the patched statements are
re-executed from time 0 on the recorded values, the change propagates event by event through the
design AND the replayable part of the testbench (loopbacks, monitors, memories), and the spec is
evaluated on the replayed run as it goes. Per test:

  fail        the spec fails at a state before the horizon. Sound refutation: replay is exact
              there, so the real re-simulation fails the same way.
  pass        the replay covered the whole run exactly and the spec passed. Sound certificate.
  open        no failure up to state H, but at H the patch changes a value that a process replay
              cannot re-execute reads (e.g. testbench stimulus waiting on ready), or the replay
              budget ran out. Undecided after H: re-simulate (resim) to decide.

Overall: INVALID if the patched design does not elaborate, REJECTED if any test fails, CERTIFIED
if every test passes, otherwise OPEN (with the horizons), or decided by re-simulation when the
session has a `resim` recipe.

  python -m chipctx.validate <case.json> <patched file> [--resim]
"""
import difflib, json, os, subprocess, sys, tempfile, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))


def changed_lines(orig, new):
    a, b = open(orig, errors="ignore").read().split("\n"), open(new, errors="ignore").read().split("\n")
    out = set()
    for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b).get_opcodes():
        if tag != "equal":
            out |= set(range(j1 + 1, max(j2, j1 + 1) + 1))
    return out


def _target(session, patched_file, target=None):
    if target:
        return target
    t = [f for f in session.files if os.path.basename(f) == os.path.basename(patched_file)]
    if len(t) != 1:
        raise ValueError(f"{patched_file}: {len(t)} design files have that name; pass target=")
    return t[0]


def patch_units(session, e, patched_file, lines=None):
    """units of patched engine e that replay must re-execute: statements on changed lines, plus every
    unit whose semantic signature differs from the original design's (chipctx/structdiff.py).
    patched_file: a path (with its changed `lines`) or {patched path: changed lines}.
    Returns (units, problems that make replay undecidable)."""
    from chipctx import structdiff
    orig = session.original_engine()
    changed, problems = structdiff.diff(orig, e, session.original_signatures())
    e.new_keys = {k for k in e.g.symbols if k not in orig.g.symbols}     # signals the patch adds
    pl = patched_file if isinstance(patched_file, dict) else {patched_file: lines}
    units = set(changed)
    for pf, ls in pl.items():
        units |= e.patched_units(pf, ls)
    return units, problems


def _as_map(session, patched_file, target):
    """{design file: patched file} for a single patched file or a mapping"""
    if isinstance(patched_file, dict):
        return dict(patched_file)
    return {_target(session, patched_file, target): patched_file}


def materialize(patched_file):
    """Copy a candidate to a path unique to its content: the elaborator caches sources by path, so a
    file rewritten in place (the next candidate) must never reuse a path."""
    import hashlib, shutil
    data = open(patched_file, "rb").read()
    d = os.path.join(tempfile.gettempdir(), "chipctx_patches", hashlib.sha1(data).hexdigest()[:16])
    p = os.path.join(d, os.path.basename(patched_file))
    if not os.path.exists(p):
        from chipctx import publish_file
        publish_file(p, lambda f: f.write(data))
    return p


def validate_on(session, vcd_path, patched_file, target=None, max_runs=3_000_000, every=64):
    """Replay the patched design on one recording. patched_file: one patched file (for `target`) or
    {design file: patched file}. Returns a per-test verdict dict."""
    from chipctx.spec import Trace
    t0 = time.time()
    pm = _as_map(session, patched_file, target)
    pm = {t: (materialize(p) if os.path.realpath(p) != os.path.realpath(t) else p) for t, p in pm.items()}
    rp = {os.path.realpath(t): p for t, p in pm.items()}
    files = [rp.get(os.path.realpath(f), f) for f in session.files]
    pl = {p: changed_lines(t, p) for t, p in pm.items() if os.path.realpath(p) != os.path.realpath(t)}
    lines = set().union(*pl.values()) if pl else set()
    patched_file = pl
    g = session.graph(files)
    if g.n_errors > session.graph().n_errors:      # new elaboration errors (the original may have its own)
        return dict(verdict="invalid", reason="the patched design does not elaborate: " + (g.errors[0][:300] if g.errors else ""),
                    seconds=round(time.time() - t0, 1))
    e = session.engine(vcd_path, files=files, fresh_vcd=True)
    if not lines:                                  # the recorded design itself: judge the recording
        f = session.checker()(Trace(e))
        r = dict(edges=e.vcd.ncycles, replayed_through=e.vcd.ncycles - 1, reason="identical to the recorded design",
                 seconds=round(time.time() - t0, 1))
        r.update(verdict="fail", failure=f[0].to_json()) if f else r.update(verdict="pass")
        return r
    units, problems = patch_units(session, e, pl)
    if problems:
        return dict(verdict="open", reason=f"{problems[0][0]}: {problems[0][1]}", seconds=round(time.time() - t0, 1))
    if not units:                                  # no unit behaves differently: judge the recording
        f = session.checker()(Trace(e))
        r = dict(edges=e.vcd.ncycles, replayed_through=e.vcd.ncycles - 1, reason="no unit's semantics change",
                 seconds=round(time.time() - t0, 1))
        r.update(verdict="fail", failure=f[0].to_json()) if f else r.update(verdict="pass")
        return r
    n = e.vcd.ncycles
    res, ch = _replay_and_judge(session, e, units, n - 1, max_runs, every)
    if res["verdict"] == "open" and res.get("past_end"):
        past = _replay_past_end(session, files, pl, e, n, max_runs, every)
        if past is not None:
            res = past
    res["seconds"] = round(time.time() - t0, 1)
    return res


def _replay_and_judge(session, e, units, k_end, max_runs, every, full_from=None):
    """replay the patched units over states -1..k_end and apply the spec. Returns (result, change set);
    result["past_end"]: the patched run outlives a recording that ends with $finish"""
    from chipctx.spec import Trace
    spec = session.checker()
    n = e.vcd.ncycles
    found = {}

    def monitor(ch, k):
        f = spec(Trace(e, ch, k_end=k), k, complete=False)
        if f:
            found["f"] = f[0]
            return True
        return False

    e.full_from = full_from
    # from the initial state (before the first edge), so a patch that acts at the very first edge is replayed too
    ch = e.replay({}, k_end, always=units, k_start=-1, max_runs=max_runs, monitor=monitor, monitor_every=every)
    through = e.replayed_through
    finished = e.finished_at is not None and e.horizon is None
    past_end = False
    if finished:
        through = min(through, e.finished_at - 1)      # the patched run is complete: it ends here
    elif full_from is None and through >= n - 1 and _outlives_recording(e, ch, n):
        e.horizon = (n - 1, "the recording ends with $finish, which the patched design no longer executes there")
        through = n - 2
        past_end = True
    res = dict(edges=n, replayed_through=through, patched_units=len(units),
               changed_values=sum(len(v) for v in ch.values()), runs=e.stats["replay_runs"])
    complete = finished or (full_from is None and through >= n - 1)
    if "f" not in found and through is not None and through >= 0:
        # the last monitor call may predate the horizon / budget stop: check exactly what is exact
        f = spec(Trace(e, ch, k_end=through), through, complete=complete)
        if f:
            found["f"] = f[0]
    if "f" in found and found["f"].k <= through:
        res.update(verdict="fail", failure=found["f"].to_json())
    elif complete:
        res.update(verdict="pass")
        if finished:
            res["finished_at"] = e.finished_at
    else:
        h = e.horizon[1] if e.horizon else ""
        why = (h if h.startswith(("cannot", "the recording")) else
               f"the patch changes {h} at edge {e.horizon[0]}, which a non-replayable process reads" if e.horizon
               else "the patched run did not finish within the extended recording" if full_from is not None
               and through >= k_end - 1 else "replay budget exhausted")
        res.update(verdict="open", horizon=e.horizon[0] if e.horizon else through + 1, reason=why)
        if past_end:
            res["past_end"] = True
    return res, ch


def _replay_past_end(session, files, pl, e, n, max_runs, every):
    """The patched run outlives the recording. If the case declares that the testbench's clocks keep
    their period and its other inputs hold after the recording (chipctx/extend.py), and the recording
    agrees, replay on past the end with every unit running there. None if that is not possible (the
    caller keeps OPEN); otherwise the verdict, with the assumption it rests on."""
    from chipctx import extend
    if getattr(session, "after_recording", None) != "hold":
        return None
    n_more = getattr(session, "extend_edges", None) or max(4 * n, 2000)
    path, problems = extend.extended_recording(e, n_more)
    if problems:
        return None
    e2 = session.engine(path, files=files, fresh_vcd=True)
    units, problems = patch_units(session, e2, pl)
    if problems or not units:
        return None
    budget = max_runs + 4 * len(e2.units) * n_more
    res, _ = _replay_and_judge(session, e2, units, e2.vcd.ncycles - 1, budget, every, full_from=n)
    res["edges"] = n
    res["extended_by"] = n_more
    res["assumes"] = (f"after edge {n - 1} (the end of the recording) the testbench's clocks keep their period "
                      f"and its other inputs keep their values")
    return res


def _outlives_recording(e, ch, n):
    """Did the recording end because a replayable process ran $finish at its last edge, while in the
    patched replay that process does not finish there? Then the patched run continues past the end of
    the recording."""
    from chipctx.dyn import Run
    k = n - 2
    if k < 0:
        return False
    for uid, u in e.units.items():
        if not u["seq"] or u.get("rec") or not e.ticks(uid, k + 1):
            continue
        r0 = e.run(uid, k)
        if r0.finished:
            r = Run(e, uid, k, override=dict(ch.get(k, {})))
            if not r.finished:
                return True
    return False


def _validate_case_test(case_path, vcd, patched_file, target, kw):
    """worker: one recorded test, in a fresh process"""
    from chipctx.session import Session
    return validate_on(Session.from_case(case_path), vcd, patched_file, target, **kw)


def validate_patch(session, patched_file, target=None, tests=None, resim=False, stop_on_fail=True, jobs=1, **kw):
    """jobs > 1: after the failing run (which usually decides a wrong patch within seconds), replay the
    other recorded tests in parallel processes (sessions loaded from a case file only)."""
    pm = _as_map(session, patched_file, target)
    patched_file, target = pm, None
    out, t0 = dict(patch=", ".join(os.path.basename(p) for p in pm.values()), tests={}), time.time()
    todo = list(tests or session.all_tests())
    if jobs > 1 and len(todo) > 2 and getattr(session, "case_path", None) and not session.engine_hooks:
        name, vcd = todo[0]
        r = validate_on(session, vcd, patched_file, target, **kw)
        out["tests"][name] = r
        if not (r["verdict"] in ("fail", "invalid") and stop_on_fail):
            import concurrent.futures as cf, multiprocessing as mp
            pf = {t: materialize(p) for t, p in pm.items()}
            with cf.ProcessPoolExecutor(min(jobs, len(todo) - 1), mp_context=mp.get_context("spawn")) as ex:
                futs = {n: ex.submit(_validate_case_test, session.case_path, v, pf, target, kw) for n, v in todo[1:]}
                for n, _ in todo[1:]:
                    out["tests"][n] = futs[n].result()
        todo = []
    for name, vcd in todo:
        r = validate_on(session, vcd, patched_file, target, **kw)
        out["tests"][name] = r
        if r["verdict"] in ("fail", "invalid") and stop_on_fail:
            break
    vs = [r["verdict"] for r in out["tests"].values()]
    out["verdict"] = ("INVALID" if "invalid" in vs else "REJECTED" if "fail" in vs else
                      "CERTIFIED" if all(v == "pass" for v in vs) else "OPEN")
    if out["verdict"] == "OPEN" and resim and session.resim:
        out["resim"] = resimulate(session, pm)
        out["verdict"] = "REJECTED (resim)" if not out["resim"]["ok"] else "CERTIFIED (resim)"
    out["seconds"] = round(time.time() - t0, 1)
    return out


def resimulate(session, patched_file, target=None):
    """Escalation: rebuild with the patch and re-run every test, then apply the same spec to the new
    recordings. Slow (a full build), but decides what replay leaves open."""
    from chipctx.session import Session
    from chipctx.spec import Trace
    t0 = time.time()
    r = session.resim
    d = tempfile.mkdtemp(prefix="chipctx_resim_")
    pm = {os.path.realpath(t): materialize(p) for t, p in _as_map(session, patched_file, target).items()}
    fl = os.path.join(d, "files.f")
    open(fl, "w").write("\n".join(pm.get(os.path.realpath(f), f) for f in session.files) + "\n")
    out = os.path.join(d, "out")
    subprocess.run(r["build"].format(filelist=fl, outdir=out), shell=True, cwd=session.base, capture_output=True)
    res = dict(tests={})
    ok = True
    for t in r.get("tests", [{"name": "sim", "args": ""}]):
        if t["name"] != "sim":
            subprocess.run(r["run"].format(outdir=out, name=t["name"], args=t.get("args", "")), shell=True,
                           cwd=session.base, capture_output=True)
        vcd = r.get("vcd", "{outdir}/{name}.vcd").format(outdir=out, name=t["name"])
        if not os.path.exists(vcd):
            res["tests"][t["name"]] = "no waveform (build or run failed)"; ok = False; continue
        s2 = Session(session.files, session.top, vcd, dut=session.dut, vcd_prefix=session.vcd_prefix,
                     defines=session.defines, incdirs=session.incdirs, params=session.params,
                     checker=session.checker(), base=session.base)
        s2._graphs = session._graphs
        f = s2.checker()(Trace(s2.engine(vcd, fresh_vcd=True)))
        res["tests"][t["name"]] = f[0].to_json() if f else "pass"
        ok = ok and not f
    res.update(ok=ok, seconds=round(time.time() - t0, 1), dir=d)
    return res


def main():
    from chipctx.session import Session
    a = [x for x in sys.argv[1:] if not x.startswith("--")]
    s = Session.from_case(a[0])
    print(json.dumps(validate_patch(s, a[1], resim="--resim" in sys.argv, jobs=os.cpu_count() or 1), indent=1, default=str))


if __name__ == "__main__":
    main()
