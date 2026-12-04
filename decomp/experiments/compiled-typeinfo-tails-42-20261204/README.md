# Compiled TypeInfo, batch 42: the anonymous dynamic-array record of the XRecordPackage revision (owner decision 2026-12-01, elType witness v2)

Batch 42 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
41's (compiled-typeinfo-tails-41-20261203, i.e. batch 25's/20's) with the chunk prefix `compiled_typeinfo_tails_42_31/`
and the module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version
1's plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

One anonymous `tkDynArray` record (fields: self, kind, name, element size, element type, varType, element type 2,
unit), paired by the patch of an accepted body compiled in its real unit:

| Record | Unit | Type | Paired by |
| --- | --- | --- | --- |
| `.3` 0x5B3C1C | XRecordPackage | TXPackage's buffer, `array of Byte` | TXPackage.Destroy 0x5B3DA0 ([XRecordPackage revision](../game-template-bodies-XRecordPackage-20261204/README.md); `.1` = EXPackageRead from sibling builds, owner decision Q-ANONF-1) |

See selection.json for the exact fields and ranges (recovery-targets.json).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
