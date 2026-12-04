# Interface thunk blocks: V1 operands plus the real unit's layout (interface-thunk-witness-2-20261204)

Wave 13 THUNK, second batch. Versioned copy of [interface-thunk-witness-20261204](../interface-thunk-witness-20261204)
(rule Q-THUNK-1, extension of owner decision V1). Coordinator decision of 2026-12-04 (extension of V1 + Q-THUNK-1,
`.local/wave13/THUNK/QUESTIONS.md` Q-THUNK-2): the layout of an interface thunk block may come from the accepted
unit's own compile, combined with the V1 operand witness, provided every selected byte equals native and both
compiles use the pinned toolchain. No existing check is weakened.

## Why a second compile

The V1 witness class (declared in a witness unit, interface methods resolved to `dep_<VA>`) reproduces a class's
thunk heads, dispatch bodies, IMT slot mapping and IntfTable values, but DCC32 pads the int3 run after the last thunk
after the class's position in the unit being compiled (measured: TInterfacedObject gives 1 int3 in a witness unit, 2
in System). The run decides the distance of the IMTs and the IntfTable from the VMT, so ITW-1 selected only the jmp
operands and the leading int3. Compiling the class's real unit from accepted sources reproduces the run:

* TInterfacedObject: the accepted System.pas of the installed System layer (pascal-system-source, profile
  d7-system-unit-source-v1, pinned Delphi 7 DCC32), compiled by the layer's two commands (as
  system-builtin-typeinfo-20261201) into witness/SysIntfWitness.dpr, which only references the class;
* TInterfacedPersistent: the installed layer pascal-stock-rtl-property-20261120 (stock Classes.pas, profile
  d7-save-closure-no-carrier-assert-literals-v1), compiled by compiled-typeinfo-tails plan.compile_layer;
* TGraphic, TPicture: the installed layer pascal-vcl-107 (Graphics.pas); TTntAction, TTntHintAction,
  TTntCustomComboBox, TTntCustomListBox: the installed layer pascal-fast-tnt-112, settings variant `#1b1cbc39af71`
  (plan.layer_key; 54 of its 57 installed copies; the other variant lists the same sources in another order).

Both reproduce the native block exactly (every role at the same distance from the VMT with the native value). The
jmp operands are never taken from the layout compile: TInterfacedObject's targets were installed by a template round
under stub names (`QI`, `sub_004076F0`, `_Release`), so only the V1 witness binds them; for one rule, the V1 witness
binds TInterfacedPersistent's operands (0x42588C, 0x4258AC) as well.

## Rule ([witness.py](witness.py))

1. V1 gate (unchanged from ITW-1): the witness class in [witness/](witness) agrees with the native class in the whole
   interface implementation; every static thunk jumps to the only MAP public `<Class>.dep_<VA>`, VA = native target,
   VA an accepted ledger entry; int3 before the first thunk in both. Rows: jmp operands (`branch`) and the lead int3.
2. Layout gate (declared `layout` only): the installed layer settings equal the pinned [layers.json](layers.json);
   the real unit is compiled afresh with them; the class has one VMT of its name there; describe.model keeps an
   interface role (IntfTable count/GUID/IMT pointer/IOffset/getter, IMT slots, thunk heads, int3 tails, dispatch
   bodies; never jmp operands) only at the same distance from the VMT and width, and only when it encodes to the
   native bytes; the first thunk is at the same distance from the VMT and preceded by int3. IMT and IntfTable
   pointers are VMT-relative (`rel`).
3. Layout only (a declared layout and no V1 witness unit; the jmp operands belong to other routes): the layout
   witness must reproduce every interface role of the native class (no refusal); then the native int3 before the
   first thunk (int3 in both images, the byte DCC32 emits before the class's thunk block) is a row as well.

## Selection (inventory v6 of main 0ca8b7121, lab copy of INTEG10 inv-tinfo3): 186 B, 44 fields

| Class (VMT) | V1 rows | layout rows | bytes |
| --- | --- | --- | ---: |
| TInterfacedObject (0x4012C4) | QI/_AddRef/_Release operands, lead | IntfTable, 3 IMT slots, 3 heads, int3 tail | 77 |
| TCustomVariantType (0x418CBC) | _AddRef/_Release operands, lead | none | 9 |
| TInterfacedPersistent (0x4225C0) | _AddRef/_Release operands, lead | IntfTable, 3 IMT slots, QI dispatch body, 2 heads, int3 tail | 81 |
| TPersistentObject (0x89D150) | QI/_AddRef/_Release operands, lead | none | 13 |
| TGraphic (0x4304C8), TPicture (0x43061C), TTntAction (0x8D7F2C), TTntCustomComboBox (0x8DA61C), TTntCustomListBox (0x8DB414), TTntHintAction (0x8DFE58) | none | lead int3 (the rest of each block is already owned) | 6 |

TPersistentObject has no layout witness: its heads and dispatch bodies are already owned, and no accepted compile of
its unit gives the native int3 run (native 2; the accepted GLScene/OSW layers give 0 or 3), so its int3 run, IMT and
IntfTable stay unowned. Its V1 class differs from the native class only in that run (18 against 19 roles).
TCustomVariantType has no accepted compile of Variants.pas that reproduces its block (native run 0, the V1 unit 2);
its V1 rows only (the ITW-1 rule).

## Files and tests

witness.py, discover.py (`--report` lists layout refusals), verify.py (`--install`, `--inventory DIR`), physical.py
(chunk prefix `interface_thunk_witness_2_32/`), declarations.json, layers.json, selection.json, placements.json,
recovery-targets.json, inputs-sha256.json. [tests.py](tests.py) (12): the 8 V1 gate tests of ITW-1 and 4 layout
tests (an identical class yields every interface role with native values and no operand; another int3 run refuses
the tail; another dispatch body, GUID or IMT order is refused by value; another class name is refused; a layout-only
class yields the lead int3 only for a complete block with int3 before the first thunk in both images).

Installs after interface-thunk-witness-20261204 (two shared chunks). Full EXE, source-edit and runtime stages are
pending.
