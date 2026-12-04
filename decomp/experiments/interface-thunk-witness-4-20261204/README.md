# Interface thunks with dynamic dispatch: V1 operands (interface-thunk-witness-4-20261204)

Wave 13 THUNK2, fourth interface thunk batch. Versioned copy of
[interface-thunk-witness-2-20261204](../interface-thunk-witness-2-20261204) (rules Q-THUNK-1/Q-THUNK-2, extensions
of owner decision V1). Coordinator extension Q-THUNK2-3 (`.local/wave13/THUNK2/QUESTIONS.md`): one clause of the V1
gate accepts dynamic dispatch thunk bodies that differ only in the rel32 of their `call System.@FindDynaInst`.

## Why

TntButtons.TTntSpeedButton (VMT 0x8E5868) implements ITntGlyphButton (accepted pascal-fast-tnt-112 TntButtons.pas).
GetButtonGlyph is static; its thunk jumps to 0x8E63BC, installed by a template round under the stub name
`sub_008E63BC`, so compiled-thunk-targets cannot bind the operand by symbol. UpdateInternalGlyphList is a dynamic
method; its thunk is a dispatch body

    add eax,-$18C; push eax; push edx; push ecx; mov dx,-57; call System.@FindDynaInst; pop ecx; pop edx;
    xchg [esp],eax; ret

whose call rel32 depends on where the compile places the body and System's routine. A V1 witness (the real
declaration with method resolution clauses to `dep_<VA>`, [witness/TntButtonsThunks.pas](witness/TntButtonsThunks.pas))
reproduces every head and body, the dynamic index -57, the IMT slot mapping and the IntfTable values; only that rel32
differs, which the ITW-1 gate (bodies compared exactly) refuses.

## Rule ([witness.py](witness.py))

Unchanged V1 gate, except: a dispatch body may differ from the witness body only when both have the dynamic dispatch
shape (`add eax|[esp+4],-IOffset; push eax/edx/ecx; mov dx,index; call rel32; pop ecx; pop edx; xchg [esp],eax;
ret`), are byte-equal outside the call's rel32 (same IOffset, same dynamic index, same epilogue), the witness call
target is the only MAP public `@FindDynaInst` at its address inside the System code segment, and the native call
target is an accepted ledger entry (0x404794). Then the body's compiled bytes before the rel32 (through the call
opcode: IOffset, pushes, dynamic index) and after it (epilogue) are rows `thunk_<j>_dynamic_head`/`_tail`; the rel32
itself is not selected.

## Selection (guarded inventory v6 of main 3f63066a5, C:/Temp/integ10/inv-itw1): 24 B, 4 fields

| Class (VMT) | rows | bytes |
| --- | --- | ---: |
| TTntSpeedButton (0x8E5868) | GetButtonGlyph jmp operand (-> 0x8E63BC) 4, dynamic body head 13 and tail 6, lead int3 1 | 24 |

The rest of the block (heads, the QueryInterface dispatch body, the _AddRef/_Release operands, the int3 run, the IMT
and the IntfTable) is already owned. Not selected: the rel32 of the dynamic body's call (4 B; it would need a binding
of `System.@FindDynaInst` to the body that a template round installed as `_FindDynaInst`).

## Files and tests

witness.py (`dynamic_body`), discover.py (`--report`; never selects rows of the earlier batches),
verify.py (`--install`, `--inventory DIR`), physical.py (chunk prefix `interface_thunk_witness_4_32/`),
declarations.json, layers.json (empty: no layout witness), selection.json, placements.json, recovery-targets.json,
inputs-sha256.json. [tests.py](tests.py) (13): the 12 tests of interface-thunk-witness-2 and test_dynamic (a matching
dynamic body binds the static operands and yields its bytes outside the rel32; another dynamic index, IOffset or epilogue, a witness call to another public
or outside System, and an unaccepted native call target are refused).

Installs after interface-thunk-witness-3-20261204. Full EXE, source-edit and runtime stages are pending.
