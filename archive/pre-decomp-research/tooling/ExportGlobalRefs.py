# -*- coding: utf-8 -*-
# Export named DATA symbols (DAT_xxxxxxxx + named globals) with reference counts.
# Output: derived/data_globals.json — { addr → { name, n_refs, sample_xrefs[] } }
#
# Use: ranks DAT_xxx globals by usage; top-N are highest-leverage candidates
# for manual naming (e.g., DAT_009048d4 = RandomKey64 lo half).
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
OUT_PATH = os.path.join(RESEARCH_ROOT, "derived", "data_globals.json")

st = currentProgram.getSymbolTable()
rm = currentProgram.getReferenceManager()
listing = currentProgram.getListing()
mem = currentProgram.getMemory()

records = []
for sym in st.getAllSymbols(True):
    if sym is None:
        continue
    name = sym.getName()
    # Filter: only data symbols (not functions/labels in code)
    addr = sym.getAddress()
    block = mem.getBlock(addr)
    if block is None or block.isExecute():
        continue
    # Only consider auto-DAT_ symbols + user-named in data — skip LAB_ etc.
    if not (name.startswith("DAT_") or name.startswith("PTR_") or
            (sym.getSource() is not None and not name.startswith("FUN_") and not name.startswith("LAB_"))):
        continue
    n_refs = rm.getReferenceCountTo(addr)
    if n_refs == 0:
        continue
    sample = []
    refs_iter = rm.getReferencesTo(addr)
    for r in refs_iter:
        from_addr = r.getFromAddress()
        from_func = currentProgram.getFunctionManager().getFunctionContaining(from_addr)
        from_name = from_func.getName() if from_func else "?"
        sample.append({"from": str(from_addr), "in": from_name})
        if len(sample) >= 5:
            break
    records.append({
        "addr": str(addr),
        "name": name,
        "n_refs": n_refs,
        "sample_xrefs": sample,
        "block": block.getName(),
    })

records.sort(key=lambda r: -r["n_refs"])

payload = {
    "total_data_symbols": len(records),
    "top_500": records[:500],
}
with open(OUT_PATH, "wb") as fp:
    fp.write(json.dumps(payload, indent=2).encode("utf-8"))

print("Exported {} data globals (top 500 saved) to {}".format(len(records), OUT_PATH))
print("Top 10 by reference count:")
for r in records[:10]:
    print("  {:>5d} refs  {:12s}  {}".format(r["n_refs"], r["addr"], r["name"]))
