# -*- coding: utf-8 -*-
# Reset signatures of named RTL helpers to undefined / void.
# Our earlier attempt at typing (TypeRTLHelpers.py) created more noise
# than it removed (Ghidra interpreted `long long` returns as if callers
# passed an output pointer, producing weird `(longlong *)` casts at
# call sites). Going back to undefined is cleaner — Ghidra's auto-analysis
# already understood the call signatures well enough.
#
# Idempotent.
#
# @category Cossacks
# @runtime Jython

from ghidra.program.model.symbol import SourceType
from ghidra.program.model.listing import Function
from ghidra.program.model.data import (
    Undefined4DataType,
    VoidDataType,
)

NAMES = [
    "_System_Mul64",
    "_System_Add64",
    "_System_PackInt64",
    "_System_UnpackInt64",
    "_System_Random",
]


def main():
    program = currentProgram
    fm = program.getFunctionManager()

    name_idx = {}
    for f in fm.getFunctions(True):
        name_idx.setdefault(f.getName(), []).append(f)

    reset = 0
    not_found = 0

    for n in NAMES:
        cands = name_idx.get(n)
        if not cands:
            not_found += 1
            print("  NOT FOUND: {}".format(n))
            continue
        func = cands[0]
        try:
            func.setCustomVariableStorage(False)
            func.setCallingConvention("__register")
            func.replaceParameters(
                [],
                Function.FunctionUpdateType.DYNAMIC_STORAGE_FORMAL_PARAMS,
                True,
                SourceType.USER_DEFINED,
            )
            func.setReturnType(Undefined4DataType(), SourceType.USER_DEFINED)
            reset += 1
            print("  Reset: {}".format(n))
        except Exception as e:
            print("  FAIL {} :: {}".format(n, e))

    print("=" * 60)
    print("Reset:     {}".format(reset))
    print("Not found: {}".format(not_found))


main()
