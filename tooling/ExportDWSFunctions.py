# -*- coding: utf-8 -*-
# Export named DWS functions to JSON for inspection from outside Ghidra.
# @category Cossacks
# @runtime Jython

import json

OUT_PATH = r"C:\projects\other\cossacks-deep\derived\named_functions.json"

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
    # count incoming references (callers)
    callers = f.getCallingFunctions(monitor)
    n_callers = len(callers) if callers is not None else 0

    records.append({
        "name": name,
        "addr": str(entry),
        "body_size": body_size,
        "plate": plate,
        "n_callers": n_callers,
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
