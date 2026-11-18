# ActnList property compatibility

The mixed project installs the Delphi 7 implementations of
`TActionLink.IsCheckedLinked` (0x47011C), `IsHelpLinked` (0x47016C) and
`IsShortCutLinked` (0x4701A8). Each owns 19 indexed bytes. Together they add
57 unique source bytes. These virtual methods supply the checked, help and
shortcut compatibility predicates used by descendants of `TActionLink`.

These methods extend the consumer side of the existing
[Classes action family](../../recovered/pascal-action-family/README.md).
Their 57 source bytes have a separate ledger entry from the Classes methods.

All three test whether the inherited `TBasicActionLink.Action` refers to a
`TCustomAction`. The action is borrowed and the predicates make no ownership
changes. The proof checks the compiled and native VMT slots, receiver hierarchy
and sizes, inherited field offset 16, Delphi register calling convention and
Boolean result in AL. The native `System.@IsClass` helper and the relocated
`TCustomAction` class cell remain dependencies. VMT data and action instances
remain native-owned. The other property predicates already installed in
`fast-vcl-117` continue to supply their existing virtual slots.

The layer uses the existing pinned, editable
[ActnList unit](../../recovered/pascal-fast-vcl-117/ActnList.pas) and its Delphi 7
carrier. The verifier compiles the carrier fresh, resolves unique MAP entries,
checks full CFGs and ownership, and runs strict relocation and exact replay.
The [frozen proof](proof.json) records each body's CFG and checked bindings.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/action-link-20261118/verify.py
```

Each run retains its sources, DLL, MAP, compiler log and proof under
`.local/action-link-properties`. To change one predicate, first copy the
carrier and units into an isolated experiment and point the affected layer at
the copy. Recompile and verify the affected layer, then build the complete EXE
using the checkpoint procedure in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
Exercise a compatible action, a different action type and a nil link in an
owned fixture, then verify the selected VCL consumer. Source-edit, CPU fixture
and runtime verification are pending.
