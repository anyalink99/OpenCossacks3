# Compiled TypeInfo, batch 13: the XMapGenerator records from the XMapGenerator revision (owner decision 2026-12-01, elType witness v2)

Batch 13 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
9's (compiled-typeinfo-tails-9-20261202) with the chunk prefix `compiled_typeinfo_tails_13_31/` and the module/scratch
names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's plan.py and
describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

TXMapGenerator.Destroy's SetLength calls pair TXHeightMap, TXTileMap and the outer levels of the local parameter map
(`.5`) and the three masks (`.9`, `.11`, `.13`); the element witness reaches the inner levels (`.1` of XMapGenerator and
of XTileSmooth, `.4`, `.8`, `.10`, `.12`). Of the named records only the unowned fields (element type and unit name) are
selected.

| Record (field selection) | Bytes |
| --- | ---: |
| .1@0071c08c | 38 |
| TXHeightMap@0071c0b4 | 18 |
| .4@0071c5b0 | 38 |
| .5@0071c5d8 | 38 |
| .8@0071c650 | 38 |
| .9@0071c678 | 38 |
| .01@0071c6a0 | 39 |
| .11@0071c6c8 | 39 |
| .21@0071c6f0 | 39 |
| .31@0071c718 | 39 |
| .1@0072d628 | 36 |
| TXTileMap@0072d64c | 16 |

The record names are written as the native image stores them (the compiler writes an ordinal's digits reversed:
`.01`, `.11`, `.21`, `.31` are `.10`..`.13`). Total 416 B in 84 fields (tkDynArray anonymous 382, tkDynArray 34).
The curves `.6`/`.7` are not referenced by the destructor and stay unowned.

Scratch `C:/Temp/anona/s` (`.local/wave11/ANONA/tools/chain.sh`): HEAD 91d7939b2, ANONA's deliverables 1 and 2, then
the source revision [game-template-bodies-XMapGenerator-20261202](../game-template-bodies-XMapGenerator-20261202/README.md).
Discovery read the scratch inventory with batches 9 and 11 owned (`C:/Temp/anona/inv1` with batch 11 masked by
`.local/wave10/ANONU/tools/invmask.py`): 221 targets, 175 layers compiled, 12 records paired, no mismatch.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
