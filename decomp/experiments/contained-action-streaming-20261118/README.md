# Contained action streaming

`TContainedAction.ReadState` at 0x46FB74 contributes 49 indexed bytes to the
mixed project. It calls `TComponent.ReadState` first, then binds the action to
the reader's parent when the parent is a `TCustomActionList`. The action borrows
the reader and parent. Existing list registration and removal run through the
accepted `TContainedAction.SetActionList` body.

The [proof](proof.json) checks the Delphi register ABI, the override at VMT
offset 20, the inherited implementation, and the reader's four-byte parent at
offset 44. It records both full CFGs and the exact replay. The accepted
`TComponent.ReadState` and `SetActionList` entries are reused without new source
credit. Native VMTs, class cells, the RTL type-test helper, reader internals and
streamed data remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/contained-action-streaming-20261118/verify.py
```

The verifier compiles the pinned [ActnList carrier](../../recovered/pascal-fast-vcl-117)
fresh and keeps the source, DLL, MAP, compiler log and proof under
`.local/contained-action-streaming`. For an intentional streaming edit, copy
the carrier and its source into an isolated experiment, point the layer at the
copy, and refresh the affected evidence before the full EXE build described in
[CONTRIBUTING.md](../../../CONTRIBUTING.md). Test the action with list,
non-list and nil reader parents in an owned fixture. Source-edit, fixture and
engine runtime verification are pending.
