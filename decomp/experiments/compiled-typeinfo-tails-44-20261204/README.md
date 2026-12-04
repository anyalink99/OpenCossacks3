# Compiled TypeInfo, batch 44: the anonymous dynamic-array records of the OSWXOpenGL revision (owner decision 2026-12-01, elType witness v2)

Batch 44 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
41's (compiled-typeinfo-tails-41-20261203, i.e. batch 25's/20's) with the chunk prefix `compiled_typeinfo_tails_44_31/`
and the module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version
1's plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.
(Batch numbers 42/43 are ANONG's.)

## What it owns

Three anonymous `tkDynArray` records (fields: self, kind, name, element size, element type, varType, element type 2,
unit), each paired by the patch of an accepted body compiled in its real unit:

| Record | Unit | Type | Paired by |
| --- | --- | --- | --- |
| `.3` 0x4BDE3C | OSWXOpenGL | vStateStack, `array of TMapTexCoordMode` | xglPopState 0x4BE960, the finalization 0x4BEFD4 ([OSWXOpenGL revision](../game-template-bodies-OSWXOpenGL-20261204/README.md)) |
| `.4` 0x4BDE60 | OSWXOpenGL | vComplexMapping, `array of Cardinal` | the finalization 0x4BEFD4 |
| `.5` 0x4BEE84 | OSWXOpenGL | xglMapTexCoordMask's local units, `array of Cardinal` | xglMapTexCoordMask 0x4BEEA8 |

Their numbers follow from the unit's interface typed constant `cMapTexCoordModeNames` (the fork's mode names), which
the revision declares in its real unit; without it the compile numbers them `.2`..`.4` (the 2011 RW/XIII unit).
xglMapTexCoordMask moves into the revision from opengl-loader-57, an audited 2026-11-16 ledger row; its catalog
label swap is admitted by generator v3 (native-index-integration-20261203, owner decision Q-DATA8-1).

See selection.json for the exact fields and ranges (recovery-targets.json).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
