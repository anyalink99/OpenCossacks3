# Annotate cossacks.exe with DWS native signatures from our JSON
# @category Cossacks
# @runtime Jython

import json
import os
from ghidra.program.model.symbol import SourceType
from ghidra.program.model.listing import CodeUnit

RESEARCH_ROOT = os.environ.get(
    "COSSACKS_RESEARCH_ROOT",
    os.path.dirname(os.path.dirname(os.path.abspath(sourceFile.getAbsolutePath())))
    if "sourceFile" in globals()
    else os.getcwd(),
)
JSON_PATH = os.environ.get(
    "COSSACKS_SIGS_JSON",
    os.path.join(RESEARCH_ROOT, "derived", "dws_native_signatures.json"),
)

def to_addr(va_str):
    return currentProgram.getAddressFactory().getDefaultAddressSpace().getAddress(
        long(va_str, 16))

def main():
    with open(JSON_PATH, "rb") as f:
        data = json.loads(f.read().decode("utf-8"))
    sigs = data["signatures"]
    print("Loaded {} signatures".format(len(sigs)))

    fm = currentProgram.getFunctionManager()
    listing = currentProgram.getListing()
    renamed = created = skipped = missing = 0

    monitor.initialize(len(sigs))
    for sig in sigs:
        if monitor.isCancelled():
            break
        monitor.incrementProgress(1)
        name = str(sig["name"])
        try:
            addr = to_addr(sig["rva"])
        except:
            missing += 1
            continue

        func = fm.getFunctionAt(addr)
        if func is None:
            try:
                func = createFunction(addr, name)
                if func is not None:
                    created += 1
                else:
                    missing += 1
                    continue
            except:
                missing += 1
                continue
        else:
            try:
                func.setName(name, SourceType.USER_DEFINED)
                renamed += 1
            except:
                skipped += 1

        raw = sig.get("raw", "")
        if raw:
            listing.setComment(addr, CodeUnit.PLATE_COMMENT,
                               "DWS-native: " + str(raw).strip())

    print("=" * 40)
    print("Renamed: {}".format(renamed))
    print("Created: {}".format(created))
    print("Skipped: {}".format(skipped))
    print("Missing: {}".format(missing))
    print("Total processed: {}".format(renamed + created + skipped + missing))

main()
