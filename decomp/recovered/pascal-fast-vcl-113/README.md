# MultiMon and Forms source increment113

This layer installs20 original pure Pascal bodies /1,823 unique indexed bytes,
including TCustomForm.SetWindowToMonitor852, GetMonitor231, CenterWindow180 and
MultiMon.InitMultiMonStubs96. Five VCL units and Rtl/Win/MultiMon.pas remain
byte-identical to the official Delphi7 sources; upstream.json preserves hashes,
archive paths and copyright provenance. Compiler-only pinned resources receive no
source credit. Exact selection and complete proofs are in the experiment folder.

Nine retained MultiMon globals are independently identified by the named native
initializer, full CFG, GetModuleHandleA(USER32.DLL), eight named stdcall callback
assignments, HIGHLOW relocation cells and writable zero/BSS extents. The native
unit initialization table remains in place. Only the selected initializer function
body is installed; carrier startup and global storage are never installed.
Existing object-global contracts retain native Screen/Application/Mouse/CanvasList
ownership. Native VMTs, RTTI, callback targets, module handle and data remain owned
by the original image. Source class views do not authorize carrier allocations.

Selected monitor placement, monitor queries and form visibility methods support
Pascal edits that preserve their native object/data contracts. Frozen receipts
verify the original baseline; intentional edits need a new experiment and evidence.
Run:

```powershell
python decomp/experiments/fast-vcl-113/verify.py
python decomp/decomp.py mixed build --project recovered
```

This removes original-code dependence at selected intervals. Full EXE assembly
belongs to the parent aggregate; runtime and source-edit demonstrations remain
pending. MultiMon callback stubs and API-state flags are deferred: the unchanged
strict checker rejects their absolute indirect calls, and most stubs are outside
the fixed index. No source credit is assigned to them and no checker is weakened.
Next work should recover remaining calls and explicit native data contracts;
coverage alone does not complete these VCL subsystems.
