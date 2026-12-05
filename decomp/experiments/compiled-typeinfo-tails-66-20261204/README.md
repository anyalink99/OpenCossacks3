# Compiled TypeInfo, batch 66: the unit name of IDSDebugger from the dsDebugger revision (owner decision 2026-12-01)

Batch 66 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
65's (compiled-typeinfo-tails-65-20261204, i.e. batch 58's/57's/...) with the chunk prefix
`compiled_typeinfo_tails_66_31/` and the module/scratch names changed (staged by REVS2, wave 13). Same models,
encoding, element witness, whole-record rule and emitter. It composes by peeling.

## What it owns

| Record | Unit | Type | Paired by | Bytes |
| --- | --- | --- | --- | ---: |
| IDSDebugger 0x51B668 (cell 0x51B664; its unowned field: the unit name `dsDebugger`) | dsDebugger | `tkInterface` (no GUID, 3 methods, no method RTTI) | declared name in the [dsDebugger revision](../game-template-bodies-dsDebugger-20261204/README.md) (the native name is unique) | 11 |

11 B, 1 field, 1 record, 1 layer. Range (end-exclusive): 0x51B68A-0x51B695 (recovery-targets.json). The accepted
declaration in pascal-script-diagnostics spells the unit `DsDebugger`, so its compile never matched this field; the
other IDSDebugger declarations are template stubs in GB<VA> units.

Discovery (wave 13 REVS2, clone C:/Temp/w13-REVS on main fe63a741d with the dsDebugger revision frozen): read a
copy of INTEG11's guarded inventory v6 (inv-cbt4, 5,608,128; the revision changes no ownership).
excluded-reservations.json = batch 62's list (batches 49, 55-61) plus batch 65's range and the XDMScript anonymous
records of batch 62: {"targets": 103, "witnesses": 17, "layers_compiled": 67, "paired": 1, "fields": 1, "bytes": 11,
"kinds": {"tkInterface": 11}, "layers": 1, "mismatches": [], "mismatch_count": 0}; pins 803; tests 5/5; `--check`
identical; clone-only install + view + project_manifest check passed (reverted).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.

Integration note (INTEG11, wave 13): Main moved after the proposal. `discover.py` was rerun without --check on the guarded inventory
inv-pack-B of main 71495144a; the result replaced the proposal's selection (recovery-targets.json
and outputs) and inputs-sha256.json was re-pinned with .local/wave10/ANONU2/tools/pins.py. Same scripts, no rule change.
