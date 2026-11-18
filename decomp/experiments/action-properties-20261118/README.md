# ActnList property propagation

Eight Delphi 7 methods add 499 unique bytes outside the historical index.
`SetCategory` updates the managed category and notifies the list. The group
and help setters propagate changes to compatible links. `SetName` preserves
the caption update rule, `DoHint` invokes the existing event, and the two
secondary-shortcut methods preserve list assignment and streaming policy.

Each action retains its managed strings and owns its allocated secondary
shortcut list. Client links, callback receivers and the source list passed
to `SetSecondaryShortCuts` are borrowed. The [proof](proof.json) binds raw
native and compiled RTTI, VMT and DMT entries, verifies the class extents and
checks full CFGs and exact replay. It reuses the accepted component name and
action caption setters. Native type and string helpers, action metadata, and
receiver-specific callback bodies remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/action-properties-20261118/verify.py
```

The verifier preserves the fresh Pascal, MAP, DLL, compiler log and proof
under `.local/action-properties`. For an edit, copy the pinned
[ActnList carrier](../../recovered/pascal-fast-vcl-117) into an isolated
experiment, point the layer at the copy and refresh the affected evidence.
Build the full EXE as described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
Check propagation to multiple borrowed clients, hint override, and shortcut
streaming in an owned fixture. Source-edit, fixture and engine runtime
verification are pending.
