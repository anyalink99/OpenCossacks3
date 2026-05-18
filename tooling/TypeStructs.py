# -*- coding: utf-8 -*-
# Define and apply known struct layouts to Ghidra's type system.
#
# Strategy: only define structs we actually understand at the field level.
# Tiny partial structs are fine — Ghidra will treat fields beyond our
# declared size as if they were undefined (which they are, to us).
#
# Re-runnable. Adds DataTypes to /Cossacks category in DataTypeManager.
#
# @category Cossacks
# @runtime Jython

from ghidra.program.model.data import (
    CategoryPath,
    StructureDataType,
    IntegerDataType,
)
from ghidra.program.model.symbol import SourceType


def get_or_create_struct(dtm, category, name, size_bytes):
    """Get existing struct or create a new one of given size."""
    cat = dtm.createCategory(CategoryPath(category))
    existing = cat.getDataType(name)
    if existing is not None:
        # If size matches, reuse; else delete and recreate
        if existing.getLength() == size_bytes:
            return existing
        dtm.remove(existing, None)
    s = StructureDataType(CategoryPath(category), name, size_bytes)
    cat.addDataType(s, None)
    return cat.getDataType(name)


def add_field(struct, offset, dt, name):
    """Place a field at the given offset, replacing any existing one."""
    try:
        struct.replaceAtOffset(offset, dt, dt.getLength(), name, "")
    except:
        # If replaceAtOffset is not available (older API), use insertAtOffset
        try:
            struct.insertAtOffset(offset, dt, dt.getLength(), name, "")
        except:
            # Last resort: clearAtOffset then insertAtOffset
            try:
                struct.clearAtOffset(offset)
            except:
                pass
            struct.insertAtOffset(offset, dt, dt.getLength(), name, "")


def main():
    program = currentProgram
    dtm = program.getDataTypeManager()

    # === MapGenState: struct holding the map-generator 64-bit seed ===
    # Size: at least 32 bytes (we know +0x18 + 4 = 0x1c + 4 = 0x20 used).
    # Extend a bit for safety.
    mapgen = get_or_create_struct(dtm, "/Cossacks", "MapGenState", 0x40)
    add_field(mapgen, 0x18, IntegerDataType(), "seed_lo")
    add_field(mapgen, 0x1c, IntegerDataType(), "seed_hi")
    print("Defined MapGenState (size 0x40):")
    print("  +0x18  int   seed_lo")
    print("  +0x1c  int   seed_hi")

    # === GlobalMapGenState: similar but seed at +0x108 ===
    gmapgen = get_or_create_struct(dtm, "/Cossacks", "GlobalMapGenState", 0x120)
    add_field(gmapgen, 0x108, IntegerDataType(), "seed_lo")
    add_field(gmapgen, 0x10c, IntegerDataType(), "seed_hi")
    print()
    print("Defined GlobalMapGenState (size 0x120):")
    print("  +0x108 int   seed_lo")
    print("  +0x10c int   seed_hi")

    # === TStateMachine: per-entity FSM object ===
    # Fields confirmed from state/machine.c reads:
    #   +0x08 — current state ptr (next deref +0x08 = state name PChar)
    #   +0x10 — taghandle (execution context, set/cleared by ExecuteState)
    #   +0x18 — variables collection ptr (passed to Variable Get/Set funcs)
    # Size: at least 0x20; padded to 0x40 for safety.
    from ghidra.program.model.data import PointerDataType
    tsm = get_or_create_struct(dtm, "/Cossacks", "TStateMachine", 0x40)
    add_field(tsm, 0x08, PointerDataType(), "current_state")
    add_field(tsm, 0x10, IntegerDataType(), "taghandle")
    add_field(tsm, 0x18, PointerDataType(), "variables")
    print()
    print("Defined TStateMachine (size 0x40):")
    print("  +0x08 ptr  current_state")
    print("  +0x10 int  taghandle")
    print("  +0x18 ptr  variables")

    # === TList: Delphi TList container ===
    # Layout (standard Delphi TList from classes.pas):
    #   +0x00  vtable
    #   +0x04  items_ptr  (pointer to array of pointer)
    #   +0x08  count
    #   +0x0c  capacity
    tlist = get_or_create_struct(dtm, "/Cossacks", "TList", 0x10)
    add_field(tlist, 0x04, PointerDataType(PointerDataType()), "items")
    add_field(tlist, 0x08, IntegerDataType(), "count")
    add_field(tlist, 0x0c, IntegerDataType(), "capacity")
    print()
    print("Defined TList (size 0x10):")
    print("  +0x04 ptr*  items")
    print("  +0x08 int   count")
    print("  +0x0c int   capacity")

    print()
    print("Note: these are PARTIAL structs (only fields we've identified).")
    print("Other offsets in these structures are not typed — that's intentional.")
    print()
    print("Structs are now in DataTypeManager under /Cossacks/. To use them:")
    print("  - In Ghidra: select a pointer in decompilation, retype to 'MapGenState *'.")
    print("  - In script: load via dtm.getDataType('/Cossacks/MapGenState').")
    print("This script does NOT auto-apply them to call sites — that's a separate")
    print("pass when we understand which sites produce these pointers.")


main()
