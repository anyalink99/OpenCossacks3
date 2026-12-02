# Compiled TypeInfo, batch 17: the XMapGenerator curves from the XMapCover revision (owner decision 2026-12-01, elType witness v2)

Batch 17 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
9's (compiled-typeinfo-tails-9-20261202) with the chunk prefix `compiled_typeinfo_tails_17_31/` and the module/scratch
names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's plan.py and
describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

TXTerrainLocalParamsCollection.Notify's two SetLength calls pair the generator's curves `.6` and `.7` (`array of Single`,
TXMapGenerator 0x90/0x94) by patch; both are whole records of the XMapGenerator unit compiled in the revision's layer.

| Record (field selection) | Bytes |
| --- | ---: |
| .6@0071c600 | 38 |
| .7@0071c628 | 38 |

Total 76 B in 16 fields (tkDynArray anonymous 76).

Scratch `C:/Temp/anona/s` (`.local/wave11/ANONA/tools/chain.sh`, `chain2.sh`, `chain3.sh`): HEAD 91d7939b2, ANONA's deliverables 1-4, then
the source revision [game-template-bodies-XMapCover-20261202](../game-template-bodies-XMapCover-20261202/README.md).
Discovery read the scratch guarded inventory with batches 9-15 (`C:/Temp/anona/inv3`): 207 targets, 173 layers
compiled, 2 records paired, no mismatch.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
