"""Cycle-bounded backward cone-of-influence slicing and context rendering.

cone(targets, k): every driver that can influence `targets` within k clock
cycles. Distance is lexicographic (cycles, hops): crossing a clocked driver
costs one cycle, everything else costs one hop. The BFS visits drivers in
increasing causal distance from the symptom, which is also the order the
context is rendered in ("causal-distance ordering").
"""
from __future__ import annotations
import heapq, collections, functools, math
import json, os, subprocess

_TOK = os.path.join(os.path.dirname(__file__), "..", "tok", "count.mjs")
_cache = {}


def ntok_many(strs):
    """Exact o200k_base token counts (offline, via gpt-tokenizer in node)."""
    todo = [s for s in set(strs) if s not in _cache]
    for i in range(0, len(todo), 20000):
        chunk = todo[i:i + 20000]
        r = subprocess.run(["node", _TOK], input=json.dumps(chunk), capture_output=True, text=True, check=True)
        _cache.update(zip(chunk, json.loads(r.stdout)))
    return [_cache[s] for s in strs]


def ntok(s: str) -> int:
    return ntok_many([s])[0]


@functools.lru_cache(maxsize=None)
def file_lines(path):
    try:
        return open(path, errors="ignore").read().split("\n")
    except OSError:
        return []


@functools.lru_cache(maxsize=None)
def file_tokens(path):
    return ntok("\n".join(file_lines(path)))


@functools.lru_cache(maxsize=None)
def _file_line_tokens(path):
    src = file_lines(path)
    return ntok_many([f"{i+1:5d}| {x}\n" for i, x in enumerate(src)])


def line_tokens(path, l):
    t = _file_line_tokens(path)
    return t[l - 1] if 0 < l <= len(t) else 0


def driver_cost(g, did):
    d = g.drivers[did]
    return max(1, sum(line_tokens(f, l) for f, l in d.lines))


class Cone:
    """mode: 'bfs'    priority (cycles, hops)
             'hops'   priority hops (cycles only bound the search)
             'tokens' priority = tokens needed to show the causal chain to here (Dijkstra)
             'fanin'  priority = sum log2(1+|deps|) along the chain (narrow paths first)"""
    def __init__(self, g, targets, k, mode="bfs"):
        self.g, self.targets, self.k, self.mode = g, set(targets), k, mode
        self.node_dist = {}       # node -> (cycles, hops)
        self.driver_dist = {}     # driver id -> (cycles, hops)
        self.order = []           # driver ids in visit order
        self.frontier = set()     # nodes whose drivers were cut by the cycle bound
        self.parent = {}          # node -> driver id through which it was first reached
        self._run()

    def _prio(self, prio, did, d):
        m = self.mode
        if m == "dataflow":
            return prio            # handled per-edge in _run
        if m == "hops":
            return prio + 1
        if m == "tokens":
            return prio + driver_cost(self.g, did)
        if m == "fanin":
            return prio + math.log2(2 + len(d.deps))
        raise ValueError(m)

    def _run(self):
        """Membership: cycle-bounded 0-1 BFS (sound). Order: by self.mode inside that set."""
        g, k = self.g, self.k
        pq = [((0, 0), t, -1) for t in self.targets]
        heapq.heapify(pq)
        while pq:
            (c, h), n, via = heapq.heappop(pq)
            if n in self.node_dist:
                continue
            self.node_dist[n] = (c, h)
            if via >= 0:
                self.parent[n] = via
            for did in g.drivers_of.get(n, ()):
                if did in self.driver_dist:
                    continue
                d = g.drivers[did]
                self.driver_dist[did] = (c, h)
                self.order.append(did)
                nc = c + (1 if d.seq else 0)
                for dep in d.deps:
                    if dep in self.node_dist:
                        continue
                    if nc > k:
                        self.frontier.add(dep)
                    else:
                        heapq.heappush(pq, ((nc, h + 1), dep, did))
        self.frontier -= set(self.node_dist)
        if self.mode == "bfs":
            return
        members, nodes = set(self.driver_dist), set(self.node_dist)
        order, seen_n, seen_d = [], set(), set()
        self.ctrl = {}            # driver -> control edges on its best path (dataflow mode)
        pq = [((0, 0, 0) if self.mode == "dataflow" else 0.0, t) for t in self.targets]
        while pq:
            pr, n = heapq.heappop(pq)
            if n in seen_n:
                continue
            seen_n.add(n)
            for did in g.drivers_of.get(n, ()):
                if did not in members or did in seen_d:
                    continue
                seen_d.add(did); order.append(did)
                d = g.drivers[did]
                if self.mode == "dataflow":
                    self.ctrl[did] = pr[0]
                    for dep in d.deps:
                        if dep in nodes and dep not in seen_n:
                            c_edge = 1 if (dep in d.cdeps or (d.seq and dep in d.lhs)) else 0
                            heapq.heappush(pq, ((pr[0] + c_edge, pr[1] + (1 if d.seq else 0), pr[2] + 1), dep))
                    continue
                np_ = self._prio(pr, did, d)
                for dep in d.deps:
                    if dep in nodes and dep not in seen_n:
                        heapq.heappush(pq, (np_, dep))
        assert set(order) == members, "ordering lost drivers"
        self.order = order

    def path_to(self, did):
        """Driver chain from a target down to driver `did` (target first)."""
        chain, seen = [did], {did}
        d = self.g.drivers[did]
        while True:
            n = next((x for x in d.lhs if x in self.node_dist), None)
            if n is None or n in self.targets or n not in self.parent:
                break
            pid = self.parent[n]
            if pid in seen:
                break
            chain.append(pid); seen.add(pid); d = self.g.drivers[pid]
        return chain[::-1]

    @property
    def drivers(self):
        return set(self.driver_dist)

    def lines(self, upto=None):
        """{file: set(lines)} for drivers (optionally only the first `upto` in order)."""
        ids = self.order if upto is None else self.order[:upto]
        out = collections.defaultdict(set)
        for did in ids:
            for f, l in self.g.drivers[did].lines:
                out[f].add(l)
        shown = self.node_dist if upto is None else set().union(*(self.g.drivers[d].lhs for d in ids)) if ids else set()
        for n in shown:
            info = self.g.nodes.get(n)
            if info and info.decl:
                out[info.decl[0]].add(info.decl[1])
        return out


