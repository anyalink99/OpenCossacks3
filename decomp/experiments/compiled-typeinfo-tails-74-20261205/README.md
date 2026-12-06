# Compiled TypeInfo, batch 74: XPath `.5` from the XCollisionMask source revision (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 74 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
72's ([compiled-typeinfo-tails-72-20261205](../compiled-typeinfo-tails-72-20261205/README.md)) with the chunk prefix
`compiled_typeinfo_tails_74_31/` and the module/scratch names changed (wave 13 ANONN staging); discover.py is version 3
unchanged. Same models, encoding, element witness, whole-record rule and emitter. It composes by peeling.

## What it owns

One anonymous static array of TXPath's InitTable, `.5` (native record 0x85BB7C, self cell 0x85BB78):
`array[0..1] of array of TXPathCell` (tkArray, size 8, two elements of the dynamic array `.4`, owned). Its only
reader is TXPath's InitTable (0x85BBF8: `.3` at 0x20, `.5` at 0x24, `.6` at 0x34). It stayed unowned because no
installed layer linked TXPath's VMT. The [XCollisionMask source revision](../game-template-bodies-XCollisionMask-20261205/README.md)
compiles TXCollisionInterface.Create (0x84A3E8, round 81) in its real unit; the body's class reference to TXPath
(cell 0x85BBAC) links TXPath's VMT, and the InitTable witness (VMT:TXPath, `init_1_type`) pairs `.5`; its element `.4`
is placed by the element witness.

| Record | Unit | Revision (body) | Paired by | Range (end-exclusive) |
| --- | --- | --- | --- | --- |
| `.5` 0x85BB7C | XPath, `array[0..1] of .4` | XCollisionMask (TXCollisionInterface.Create 0x84A3E8) | InitTable of TXPath's VMT | 0x85BB78..0x85BB8C |

20 B (tkArray anonymous), 6 fields, 1 record from 1 layer: self cell 4 + kind/name 4 + size 4 + count 4 + element
cell 4. The alignment bytes 0x85BB76..0x85BB77 before the self cell stay for the alignment fill families; the
relocations of the self pointer cell and the element cell for the relocation families.

Ranges (end-exclusive, recovery-targets.json): 0x85BB78..0x85BB8C.

Discovery (wave 14 TAILS14, clone C:/Temp/w14-TAILS14 on main 2ff67dc33 with the XCollisionMask revision frozen and
recorded, record v7 110): read the published guarded inventory v7 of route 17 (C:/Temp/pub17-inv/data-777f; the
revision changes no ownership); excluded-reservations.json is the staging's list (batches 71/72 and the OSWSound `.9`
row, all installed since: no effect): 31 targets, 7 witnesses, 27 layers compiled, 2 paired (the record and TXPath's
VMT as its witness), 6 fields, 20 B, no mismatch; pins 803; tests 10/10 (batch 70's ten, unchanged); `--check`
identical.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values, so
verify.py refuses the edit until discover.py regenerates the selection.
