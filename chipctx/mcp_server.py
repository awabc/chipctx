"""chipctx MCP server (stdio, JSON-RPC 2.0, no dependencies): lets an LLM agent debug a failing
simulation through the replay engine instead of reading the whole design.

A case file (chipctx/session.py) names the design, the failing run, the other recorded tests and
what "correct" means: the testbench's own checker (no reference needed) or a golden run.

Tools
  chipctx_symptom(case)                    what failed first: edge, message, wrong signals and their expected values
  chipctx_explain(case, budget)            counterfactual explanation of that failure
  chipctx_why(case, signal, edge, expect?) one causal step: the executed statement that produced
                                           `signal` at `edge`, its input values, and (with `expect`)
                                           which single input change would produce the expected value
  chipctx_value(case, signal, edge)        a value from the recorded run (incl. untraced/recomputed)
  chipctx_validate_patch(case, patched_file)
                                           replay the patched design on every recorded test with the testbench in
                                           the loop and check the spec: REJECTED / CERTIFIED (both sound) or OPEN
                                           beyond a horizon. Seconds to refute; no rebuild.

Signals are given relative to the DUT instance (e.g. rx_axis_tdata, u_core.pc_q) or as full paths.
Register with Claude Code:  claude mcp add chipctx -- python3 -m chipctx.mcp_server
"""
import json, os, sys, traceback
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))

_cache = {}


def _load(case_path):
    case_path = os.path.abspath(case_path)
    if case_path in _cache:
        return _cache[case_path]
    from chipctx.session import Session
    s = Session.from_case(case_path)
    e = s.engine(order="surprise")
    sym = s.symptom(e)
    st = dict(s=s, e=e, sym=sym)
    _cache[case_path] = st
    return st


def _key(st, sig):
    s = st["s"]
    for p in (s.dut, s.top):
        if sig == p or sig.startswith(p + "."):
            return sig
    return f"{s.dut}.{sig}"


def _short(st, key):
    d = st["s"].dut + "."
    return key[len(d):] if key.startswith(d) else key


def tool_symptom(case):
    st = _load(case)
    if st["sym"] is None:
        return "The spec passes on the failing run: nothing to explain."
    return json.dumps(dict(st["sym"].to_json(), signals=[_short(st, x) for x in st["sym"].to_json()["signals"]]), indent=1)


def tool_explain(case, budget=2000):
    from chipctx.slice import ntok
    st = _load(case)
    sym = st["sym"]
    if sym is None:
        return "The spec passes on the failing run: nothing to explain."
    if not sym.targets:
        return f"First failure at edge {sym.k}: {sym.msg}\n(no signal-level expectation to explain; use chipctx_why)"
    e = st["s"].engine(order="surprise")
    e.repair(sym.targets, sym.k, max_nodes=12000)
    text, _, _ = e.narrative_search(sym.k, root_prefix=st["s"].dut + ".")
    exp = lambda v: f"{v[0]} (bits {v[1]:#x})" if isinstance(v, tuple) else str(v)
    head = (f"First failure at edge {sym.k}: {sym.msg}\n" +
            "Expected: " + ", ".join(f"{_short(st, t)} = {exp(v)}" for t, v in sym.targets) +
            "\nEach step: [edge offset] signal is <actual>, should be <expected>/<care bits>; source = executed lines only.\n")
    out = []
    for ln in text.split("\n"):
        out.append(ln)
        if ntok("\n".join(out)) > budget:
            out.append(f"... (truncated at {budget} tokens; use chipctx_why to follow a branch)"); break
    return head + "\n".join(out)


def tool_why(case, signal, edge, expect=None):
    import pyslang
    from chipctx.dyn import Engine
    from chipctx.slice import file_lines
    st = _load(case); e = st["e"]
    key, k = _key(st, signal), int(edge)
    units = list(e.writer_units(key))
    if not units:
        return f"{signal} has no driver inside the design (a primary input or undriven)."
    lines = []
    for uid in units:
        u = e.units[uid]
        if u.get("rec"):
            lines.append(f"{signal} is written by a testbench process replay does not re-execute ({u['rec']}).")
            continue
        if u["seq"] and not e.ticks(uid, k):
            lines.append(f"{signal} held its value at edge {k} (its clock {_short(st, u['clk'])} did not tick)."); continue
        kr = k - 1 if u["seq"] else k
        r = e.run(uid, kr)
        if key not in r.final and not r.values:
            continue
        drvs, ext, held = r.explain(key)
        lines.append(f"{signal} = {r.value_of(key)} at edge {k}" + (" (held from previous edge)" if held else "") + ", produced by:")
        for f, l in sorted(r.explain_lines(key)):
            lines.append(f"    {os.path.basename(f)}:{l}: {file_lines(f)[l - 1].strip()}")
        lines.append(f"  inputs (read at edge {kr}):")
        for x in sorted(ext):
            lines.append(f"    {_short(st, x)} = {e.value(x, kr)}" + ("  [testbench input]" if e.is_primary(x) else ""))
        if expect is not None:
            cur = e.value(key, k)
            try:
                w = Engine._bits(cur)[0]
            except Exception:
                return f"cannot read the width of {signal} at edge {k}"
            want = pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{int(str(expect), 0) & ((1 << w) - 1):x}"))
            hits = []
            for x in sorted(ext):
                if x not in r.bound or e.is_primary(x):
                    continue
                for cv in e.candidates(x, kr, e.value(x, kr), out_cur=r.value_of(key), out_exp=want):
                    if e.same(e.run_ov(uid, kr, {x: cv}).value_of(key), want):
                        hits.append(f"    {_short(st, x)} = {cv} (instead of {e.value(x, kr)})"); break
            lines.append(f"  single input changes that would make it {expect}:" if hits else
                         f"  no single input change makes it {expect}: the error is introduced here or needs several inputs")
            lines += hits
    return "\n".join(lines)