def render_lines(fl: dict, gap=2, root=None):
    """Render {file: lines} as numbered excerpts with elisions."""
    parts = []
    for f in sorted(fl):
        src = file_lines(f)
        ls = sorted(l for l in fl[f] if 1 <= l <= len(src))
        if not ls:
            continue
        name = f if root is None else f.replace(root, "").lstrip("/")
        parts.append(f"== {name}")
        prev = None
        for l in ls:
            if prev is not None and l - prev > gap + 1:
                parts.append("   ...")
            elif prev is not None and l - prev > 1:
                for m in range(prev + 1, l):
                    parts.append(f"{m:5d}| {src[m-1]}")
            parts.append(f"{l:5d}| {src[l-1]}")
            prev = l
    return "\n".join(parts)


def render_context(g, cone: Cone, root=None, max_interfaces=40):
    """Provenance-tagged context: AST_EXACT interfaces + AST_EXACT source slice."""
    out = []
    out.append(f"# chipctx slice  targets={sorted(cone.targets)}  cycle_bound={cone.k}")
    out.append(f"# {len(cone.drivers)} drivers, {len(cone.node_dist)} nodes, frontier={len(cone.frontier)}")
    insts = collections.Counter(g.drivers[d].inst for d in cone.drivers)
    out.append("## [AST_EXACT] instances touched by the slice (path : module)")
    for p, n in sorted(insts.items())[:max_interfaces]:
        mod = g.instances.get(p, {}).get("module", "?")
        out.append(f"  {p} : {mod}  ({n} drivers)")
    if cone.frontier:
        out.append("## [AST_EXACT] frontier (drivers beyond cycle bound; call expand(node) to see them)")
        for n in sorted(cone.frontier)[:200]:
            info = g.nodes.get(n)
            out.append(f"  {n} : {info.type_str if info else ''}")
    out.append("## [AST_EXACT] source slice")
    out.append(render_lines(cone.lines(), root=root))
    return "\n".join(out)


def ordered_tokens_until(g, cone: Cone, hit_drivers: set):
    """Tokens of the rendered slice (statement lines + declarations of written
    nodes + one elision marker per new excerpt), in causal order, until the
    first driver in hit_drivers is shown. None if never hit."""
    seen = set()
    tok = 0
    for i, did in enumerate(cone.order):
        d = g.drivers[did]
        new = set(d.lines)
        for n in d.lhs:
            info = g.nodes.get(n)
            if info and info.decl:
                new.add(info.decl)
        new -= seen
        for f, l in new:
            tok += line_tokens(f, l)
            if (f, l - 1) not in seen:
                tok += 2            # "   ..." elision marker
        seen |= new
        if did in hit_drivers:
            return tok, i + 1
    return None, None


def forward_cycles(g, sources: set, limit=64):
    """Forward reachability from source nodes: node -> min cycles (0-1 BFS)."""
    dist = {}
    pq = [(0, s) for s in sources]
    heapq.heapify(pq)
    while pq:
        c, n = heapq.heappop(pq)
        if n in dist or c > limit:
            continue
        dist[n] = c
        for did in g.readers_of.get(n, ()):
            d = g.drivers[did]
            nc = c + (1 if d.seq else 0)
            for m in d.lhs:
                if m not in dist:
                    heapq.heappush(pq, (nc, m))
    return dist


def learned_order(g, cone, prior_path, k):
    """Reorder a sound cone by p/cost^a using a saved logistic prior (see rank.py)."""
    import numpy as np
    from chipctx.slice import Cone as _C
    P = np.load(prior_path, allow_pickle=False)
    kinds = ["assign", "comb", "ff", "port", "param", "fn", "inst", "latch"]
    mods = list(P["modules"])
    df = _C(g, list(cone.targets), k, mode="dataflow")
    rows, order = [], cone.order
    n = len(order)
    for r, did in enumerate(order):
        d = g.drivers[did]
        ls = set(d.lines) | {g.nodes[x].decl for x in d.lhs if x in g.nodes and g.nodes[x].decl}
        cost = sum(line_tokens(f, l) for f, l in ls)
        c, h = cone.driver_dist[did]
        ct = df.ctrl.get(did, 9)
        m = g.instances.get(d.inst, {}).get("module") or ("fn:" + d.inst.split("::")[0].split(".")[-1] if d.kind == "fn" else "?")
        row = [c, math.log1p(h), math.log1p(cost), math.log1p(len(d.deps)), math.log1p(len(d.lhs)),
               math.log1p(len(d.lines)), float(d.seq), float(d.dead), r / max(1, n), ct, float(ct == 0)]
        row += [float(d.kind == kk) for kk in kinds] + [float(m == mm) for mm in mods]
        rows.append((row, cost))
    X = np.array([r for r, _ in rows], np.float32); cost = np.array([c for _, c in rows], np.float32)
    z = ((X - P["mu"]) / P["sd"]) @ P["coef"] + P["intercept"][0]
    p = 1 / (1 + np.exp(-z))
    score = p / np.maximum(cost, 1.0) ** float(P["cost_pow"])
    return [order[i] for i in np.argsort(-score, kind="stable")]
