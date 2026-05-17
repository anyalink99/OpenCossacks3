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
    # === DMScript runtime root ===
    ("0x00705944", "GetDMScriptRoot",
     "Singleton getter for the DMScript runtime root TdwsUnit object. "
     "Body: lazy-init via factory FUN_005192f8(class_ref, 1, 'DMScript', 0). "
     "Returns DAT_00905134 (the singleton instance). "
     "All DWS-native callbacks that touch global engine state start by "
     "calling this getter. The chain (root + 0x4c) -> sub-manager -> field "
     "is how scripts reach map-gen state, AI-region state, etc."),

    # Players sub-manager getter (manager+0x4c, then +0x60)
    ("0x00705dbc", "GetPlayersCollection",
     "Returns the players-collection field from a sub-manager. Called as "
     "((sub_mgr = root.subAt0x4c); if (sub_mgr) return sub_mgr[0x60]; "
     "else return 0). Body size 14 bytes. Used in 100+ Get*Player* DWS "
     "callbacks."),

    # === Delphi RTL helpers (64-bit math on 32-bit ISA) ===
    ("0x00406718", "_System_Mul64",
     "Delphi RTL 64-bit multiplication helper (System unit). "
     "Returns 64-bit product in EDX:EAX."),
    ("0x004067b8", "_System_Add64",
     "Delphi RTL 64-bit addition helper. Returns 64-bit sum in EDX:EAX "
     "with carry propagation."),
    ("0x008484ac", "_System_PackInt64",
     "Delphi RTL helper for packing two 32-bit halves into an Int64 in "
     "EDX:EAX (low + high -> Int64)."),
    ("0x008484d0", "_System_UnpackInt64",
     "Delphi RTL helper for unpacking an Int64 in EDX:EAX into two 32-bit "
     "halves stored via var-pointer arguments."),

    # === Delphi RTL System.Random (the classical 32-bit LCG) ===
    # IMPORTANT: this mutates DAT_008f2008 (System.RandSeed),
    # NOT DAT_009048d4 (which is the SetRandomKey/RandomExt 64-bit seed).
    # So `Random()` and `RandomExt()` are on independent streams — see
    # findings/rng_implementation.md for the corrected picture.
    ("0x00403a28", "_System_Random",
     "Delphi RTL System._Random: 32-bit LCG that mutates the global "
     "RandSeed (DAT_008f2008) via 'seed := seed * 0x8088405 + 1'. "
     "Returns the new seed in EAX, which `Random()` interprets as float. "
     "This is INDEPENDENT of the 64-bit RandomKey seed used by SetRandomKey "
     "and RandomExt (DAT_009048d4/d8)."),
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
                    # Replace any prior anonymous-named comment with the fresh one
                    listing.setComment(addr, CU.PLATE_COMMENT,
                                       "anonymous-named: " + comment)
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
