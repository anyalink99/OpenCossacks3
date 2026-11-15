# Official VCL Pascal increment111

This layer installs 21 complete pure Pascal bodies from original official Delphi7
Forms, StdCtrls, ExtCtrls, Dialogs and ComCtrls sources: 1,878 unique indexed bytes
plus28 separately owned canonical finally bytes. Upstream source bytes, copyright
and ISO provenance are preserved in upstream.json. The three existing pinned .RES
files serve the compiler only; no new resource data or stock DCU code earns credit.

Selection and complete proofs are in ../../experiments/fast-vcl-111. The unchanged
class declarations preserve native layout, method calling conventions and managed
value semantics. Selected image, list-view, combo-box, form and application methods
can be edited while respecting their original object contracts. Native VMT/RTTI,
initialization, globals, allocator and unselected methods remain original-image
boundaries; do not allocate carrier classes or substitute carrier VMTs in the game.

Already proved Classes103 and Controls/Graphics107 methods are explicit zero-credit
ABI boundaries with pinned frozen proofs and native hashes. This source increment
removes dependence on original code at selected intervals, but retains native data
and metadata ownership. Remaining methods with unresolved globals or dependencies
are deferred. Next work should describe those native data contracts and recover
connected larger methods before replacing initialization or ownership.

Reproduce the baseline with:

```powershell
python decomp/experiments/fast-vcl-111/verify.py
python decomp/decomp.py mixed build --project recovered
```

The verifier freshly compiles original Pascal and checks complete MAP/CFG,
relocations, exact byte replay, pure source and interval ownership. A deliberate
edit needs a new experiment and evidence, not rewritten frozen receipts. Full EXE
assembly is assigned to the parent aggregate. Source-edit behavior and runtime
checks were not executed under the current fast recovery request. These VCL
subsystems are not declared complete.

The retained Screen, Application, Mouse and CanvasList object-reference globals
are independently anchored by their named class VMTs and complete native
Controls.InitControls owner, allocation/store sequences and relocation cells.
No initializer, carrier VMT or global storage is installed or credited. Existing
class-cell identity proofs also retain the native HintWindowClass default.
