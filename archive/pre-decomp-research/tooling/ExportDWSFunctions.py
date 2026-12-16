# -*- coding: utf-8 -*-
# Export named functions to JSON for inspection from outside Ghidra.
# Includes the plate comment, body size, AND both call directions
# (n_callers + n_callees) so downstream tools (BuildFunctionIndex.py,
# CategoriseNamedFunctions.py) don't need to re-query Ghidra.
#
# @category Cossacks
# @runtime Jython

import json
import os

RESEARCH_ROOT = os.environ.get(
    "COSSACKS_RESEARCH_ROOT",
    os.path.dirname(os.path.dirname(os.path.abspath(sourceFile.getAbsolutePath())))
    if "sourceFile" in globals()
    else os.getcwd(),
)
OUT_PATH = os.path.join(RESEARCH_ROOT, "derived", "named_functions.json")

fm = currentProgram.getFunctionManager()
listing = currentProgram.getListing()

records = []
total_funcs = 0
named_funcs = 0
for f in fm.getFunctions(True):
    total_funcs += 1
    name = f.getName()
    # skip auto-generated names
    if name.startswith("FUN_") or name.startswith("LAB_"):
        continue
    named_funcs += 1
    entry = f.getEntryPoint()
    body_size = int(f.getBody().getNumAddresses())
    # plate comment (DWS signature, if any)
    plate = None
    from ghidra.program.model.listing import CodeUnit as CU
    cu = listing.getCodeUnitAt(entry)
    if cu is not None:
        plate = cu.getComment(CU.PLATE_COMMENT)
    callers = f.getCallingFunctions(monitor)
    callees = f.getCalledFunctions(monitor)
    n_callers = len(callers) if callers is not None else 0
    n_callees = len(callees) if callees is not None else 0

    records.append({
        "name": name,
        "addr": str(entry),
        "body_size": body_size,
        "plate": plate,
        "n_callers": n_callers,
        "n_callees": n_callees,
    })

# Sort by name
records.sort(key=lambda r: r["name"].lower())

summary = {
    "total_functions": total_funcs,
    "named_functions": named_funcs,
    "anonymous_functions": total_funcs - named_funcs,
    "functions": records,
}

with open(OUT_PATH, "wb") as fp:
    fp.write(json.dumps(summary, indent=2).encode("utf-8"))

print("Exported {} named functions (of {} total) to {}".format(
    named_funcs, total_funcs, OUT_PATH))