def tool_value(case, signal, edge):
    st = _load(case)
    key, k = _key(st, signal), int(edge)
    out = f"{signal} @ edge {k} = {st['e'].value(key, k)}"
    if st["s"].golden_vcd:
        out += f" (reference run: {st['s'].vcd(st['s'].golden_vcd).raw(key, k)})"
    return out


def tool_validate_patch(case, patched_file):
    from chipctx.validate import validate_patch
    st = _load(case); s = st["s"]
    targets = [f for f in s.files if os.path.basename(f) == os.path.basename(patched_file)]
    if len(targets) != 1:
        return f"{patched_file}: {len(targets)} design files have that name (need exactly one)"
    r = validate_patch(s, patched_file, target=targets[0])
    head = {"REJECTED": "PATCH REJECTED: the spec fails on the replayed run (sound: re-simulation would fail too).",
            "CERTIFIED": "PATCH CERTIFIED: every recorded test passes the spec over its whole run (exact replay).",
            "OPEN": "PATCH UNDECIDED: no failure up to the horizon, after which the testbench reacts differently; "
                    "re-simulate to decide.",
            "INVALID": "PATCH INVALID: the patched design does not elaborate."}.get(r["verdict"], r["verdict"])
    return head + "\n" + json.dumps(r, indent=1, default=str)


TOOLS = {
    "chipctx_symptom": (tool_symptom, "What failed first in the failing run, per the testbench's spec: edge, message, "
                        "the DUT signals carrying the wrong value and their expected values.", {"case": "string"}, ["case"]),
    "chipctx_explain": (tool_explain, "Counterfactual causal explanation of the first failure: which upstream values, "
                        "had they been different, would have fixed it, back to where the error is introduced.",
                        {"case": "string", "budget": "integer"}, ["case"]),
    "chipctx_why": (tool_why, "One causal step: which executed statement produced SIGNAL at EDGE, with its input values; "
                    "with EXPECT, which single input change would have produced the expected value.",
                    {"case": "string", "signal": "string", "edge": "integer", "expect": "string"}, ["case", "signal", "edge"]),
    "chipctx_value": (tool_value, "Value of a signal at an edge in the failing run (recomputed if not traced).",
                      {"case": "string", "signal": "string", "edge": "integer"}, ["case", "signal", "edge"]),
    "chipctx_validate_patch": (tool_validate_patch, "Validate a patched copy of one design file by replaying every "
                               "recorded test with the testbench in the loop (no rebuild). REJECTED and CERTIFIED are "
                               "sound; OPEN means undecided past a horizon.",
                               {"case": "string", "patched_file": "string"}, ["case", "patched_file"]),
}
TOOLS["chipctx_check_patch"] = TOOLS["chipctx_validate_patch"]          # old name


def _schema(props, req):
    return {"type": "object", "properties": {k: {"type": t} for k, t in props.items()}, "required": req}


def handle(msg):
    m, mid = msg.get("method"), msg.get("id")
    if m == "initialize":
        return {"jsonrpc": "2.0", "id": mid, "result": {"protocolVersion": msg.get("params", {}).get("protocolVersion", "2024-11-05"),
                "capabilities": {"tools": {}}, "serverInfo": {"name": "chipctx", "version": "0.5"}}}
    if m == "tools/list":
        return {"jsonrpc": "2.0", "id": mid, "result": {"tools": [
            {"name": n, "description": d, "inputSchema": _schema(p, r)} for n, (_, d, p, r) in TOOLS.items()
            if n != "chipctx_check_patch"]}}
    if m == "tools/call":
        p = msg.get("params", {})
        if p.get("name") not in TOOLS:
            return {"jsonrpc": "2.0", "id": mid, "error": {"code": -32602, "message": f"unknown tool {p.get('name')}"}}
        fn = TOOLS[p["name"]][0]
        try:
            text = fn(**p.get("arguments", {}))
            return {"jsonrpc": "2.0", "id": mid, "result": {"content": [{"type": "text", "text": text}]}}
        except Exception as ex:
            return {"jsonrpc": "2.0", "id": mid, "result": {"content": [{"type": "text", "text": f"error: {ex}\n{traceback.format_exc()[-800:]}"}],
                    "isError": True}}
    if mid is None:
        return None
    return {"jsonrpc": "2.0", "id": mid, "error": {"code": -32601, "message": f"unknown method {m}"}}


def main():
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        resp = handle(json.loads(line))
        if resp is not None:
            sys.stdout.write(json.dumps(resp) + "\n"); sys.stdout.flush()


if __name__ == "__main__":
    main()
