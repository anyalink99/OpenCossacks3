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
    CategoryPath,
    FunctionDefinitionDataType,
    ParameterDefinitionImpl,
    Undefined4DataType,
    IntegerDataType,
    UnsignedIntegerDataType,
    PointerDataType,
    VoidDataType,
)


def _struct_ptr(dtm, name):
    """Get pointer-to /Cossacks/<name> struct from DTM, or generic ptr."""
    dt = dtm.getDataType(CategoryPath("/Cossacks"), name)
    if dt is None:
        return PointerDataType()
    return PointerDataType(dt)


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
from ghidra.program.model.data import (
    BooleanDataType,
    CharDataType,
)

SIGS = [
    # === 64-bit math helpers ===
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

    # === AnsiString lifecycle ===
    ("_System_LStrClr", PointerDataType(CharDataType()), [
        ("destPtr", PointerDataType(PointerDataType(CharDataType()))),
    ]),
    ("_System_LStrAsg", VoidDataType(), [
        ("dest", PointerDataType(PointerDataType(CharDataType()))),
        ("src", PointerDataType(CharDataType())),
    ]),
    ("_System_LStrEqu", BooleanDataType(), [
        ("a", PointerDataType(CharDataType())),
        ("b", PointerDataType(CharDataType())),
    ]),
    ("_System_LStrArrayClr", VoidDataType(), [
        ("array_ptr", PointerDataType(PointerDataType(CharDataType()))),
        ("count", IntegerDataType()),
    ]),

    # === Type and object lifecycle ===
    ("_System_IsClass", BooleanDataType(), [
        ("obj", PointerDataType()),
        ("classref", PointerDataType()),
    ]),
    ("_TObject_Free", VoidDataType(), [
        ("obj", PointerDataType()),
    ]),
    ("_System_FinalizeRecord", VoidDataType(), [
        ("rec", PointerDataType()),
    ]),

    # === Handle validators (return validated handle or 0) ===
    ("ValidateGameObjectHandle", IntegerDataType(), [
        ("root", PointerDataType()),
        ("handle", IntegerDataType()),
    ]),
    ("ValidateStateMachineHandle", IntegerDataType(), [
        ("root", PointerDataType()),
        ("handle", IntegerDataType()),
    ]),
    ("ValidateAIRegionHandle", IntegerDataType(), [
        ("root", PointerDataType()),
        ("handle", IntegerDataType()),
    ]),

    # === Engine getters ===
    ("GetDMScriptRoot", PointerDataType(), []),
    ("GetGUIRoot", PointerDataType(), [
        ("submanager", PointerDataType()),
    ]),
    ("GetCameraManager", PointerDataType(), [
        ("submanager", PointerDataType()),
    ]),
    ("GetCameraInfoManager", PointerDataType(), [
        ("submanager", PointerDataType()),
    ]),
    ("GetCameraTrackManager", PointerDataType(), []),
    ("GetAIRegionManager", PointerDataType(), []),
    ("GetCurrentExecutionTarget", PointerDataType(), [
        ("root", PointerDataType()),
    ]),
    ("IsCurrentExecutionTargetGameObject", BooleanDataType(), [
        ("root", PointerDataType()),
    ]),
    ("GetPlayersCollection", PointerDataType(), [
        ("submanager", PointerDataType()),
    ]),

    # === Phase 3 — newly named ===
    ("_TList_GetItem", PointerDataType(), [
        ("list", PointerDataType()),
        ("index", IntegerDataType()),
    ]),
    ("ResolveTaggedHandle", PointerDataType(), [
        ("root", PointerDataType()),
        ("packed_handle", IntegerDataType()),
    ]),
    ("ValidatePlayerHandle", IntegerDataType(), [
        ("root", PointerDataType()),
        ("handle", IntegerDataType()),
    ]),
    ("GetUIRootManager", PointerDataType(), [
        ("submanager", PointerDataType()),
    ]),
    ("GetSoundManager", PointerDataType(), [
        ("submanager", PointerDataType()),
    ]),
    ("BehaviourClassByName", PointerDataType(), [
        ("classname", PointerDataType(CharDataType())),
    ]),
    ("BehaviourListFindByClass", PointerDataType(), [
        ("obj", PointerDataType()),
        ("classref", PointerDataType()),
    ]),
    ("BehaviourListClear", VoidDataType(), [
        ("self", PointerDataType()),
    ]),
    ("BehaviourListAdd", VoidDataType(), [
        ("list", PointerDataType()),
        ("behaviour", PointerDataType()),
    ]),
    ("BehaviourListIndexOf", IntegerDataType(), [
        ("list", PointerDataType()),
        ("behaviour", PointerDataType()),
    ]),
]


def main():
    program = currentProgram
    fm = program.getFunctionManager()
    dtm = program.getDataTypeManager()

    # ===== Late-bound signatures: return-typed via Cossacks structs.
    # These overrides take precedence — they let Ghidra propagate field
    # access (e.g. iVar1->position_x) into callers transitively.
    SIGS.append(("ValidateGameObjectHandle", _struct_ptr(dtm, "TGameObject"), [
        ("root", PointerDataType()),
        ("handle", IntegerDataType()),
    ]))
    SIGS.append(("ValidateStateMachineHandle", _struct_ptr(dtm, "TStateMachine"), [
        ("root", PointerDataType()),
        ("handle", IntegerDataType()),
    ]))
    SIGS.append(("ValidatePlayerHandle", _struct_ptr(dtm, "TPlayer"), [
        ("root", PointerDataType()),
        ("handle", IntegerDataType()),
    ]))
    # GetDMScriptRoot → DMScriptRoot* — biggest cascade: every getter that
    # starts with `root = GetDMScriptRoot()` then dereferences offsets becomes
    # `root->submanager->cadencer` instead of `*(int*)(*(int*)(root+0x4c)+0x70)`.
    SIGS.append(("GetDMScriptRoot", _struct_ptr(dtm, "DMScriptRoot"), []))
    # GetPlayersCollection: param is the submanager → type as TGameSubManager*.
    # Return stays untyped (the Players collection isn't itself a typed struct).
    SIGS.append(("GetPlayersCollection", PointerDataType(), [
        ("submanager", _struct_ptr(dtm, "TGameSubManager")),
    ]))
    # _Collection_* helpers — type the receiver as TCollection_Internal* so
    # the +0xc count / +0x10 capacity / +0x14 grow chains in callers turn
    # into named field accesses (obj->count, obj->capacity, etc.).
    SIGS.append(("_Collection_Count", IntegerDataType(), [
        ("self", _struct_ptr(dtm, "TCollection_Internal")),
    ]))
    SIGS.append(("_Collection_GetItem", PointerDataType(), [
        ("self", _struct_ptr(dtm, "TCollection_Internal")),
        ("idx", IntegerDataType()),
    ]))
    SIGS.append(("_Collection_Add", IntegerDataType(), [
        ("self", _struct_ptr(dtm, "TCollection_Internal")),
        ("value", PointerDataType()),
    ]))
    SIGS.append(("_Collection_SetCapacity", VoidDataType(), [
        ("self", _struct_ptr(dtm, "TCollection_Internal")),
        ("new_capacity", IntegerDataType()),
    ]))
    SIGS.append(("_Collection_IndexOf", IntegerDataType(), [
        ("self", _struct_ptr(dtm, "TCollection_Internal")),
        ("value", PointerDataType()),
    ]))
    SIGS.append(("_Collection_HighIndex", IntegerDataType(), [
        ("self", _struct_ptr(dtm, "TCollection_Internal")),
    ]))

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
