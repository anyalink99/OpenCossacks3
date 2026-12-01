# Source revision: TXTerrainDataLite in its real unit (game-template-bodies-XTerrainDataLite-20261130)

Source revision v1 of two accepted bodies. No byte credit: the bodies, their intervals and their proofs stay the
same; only the source that produces them changes.

| VA | Size | Accepted row (retired) | Symbol in the revision |
| --- | ---: | --- | --- |
| 0x59B724 | 92 | game-template-bodies-96-20261123 `GB0059B724.TX.Destroy` | `XTerrainDataLite.TXTerrainDataLite.Destroy` |
| 0x59BA44 | 105 | game-template-bodies-136-20261123 `GB0059BA44.TX.sub_0059BA44` | `XTerrainDataLite.TXTerrainDataLite.sub_0059BA44` |

## Why

Both bodies pass the TypeInfo of the two grid fields to `@DynArraySetLength`/`@DynArrayClear`. Those
TypeInfo records (`.2`..`.5`, DynUnitName `XTerrainDataLite`, 0x59B5C0..0x59B66D) are compiler output of the
unit that declares the fields. The template units `GB0059B724`/`GB0059BA44` already give the native ordinals,
but under their own unit names and with a borrowed view `TX`. The revision declares the real class:

* unit `XTerrainDataLite` (the DynUnitName of the four records);
* `TXTerrainDataLite = class(TObject)`: VMT 0x59B6BC, instance size 0x28, parent TObject, no class TypeInfo
  (the VMT's TypeInfo slot is nil), IDR `_Unit266.TXTerrainDataLite.Create` at 0x59B6E8;
* fields at their native offsets, typed as the accepted views of the other methods read them:
  `F10: array of array of TXTerrainDataLiteCell` (24-byte cell: two integers and a four-Single vector at +8,
  as GB0059B808/GB0059B854/GB0059B8A4 read it), `F14: array of array of Single`, `F18`/`F20: Double` (as the
  constructor 0x59B6E8 writes them).

A fresh carrier compile gives `.2`..`.5` with DynUnitName `XTerrainDataLite`, equal to the native records
(`anonymous-dynarray-typeinfo-2-20261130` witnesses them), and both bodies byte-identical to their accepted
compiles with relocated operands masked.

## Builder and proof

`build.py` is round 96's builder with only the module, unit, entry and archive names changed (both rows are
`ordinary` bodies in their rounds). `verify.py` is the source-revision verify of
game-template-bodies-SteamAPP-20261130 with COUNT/BYTES 2/197: `--freeze` compiles and proves both rows
(strict Pascal/MAP/CFG/link proof and exact replay), appends the layer with `source_revision` and removes the
two retired rows from layers 96 and 136; check mode recompiles and compares.

Not done: behavior and source-edit tests (pending, as for every template round).
