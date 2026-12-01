"""Elaborate exactly what Verilator simulated, from the build's .vc command file."""
import os, re


def from_vc(vc_path):
    d = os.path.dirname(os.path.abspath(vc_path))
    files, inc, defs, params, top = [], [], [], {}, None
    for ln in open(vc_path):
        ln = ln.strip()
        if not ln:
            continue
        if ln.startswith("+incdir+"):
            inc.append(os.path.join(d, ln[8:]))
        elif ln.startswith("-D"):
            defs.append(ln[2:])
        elif ln.startswith("-G"):
            k, v = ln[2:].split("=", 1); params[k] = v
        elif ln.startswith("--top-module"):
            top = ln.split()[1]
        elif ln.startswith("-"):
            continue
        elif re.search(r"\.(sv|v|svh)$", ln) and not ln.endswith(".svh"):
            files.append(os.path.realpath(os.path.join(d, ln)))
    return top, files, inc, defs, params


def find_vc(build_dir):
    for root, _, fs in os.walk(build_dir):
        for f in fs:
            if f.endswith(".vc"):
                return os.path.join(root, f)
    raise FileNotFoundError(build_dir)
