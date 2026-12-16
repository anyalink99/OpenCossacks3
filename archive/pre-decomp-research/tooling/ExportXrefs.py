# -*- coding: utf-8 -*-
# Export the per-function call graph (callers + callees) to JSON.
# Replaces re-decompiling a function just to see who calls / what it calls.
#
# Output: derived/xrefs.json
#   {
#     "_Topology_FindPathAroundCollision": {
#       "addr": "007dfe14",
#       "callers": ["FUN_007db9c8", "TopologyGetPathAroundCollision"],
#       "callees": ["_Topology_FloodSearch", "_World_IsCellWalkable", ...]
#     },
#     ...
#   }
#
# Skips entries with too many callers (cap = SKIP_THRESHOLD) — those are
# RTL helpers like _System_LStrClr (1700+ callers) where the full list
# bloats the JSON and isn't useful for tracing. Keeps just the count.
#
# Both `callers` and `callees` are lists of NAMES (not addresses). For
# anonymous functions the name is FUN_xxxxxxxx as Ghidra knows them.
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
OUT_PATH = os.path.join(RESEARCH_ROOT, "derived", "xrefs.json")
SKIP_THRESHOLD = 250  # if more callers/callees than this, store count only

fm = currentProgram.getFunctionManager()

graph = {}
total = 0
skipped_callers = 0
skipped_callees = 0
for f in fm.getFunctions(True):
    total += 1
    name = f.getName()
    addr = str(f.getEntryPoint())
    entry = {"addr": addr}

    callers = f.getCallingFunctions(monitor)
    if callers is None:
        entry["callers"] = []
    else:
        cnames = sorted(set(c.getName() for c in callers))
        if len(cnames) > SKIP_THRESHOLD:
            entry["callers_count"] = len(cnames)
            entry["callers_truncated"] = True
            skipped_callers += 1
        else:
            entry["callers"] = cnames

    callees = f.getCalledFunctions(monitor)
    if callees is None:
        entry["callees"] = []
    else:
        cnames = sorted(set(c.getName() for c in callees))
        if len(cnames) > SKIP_THRESHOLD:
            entry["callees_count"] = len(cnames)
            entry["callees_truncated"] = True
            skipped_callees += 1
        else:
            entry["callees"] = cnames

    graph[name] = entry

payload = {
    "total_functions": total,
    "skip_threshold": SKIP_THRESHOLD,
    "skipped_callers_count": skipped_callers,
    "skipped_callees_count": skipped_callees,
    "graph": graph,
}

with open(OUT_PATH, "wb") as fp:
    fp.write(json.dumps(payload, indent=2).encode("utf-8"))

print("Exported xref graph for {} functions to {}".format(total, OUT_PATH))
print("  callers truncated: {}, callees truncated: {}".format(
    skipped_callers, skipped_callees))
