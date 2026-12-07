"""One debugging session: the design, its recorded runs and what "correct" means.

Everything that used to be set up by hand in every tool (elaboration, VCD aliasing, the multi-clock
timeline, early testbench inputs, the symptom) lives here, so the MCP server, the CLIs, patch
validation and repair search all see the same thing.

Case file (JSON; relative paths resolve against the case file, see chipctx/reference.py):
  filelist, top                 design sources and the elaborated top. With the testbench as top
                                (testbench-in-the-loop replay), set "dut" to the DUT instance path.
  dut                           DUT instance path (default: top)
  vcd_prefix                    VCD scope of the elaborated top (default "tb.dut"; ignored when the
                                testbench itself is the top)
  failing_vcd                   the failing run
  checker                       "path/to/spec.py:function[:arg=value,...]" -> a spec (chipctx/spec.py) built
                                by calling the function; the symptom is its first failure
  golden_vcd                    alternatively (or additionally): a reference run; the spec is then
                                "every DUT output equals it" (the old behaviour)
  tests                         [{"name", "vcd"}] more recordings of the same design (other seeds and
                                tests): patch validation replays the candidate on every one
  defines, incdirs, params      elaboration options
  after_recording               "hold": after the recording ends, the testbench's clocks keep their period
                                and its other inputs keep their values (a closed system after reset). A fix
                                whose run outlives a failing run that stopped early is then replayed past
                                the end instead of left OPEN (chipctx/extend.py); "extend_edges" bounds it
  partial_recordings            true when the recordings hold only state, inputs and clocks: every
                                combinational signal is rebuilt once (chipctx/sparse.py) before use
  resim                         optional {"build": "cmd {filelist} {outdir}", "run": "cmd {outdir} {name} [args]",
                                "tests": [{"name", "args"}], "vcd": "{outdir}/{name}.vcd"}: full re-simulation for
                                verdicts replay cannot decide
"""
import importlib.util, json, os, sys
from chipctx.reference import load_case, read_filelist


def load_checker(spec, base):
    """'file.py:func[:k=v,...]' or 'module:func' -> checker object."""
    parts = spec.split(":")
    target, fn = parts[0], parts[1]
    kw = {}
    for a in parts[2:]:
        k, v = a.split("=", 1)
        kw[k] = int(v) if v.isdigit() else v
    if target.endswith(".py"):
        p = target if os.path.isabs(target) else os.path.join(base, target)
        name = "chipctx_spec_" + os.path.splitext(os.path.basename(p))[0]
        if name in sys.modules:
            mod = sys.modules[name]
        else:
            sp = importlib.util.spec_from_file_location(name, p)
            mod = importlib.util.module_from_spec(sp)
            sys.path.insert(0, os.path.dirname(p))
            sp.loader.exec_module(mod)
            sys.modules[name] = mod
    else:
        mod = importlib.import_module(target)
    return getattr(mod, fn)(**kw)


