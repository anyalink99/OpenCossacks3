# Compiled TypeInfo, batch 25: the anonymous dynamic-array records of the XGlobalMap revision (owner decision 2026-12-01, elType witness v2)

Batch 25 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
21's (compiled-typeinfo-tails-21-20261203, i.e. batch 20's) with the chunk prefix `compiled_typeinfo_tails_25_31/` and
the module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's
plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

Eighteen anonymous `tkDynArray` records of unit XGlobalMap, 0x71887C..0x718B03 (the nine two-level grids of
TXGlobalMapGenerator; the native names `.02`..`.73` are Delphi's own spelling of `.20`..`.37`). Fields per record:
self, kind, name, element size, element type, varType, element type 2, unit. The outer record of each grid is paired by
the patch of TXGlobalMapGenerator.Create (its SetLength calls), the inner one as the outer record's element.

| Records (inner / outer) | Field | Element type 2 |
| --- | --- | --- |
| `.20` 0x71887C / `.21` 0x7188A0 | 0x110 height map | Single |
| `.22` 0x7188C4 / `.23` 0x7188E8 | 0x118 depth map | Single |
| `.24` 0x71890C / `.25` 0x718930 | 0x11C water mask | Boolean |
| `.26` 0x718954 / `.27` 0x718978 | 0x120 vector map | (TAffineVector, no TypeInfo) |
| `.28` 0x71899C / `.29` 0x7189C0 | 0x124 road mask | Boolean |
| `.30` 0x7189E4 / `.31` 0x718A08 | 0x128 index map | Integer |
| `.32` 0x718A2C / `.33` 0x718A50 | 0x12C town mask | Boolean |
| `.34` 0x718A74 / `.35` 0x718A98 | 0x1AC forest mask | Boolean |
| `.36` 0x718ABC / `.37` 0x718AE0 | 0x1B0 surface map | Single |

Total 144 fields, 648 B (0x71887C..0x718B04), one chunk rewrite (`compiled_typeinfo_tails_25_31/`, see proof.json).

The layer is the source revision [game-template-bodies-XGlobalMap-20261203](../game-template-bodies-XGlobalMap-20261203/README.md):
TXGlobalMapGenerator.Create (round 117, 1410 B) compiled in its real unit XGlobalMap, whose eighteen class
declarations before the generator (six linked by the game, twelve evidenced by the Cossacks 3 editor and Real
Warfare's editor; owner question Q-ANONE-1) yield the ordinals `.1`-`.18`, the generator `.19` and the grids
`.20`-`.37`, as in the native image.

Proved in the scratch clone `C:/Temp/w12-ANONE` (branch work/anone-xglobalmap) on a87790b45 + the XGlobalMap revision,
its record v2 row and views (`recorded_revisions` 28): discover 194 targets, 41 witnesses, 173 layers compiled,
18 records paired, 144 fields, 648 B, 0 mismatches; tests 5/5; install under the clone claim e0f09e8f
(awaiting_publication, not releasable: its capability file goes to the integrator, see INTEGRATION.md).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
