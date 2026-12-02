# Compiled TypeInfo, batch 11: XGameObjectsGrid `.1` and TXGridGameObjectMap from the XGameObjectsGrid revision (owner decision 2026-12-01, elType witness v2)

Batch 11 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
9's (compiled-typeinfo-tails-9-20261202) with the chunk prefix `compiled_typeinfo_tails_11_31/` and the module/scratch
names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's plan.py and
describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

| Record | Pairing | Bytes |
| --- | --- | ---: |
| TXGridGameObjectMap (0x7C0358): its element type (the `.1` cell) and its unit name `XGameObjectsGrid` | patch of TXGameObjectsGrid.Normalize | 21 |
| XGameObjectsGrid `.1` (0x7C032C, the map's inner level `array of TXGameObject`: self, kind, name, element size/type, varType, element type 2 = TXGameObject, unit) | element witness of TXGridGameObjectMap | 41 |

Scratch `C:/Temp/anona/s`: HEAD 91d7939b2, the XDScriptSteamAPP revision and batch 9 installed, then the source
revision [game-template-bodies-XGameObjectsGrid-20261202](../game-template-bodies-XGameObjectsGrid-20261202/README.md).
Discovery read the scratch guarded inventory with batch 9 (`C:/Temp/anona/inv1`, 5,593,241): 223 targets, 179 layers
compiled, 2 records paired, 10 fields, 62 B, no mismatch. The earlier readers compiled the map under GB units
(round 190 numbered the inner level `.5` after four stub classes).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
