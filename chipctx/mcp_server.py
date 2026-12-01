"""chipctx MCP server (stdio, JSON-RPC 2.0, no dependencies): lets an LLM agent debug a failing
simulation through the replay engine instead of reading the whole design.

Case file (JSON): {"filelist": "...", "top": "...", "vcd_prefix": "tb.dut",
                   "golden_vcd": "...", "failing_vcd": "...", "reference_filelist": "..." (optional),
                   "defines": []}

Tools
  chipctx_explain(case, budget)            counterfactual explanation of the first failure
  chipctx_why(case, signal, edge, expect?) one causal step: the executed statement that produced
                                           `signal` at `edge`, its input values, and (with `expect`)
                                           which single input change would produce the expected value
  chipctx_value(case, signal, edge)        a value from the recorded run (incl. untraced/recomputed)
  chipctx_check_patch(case, patched_file)  replay-validate a patched source file (seconds, no rebuild)

Register with Claude Code:  claude mcp add chipctx -- python3 -m chipctx.mcp_server
"""
import json, os, sys, traceback
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))

_cache = {}


def _load(case_path):
    if case_path in _cache:
        return _cache[case_path]
    import pyslang
    from chipctx.graph import build_graph
    from chipctx.vcd import VCD
    from chipctx.dyn import Engine
    from dyn_generic import first_output_divergence
    c = json.load(open(case_path))
    files = [l.strip() for l in open(c["filelist"]) if l.strip()]
    g = build_graph(c["top"], files, [], c.get("defines", []), {}, field_sensitive=False)
    gold, fail = VCD(c["golden_vcd"], clock=None), VCD(c["failing_vcd"], clock=None)
    for v in (gold, fail):
        v.alias(c.get("vcd_prefix", "tb.dut"), c["top"])
    e = Engine(g, fail, cycle_window=400, order="surprise"); e.dut_path = c["top"]
    for v in (gold, fail):
        v.set_clocks(e.clocks())
    e.mark_inputs_early(others=[gold])
    k0, targets = first_output_divergence(g, c["top"], gold, fail)
    st = dict(c=c, files=files, g=g, gold=gold, fail=fail, e=e, k0=k0, targets=targets)
    _cache[case_path] = st
    return st


def _key(st, sig):
    top = st["c"]["top"]
    return sig if sig.startswith(top + ".") else f"{top}.{sig}"


def _short(st, key):
    top = st["c"]["top"] + "."
    return key[len(top):] if key.startswith(top) else key


def tool_explain(case, budget=2000):
    from chipctx.slice import ntok
    from chipctx.dyn import Engine
    st = _load(case)
    if st["k0"] is None:
        return "No output differs from the reference: the run passes."
    e = Engine(st["g"], st["fail"], cycle_window=400, order="surprise"); e.dut_path = st["c"]["top"]
    e.repair(st["targets"], st["k0"], max_nodes=12000)
    text, _, _ = e.narrative_search(st["k0"], root_prefix=st["c"]["top"] + ".")
    head = (f"First failure at edge {st['k0']}: " + ", ".join(f"{_short(st, t)} should be {v}" for t, v in st["targets"]) +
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
            w = len(str(e.value(key, k)).split("'")[0]) if "'" in str(e.value(key, k)) else 32
            want = pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{int(str(expect), 0):x}"))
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
    return f"{signal} @ edge {edge} = {st['e'].value(_key(st, signal), int(edge))} (reference run: {st['gold'].raw(_key(st, signal), int(edge))})"


def tool_check_patch(case, patched_file):
    from chipctx.patchcheck import check_patch, check_on_reference
    st = _load(case); c = st["c"]
    target = next((f for f in st["files"] if os.path.basename(f) == os.path.basename(patched_file)), None)
    if target is None:
        return f"{patched_file}: no file with that name in the design"
    a = check_patch(st["files"], c["top"], c.get("vcd_prefix", "tb.dut"), c["golden_vcd"], c["failing_vcd"],
                    patched_file, target, defines=c.get("defines", []))
    out = dict(failing_run=a)
    if c.get("reference_filelist"):
        ref = [l.strip() for l in open(c["reference_filelist"]) if l.strip()]
        rt = next((f for f in ref if os.path.basename(f) == os.path.basename(patched_file)), None)
        if rt:
            out["reference_run"] = check_on_reference(ref, c["top"], c.get("vcd_prefix", "tb.dut"), c["golden_vcd"],
                                                      patched_file, rt, defines=c.get("defines", []))
    ok = a.get("ok") and out.get("reference_run", {"ok": True}).get("ok")
    return ("PATCH VALIDATED: the failing run now matches the reference and the reference run is reproduced.\n" if ok else
            "PATCH REJECTED.\n") + json.dumps(out, indent=1)


TOOLS = {
    "chipctx_explain": (tool_explain, "Counterfactual causal explanation of the first output mismatch vs the reference run.",
                        {"case": "string", "budget": "integer"}, ["case"]),
    "chipctx_why": (tool_why, "One causal step: which executed statement produced SIGNAL at EDGE, with its input values; "
                    "with EXPECT, which single input change would have produced the expected value.",
                    {"case": "string", "signal": "string", "edge": "integer", "expect": "string"}, ["case", "signal", "edge"]),
    "chipctx_value": (tool_value, "Value of a signal at an edge in the failing run (and the reference run).",
                      {"case": "string", "signal": "string", "edge": "integer"}, ["case", "signal", "edge"]),
    "chipctx_check_patch": (tool_check_patch, "Validate a patched copy of one design file by replaying the recorded runs "
                            "(no recompilation).", {"case": "string", "patched_file": "string"}, ["case", "patched_file"]),
}


def _schema(props, req):
    return {"type": "object", "properties": {k: {"type": t} for k, t in props.items()}, "required": req}


def handle(msg):
    m, mid = msg.get("method"), msg.get("id")
    if m == "initialize":
        return {"jsonrpc": "2.0", "id": mid, "result": {"protocolVersion": msg.get("params", {}).get("protocolVersion", "2024-11-05"),
                "capabilities": {"tools": {}}, "serverInfo": {"name": "chipctx", "version": "0.4"}}}
    if m == "tools/list":
        return {"jsonrpc": "2.0", "id": mid, "result": {"tools": [
            {"name": n, "description": d, "inputSchema": _schema(p, r)} for n, (_, d, p, r) in TOOLS.items()]}}
    if m == "tools/call":
        p = msg.get("params", {})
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
