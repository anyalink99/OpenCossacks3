# Compiled TypeInfo, batch 21: the anonymous dynamic-array records of the XPattern revision (owner decision 2026-12-01, elType witness v2)

Batch 21 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
20's (compiled-typeinfo-tails-20-20261202) with the chunk prefix `compiled_typeinfo_tails_21_31/` and the module/scratch
names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's plan.py and
describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

Ten anonymous `tkDynArray` records of unit XPattern, 0x754390..0x7544F7 (five two-level grids; the native names
`.01`, `.21`, `.41` are Delphi's own spelling of `.10`, `.12`, `.14`). Fields per record: self, kind, name, element
size, element type, varType, element type 2, unit.

| Records | Element type 2 | Pairing | Bytes |
| --- | --- | --- | ---: |
| `.5` 0x754390 / `.6` 0x7543B4 | Boolean | `.6` by the patch of TXPattern.sub_0075CF18, `.5` as `.6`'s element | 66 |
| `.7` 0x7543D8 / `.8` 0x7543FC | Single | `.8` by the patch, `.7` as its element | 66 |
| `.9` 0x754420 / `.01` 0x754444 | (record without TypeInfo) | `.01` by the patch, `.9` as its element | 67 |
| `.11` 0x754468 / `.21` 0x75448C | (record without TypeInfo) | `.21` by the patch, `.11` as its element | 68 |
| `.31` 0x7544B0 / `.41` 0x7544D4 | (record without TypeInfo) | `.41` by the patch, `.31` as its element | 68 |

Total 80 fields, 335 B, one chunk rewrite (`compiled_typeinfo_tails_21_31/chunk_00751025.asm` on top of
`compiled_body_heads_31/chunk_00751025.asm`).

The layer is the source revision [game-template-bodies-XPattern-20261203](../game-template-bodies-XPattern-20261203/README.md):
TXPattern.sub_0075CF18 (round 136, 82 B) compiled in its real unit XPattern, whose declarations (TXPatternObject,
TXPatternDecal, TXPatternWater, TXPattern; TXSeasonType from unit XSeasonType) yield the ordinals `.1`-`.4` for the
class declarations and `.5`-`.14` for the grids, as in the native image.

Proved in the scratch clone `C:/Temp/w12-ANONC` (branch work/anonc-xpattern) on 01cf06bab + the XPattern revision,
its record v2 row and views (`recorded_revisions` 28): discover 194 targets, 41 witnesses, 173 layers compiled,
10 records paired, 80 fields, 335 B, 0 mismatches; tests 5/5; install under claim 1ddc6918; installed view and
project manifest check pass.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
