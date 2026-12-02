"""Which units of a patched design behave differently from the recorded design, for any kind of patch.

A unit's *semantic signature* is its source text, its instance path, and the elaboration context it
depends on: the values of the parameters it reads, the types of the signals it reads and writes,
and the source of every function it calls (transitively). A unit of the patched design whose
signature does not occur (as often) in the original design must be re-executed by replay; every other
unit is identical in text and context, hence in behaviour. This covers statement edits, new or
removed processes and continuous assignments, parameter and localparam changes, generate
conditions, declaration (width / sign / type) changes, port changes and function bodies, and it is
robust to lines moving.

Units of the original design whose signature disappears are *removed*. A signal they drove that no
unit of the patched design drives, but that something reads, makes replay undecidable (OPEN).
"""
import collections
from pyslang import ast

SK = ast.SymbolKind


def _text(x):
    try:
        return str(x.syntax) if x.syntax is not None else ""
    except Exception:
        return ""


def _unit_text(t):
    kind = t[0]
    if kind in ("proc", "assign"):
        return _text(t[1])
    if kind == "netinit":
        try:
            return _text(t[1]) + "|" + str(t[1].type)
        except Exception:
            return _text(t[1])
    if kind == "port":
        try:
            return f"{t[1]}|{t[2].name}|{t[2].type}|{_text(t[3])}"
        except Exception:
            return f"{t[1]}|{_text(t[3])}"
    return repr(t)


def _ctx(g, key, fn_seen):
    if key.startswith("inst:"):
        return None
    if key.startswith("fn:"):
        out = [("fn", g.fn_text.get(key, key))]
        if key not in fn_seen:
            fn_seen.add(key)
            for d in g.drivers_of.get(key, ()):
                for x in g.drivers[d].deps:
                    if x.startswith("fn:"):
                        out += _ctx(g, x, fn_seen) or []
        return out
    s = g.symbols.get(key)
    if s is None:
        return [(key,)]
    try:
        if s.kind in (SK.Parameter, SK.EnumValue):
            return [(key, str(s.value))]
        return [(key, str(s.type))]
    except Exception:
        return [(key,)]


def signatures(engine):
    """uid -> hashable semantic signature, for every replayable unit"""
    g = engine.g
    out = {}
    for uid, u in engine.units.items():
        if u.get("rec"):
            continue
        ctx = set()
        for d in u["drv"]:
            dr = g.drivers[d]
            for key in dr.deps | dr.lhs:
                for c in (_ctx(g, key, set()) or []):
                    ctx.add(c)
        out[uid] = (u["t"][0], u["inst"], _unit_text(u["t"]), tuple(sorted(ctx, key=repr)))
    return out


def diff(orig_engine, patched_engine, orig_sigs=None):
    """(units of the patched engine to re-execute, [(key, why)] that make replay undecidable)"""
    s0 = orig_sigs if orig_sigs is not None else signatures(orig_engine)
    s1 = signatures(patched_engine)
    c0, c1 = collections.Counter(s0.values()), collections.Counter(s1.values())
    changed = {uid for uid, sg in s1.items() if c1[sg] > c0.get(sg, 0)}
    removed_sigs = {sg for sg in c0 if c0[sg] > c1.get(sg, 0)}
    problems = []
    if removed_sigs:
        for uid, sg in s0.items():
            if sg not in removed_sigs:
                continue
            for key in orig_engine._wr_keys(uid):
                if not patched_engine.writer_units(key) and patched_engine.readers_of(key):
                    problems.append((key, "the patch removes its only driver"))
    return changed, problems
