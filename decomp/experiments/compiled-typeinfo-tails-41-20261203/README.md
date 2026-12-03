# Compiled TypeInfo, batch 41: the anonymous dynamic-array records of the OSWOctree and OSWAtmosphere revisions (owner decision 2026-12-01, elType witness v2)

Batch 41 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
25's (compiled-typeinfo-tails-25-20261203, i.e. batch 20's) with the chunk prefix `compiled_typeinfo_tails_41_31/` and
the module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's
plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling. (Batch
numbers 26-40 are left to other workers of wave 13.)

## What it owns

Two anonymous `tkDynArray` records (fields: self, kind, name, element size, element type, varType, element type 2,
unit), each paired by the patch of an accepted body compiled in its real unit:

| Record | Unit | Type | Paired by |
| --- | --- | --- | --- |
| `.1` 0x4F3344 | OSWOctree | TOctreeNode.TriArray, `array of Integer` | TOctree.InitializeTree 0x4F4410 ([OSWOctree revision](../game-template-bodies-OSWOctree-20261203/README.md)) |
| `.3` 0x7FE548 | OSWAtmosphere | TOSWCustomAtmosphere's cosCache/sinCache, `array of Single` | TOSWCustomAtmosphere.SetSlices 0x7FFB50 ([OSWAtmosphere revision](../game-template-bodies-OSWAtmosphere-20261203/README.md)) |

See proof.json / selection.json for the exact fields and ranges (recovery-targets.json).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
