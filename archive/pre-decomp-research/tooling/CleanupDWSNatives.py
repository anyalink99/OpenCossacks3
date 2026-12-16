# -*- coding: utf-8 -*-
# Cleanup pass for the 4856 DWS native functions.
#
# Reads derived/dws_native_signatures.json, parses each Pascal signature,
# applies to the corresponding Ghidra function:
#   - Calling convention __register (Delphi register: EAX/EDX/ECX/stack auto)
#   - Parameter names from the signature
#   - Parameter types mapped Pascal -> Ghidra
#   - Return type (auto-storage by convention)
#
# After this pass, decompilations of DWS natives stop showing
# `in_stack_00000004`, `param_N`, `extraout_EDX`, and spurious `undefined4`
# for things whose type we actually know from the Pascal signature.
#
# Idempotent: re-running just reapplies the same signatures.
#
# @category Cossacks
# @runtime Jython

import json
import os

from ghidra.program.model.symbol import SourceType
from ghidra.program.model.listing import (
    Function,
    ParameterImpl,
)
from ghidra.program.model.data import (
    IntegerDataType,
    UnsignedIntegerDataType,
    UnsignedShortDataType,
    LongLongDataType,
    FloatDataType,
    DoubleDataType,
    LongDoubleDataType,
    BooleanDataType,
    ByteDataType,
    CharDataType,
    PointerDataType,
    VoidDataType,
)

RESEARCH_ROOT = os.environ.get(
    "COSSACKS_RESEARCH_ROOT",
    os.path.dirname(os.path.dirname(os.path.abspath(sourceFile.getAbsolutePath())))
    if "sourceFile" in globals()
    else os.getcwd(),
)
SIG_JSON = os.environ.get(
    "COSSACKS_SIGS_JSON",
    os.path.join(RESEARCH_ROOT, "derived", "dws_native_signatures.json"),
)
# DWS native are stdcall — they're callbacks called by the DWS engine which
# pushes args on the stack and the callee cleans up. Body sizes confirm:
# `SetRandomKey` is 23 bytes, which fits `mov eax,[esp+4]; mov [DAT_],eax;
# mov edx,eax; sar edx,31; mov [DAT_],edx; ret 4` — classic stdcall.
# We tried __register first but the decompiler still showed `in_stack_*`
# because the actual code reads from [esp+4], not EAX.
CONVENTION = "__stdcall"


def pascal_to_ghidra(type_str, modifier=None):
    """Map a Pascal type name to a Ghidra DataType."""
    if type_str is None:
        return None
    t = type_str.strip().lower()

    is_open_array = False
    if t.startswith("array of "):
        is_open_array = True
        t = t[len("array of "):].strip()

    base = None
    if t in ("integer", "longint", "smallint"):
        base = IntegerDataType()
    elif t in ("cardinal", "longword", "dword", "uint32"):
        base = UnsignedIntegerDataType()
    elif t == "word":
        base = UnsignedShortDataType()
    elif t in ("shortint", "byte"):
        base = ByteDataType()
    elif t == "int64":
        base = LongLongDataType()
    elif t in ("float", "single"):
        base = FloatDataType()
    elif t == "double":
        base = DoubleDataType()
    elif t == "extended":
        base = LongDoubleDataType()
    elif t == "boolean":
        base = BooleanDataType()
    elif t in ("string", "ansistring", "widestring", "shortstring"):
        base = PointerDataType(CharDataType())
    elif t in ("pointer", "phandle"):
        base = PointerDataType()
    elif t.startswith("t") or t.startswith("p"):
        # Unknown class-like or pointer-like -> raw pointer
        base = PointerDataType()
    else:
        base = IntegerDataType()

    if is_open_array:
        return PointerDataType(base)
    if modifier in ("var", "out"):
        return PointerDataType(base)
    return base


def return_data_type(returns_str):
    if not returns_str:
        return VoidDataType()
    return pascal_to_ghidra(returns_str)


def main():
    with open(SIG_JSON, "rb") as f:
        data = json.loads(f.read().decode("utf-8"))
    sigs = data["signatures"]
    print("Loaded {} signatures".format(len(sigs)))

    program = currentProgram
    fm = program.getFunctionManager()

    # Build index by name
    name_idx = {}
    for f in fm.getFunctions(True):
        name_idx.setdefault(f.getName(), []).append(f)

    applied = 0
    not_found = 0
    failed = 0
    samples_failed = []

    monitor.initialize(len(sigs))
    for sig in sigs:
        if monitor.isCancelled():
            break
        monitor.incrementProgress(1)
        name = str(sig["name"])
        cands = name_idx.get(name)
        if not cands:
            not_found += 1
            continue
        func = cands[0]

        try:
            params_meta = sig.get("params", []) or []
            ret_dt = return_data_type(sig.get("returns"))

            # Build parameters (storage will be assigned by convention)
            new_params = []
            for p_meta in params_meta:
                dt = pascal_to_ghidra(p_meta["type"], p_meta.get("modifier"))
                pname = p_meta["name"] or "p{}".format(len(new_params))
                # ParameterImpl with no storage -> auto by convention
                new_params.append(
                    ParameterImpl(pname, dt, program)
                )

            # Reset to dynamic storage first (undo any prior custom-storage runs)
            func.setCustomVariableStorage(False)
            # Set the convention -> EAX/EDX/ECX/stack auto-allocation
            func.setCallingConvention(CONVENTION)
            # Apply parameters with dynamic storage by convention
            func.replaceParameters(
                new_params,
                Function.FunctionUpdateType.DYNAMIC_STORAGE_FORMAL_PARAMS,
                True,
                SourceType.USER_DEFINED,
            )
            func.setReturnType(ret_dt, SourceType.USER_DEFINED)
            applied += 1

        except Exception as e:
            failed += 1
            if len(samples_failed) < 10:
                samples_failed.append((name, str(e)))

    print("=" * 60)
    print("Applied:    {}".format(applied))
    print("Not found:  {}".format(not_found))
    print("Failed:     {}".format(failed))
    if samples_failed:
        print()
        print("First failures:")
        for n, msg in samples_failed:
            print("  {} :: {}".format(n, msg))


main()
