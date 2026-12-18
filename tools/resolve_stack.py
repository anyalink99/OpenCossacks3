#!/usr/bin/env python3
"""Turn exe addresses in OpenCossacks3 error logs and crash reports into
function, source file and line.

The logs only hold addresses such as ``cossacks.exe+$07354F`` (errors_*.log)
or ``cossacks.exe + 0x0000000000073392`` (crash_*.txt). With the debug symbols
of the exact same build (cossacks64.dbg from the release's symbols-<tag>.zip,
or from a local ``tools/build_win64.py --symbols`` build) this prints the log
again with each such address followed by where it is in the source:

    python tools/resolve_stack.py logs/errors_20261218_200601.log --symbols symbols-v0.5.1.zip
    python tools/resolve_stack.py crash_20261218_201410.txt --symbols .local/build_win64/exe

Uses gdb from the Lazarus install (--fpc-root, default C:/lazarus64).
Addresses of other modules (ntdll.dll, user32.dll, ...) are left as they are.
"""

from __future__ import annotations

import argparse
import re
import struct
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

# name+$HEX (error log) or name + 0xHEX (crash report)
ADDR_RE = re.compile(r"([A-Za-z0-9_.\-]+\.exe)\s*\+\s*(?:\$|0x)([0-9A-Fa-f]+)", re.IGNORECASE)
# "OpenCossacks3 0.5.0 (build <id>) error log" / "Build : <id>"
BUILD_RE = re.compile(r"\(build ([^)]+)\)|^Build\s*:\s*(.+?)\s*$", re.MULTILINE)


def find_gdb(fpc_root: Path) -> Path:
    for cand in (fpc_root / "mingw" / "x86_64-win64" / "bin" / "gdb.exe",
                 *fpc_root.glob("mingw/*/bin/gdb.exe")):
        if cand.is_file():
            return cand
    sys.exit(f"gdb.exe not found under {fpc_root} (pass --fpc-root)")


def find_symbols(path: Path, tmp: Path) -> tuple[Path, str]:
    """Return (path of the .dbg, build id from buildid.txt or '')."""
    if path.is_file() and path.suffix.lower() == ".zip":
        with zipfile.ZipFile(path) as z:
            z.extractall(tmp)
        path = tmp
    if path.is_dir():
        dbgs = sorted(path.rglob("*.dbg"))
        if not dbgs:
            sys.exit(f"No .dbg file in {path}")
        dbg = dbgs[0]
    else:
        dbg = path
    build_id = ""
    bid = dbg.parent / "buildid.txt"
    if bid.is_file():
        build_id = bid.read_text(encoding="ascii", errors="replace").strip()
    return dbg, build_id


def image_base(pe: Path) -> int:
    """ImageBase from the PE optional header (FPC Win64: 0x100000000)."""
    with pe.open("rb") as f:
        head = f.read(4096)
    off = struct.unpack_from("<I", head, 0x3C)[0]
    magic = struct.unpack_from("<H", head, off + 24)[0]
    if magic == 0x20B:  # PE32+
        return struct.unpack_from("<Q", head, off + 24 + 24)[0]
    return struct.unpack_from("<I", head, off + 24 + 28)[0]


def pretty_name(sym: str) -> str:
    """XPROJECT$_$TXPROJECT_$__$$_KEYDOWN$TOBJECT$WORD$TSHIFTSTATE -> TXPROJECT.KEYDOWN"""
    m = re.match(r"^\w+?\$_\$(\w+?)_\$__\$\$_(\w+?)(?:\$|$)", sym)
    if m:
        return f"{m.group(1)}.{m.group(2)}"
    m = re.match(r"^(\w+?)_\$\$_(\w+?)(?:\$|$)", sym)
    if m:
        return f"{m.group(1)}.{m.group(2)}"
    return sym


def resolve(gdb: Path, dbg: Path, addrs: list[int]) -> dict[int, str]:
    lines = []
    for a in addrs:
        lines.append(f"echo @@{a:x}\\n")
        lines.append(f"info symbol 0x{a:x}")
        lines.append(f"info line *0x{a:x}")
    with tempfile.NamedTemporaryFile("w", suffix=".gdb", delete=False) as f:
        f.write("\n".join(lines) + "\n")
        script = f.name
    try:
        out = subprocess.run([str(gdb), "-batch", "-nx", "-x", script, str(dbg)],
                             capture_output=True, text=True, errors="replace").stdout
    finally:
        Path(script).unlink(missing_ok=True)

    result: dict[int, str] = {}
    cur = None
    func = where = ""
    for line in out.splitlines() + ["@@end"]:
        if line.startswith("@@"):
            if cur is not None:
                result[cur] = " ".join(p for p in (func, where) if p) or "?"
            cur = None if line == "@@end" else int(line[2:], 16)
            func = where = ""
            continue
        m = re.match(r"^(\S+) \+ (\d+) in section", line)
        if m:
            func = f"{pretty_name(m.group(1))}+{m.group(2)}"
            continue
        m = re.match(r'^Line (\d+) of "([^"]+)"', line)
        if m:
            where = f"({m.group(2)}:{m.group(1)})"
    return result


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("log", type=Path, help="errors_*.log or crash_*.txt")
    ap.add_argument("--symbols", type=Path, required=True,
                    help="symbols-<tag>.zip, a folder with the .dbg, or the .dbg itself")
    ap.add_argument("--fpc-root", type=Path, default=Path("C:/lazarus64"))
    args = ap.parse_args()

    text = args.log.read_text(encoding="utf-8", errors="replace")
    gdb = find_gdb(args.fpc_root)
    with tempfile.TemporaryDirectory() as tmp:
        dbg, sym_id = find_symbols(args.symbols, Path(tmp))
        m = BUILD_RE.search(text)
        log_id = (m.group(1) or m.group(2)).strip() if m else ""
        if log_id and sym_id and log_id != sym_id:
            print(f"WARNING: the log is from build '{log_id}', the symbols from '{sym_id}'. "
                  "Addresses will point to wrong places.\n", file=sys.stderr)
        elif not log_id or not sym_id:
            print("NOTE: could not compare build ids; the symbols must come from the same build "
                  "as the exe that wrote the log.\n", file=sys.stderr)

        base = image_base(dbg)
        # A stack frame is a return address: the call is the instruction
        # before it, so look up address-1 there. The fault address itself
        # (first frame, "Address:", "at ...", "Faulting IP") is exact.
        wanted: dict[tuple[int, int], int] = {}
        out_lines = []
        for line in text.splitlines():
            hits = []
            for mm in ADDR_RE.finditer(line):
                rva = int(mm.group(2), 16)
                is_frame = (re.match(r"^\s*(#\d+\s+\S+\s+)?\S+\.exe\s*\+", line, re.IGNORECASE)
                            and not re.match(r"^\s*#00\b", line))
                addr = base + rva - (1 if is_frame else 0)
                wanted[(base + rva, addr)] = addr
                hits.append((mm.end(), addr))
            out_lines.append((line, hits))

        names = resolve(gdb, dbg, sorted(set(wanted.values())))
        for line, hits in out_lines:
            if not hits:
                print(line)
                continue
            for end, addr in reversed(hits):
                line = line[:end] + f"  -> {names.get(addr, '?')}" + line[end:]
            print(line)
    return 0


if __name__ == "__main__":
    sys.exit(main())
