"""Replaying past the end of a recording.

A failing test often stops early: the bug trips an assertion, a trap handler or an error limit, and
the simulation ends. The fixed design would keep running, but the recording has nothing after the end,
so replay cannot tell how the fix's run ends (that used to be OPEN).

Past the end, replay needs only what comes from outside the design: the clocks and the inputs that
no replayable process drives. When the testbench declares that after the recording its clocks keep
their period and its other inputs keep their values (`"after_recording": "hold"` in the case file;
true for a CPU running a program from memory, or any closed system after reset), chipctx:

  1. checks the declaration against the recording: every clock toggles with an exact period at the
     end of the run, and every outside input is constant over the second half of it;
  2. writes an extended recording: the original, then the clocks continued (`extend_vcd`); every
     other signal keeps its last value in the file;
  3. replays with every replayable unit running at every edge past the original end
     (`Engine.full_from`), so nothing is taken from the extension except clocks and the held inputs.

Verdicts decided past the end say so (`assumes`), with the edge where the assumption starts.
"""
import hashlib, heapq, os, tempfile

FORMAT = 1          # bump when extend_vcd's output changes: cached extensions are keyed by it


def _clock_changes(path, codes):
    """{code: [(time, '0'/'1')]} for the given 1-bit codes, and the file's last timestamp"""
    out = {c: [] for c in codes}
    t = last = 0
    with open(path) as f:
        for line in f:
            if line.startswith("$enddefinitions"):
                break
        for line in f:
            c = line[:1]
            if c == "#":
                t = last = int(line[1:])
                continue
            if c in "01xzXZ":
                code = line[1:].strip()
                if code in out:
                    out[code].append((t, c.lower()))
    return out, last


def clock_pattern(changes, n=16):
    """(high duration, low duration, last time, last value) when the last n changes alternate with a
    fixed high and low time; else None"""
    ch = [(t, v) for t, v in changes if v in "01"]
    if len(ch) < n + 1:
        return None
    tail = ch[-(n + 1):]
    dur = {"1": set(), "0": set()}
    for (t0, v0), (t1, v1) in zip(tail, tail[1:]):
        if v0 == v1:
            return None
        dur[v0].add(t1 - t0)
    if len(dur["1"]) != 1 or len(dur["0"]) != 1:
        return None
    return dur["1"].pop(), dur["0"].pop(), tail[-1][0], tail[-1][1]


def outside_inputs(e):
    """recorded names the design reads but no replayable process drives (clocks excluded)"""
    clocks = {e.vcd.code_of[c] for c in e.vcd.clocks if c in e.vcd.code_of}
    out = []
    for name, code in e.vcd.code_of.items():
        if code in clocks or not e.readers_of(name):
            continue
        ws = e.writer_units(name)
        if not ws or all(e.units[u].get("rec") for u in ws):
            if any(not e.units[u].get("rec") for u in e.readers_of(name)):
                out.append(name)
    return out


def check(e):
    """[(name, problem)] that make the declaration 'clocks keep their period, inputs hold' false on
    this recording (empty: consistent), and {code: clock pattern}"""
    n = e.vcd.ncycles
    codes = sorted({e.vcd.code_of[c] for c in e.vcd.clocks if c in e.vcd.code_of})
    changes, _ = _clock_changes(e.vcd.path, codes)
    problems, pats = [], {}
    for c in codes:
        p = clock_pattern(changes[c])
        name = next(x for x in e.vcd.clocks if e.vcd.code_of.get(x) == c)
        if p is None:
            problems.append((name, "the clock does not toggle with a fixed period at the end of the recording"))
        pats[c] = p
    for name in outside_inputs(e):
        v = e.vcd.raw(name, n - 1)
        for k in range(n // 2, n - 1):
            if e.vcd.raw(name, k) != v:
                problems.append((name, f"changes at state {k}, in the second half of the recording"))
                break
    return problems, pats


def extend_vcd(e, dst, n_more, pats):
    """write `dst`: the recording of engine e, then n_more more rising clock edges (each clock
    continued with its own pattern); nothing else changes after the original end"""
    _, last_t = _clock_changes(e.vcd.path, ())
    heap = []                                              # (time, code, value)
    for c, (hi, lo, t, v) in pats.items():
        nv = "0" if v == "1" else "1"
        heapq.heappush(heap, (t + (hi if v == "1" else lo), c, nv))
    rising, out = set(), []
    while heap and len(rising) < n_more:
        t, c, v = heapq.heappop(heap)
        if t <= last_t:
            raise ValueError("the recording continues after its clocks' last edge")
        out.append((t, c, v))
        if v == "1":
            rising.add(t)
        hi, lo = pats[c][0], pats[c][1]
        heapq.heappush(heap, (t + (hi if v == "1" else lo), c, "0" if v == "1" else "1"))
    def write(g):
        with open(e.vcd.path, "rb") as f:
            for line in f:
                g.write(line)
        cur = None
        for t, c, v in out:
            if t != cur:
                g.write(f"#{t}\n".encode())
                cur = t
            g.write(f"{v}{c}\n".encode())
    from chipctx import publish_file
    return publish_file(dst, write)


def extended_recording(e, n_more):
    """(path of the recording extended by n_more edges, None) or (None, [(name, problem)])"""
    problems, pats = check(e)
    if problems:
        return None, problems
    st = os.stat(e.vcd.path)
    d = os.path.join(tempfile.gettempdir(), "chipctx_extended")
    os.makedirs(d, exist_ok=True)
    key = hashlib.sha1(repr((FORMAT, os.path.realpath(e.vcd.path), st.st_mtime_ns, st.st_size, n_more)).encode()).hexdigest()[:16]
    dst = os.path.join(d, os.path.basename(e.vcd.path)[:-4] + f".{key}.vcd")
    if not os.path.exists(dst):
        extend_vcd(e, dst, n_more, pats)
    return dst, None
