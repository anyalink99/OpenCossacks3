# TCustomActionList lifecycle and state

Six Delphi 7 methods supply 477 new bytes outside the historical index.
`Create` allocates the list and image change link and installs a bound event.
`Destroy` frees the link, destroys the remaining actions through the native
removal protocol, and frees the list. `GetChildren` enumerates actions for the
streaming root. `SetImages` and `ImageListChange` maintain the registration
with a borrowed image list, and `SetState` handles suspension and restoration.

The [proof](proof.json) checks the constructor's conditional allocation and
exception-frame cleanup, VMT and DMT entries, the published state setter, and
the two-word callback store. The map resolves the same layout and entry points
in the compiled carrier. The layer reuses accepted component, list, image
list and action methods. Native object allocation, VMT/RTTI data, application
callbacks and the streaming data remain boundaries.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/action-list-lifecycle-20261118/verify.py
```

Fresh builds use the pinned [ActnList unit](../../recovered/pascal-fast-vcl-117/ActnList.pas).
The Pascal, MAP, DLL, compiler log and proof are retained under
`.local/action-list-lifecycle`. For a state or image-subscription change, copy
the carrier into an isolated experiment, repoint the affected layer and
refresh the proof. Build the full EXE following [CONTRIBUTING.md](../../../CONTRIBUTING.md).
Use an owned fixture for image list replacement and removal, action destruction
order and disabled-state restoration. Source-edit, fixture and engine runtime
verification are pending.
