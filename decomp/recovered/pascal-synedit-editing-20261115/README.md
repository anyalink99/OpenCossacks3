# SynEdit caret, selection and undo integration

This layer connects 28 further original SynEdit 2.0.6 methods to the main
`recovered/project.json`: 5,289 new indexed bytes and 115 separately owned finally
bytes. Sources are shared with `../pascal-synedit78/upstream`; this guide does not
duplicate or change those immutable source files. The authoritative installed
API list is `../../experiments/synedit-editing-20261115/selection.json`.

The available source covers caret positioning and horizontal/vertical movement,
Home/End selection policy, column insertion, current-line replacement, undo group
breaks and modified-state notifications. Related source handles line-number
formatting, gutter images, syntax ranges, Pascal identifier dispatch, registry
attribute loading and paint notifications. Public and captured nested methods
retain their original Delphi register/stack ABI and calling context.

All editor, VCL, registry and undo objects remain native-owned. The real source
class sizes are checked where they supply identity; their presence does not grant
permission to allocate, copy or destroy game objects with a carrier's VMT.
`TSynEditUndoItem` and `TSynEditUndoList` retain native 32/48-byte layouts. The
retained AddChange API takes Self in EAX, reason in DL, start coordinate by
reference in ECX, end/text/selection on the stack, and removes 12 stack bytes.
Its managed AnsiString and exception/lifetime services stay native.

This increment removes 5,404 bytes of native implementation from the mixed
build's opaque code intervals: these selected instructions are generated from
Pascal and linked through explicit proofs. Already accepted source dependencies
are reused through named entries without additional source credit. Original
VMTs, class cells, static data/initialization, AddChange and unselected editor
methods, framework services and OS APIs remain native dependencies. They are
retained because this bounded task preserves the original byte baseline; their
complete ownership/runtime replacement is a separate development increment.

The next useful step is the AddChange/undo-item lifecycle and text-buffer data
contract, followed by isolated interactive caret/selection/undo scenarios. This
layer does not complete SynEdit or establish an EXE independent of the original.

Reproduce source -> whole image from the repository root under an owned claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/synedit-editing-20261115/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
```

Only the selected methods are installed. For intentional edits, use an owned
copy of the project and the repository's editable build workflow; changing the
shared original sources requires refreshing all affected layer proofs. The
previous SynEdit78 helper-edit demo does not prove behavior of these new methods.
Fresh exact-source and whole-image checks establish baseline integration;
source-edit and natural editor/game behavior for this increment remain pending.
