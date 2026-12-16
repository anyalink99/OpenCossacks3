# -*- coding: utf-8 -*-
# Dump anonymous FUN_xxxxxxxx functions sorted by useful "namability" heuristics
# to a JSON file. Used to pick the next batch for NameKnownAnonymous.
#
# Output: derived/anonymous_candidates.json (top 500 by score).
#
# Scoring (rough):
#   score = callers_count + min(20, body_size/4) - is_imported_API * 100
#
# Higher score == more worth investigating manually. Typically:
#   - high callers + small body == singleton-like helper or getter
#   - high callers + medium body == utility used everywhere (math, conversion)
#   - low callers + huge body == rare-but-important specialised path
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
OUT_PATH = os.path.join(RESEARCH_ROOT, "derived", "anonymous_candidates.json")


def main():
    program = currentProgram
    fm = program.getFunctionManager()
    listing = program.getListing()

    records = []
    for f in fm.getFunctions(True):
        name = f.getName()
        if not (name.startswith("FUN_") or name.startswith("LAB_")):
            continue   # skip already-named
        entry = f.getEntryPoint()
        body_size = int(f.getBody().getNumAddresses())
        callers = f.getCallingFunctions(monitor)
        n_callers = len(callers) if callers is not None else 0
        callees = f.getCalledFunctions(monitor)
        n_callees = len(callees) if callees is not None else 0
        # Note caller names (truncated) so we can spot patterns
        caller_names = []
        if callers:
            sample = list(callers)[:5]
            caller_names = [c.getName() for c in sample]

        score = n_callers + min(20, body_size // 4) - (1 if "Stub" in name else 0)
        records.append({
            "addr": str(entry),
            "name": name,
            "body_size": body_size,
            "n_callers": n_callers,
            "n_callees": n_callees,
            "caller_sample": caller_names,
            "score": score,
        })

    # Sort by score desc
    records.sort(key=lambda r: -r["score"])
    top = records[:500]

    with open(OUT_PATH, "wb") as fp:
        fp.write(json.dumps({
            "total_anonymous": len(records),
            "top_500": top,
        }, indent=2).encode("utf-8"))

    print("Anonymous total: {}".format(len(records)))
    print("Exported top {} to {}".format(len(top), OUT_PATH))


main()
