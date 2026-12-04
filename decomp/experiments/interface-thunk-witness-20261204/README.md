# Interface thunk operands bound by V1 witness classes (interface-thunk-witness-20261204)

Wave 13 THUNK. Coordinator decision under the standing rule of 2026-12-04 17:00 (extension of owner decision V1 of
2026-12-02: "interface methods bound to installed bodies via dep_<VA> and method resolution clauses"; see
`.local/wave13/THUNK/QUESTIONS.md` Q-THUNK-1). No existing check is weakened; every selected byte is compared with the
native image.

## What is left of an interface thunk block

A Delphi class that implements interfaces carries, before its VMT, `[int3][thunks][int3 run][IMTs][IntfTable]`. A
static thunk is `add eax|[esp+4], -IOffset; jmp method`. compiled-typeinfo-tails-20261130 owns heads, dispatch bodies,
IMTs and IntfTables when a paired installed layer reproduces them; compiled-thunk-targets-20261130 (binding rule v1)
owns a `jmp` operand when the paired layer's MAP public at the compiled target equals the MAP public of the installed
body at the native target. That fails when the target body was installed by a template round under a stub name:
TInterfacedObject.QueryInterface/_AddRef/_Release (0x4076C8 `QI`, 0x4076F0 `sub_004076F0`, 0x407704 `_Release`),
shared by every class that inherits them, THelpManager.GetHandle/ShowTableOfContents, TMREWS.BeginRead, ... A DCC32
compile of the stock 7.1 units names every one of these targets (`TInterfacedObject.QueryInterface`,
`THelpManager.GetHandle`, ...), so the operands are the class declarations' own bytes; only the binding is missing.

## Rule

[witness/](witness) declares each class as its real unit does (parent, fields, implemented interfaces, the virtual
methods that the native thunks dispatch through VMT slots), and resolves every statically dispatched interface method
by a method resolution clause to a `dep_<VA>` boundary (empty body), VA = the installed body the native thunk jumps to
(owner decision V1; precedent class-metadata-witness-7-20261202's TPersistentObject). The witness library is compiled
afresh with the pinned Delphi 7.1 DCC32 and library; [witness.py](witness.py) `gate()` requires the whole interface
implementation to agree with the native class:

* IntfTable: entry count, GUID, IOffset, getter, and the IMT of every entry;
* IMTs: count, length, and every slot pointing to the thunk of the same index;
* thunks: count, kind, head bytes, dispatch-body bytes, distance from the first thunk;
* every static witness thunk jumps to the only detailed-MAP public at its target, `<Class>.dep_<VA>`, with VA = the
  native thunk's target and VA an accepted ledger entry (recovery/accepted.json);
* the byte before the first thunk is int3 in both images.

Selected: the native `jmp` operands (`branch` model: bound body minus the end of the operand, placement `addr@<va>`
via `['dep', 'dep_<VA>']`) and the leading int3 (`raw` cc), when unowned in the guarded inventory and inside one opaque
read. Emitter: the accepted editor-type-declarations producer (chunk prefix `interface_thunk_witness_32/`).

Not compared and never selected: the int3 run after the last thunk, hence the distance of IMTs/IntfTable from the
VMT. Measured (lab `C:/Temp/w13-THUNK-lab/e1`, `e2`): the stock 7.1 DCUs reproduce every native run, but the same
TInterfacedObject declaration compiled in another unit gives 1 or 3 int3 instead of 2, depending only on what precedes
the class in its unit (no directive changes it). Those bytes need a compile of the real unit.

## Selection (inventory v6 of main 0ca8b7121): 138 B, 39 fields

| Class (VMT) | operands | lead | bytes |
| --- | --- | ---: | ---: |
| TMultiReadExclusiveWriteSynchronizer (0x40BBD8) | BeginRead + QI/_AddRef/_Release | 1 | 17 |
| TStreamAdapter (0x422FD8) | QI/_AddRef/_Release | 1 | 13 |
| THelpManager (0x43B344) | GetHandle, ShowTableOfContents, 2 x QI/_AddRef/_Release | 1 | 33 |
| TComboBoxExEnumerator (0x45F6DC) | QI/_AddRef/_Release | 1 | 13 |
| TDockTree (0x4884F0) | QI/_AddRef/_Release | 1 | 13 |
| TSynWordWrapPlugin (0x8A8D24) | its 9 ISynEditBufferPlugin methods + QI/_AddRef/_Release | 1 | 49 |

Not declared: TWinHelpViewer (its three interfaces form one inheritance chain and share one IMT; resolution clauses
per interface make DCC32 emit three IMTs and 45 thunks, so V1 cannot describe it); classes whose whole block is
unowned (TInterfacedObject, TInterfacedPersistent, TCustomVariantType, TPersistentObject, TFormDWSDebugger) need the
real unit for the int3 run (see `.local/wave13/THUNK/survey.md`).

## Files and tests

witness.py (compile, gate, derive), discover.py, verify.py (`--install`, `--inventory DIR`), physical.py,
declarations.json, selection.json, placements.json, recovery-targets.json, inputs-sha256.json. [tests.py](tests.py)
(8): a bound synthetic class (another int3 run changes nothing bound) and refusals: target no dep_ boundary or of
another class, dep_ VA not the native target, target not in the ledger, another head / body slot / IMT order, another
GUID or IOffset, two MAP publics at the target, missing lead int3.

Full EXE, source-edit and runtime stages are pending (as for the other witness routes).
