# -*- coding: utf-8 -*-
# Bulk-decompile every named function, aggregating per bucket into a single .c.
#
# Reads derived/function_categories.json. For each bucket (e.g.
# `game/object/track`) writes ONE file `decompiled/game/object/track.c`
# containing all functions of that bucket, with a table-of-contents at the top
# and metadata headers before each function body.
#
# Result: ~145 .c files instead of 5618. Easier to browse — one file per
# semantic cluster. Per-function lookup via grep or Read-with-offset.
#
# Re-runnable. Wipes existing decompiled/ tree first (so removed/renamed
# functions don't leave stale files).
#
# Takes ~5-10 minutes for ~5600 functions.
#
# @category Cossacks
# @runtime Jython

import json
import os
import shutil

from ghidra.app.decompiler import DecompInterface, DecompileOptions
from ghidra.program.model.listing import CodeUnit
from ghidra.util.task import ConsoleTaskMonitor

CATEGORIES_PATH = r"C:\projects\other\cossacks-deep\derived\function_categories.json"
DECOMPILED_ROOT = r"C:\projects\other\cossacks-deep\decompiled"

# Header format per function (compact — 1 separator line + 1-2 meta lines):
#   // --- <name>  @0xADDR  body=N  c=NIN/NOUT ---
#   //   callees: a, b, c   (only if any)
#   // (function body follows directly from Ghidra, including its own /* sig */ comment)
SEPARATOR_CHAR = "-"


def main():
    with open(CATEGORIES_PATH, "rb") as fp:
        data = json.loads(fp.read().decode("utf-8"))
    funcs_meta = data["functions"]
    print("Plan: decompile {} functions across {} buckets (aggregated output)".format(
        len(funcs_meta), data["total_buckets"]))

    # Wipe decompiled/ tree
    if os.path.exists(DECOMPILED_ROOT):
        for entry in os.listdir(DECOMPILED_ROOT):
            full = os.path.join(DECOMPILED_ROOT, entry)
            if os.path.isdir(full):
                shutil.rmtree(full, ignore_errors=True)
            else:
                try:
                    os.remove(full)
                except:
                    pass
    else:
        os.makedirs(DECOMPILED_ROOT)

    # Group functions by bucket
    by_bucket = {}
    for meta in funcs_meta:
        by_bucket.setdefault(meta["rel_dir"], []).append(meta)

    program = currentProgram
    fm = program.getFunctionManager()
    listing = program.getListing()

    name_idx = {}
    for f in fm.getFunctions(True):
        name_idx.setdefault(f.getName(), []).append(f)

    decomp = DecompInterface()
    opts = DecompileOptions()
    decomp.setOptions(opts)
    decomp.openProgram(program)
    mon = ConsoleTaskMonitor()

    total_funcs_written = 0
    total_buckets_written = 0
    missing = 0
    failed = 0

    monitor.initialize(len(funcs_meta))
    bucket_keys = sorted(by_bucket.keys())

    for bucket in bucket_keys:
        if monitor.isCancelled():
            break
        members = sorted(by_bucket[bucket], key=lambda m: m["name"])

        # Build output path: decompiled/<bucket_path>.c
        parts = bucket.split("/")
        out_dir = os.path.join(DECOMPILED_ROOT, *parts[:-1]) if len(parts) > 1 else DECOMPILED_ROOT
        if not os.path.isdir(out_dir):
            os.makedirs(out_dir)
        out_path = os.path.join(out_dir, parts[-1] + ".c")

        # Decompile each function and collect into one file
        chunks = []
        toc_lines = []
        for meta in members:
            monitor.incrementProgress(1)
            name = str(meta["name"])
            cands = name_idx.get(name)
            if not cands:
                missing += 1
                continue
            func = cands[0]
            entry = func.getEntryPoint()

            res = decomp.decompileFunction(func, 30, mon)
            if not res.decompileCompleted():
                failed += 1
                continue
            code = res.getDecompiledFunction().getC()

            cu = listing.getCodeUnitAt(entry)
            plate = cu.getComment(CodeUnit.PLATE_COMMENT) if cu else None
            body_size = int(func.getBody().getNumAddresses())
            callers = func.getCallingFunctions(mon)
            callees = func.getCalledFunctions(mon)
            n_callers = len(callers) if callers is not None else 0
            n_callees = len(callees) if callees is not None else 0
            caller_names = sorted(c.getName() for c in (callers or []))[:8]
            callee_names = sorted(c.getName() for c in (callees or []))[:8]
            if n_callers > 8:
                caller_names.append("... +{} more".format(n_callers - 8))
            if n_callees > 8:
                callee_names.append("... +{} more".format(n_callees - 8))

            toc_lines.append("//   {:<60s} @ {}  body={}, c={}/{}".format(
                name[:60], str(entry), body_size, n_callers, n_callees))

            # Compact header: single banner line + optional callees line.
            # Plate (DWS sig) is already embedded as /* ... */ in the decompiled body.
            banner = "// --- {}  @{}  body={}  c={}/{} ---".format(
                name, str(entry), body_size, n_callers, n_callees)

            block = []
            block.append((banner + "\n").encode("utf-8"))
            if callee_names:
                block.append(("//   callees: " + ", ".join(callee_names) + "\n").encode("utf-8"))
            if n_callers > 0 and n_callers <= 8:
                block.append(("//   callers: " + ", ".join(caller_names) + "\n").encode("utf-8"))
            elif n_callers > 8:
                block.append(("//   callers: " + ", ".join(caller_names[:4]) +
                              ", ... +{} more".format(n_callers - 4) + "\n").encode("utf-8"))
            block.append(b"\n")
            block.append(code.encode("utf-8"))
            block.append(b"\n")

            chunks.append(b"".join(block))
            total_funcs_written += 1

        if not chunks:
            continue

        with open(out_path, "wb") as fp:
            fp.write(("// =============================================================== //\n").encode("utf-8"))
            fp.write(("// Bucket: " + bucket + "\n").encode("utf-8"))
            fp.write(("// Functions: " + str(len(chunks)) + "\n").encode("utf-8"))
            fp.write(("// =============================================================== //\n//\n").encode("utf-8"))
            fp.write("// Table of contents:\n".encode("utf-8"))
            for line in toc_lines:
                fp.write((line + "\n").encode("utf-8"))
            fp.write("//\n".encode("utf-8"))
            fp.write(("// =============================================================== //\n\n").encode("utf-8"))
            for c in chunks:
                fp.write(c)
        total_buckets_written += 1

    print("=" * 60)
    print("Functions written: {}".format(total_funcs_written))
    print("Buckets written:   {}".format(total_buckets_written))
    print("Missing:           {}".format(missing))
    print("Failed:            {}".format(failed))


main()
