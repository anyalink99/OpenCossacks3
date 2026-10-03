# -*- coding: utf-8 -*-
# @category Cossacks
# @runtime Jython
"""Read-only reconstruction inventory. Run headless with -readOnly -noanalysis.

Arguments: output.json [expected SHA-256]. Fails on a stale Ghidra database.
Instruction boundaries and all owned function chunks are retained.
"""
import json
import os

args = getScriptArgs()
if not args:
    raise ValueError("Pass output.json and optionally expected SHA-256")
digest = currentProgram.getExecutableSHA256()
if len(args) > 1 and (digest or '').lower() != args[1].lower():
    raise ValueError("Ghidra binary mismatch: expected {}, database {} ({})".format(
        args[1], digest, currentProgram.getExecutablePath()))

fm = currentProgram.getFunctionManager()
listing = currentProgram.getListing()
rows = []
names = {}
for symbol in currentProgram.getSymbolTable().getAllSymbols(True):
    if symbol.getAddress().isMemoryAddress():
        names[symbol.getName(True)] = int(symbol.getAddress().getOffset())

for f in fm.getFunctions(True):
    if monitor.isCancelled():
        raise RuntimeError("Export cancelled")
    entry = f.getEntryPoint()
    ea = int(entry.getOffset())
    body = f.getBody()
    chunks = [[int(r.getMinAddress().getOffset()),
               int(r.getMaxAddress().getOffset()) + 1]
              for r in body.getAddressRanges()]
    instructions = []
    returns = set()
    for ins in listing.getInstructions(body, True):
        addr = int(ins.getAddress().getOffset())
        instructions.append([addr - ea, ins.getLength()])
        if ins.getMnemonicString().upper() in ('RET', 'RETF'):
            scalar = ins.getScalar(0)
            returns.add(int(scalar.getUnsignedValue()) if scalar else 0)
    target = f.getThunkedFunction(True) if f.isThunk() else None
    import_thunk = bool(target and target.isExternal())
    callers = f.getCallingFunctions(monitor)
    rows.append({"ea": ea, "end": max(c[1] for c in chunks),
                 "size": int(body.getNumAddresses()), "name": f.getName(),
                 "thunk": f.isThunk(), "import_thunk": import_thunk,
                 "library": False, "user_name": not f.getName().startswith('FUN_'),
                 "auto_name": f.getName().startswith('FUN_'), "user_type": False,
                 "callers": len(callers), "chunks": chunks,
                 "instructions": instructions, "returns": sorted(returns)})

sections = [{"name": b.getName(), "low": int(b.getStart().getOffset()),
             "high": int(b.getEnd().getOffset()) + 1}
            for b in currentProgram.getMemory().getBlocks() if b.isExecute()]
result = {"ranges": {str(f['ea']): {"name": f['name'], "chunks": [
              {"start": a, "end": b} for a, b in f['chunks']]} for f in rows},
          "snapshot": {"sha256": digest, "functions": rows, "classes": [],
                       "sections": sections, "names": names,
                       "adapter": "Ghidra", "input_path": currentProgram.getExecutablePath()}}
destination = os.path.abspath(args[0])
parent = os.path.dirname(destination)
if not os.path.isdir(parent):
    os.makedirs(parent)
with open(destination, 'wb') as output:
    output.write(json.dumps(result, separators=(',', ':')).encode('utf-8'))
print("Exported {} functions; SHA-256 {}; {}".format(len(rows), digest, destination))
