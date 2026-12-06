"""Small VCD reader with cycle semantics.

S(k) = settled values after rising clock edge k and before edge k+1. Then for a flop
q <= f(...), q in S(k+1) = f(S(k)); for combinational x = g(...), x in S(k) = g(S(k)).
Names are hierarchical paths with the top scope 'TOP.' stripped, so they match slang's
hierarchicalPath for an elaboration whose top is the simulated top module.
"""
import bisect, os

try:
    from chipctx import _native
except ImportError:                       # no compiler at install time: pure Python
    _native = None


def native_enabled():
    return _native is not None and os.environ.get("CHIPCTX_NATIVE", "1") != "0"


_CACHE, _CACHE_SIZE = {}, 4


def _parsed(path):
    """the native parse of `path`, reused while the file is unchanged (a patch validation reads the
    same recording again for every candidate)"""
    st = os.stat(path)
    key = (os.path.realpath(path), st.st_mtime_ns, st.st_size)
    hit = _CACHE.pop(key, None)
    if hit is None:
        w = _native.Wave(path)
        code_of = {}
        for name, code in w.names():
            code_of.setdefault(name, code)
        hit = (w, code_of, dict(w.widths()))
    _CACHE[key] = hit                             # most recent last
    while len(_CACHE) > _CACHE_SIZE:
        del _CACHE[next(iter(_CACHE))]
    return hit


class VCD:
    def __init__(self, path, clock="ibex_simple_system.IO_CLK"):
        self.path = path
        self.early = set()
        self.edge_of = {}
        self._w = None
        if native_enabled():
            # native store (chipctx/native/wave.cc): same answers, a fraction of the time and memory
            w, code_of, width = _parsed(path)
            self._w = w.copy()                    # its own timeline (set_clocks); the changes are copied, not re-parsed
            self.code_of, self.width = dict(code_of), dict(width)
            self.times = self.vals = None
            self.set_clocks([clock] if clock in self.code_of else [])
            return
        self.code_of, self.width = {}, {}
        times, vals = {}, {}
        scope = []
        t = 0
        with open(path) as f:
            for line in f:
                if line.startswith("$enddefinitions"):
                    break
                tok = line.split()
                if not tok:
                    continue
                if tok[0] == "$scope":
                    scope.append(tok[2])
                elif tok[0] == "$upscope":
                    scope.pop()
                elif tok[0] == "$var":
                    w, code, name = int(tok[2]), tok[3], tok[4]
                    full = ".".join(scope[1:] + [name]) if scope and scope[0] == "TOP" else ".".join(scope + [name])
                    self.code_of.setdefault(full, code)
                    self.width[code] = w
                    times.setdefault(code, []); vals.setdefault(code, [])
            for line in f:
                c = line[:1]
                if c == "#":
                    t = int(line[1:]); continue
                line = line.rstrip("\n")
                if not line or c == "$":
                    continue
                if c in "bBrR":
                    v, code = line[1:].split()
                else:
                    v, code = line[0], line[1:]
                if code in times:
                    times[code].append(t); vals[code].append(v)
        self.times, self.vals = times, vals
        self.early = set()
        self.edge_of = {}
        self.set_clocks([clock] if clock in self.code_of else [])

    def rising(self, name):
        cc = self.code_of[name]
        if self._w is not None:
            return self._w.rising(cc)
        t, v = self.times[cc], self.vals[cc]
        return [tt for tt, x, px in zip(t, v, ["0"] + v[:-1]) if x == "1" and px != "1"]

    def set_clocks(self, names):
        """Multi-clock timeline: state index k = after the k-th rising edge of ANY clock in
        `names` (simultaneous edges merge). edge_of[clock] = indices where that clock rose."""
        names = [n for n in names if n in self.code_of]
        per = {}                                   # per waveform (aliases of one clock net share it)
        for n in names:
            c = self.code_of[n]
            if c not in per:
                per[c] = self.rising(n)
        self.edges = sorted(set(t for ts in per.values() for t in ts))
        idx = {t: i for i, t in enumerate(self.edges)}
        self.edge_of = {}
        for c, ts in per.items():
            self.edge_of[c] = {idx[t] for t in ts}
        self.clocks = names
        self.ncycles = len(self.edges)
        if self._w is not None:
            self._w.set_edges(self.edges)

    def ticks(self, clock_name, k):
        """did `clock_name` rise at edge k? (True when unknown: single-clock assumption)"""
        code = self.code_of.get(clock_name)
        if code is None or code not in self.edge_of:
            return True
        return k in self.edge_of[code]

    def alias(self, vprefix, gprefix):
        """make names under `vprefix` (e.g. the DUT instance in the testbench, tb.dut) also
        reachable as `gprefix` (the elaborated top's name)."""
        for name, code in list(self.code_of.items()):
            if name == vprefix or name.startswith(vprefix + "."):
                self.code_of.setdefault(gprefix + name[len(vprefix):], code)

    def has(self, name):
        return name in self.code_of

    def raw(self, name, k):
        """bit string (MSB first, full width, 0/1/x/z) of `name` in cycle k, or None."""
        code = self.code_of.get(name)
        if code is None:
            return None
        if self._w is not None:
            return self._w.raw(code, k, code in self.early)
        if k < -1:
            return "x" * self.width[code]
        # k = -1: the initial state, before the first edge (the simulator's time-0 values)
        tlim = self.edges[k + 1] if k + 1 < self.ncycles else float("inf")
        ts = self.times[code]
        # testbench inputs that change exactly at an edge's timestamp are seen by that edge
        i = (bisect.bisect_right(ts, tlim) if code in self.early else bisect.bisect_left(ts, tlim)) - 1
        if i < 0:
            return "x" * self.width[code]
        v = self.vals[code][i].lower()
        w = self.width[code]
        if len(v) < w:
            v = (v[0] if v[0] in "xz" else "0") * (w - len(v)) + v
        return v[-w:]

    def at_edge(self, name, k):
        """bit string of `name` at the timestamp of edge k itself, after the changes at that instant
        (what a process triggered by that edge sees for a clock), or None."""
        code = self.code_of.get(name)
        if code is None or not (0 <= k < self.ncycles):
            return None
        if self._w is not None:
            return self._w.at_edge(code, k)
        ts = self.times[code]
        i = bisect.bisect_right(ts, self.edges[k]) - 1
        if i < 0:
            return None
        v = self.vals[code][i].lower()
        w = self.width[code]
        if len(v) < w:
            v = (v[0] if v[0] in "xz" else "0") * (w - len(v)) + v
        return v[-w:]

    def int(self, name, k):
        v = self.raw(name, k)
        if v is None or any(ch in "xz" for ch in v):
            return None
        return int(v, 2)
