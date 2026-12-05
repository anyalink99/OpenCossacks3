# Class metadata from compiled class witnesses, twenty-seventh route (anonymous static-array InitTable cells)

Versioned follow-up of [class-metadata-witness-26-20261205](../class-metadata-witness-26-20261205/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V3/V3b/V4/V5 gates, memberless
type-stub rule, unit-evidence kinds, dword-pair items, selectable accepted layers (L1), Q-META19-1 pairing, bindings,
emitter and replay; chunk prefix `class_metadata_witness_31x/`, measurement variables `CW27_*`. Skeleton:
`.local/wave13/META19/tools/mkw27.py`; rule: `mkrule27.py`; `mk27.sh` rebuilds the directory; shared helpers
`m19lib27.py` and `.local/wave13/META13/tools/m13lib.py`.

Every gate, rule and test of the twenty-sixth route is kept unchanged (its 149 tests keep their expectations). The
route adds no declaration and one COORDINATOR rule (`mkrule27.py`, 11 tests, 10 of them negatives):

* **Q-META19-3** (COORDINATOR, extension of V3 / V3b, "V3c"): the PPTypeInfo cell of an InitTable entry whose native
  and compiled targets are both self cells of anonymous STATIC array TypeInfo records (tkArray, name `.N`) is compared
  by Size, ElCount and element (`witness.static_array`): a named element by its kind and name (on the native side the
  unique TypeInfo cell of that name), an anonymous dynamic-array element by the V3 properties (element type, element
  size, varType, unit, managed), a nested anonymous static array recursively. The V3b sharing condition applies
  unchanged (the entries that share the cell are the same on both sides). verify re-checks the native side
  (`evidence.anonymous_binding` dispatches to `static_binding`), the replay the witness side
  (`witness.anonymous_witness`). The dynamic-array path and every other check stay as they are.

## Selection

20 bytes in 4 classes (5 InitTable cells), measured on C:/Temp/w13-META19-inv/inv-m19c = INTEG13 inv-pack-F
(5,614,793) with the READY witness-25 (155 B), witness-26 (65 B) and witness-30 (62 B) claims marked owned. Every
class is already witnessed (InstanceSize and its other InitTable rows owned by earlier routes); only the cells of the
anonymous static arrays were left, because V3 compared only anonymous dynamic arrays.

| Class (group) | Cell | Native static array |
| --- | --- | --- |
| XMapCover.TXTileCoverItem (L1 XMapCover2-20261205) | 0x72E382 (entry 0) | `.4`: [4] of TXTileCover (record, kind 14), size 32 |
| XMapCover.TXAngleTileZoneItem (L1 XMapCover2-20261205) | 0x72E74E (entry 0) | `.9`: [4] of TXTileCover, size 32 |
| XCliff.TXCliffBlockSet (L1 XCliff-20261204; XCliff2-20261205 observes it alike) | 0x84E5EE (entry 1) | `.4`: [113] of anonymous dynamic array of TXCliffBlock, size 452 |
| XCliff.TXCliffBlockSet | 0x84E5F6 (entry 2) | `.6`: [113] of anonymous dynamic array of TList, size 452 |
| XPath.TXPath (declarations, accepted unit XPath-20261202) | 0x85BC0A (entry 1) | `.5`: [2] of anonymous dynamic array (element size 8, no element TypeInfo), size 8 |

Each cell is the only entry that uses its type (sharing pattern [k] on both sides).

## Not taken

* TOSWCubeMapImage 0x4E76DE (`[6] of String`; layer OSWTexture-20261205) and TXCloudsBlock 0x58FC32 (`[400] of array
  of Word`; layers XClouds-20261204 / XClouds2-20261205): their V3c cells match, but the classes fail the property gate
  in those layers (ti.prop_count / ti.props), so nothing of them is selected.
* TXTerrainData (InitTable 48 B, InstanceSize 4 B; TERRAIN follow-up): the revision layer's declaration is refused by
  natural() (offset-named members); a declaration in this route needs the grid element records and the never-accessed
  dword at +$10 (owner/coordinator question Q-META19-2).

Full EXE checkpoint, source-edit and runtime stages are pending.
