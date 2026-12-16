# -*- coding: utf-8 -*-
# Headless-friendly batch decompiler.
#
# Reads a request file (one function name per line) and writes a .c file
# per function into an output directory. Each output file has:
#   - A header comment with the Pascal-style DWS signature (if any)
#   - The decompiled C-like code from Ghidra's decompiler
#   - Callers / callees lists for context
#
# Request file path: C:\re\out\decompile_request.txt
# Output directory:  C:\re\out\decomp\ (one .c per function)
#
# Invocation (from a Bash shell with project unlocked):
#   "C:/re/ghidra/support/analyzeHeadless.bat" \
#       "C:/re/projects_ro" cossacks -process cossacks.exe -noanalysis \
#       -scriptPath "<repo>/archive/pre-decomp-research/tooling" \
#       -postScript DecompileByName.py
#
# @category Cossacks
# @runtime Jython

import os
import re

from ghidra.app.decompiler import DecompInterface, DecompileOptions
from ghidra.program.model.listing import CodeUnit
from ghidra.util.task import ConsoleTaskMonitor

REQUEST_PATH = r"C:\re\out\decompile_request.txt"
OUT_DIR      = r"C:\re\out\decomp"
# Mirror every decompile into the repo so ad-hoc requests aren't lost when
# we rename their target (the named-bucket file would no longer contain
# the original FUN_xxx body), and so we can grep historical scratch.
RESEARCH_ROOT = os.environ.get(
    "COSSACKS_RESEARCH_ROOT",
    os.path.dirname(os.path.dirname(os.path.abspath(sourceFile.getAbsolutePath())))
    if "sourceFile" in globals()
    else os.getcwd(),
)
ARCHIVE_DIR  = os.path.join(RESEARCH_ROOT, "decompiled", "_scratch")


def safe_filename(name):
    return re.sub(r"[^A-Za-z0-9_.-]", "_", name)[:120]


def main():
    if not os.path.exists(REQUEST_PATH):
        print("Request file not found: " + REQUEST_PATH)
        return
    with open(REQUEST_PATH, "rb") as fp:
        raw = fp.read().decode("utf-8", "replace")
    wanted = []
    seen = set()
    for line in raw.splitlines():
        s = line.strip()
        if not s or s.startswith("#"):
            continue
        if s in seen:
            continue
        seen.add(s)
        wanted.append(s)
    if not wanted:
        print("Request file is empty.")
        return
    print("Requested: {} unique function names".format(len(wanted)))

    if not os.path.isdir(OUT_DIR):
        os.makedirs(OUT_DIR)
    if not os.path.isdir(ARCHIVE_DIR):
        os.makedirs(ARCHIVE_DIR)

    fm = currentProgram.getFunctionManager()
    listing = currentProgram.getListing()

    # Build name -> [function] index ONCE (multiple funcs can share a name
    # if user-defined collision, but here our DWS names are unique).
    name_idx = {}
    for f in fm.getFunctions(True):
        name_idx.setdefault(f.getName(), []).append(f)
    print("Indexed {} functions for lookup".format(sum(len(v) for v in name_idx.values())))

    decomp = DecompInterface()
    opts = DecompileOptions()
    decomp.setOptions(opts)
    decomp.openProgram(currentProgram)
    mon = ConsoleTaskMonitor()

    written = missing = failed = 0
    for query in wanted:
        candidates = name_idx.get(query)
        if not candidates:
            print("  MISSING: {}".format(query))
            missing += 1
            continue
        for func in candidates:
            entry = func.getEntryPoint()
            cu = listing.getCodeUnitAt(entry)
            plate = cu.getComment(CodeUnit.PLATE_COMMENT) if cu else None
            callers = func.getCallingFunctions(mon)
            callees = func.getCalledFunctions(mon)
            caller_names = sorted(c.getName() for c in (callers or []))
            callee_names = sorted(c.getName() for c in (callees or []))

            res = decomp.decompileFunction(func, 60, mon)
            if not res.decompileCompleted():
                print("  FAILED: {} @ {} -- {}".format(
                    query, entry, res.getErrorMessage()))
                failed += 1
                continue
            code = res.getDecompiledFunction().getC()

            suffix = "" if len(candidates) == 1 else "@" + str(entry)
            fname = "{}{}.c".format(safe_filename(query), suffix)
            out_path = os.path.join(OUT_DIR, fname)
            header_lines = [
                ("// addr:     " + str(entry) + "\n").encode("utf-8"),
                ("// name:     " + func.getName() + "\n").encode("utf-8"),
                ("// signature: " + (plate or "(none)").replace("\n", " ") + "\n").encode("utf-8"),
                ("// body_size: " + str(func.getBody().getNumAddresses()) + "\n").encode("utf-8"),
                ("// callers:   " + (", ".join(caller_names) if caller_names else "(none)") + "\n").encode("utf-8"),
                ("// callees:   " + (", ".join(callee_names) if callee_names else "(none)") + "\n").encode("utf-8"),
                b"// ----------------------------------------------------------------------\n\n",
            ]
            body_bytes = code.encode("utf-8")
            with open(out_path, "wb") as fp:
                for line in header_lines:
                    fp.write(line)
                fp.write(body_bytes)
            # Mirror into the repo scratch archive so the body isn't lost
            # when this FUN_xxx eventually gets renamed.
            archive_path = os.path.join(ARCHIVE_DIR, fname)
            with open(archive_path, "wb") as fp:
                for line in header_lines:
                    fp.write(line)
                fp.write(body_bytes)
            print("  WROTE:   {} -> {}".format(query, fname))
            written += 1

    print("=" * 60)
    print("written: {}, missing: {}, failed: {}".format(written, missing, failed))


main()
