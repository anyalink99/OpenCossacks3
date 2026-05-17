# -*- coding: utf-8 -*-
# Name anonymous functions (FUN_xxxxxxxx) that we've identified by hand from
# decompilation patterns. Idempotent: re-running just re-applies.
#
# Each entry is (address, name, optional_comment). Address is RVA from
# Ghidra; name is what we want to see in decompilations.
#
# Add an entry here when:
#   - the function is anonymous (FUN_xxxxxxxx in the database)
#   - its role is clear from decompilation patterns or from RTL conventions
#   - it appears in >= 2 already-decompiled functions
#
# Each addition makes every future decompilation cleaner via type/name
# propagation by Ghidra.
#
# @category Cossacks
# @runtime Jython

from ghidra.program.model.symbol import SourceType

# (address_hex, new_name, plate_comment)
NAMES = [
    # === Engine singletons ===
    ("0x00705944", "GetGameManager",
     "Singleton getter — returns pointer to root GameManager struct. "
     "Called as first step in dozens of native functions that lean into "
     "global engine state."),

    # === Delphi RTL helpers (64-bit math on 32-bit ISA) ===
    ("0x00406718", "_System_Mul64",
     "Delphi RTL 64-bit multiplication helper (System unit). "
     "Takes (mul_low, mul_high, ?, a_low, a_high), returns 64-bit product "
     "in EDX:EAX."),
    ("0x004067b8", "_System_Add64",
     "Delphi RTL 64-bit addition helper. Takes (a_low, a_high), returns "
     "64-bit sum in EDX:EAX with carry propagation."),
    ("0x008484ac", "_System_PackInt64",
     "Delphi RTL helper for packing two 32-bit halves into an Int64 in "
     "EDX:EAX (low + high -> Int64)."),
    ("0x008484d0", "_System_UnpackInt64",
     "Delphi RTL helper for unpacking an Int64 in EDX:EAX into two 32-bit "
     "halves stored via var-pointer arguments."),
    ("0x00403a28", "_System_Random",
     "Delphi RTL System._Random — the 32-bit LCG that mutates the global "
     "RandSeed (DAT_009048d4/d8) and returns a Float in [0, 1). Wrapped by "
     "DWS-native `Random`."),
]


def main():
    program = currentProgram
    fm = program.getFunctionManager()
    listing = program.getListing()
    af = program.getAddressFactory().getDefaultAddressSpace()

    named = 0
    not_found = 0
    already_named = 0
    failed = []

    for addr_hex, new_name, comment in NAMES:
        try:
            addr = af.getAddress(long(addr_hex, 16))
        except:
            addr = af.getAddress(int(addr_hex, 16))
        func = fm.getFunctionAt(addr)
        if func is None:
            not_found += 1
            print("  NOT FOUND: {} (expected {})".format(addr_hex, new_name))
            continue
        cur = func.getName()
        if cur == new_name:
            already_named += 1
            continue
        try:
            func.setName(new_name, SourceType.USER_DEFINED)
            if comment:
                from ghidra.program.model.listing import CodeUnit as CU
                cu = listing.getCodeUnitAt(addr)
                if cu is not None:
                    existing = cu.getComment(CU.PLATE_COMMENT) or ""
                    if "anonymous-named:" not in existing:
                        merged = (existing + "\n\nanonymous-named: " + comment).strip()
                        listing.setComment(addr, CU.PLATE_COMMENT, merged)
            named += 1
            print("  Renamed {} ({} -> {})".format(addr_hex, cur, new_name))
        except Exception as e:
            failed.append((addr_hex, new_name, str(e)))

    print("=" * 60)
    print("Renamed:        {}".format(named))
    print("Already named:  {}".format(already_named))
    print("Not found:      {}".format(not_found))
    print("Failed:         {}".format(len(failed)))
    if failed:
        print()
        for a, n, e in failed:
            print("  FAIL {} -> {} :: {}".format(a, n, e))


main()
