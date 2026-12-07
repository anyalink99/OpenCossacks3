# Compiled TypeInfo, batch 78: XPattern `.17`/`.18` (Stand's mask grid) from the XPattern Stand source revision (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 78 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
77's ([compiled-typeinfo-tails-77-20261206](../compiled-typeinfo-tails-77-20261206/README.md)) with the chunk prefix
`compiled_typeinfo_tails_78_31/` and the module/scratch names changed; excluded-reservations.json adds batch 77's
range (wave 14 ANON14). discover.py is version 3 unchanged.

## What it owns

XPattern's anonymous two-level dynamic array `.17` (inner, `array of Boolean`, element size 1, native record
0x755EEC, self cell 0x755EE8) and `.18` (outer, element size 4, record 0x755F10, self cell 0x755F0C): the local
stamped-cell mask `M: array of array of Boolean` of TXPattern.Stand (0x755F30). They stayed unowned because the
installed body (round 100) was compiled in its template unit GB00755F30. The [XPattern Stand source
revision](../game-template-bodies-XPatternStand-20261207/README.md) compiles the body in the real unit XPattern
(classes `.1`-`.4`, TXPattern's grids `.5`-`.14`, TXPatternCollection `.15`, implementation `.16`), which numbers
the local `.17`/`.18` as natively; the body's DynArraySetLength/DynArrayClear TypeInfo patch pairs `.18`, whose
element type pairs `.17`.

| Record | Unit | Revision (body) | Paired by | Range (end-exclusive) |
| --- | --- | --- | --- | --- |
| `.17` 0x755EEC | XPattern, dynamic array (el 1) | XPattern Stand (TXPattern.Stand 0x755F30) | element type of `.18` | 0x755EE8..0x755F0A |
| `.18` 0x755F10 | XPattern, dynamic array (el 4) | XPattern Stand (TXPattern.Stand 0x755F30) | body patch | 0x755F0C..0x755F2E |

68 B (tkDynArray anonymous), 16 fields, 2 records from 1 layer: per record self cell 4 + kind/name 4 + element size 4
+ element type cell 4 + varType 4 + element type 2 cell 4 + unit name 10. The alignment bytes 0x755F0A..0x755F0B
and 0x755F2E..0x755F2F stay for the fill families; the relocations of the self and type cells for the relocation
families.

Discovery (wave 14 ANON14, clone C:/Temp/w14-ANON14 with the XPattern Stand revision frozen): the guarded inventory
v7 of d6f9ed707 (5,617,426): 21 targets, 3 witnesses, 20 layers compiled, 2 paired, 16 fields, 68 B, no mismatch;
tests 10/10.

Full EXE checkpoint, source-edit and runtime stages are pending.
