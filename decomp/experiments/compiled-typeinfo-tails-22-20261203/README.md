# Compiled TypeInfo, batch 22: the anonymous dynamic-array records of the XHeightField revision (owner decision 2026-12-01, elType witness v2)

Batch 22 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
21's (compiled-typeinfo-tails-21-20261203) with the chunk prefix and the module/scratch names changed. Same models,
encoding, element witness, whole-record rule and emitter. It composes by peeling.

## What it owns

Seven anonymous `tkDynArray` records of unit XHeightField (the native name `.01` is Delphi's spelling of `.10`).
Fields per record: self, kind, name, element size, element type, varType, element type 2, unit.

| Record | Cell | Pairing | Bytes |
| --- | --- | --- | ---: |
| `.2` | 0x8123C8 | patch of TXHeightFieldCacheInfo.Destroy (the cache rows `array of TCacheCellsLine`) | 37 |
| `.6` / `.7` | 0x812570 / 0x812598 | `.7` by the patch of TXHeightField.Destroy, `.6` as its element | 74 |
| `.8` / `.9` | 0x8125C0 / 0x8125E8 | `.9` by the patch, `.8` as its element | 74 |
| `.01` / `.11` | 0x812610 / 0x812638 | `.11` by the patch, `.01` as its element | 76 |

Total 56 fields, 261 B (ranges 0x8123C8..0x8123EC and 0x812570..0x81265D).

The layer is the source revision [game-template-bodies-XHeightField-20261203](../game-template-bodies-XHeightField-20261203/README.md):
TXHeightField.Destroy (round 185) and TXHeightFieldCacheInfo.Destroy (round 96) compiled in their real unit
XHeightField, whose declarations yield the native ordinals `.1`-`.11`.

Proved in the scratch clone `C:/Temp/w12-ANONC` (branch work/anonc-xheightfield) on 01cf06bab + the XPattern revision,
batch 21 (installed), the XHeightField revision, its record v2 row (29 joined) and views (group first_revision 28 for
batch 21's adapter): discover 184 targets, 36 witnesses, 173 layers compiled, 7 records paired, 56 fields, 261 B,
0 mismatches; pins 803; tests 5/5; discover --check identical. Not installed in the clone (the install and its claim
are INTEG5's on main, see INTEGRATION.md).

Install, full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled
values, so verify.py refuses the edit until discover.py regenerates the selection.
