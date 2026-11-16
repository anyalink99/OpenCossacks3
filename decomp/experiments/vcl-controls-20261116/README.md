# Local controls and common-controls recovery — 16 November 2026

This separate continuation installs **164 complete Pascal bodies /17,517 unique indexed bytes**, plus **48 bytes outside the fixed index** (17,565 full native bytes): Controls 86 /9,017 indexed bytes and ComCtrls 78 /8,500 indexed bytes. It excludes the previous local Grids/Mask batch and all remote accepted or actively reserved ranges. The existing original `pascal-vcl-142` carrier is reused without altering or duplicating historical sources or frozen proofs.

The user's instruction is **do not push this work**. The new layer, proof, ledger and commits remain local. Only the normal shared coordination claim is remote, protecting these unpublished intervals from duplicate recovery. Origin was fetched before selection; it remained at `1d70c40`, while the earlier local commit `72cb509` was preserved.

## APIs and ownership

`selection.json` lists the installed methods and their complete intervals. The Controls group covers scaling/layout, focus and notification handling, client geometry, docking zones and tree updates, drag/drop routing, and window/control properties. ComCtrls adds toolbar/button layout, status/header/list/tree control helpers, notifications and property setters. The original Delphi class declarations, register/stack ABI, virtual methods and managed-string contracts remain the API.

Window handles, controls, docking objects, image lists, fonts, canvases and message buffers retain native ownership and lifetime. No borrowed view is promoted to a separately allocated owning record. Selected method bodies now come from Pascal and use independently named native/accepted-source API bindings; unselected methods, VMT/RTTI, callbacks, globals, resources, initialization and operating-system calls remain explicit retained boundaries.

Source-owned initialization, allocation and data migration are deferred because this byte-preserving batch does not establish replacement GUI object ownership. Next, use an owned window fixture to exercise resize/scale, docking and toolbar/control messages, then demonstrate a supported source edit. Coverage and exact replay do not finish the subsystem or prove natural GUI behavior.

## Reproduction and editing

```powershell
python decomp/experiments/vcl-controls-20261116/verify.py
python tools/recovery.py ledger --check
python tools/recovery.py preflight --base origin/main
```

The verifier freshly compiles the actual original Pascal and checks source MAP ownership, complete CFG, ABI, relocation, exact replay and full interval exclusion. It reuses unchanged strict ordinary/constructor checkers and existing typed-data/initializer contracts; no new checker or historical regression suite is introduced. Every selected native owner is independently calibrated, and aliases/stubs/DCU are excluded from source credit.

For development, copy the recovered project, edit an installed method in `pascal-vcl-142/Controls.pas` or `ComCtrls.pas`, and run `python decomp/decomp.py mixed build --project PROJECT --allow-changes`. Preserve supported fixed body shape/size and ABI. Audit every affected installed layer because this shared source carrier also supports older batches; do not overwrite frozen proofs. Validate the intended changed contract and exercise the affected window scenario in an owned process/assets environment.

Fresh exact-body proofs, local ledger and integration preflight are the completed stages. **Aggregate full EXE validation, source-edit demonstration and runtime/window behavior remain pending** for a later authorized integration window. Earlier full-image results do not certify this changed installed tree. No recovery source is published by this task.

Deferred: `Controls.TControl.SendCancelMode` is excluded because the call to
`Forms.TCustomForm.SendCancelMode` at `00477A98` lacks a closed independent ABI
binding in this batch. The strict proof was not relaxed; no bytes are credited.
