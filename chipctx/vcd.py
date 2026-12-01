"""Small VCD reader with cycle semantics.

S(k) = settled values after rising clock edge k and before edge k+1. Then for a flop
q <= f(...), q in S(k+1) = f(S(k)); for combinational x = g(...), x in S(k) = g(S(k)).
Names are hierarchical paths with the top scope 'TOP.' stripped, so they match slang's
hierarchicalPath for an elaboration whose top is the simulated top module.
"""
import bisect


class VCD:
    def __init__(self, path, clock="ibex_simple_system.IO_CLK"):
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
        t, v = self.times[cc], self.vals[cc]
        return [tt for tt, x, px in zip(t, v, ["0"] + v[:-1]) if x == "1" and px != "1"]

    def set_clocks(self, names):
        """Multi-clock timeline: state index k = after the k-th rising edge of ANY clock in
        `names` (simultaneous edges merge). edge_of[clock] = indices where that clock rose."""
        names = [n for n in names if n in self.code_of]
        per = {n: self.rising(n) for n in names}
        self.edges = sorted(set(t for ts in per.values() for t in ts))
        idx = {t: i for i, t in enumerate(self.edges)}
        self.edge_of = {}
        for n, ts in per.items():
            self.edge_of[self.code_of[n]] = {idx[t] for t in ts}
        self.clocks = names
        self.ncycles = len(self.edges)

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
