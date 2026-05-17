# -*- coding: utf-8 -*-
# Apply precise signatures to the RTL helpers we named earlier.
# Uses FunctionDefinitionDataType API (CParser.parseFunctionSignature
# is not available in Ghidra 12.x Jython).
#
# After this, Ghidra propagates the return types into all callers,
# eliminating `undefined4` / `extraout_EDX` noise around 64-bit math.
#
# Idempotent.
#
# @category Cossacks
# @runtime Jython

from ghidra.app.cmd.function import ApplyFunctionSignatureCmd
from ghidra.program.model.symbol import SourceType
from ghidra.program.model.data import (
    FunctionDefinitionDataType,
    ParameterDefinitionImpl,
    Undefined4DataType,
    IntegerDataType,
    UnsignedIntegerDataType,
    PointerDataType,
    VoidDataType,
)


def make_sig(name, return_type, params):
    """params is a list of (param_name, data_type) tuples."""
    sig = FunctionDefinitionDataType(name)
    sig.setReturnType(return_type)
    pdefs = [
        ParameterDefinitionImpl(pn, pt, "") for (pn, pt) in params
    ]
    sig.setArguments(pdefs)
    return sig


# Strategy: return type = undefined4 (NOT long long, which triggers Ghidra to
# add `(longlong *)` casts at call sites). Param types = int. High half of
# 64-bit returns shows up naturally as `extraout_EDX` in callers — which is
# the correct semantic representation of EDX:EAX returns in Ghidra's model.
SIGS = [
    ("_System_Mul64", Undefined4DataType(), [
        ("mul_lo", IntegerDataType()),
        ("mul_hi", IntegerDataType()),
        ("_unused_ecx", IntegerDataType()),
        ("a_lo", IntegerDataType()),
        ("a_hi", IntegerDataType()),
    ]),
    ("_System_Add64", Undefined4DataType(), [
        ("a_lo", UnsignedIntegerDataType()),
        ("a_hi", UnsignedIntegerDataType()),
    ]),
    ("_System_PackInt64", Undefined4DataType(), [
        ("lo", IntegerDataType()),
        ("hi", IntegerDataType()),
    ]),
    ("_System_UnpackInt64", VoidDataType(), [
        ("out_lo", PointerDataType(IntegerDataType())),
        ("out_hi", PointerDataType(IntegerDataType())),
        ("_unused_ecx", IntegerDataType()),
        ("in_lo", IntegerDataType()),
        ("in_hi", IntegerDataType()),
    ]),
    ("_System_Random", Undefined4DataType(), []),
]


def main():
    program = currentProgram
    fm = program.getFunctionManager()

    # Build index by name
    name_idx = {}
    for f in fm.getFunctions(True):
        name_idx.setdefault(f.getName(), []).append(f)

    applied = 0
    not_found = 0
    failed = []

    for sig_name, ret_dt, params in SIGS:
        cands = name_idx.get(sig_name)
        if not cands:
            not_found += 1
            print("  NOT FOUND: {}".format(sig_name))
            continue
        func = cands[0]
        try:
            # Switch to __register: Delphi register convention.
            # This handles EAX/EDX/ECX params AND Int64 return through EDX:EAX.
            func.setCustomVariableStorage(False)
            func.setCallingConvention("__register")
            sig = make_sig(sig_name, ret_dt, params)
            cmd = ApplyFunctionSignatureCmd(func.getEntryPoint(), sig,
                                            SourceType.USER_DEFINED)
            ok = cmd.applyTo(program)
            if ok:
                # Re-set convention after applyTo (cmd may reset it)
                func.setCallingConvention("__register")
                applied += 1
                print("  Applied: {}".format(sig_name))
            else:
                failed.append((sig_name, "applyTo returned False"))
        except Exception as e:
            failed.append((sig_name, str(e)))

    print("=" * 60)
    print("Applied:    {}".format(applied))
    print("Not found:  {}".format(not_found))
    print("Failed:     {}".format(len(failed)))
    if failed:
        for n, e in failed:
            print("  FAIL {} :: {}".format(n, e))


main()
