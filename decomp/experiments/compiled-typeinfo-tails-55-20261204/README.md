# Compiled TypeInfo, batch 55: the anonymous dynamic arrays of the OSWMeshUtils and OSWUtils revisions (owner decision 2026-12-01, elType witness v2)

Batch 55 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
46's (compiled-typeinfo-tails-46-20261204, i.e. batch 45's/42's/41's) with the chunk prefix
`compiled_typeinfo_tails_55_31/` and the module/scratch names changed (staged by ANONJ, wave 13). Same models,
encoding, element witness, whole-record rule and emitter. It composes by peeling.

## What it owns

| Record | Unit | Type | Paired by | Bytes |
| --- | --- | --- | --- | ---: |
| `.2` 0x4F4F94 | OSWMeshUtils | the implementation global `v0to255reciproquals: array of Single` | patch of the unit finalization 0x4F50E8 ([OSWMeshUtils revision](../game-template-bodies-OSWMeshUtils-20261204/README.md)) | 37 |
| `.2` 0x89B1E8 | OSWUtils | SplitIndex's local `array of Integer` | patches of SplitIndex 0x89B208 ([OSWUtils revision](../game-template-bodies-OSWUtils-20261204/README.md)) | 33 |

70 B, 16 fields, 2 records, 2 layers. Ranges (end-exclusive): 0x4F4F90-0x4F4FB5, 0x89B1E4-0x89B205
(recovery-targets.json).

Discovery (wave 13 ANONJ, clone C:/Temp/w13-ANONJ on main 082211925 with the OSWMeshUtils and OSWUtils revisions
frozen): read a copy of INTEG10's guarded inventory v6 of main 082211925 (5,605,743; the revisions change no
ownership; excluded-reservations.json empty): 136 targets, 17 witnesses, 122 layers compiled, 2 records paired,
16 fields, 70 B, no mismatch; pins 803; tests 5/5; `--check` identical.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.

Integration note (TOOLV7, wave 13): the OSWUtils and OSWImposter source revisions were deferred from the chain
(Q-INTEG11-1) and added with record v7 / inventory v7 (option A). `discover.py` was rerun without --check on inventory
v7 of the TOOLV7 clone (main 65409d153 + the three revisions OSWUtils, OSWImposter, OSWFileIODirs; numerator
5,610,136 unchanged); OSWMeshUtils .2 is batch 49's now, so the selection is OSWUtils .2 0x89B1E8 (33 B) and
OSWImposter .5 0x55C1AC (36 B) = 69 B, which also replaces the proposed batch 58. inputs-sha256.json was re-pinned with
.local/wave10/ANONU2/tools/pins.py. Same scripts, no rule change.

Integration note (INTEG12, wave 13): Main moved after the proposal. `discover.py` was rerun without --check on the guarded inventory
inv-C-D2 of main f493d92e6; the result replaced the proposal's selection (recovery-targets.json
and outputs) and inputs-sha256.json was re-pinned with .local/wave10/ANONU2/tools/pins.py. Same scripts, no rule change.
