# -*- coding: utf-8 -*-
# Bulk-decompile EVERY function in the binary — both named and anonymous —
# aggregating into bucketed .c files for offline grep/browse.
# Research pseudocode only, not compilable game source; see decompiled/README.md.
#
# Named functions (~5732 currently) go to per-semantic-bucket files:
#   decompiled/game/object/track.c     (~145 such files)
# Reads derived/function_categories.json for the bucket mapping.
#
# Anonymous FUN_xxxxxxxx functions (~15327 currently) go to per-address-range
# files in decompiled/_anonymous/:
#   decompiled/_anonymous/0040.c       (functions in 0x00400000..0x0040ffff)
#   decompiled/_anonymous/0070.c
#   ...                                (~10 such files)
# Critical for: (1) grepping anonymous bodies for a string/pattern,
# (2) preserving the BEFORE-state when we rename FUN_xxx, (3) closing the
# "where are anonymous functions stored?" gap.
#
# Each function block has a banner with addr/body-size/caller-callee counts
# + a TOC at the top of the file.
#
# Re-runnable. Replaces generated exports, preserving README.md and _scratch/
# (so removed/renamed functions don't leave stale files).
#
# Takes ~15-25 minutes for ~21000 functions total.
#
# @category Cossacks
# @runtime Jython

import json
import os
import shutil

from ghidra.app.decompiler import DecompInterface, DecompileOptions
from ghidra.program.model.listing import CodeUnit
from ghidra.util.task import ConsoleTaskMonitor

RESEARCH_ROOT = os.environ.get(
    "COSSACKS_RESEARCH_ROOT",
    os.path.dirname(os.path.dirname(os.path.abspath(sourceFile.getAbsolutePath())))
    if "sourceFile" in globals()
    else os.getcwd(),
)
CATEGORIES_PATH = os.path.join(RESEARCH_ROOT, "derived", "function_categories.json")
DECOMPILED_ROOT = os.path.join(RESEARCH_ROOT, "decompiled")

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

    # Preserve the directory-role documentation and independent ad-hoc archive.
    PRESERVE = {"_scratch", "README.md"}
    if os.path.exists(DECOMPILED_ROOT):
        for entry in os.listdir(DECOMPILED_ROOT):
            if entry in PRESERVE:
                continue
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
    print("NAMED phase done:")
    print("Functions written: {}".format(total_funcs_written))
    print("Buckets written:   {}".format(total_buckets_written))
    print("Missing:           {}".format(missing))
    print("Failed:            {}".format(failed))
    print("=" * 60)

    # ===== Second pass: anonymous functions, bucketed by address range =====
    print("\nANONYMOUS phase: bucketing by address-range high 16 bits...")
    anon_by_bucket = {}
    for f in fm.getFunctions(True):
        name = f.getName()
        if not name.startswith("FUN_"):
            continue
        addr_int = int(str(f.getEntryPoint()), 16)
        # Bucket = top 16 bits as 4-hex string -> ~10 buckets for cossacks.exe
        bucket_key = "{:04x}".format(addr_int >> 16)
        anon_by_bucket.setdefault(bucket_key, []).append(f)

    anon_out_dir = os.path.join(DECOMPILED_ROOT, "_anonymous")
    if not os.path.isdir(anon_out_dir):
        os.makedirs(anon_out_dir)

    print("  {} anonymous functions across {} address-range buckets".format(
        sum(len(v) for v in anon_by_bucket.values()), len(anon_by_bucket)))

    anon_funcs_written = 0
    anon_buckets_written = 0
    anon_failed = 0
    for bucket_key in sorted(anon_by_bucket.keys()):
        if monitor.isCancelled():
            break
        funcs = sorted(anon_by_bucket[bucket_key],
                       key=lambda f: int(str(f.getEntryPoint()), 16))

        chunks = []
        toc_lines = []
        for func in funcs:
            entry = func.getEntryPoint()
            name = func.getName()

            res = decomp.decompileFunction(func, 30, mon)
            if not res.decompileCompleted():
                anon_failed += 1
                continue
            code = res.getDecompiledFunction().getC()

            body_size = int(func.getBody().getNumAddresses())
            callers = func.getCallingFunctions(mon)
            callees = func.getCalledFunctions(mon)
            n_callers = len(callers) if callers is not None else 0
            n_callees = len(callees) if callees is not None else 0
            caller_names = sorted(c.getName() for c in (callers or []))[:8]
            callee_names = sorted(c.getName() for c in (callees or []))[:8]

            toc_lines.append("//   {:<24s} @ {}  body={}, c={}/{}".format(
                name, str(entry), body_size, n_callers, n_callees))

            banner = "// --- {}  @{}  body={}  c={}/{} ---".format(
                name, str(entry), body_size, n_callers, n_callees)
            block = [(banner + "\n").encode("utf-8")]
            if callee_names:
                tail = ", ... +{} more".format(n_callees - 8) if n_callees > 8 else ""
                block.append(("//   callees: " + ", ".join(callee_names) + tail + "\n").encode("utf-8"))
            if caller_names:
                tail = ", ... +{} more".format(n_callers - 8) if n_callers > 8 else ""
                block.append(("//   callers: " + ", ".join(caller_names) + tail + "\n").encode("utf-8"))
            block.append(b"\n")
            block.append(code.encode("utf-8"))
            block.append(b"\n")
            chunks.append(b"".join(block))
            anon_funcs_written += 1

        if not chunks:
            continue

        out_path = os.path.join(anon_out_dir, bucket_key + ".c")
        with open(out_path, "wb") as fp:
            fp.write(("// =============================================================== //\n").encode("utf-8"))
            fp.write(("// Anonymous bucket: 0x{}xxxx  ({} functions)\n".format(
                bucket_key, len(chunks))).encode("utf-8"))
            fp.write(("// =============================================================== //\n//\n").encode("utf-8"))
            fp.write("// Table of contents:\n".encode("utf-8"))
            for line in toc_lines:
                fp.write((line + "\n").encode("utf-8"))
            fp.write("//\n".encode("utf-8"))
            fp.write(("// =============================================================== //\n\n").encode("utf-8"))
            for c in chunks:
                fp.write(c)
        anon_buckets_written += 1

    print("=" * 60)
    print("ANONYMOUS phase done:")
    print("Functions written: {}".format(anon_funcs_written))
    print("Buckets written:   {}".format(anon_buckets_written))
    print("Failed:            {}".format(anon_failed))


main()