class Session:
    def __init__(self, files, top, failing_vcd, dut=None, vcd_prefix="tb.dut", defines=(), incdirs=(), params=None,
                 checker=None, golden_vcd=None, tests=(), resim=None, window=400, base="."):
        self.files, self.top, self.dut = list(files), top, dut or top
        self.vcd_prefix = vcd_prefix
        self.defines, self.incdirs, self.params = list(defines), list(incdirs), dict(params or {})
        self.failing_vcd, self.golden_vcd = failing_vcd, golden_vcd
        self.tests = [dict(t) for t in tests]
        self.resim, self.window, self.base = resim, window, base
        self._checker = checker
        self._graphs, self._vcds = {}, {}
        self.engine_hooks = []          # f(engine): e.g. memory images loaded before time 0
        self.after_recording = None     # "hold": past the recording, clocks keep their period and inputs hold
        self.extend_edges = None        # how far to replay past the recording (default: max(4 x length, 2000))

    @classmethod
    def from_case(cls, path):
        c = load_case(path)
        base = os.path.dirname(os.path.abspath(path))
        res = lambda p: p if p is None or os.path.isabs(p) else os.path.normpath(os.path.join(base, p))
        tests = [dict(t, vcd=res(os.path.expandvars(t["vcd"]))) for t in c.get("tests", [])]
        s = cls(read_filelist(c["filelist"]), c["top"], c["failing_vcd"], dut=c.get("dut"),
                vcd_prefix=c.get("vcd_prefix", "tb.dut"), defines=c.get("defines", []),
                incdirs=[res(i) for i in c.get("incdirs", [])], params=c.get("params"),
                golden_vcd=c.get("golden_vcd"), tests=tests, resim=c.get("resim"), base=base)
        s.case = c
        s.case_path = os.path.abspath(path)
        if c.get("checker"):
            s._checker = load_checker(c["checker"], base)
        if c.get("reference_filelist"):
            s.reference_files = read_filelist(c["reference_filelist"])
        s.after_recording = c.get("after_recording")
        s.extend_edges = c.get("extend_edges")
        if c.get("partial_recordings"):
            s.expand_partial()
        return s

    def expand_partial(self):
        """The recordings hold only state, inputs and clocks (chipctx/sparse.py): rebuild every
        combinational signal once, into <name>.expanded.vcd next to each (reused while newer than its
        source), and use those from now on."""
        from chipctx import native, sparse
        out = {}
        for _, path in self.all_tests():
            dst = path[:-4] + ".expanded.vcd"
            if not (os.path.exists(dst) and os.path.getmtime(dst) >= os.path.getmtime(path)):
                e = self.engine(path, fresh_vcd=True)
                if not native.available(e):
                    raise RuntimeError("partial recordings need the native core (python3 setup.py build_ext --inplace)")
                sparse.expand(e, dst)
            out[path] = dst
        self.failing_vcd = out[self.failing_vcd]
        self.tests = [dict(t, vcd=out.get(t["vcd"], t["vcd"])) for t in self.tests]
        self._vcds.clear()
        self.__dict__.pop("_orig_e", None)

    # --- design and recordings -------------------------------------------------------------
    def graph(self, files=None):
        """Elaborated graph of the design, or of a variant with some files replaced (a patch). Variants
        are cached by content: the same path may hold different candidate patches over time."""
        import hashlib
        from chipctx.graph import build_graph
        fl = list(files or self.files)
        orig = set(self.files)
        key = tuple(f if f in orig else (f, hashlib.sha1(open(f, "rb").read()).hexdigest()) for f in fl)
        if key not in self._graphs:
            if len(self._graphs) > 8:                  # patched variants: keep memory bounded
                for k in [k for k in self._graphs if any(isinstance(x, tuple) for x in k)][:4]:
                    del self._graphs[k]
            self._graphs[key] = build_graph(self.top, fl, self.incdirs, self.defines, self.params,
                                            field_sensitive=False)
        return self._graphs[key]

    def vcd(self, path):
        from chipctx.vcd import VCD
        if path not in self._vcds:
            self._vcds[path] = self._prep(VCD(path, clock=None))
        return self._vcds[path]

    def _prep(self, v):
        # the waveform's scope for the elaborated top: alias only when the top's name is absent
        # (DUT elaborated alone, recorded inside a testbench); a testbench top needs nothing
        top = self.top + "."
        if self.vcd_prefix and not any(n.startswith(top) for n in v.code_of):
            v.alias(self.vcd_prefix, self.top)
        return v

    def engine(self, vcd_path=None, files=None, others=(), fresh_vcd=False, **kw):
        """A configured Engine on one recording (default: the failing run)."""
        from chipctx.dyn import Engine
        from chipctx.vcd import VCD
        g = self.graph(files)
        path = vcd_path or self.failing_vcd
        if fresh_vcd:
            v = self._prep(VCD(path, clock=None))
        else:
            v = self.vcd(path)
        kw.setdefault("cycle_window", self.window)
        e = Engine(g, v, **kw)
        e.dut_path = self.dut
        v.set_clocks(e.clocks())
        for o in others:
            o.set_clocks(e.clocks())
        e.mark_inputs_early(others=list(others))
        obs = getattr(self._checker, "observes", None)
        if obs:
            e.spec_keys = set(obs)                    # what the spec reads: everything else may be a sink
        e.refresh_relevance()
        for h in self.engine_hooks:
            h(e)
        return e

    # --- what "correct" means ----------------------------------------------------------------
    def original_engine(self):
        """an engine on the unpatched design (for structural diffs of patches)"""
        if getattr(self, "_orig_e", None) is None:
            self._orig_e = self.engine(fresh_vcd=True)
        return self._orig_e

    def original_signatures(self):
        if getattr(self, "_orig_sigs", None) is None:
            from chipctx import structdiff
            self._orig_sigs = structdiff.signatures(self.original_engine())
        return self._orig_sigs

    def checker(self):
        if self._checker is not None:
            return self._checker
        if self.golden_vcd:
            from chipctx.spec import GoldenDiff
            g = self.graph()
            outs = [k2 for _, d, k2 in g.instances[self.dut]["ports"] if d == "Out" and k2]
            ref = self.vcd(self.golden_vcd)
            e = self.engine()                       # aligns the reference's clocks / early inputs
            ref.set_clocks(e.clocks())
            for _, d, k2 in g.instances[self.dut]["ports"]:
                if d == "In" and k2 in ref.code_of and e.vcd.code_of.get(k2) in e.vcd.early:
                    ref.early.add(ref.code_of[k2])
            self._checker = GoldenDiff(ref, outs)
            return self._checker
        raise ValueError("the case has neither a checker nor a golden_vcd: nothing says what correct is")

    def symptom(self, engine=None):
        """First failure of the spec on the failing run: chipctx.spec.Failure, or None if it passes."""
        from chipctx.spec import Trace
        e = engine or self.engine()
        f = self.checker()(Trace(e))
        return f[0] if f else None

    def all_tests(self):
        """[(name, vcd path)]: the failing run first, then the other recordings."""
        out = [("failing", self.failing_vcd)]
        out += [(t.get("name", os.path.basename(t["vcd"])), t["vcd"]) for t in self.tests
                if os.path.realpath(t["vcd"]) != os.path.realpath(self.failing_vcd)]
        return out
