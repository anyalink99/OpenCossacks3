# Control action hints and change notifications

Five exact Delphi 7 methods contribute 333 bytes outside the historical
index. The action link updates an allowed hint with the shortcut text and
propagates the help keyword. The control preserves the inherited hint
setting, handles parent-hint changes and applies action changes from the
bound link.

The [proof](proof.json) verifies the two dispatch tables, the streamed
`ShowHint` predicate and the accepted `SetAction` callback store. It confirms
that slot 96 at 0x48ABAC forwards the managed help keyword to the accepted
`TControl.SetHelpKeyword`. The integer help context uses the already accepted
slot 92 at 0x48ABCC. Native `Forms.Application` retains its validated
initialization and storage. The formatter reuses the accepted
`Menus.ShortCutToText` and reads a verified immutable format literal.

Action links borrow the control and action. The caller owns the managed
hint storage passed by reference. Property state, application lifetime,
callback receivers, the RTL formatter and class metadata remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/control-action-hints-20261118/verify.py
```

Fresh Pascal, MAP, DLL, log and proof are retained in
`.local/control-action-hints`. To change hint or notification behavior, copy
the [VCL142 carrier and units](../../recovered/pascal-vcl-142) to an isolated
experiment, repoint the layer, and refresh the proof. Follow the full EXE
build in [CONTRIBUTING.md](../../../CONTRIBUTING.md). An owned fixture should
cover blank hints, shortcut formatting, parent inheritance and action
callback identity. Source-edit, fixture and engine runtime checks are pending.
