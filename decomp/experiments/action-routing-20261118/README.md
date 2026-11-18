# ActnList action routing

The mixed project installs five Delphi 7 methods for 324 unique bytes outside
the historical index. `TCustomActionList.ExecuteAction` and `UpdateAction`
provide the list callbacks with a by-reference `Handled` flag.
`TContainedAction.Execute` and `Update` try list dispatch, application dispatch,
the inherited action, and then the application message fallback.
`TCustomAction.Execute` adds the list-state gate, the update call and automatic
check handling before it invokes the contained action.

Lists, actions, callback receivers and the application reference are borrowed
by these methods. The [proof](proof.json) verifies native and compiled
virtual/dynamic slots and full CFGs, checks the callback ABI, and proves the
relocated application cell using the existing `Controls.InitControls`
allocation/store evidence. It reuses accepted Classes, Forms and Controls
methods. The RTL dispatch helper, VMT and DMT data, application initialization,
and receiver-specific callback bodies remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/action-routing-20261118/verify.py
```

The verifier compiles the pinned [ActnList unit](../../recovered/pascal-fast-vcl-117/ActnList.pas)
and retains Pascal, MAP, DLL, compiler log and proof under
`.local/action-routing`. For an intentional change, copy the carrier into an
isolated experiment, point the affected layer at the copy and refresh its
proof. Build the full EXE as described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
An owned fixture should exercise early handling at each dispatch stage,
disabled and suspended actions, and grouped and ungrouped auto-check.
Source-edit, fixture and engine runtime verification are pending.
