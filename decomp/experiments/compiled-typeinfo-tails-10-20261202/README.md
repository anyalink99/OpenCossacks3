# Compiled TypeInfo, batch 10: the anonymous records of the XPath revision (owner decision 2026-12-01, elType witness v2)

Batch 10 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
8's (compiled-typeinfo-tails-8-20261202, ANONU2) with the chunk prefix `compiled_typeinfo_tails_10_31/` and the
module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's
plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.
(Batch numbers of wave 11: ANONA odd, ANONB even.)

## What it owns

| Record | Pairing | Bytes |
| --- | --- | ---: |
| XPath `.3` (0x85BB38, TXPath.FCells at 0x20: array of an 8-byte record: self, kind, name, element size/type, varType, element type 2, unit) | patch of TXPath.Destroy | 30 |
| XPath `.4` (0x85BB58, element of TXPath.FLists at 0x24: array[0..1] of array of the same record) | patches of TXPath.Destroy (FLists[0], FLists[1]) | 30 |
| XPath `.6` (0x85BB8C, TXPath.FPath at 0x34) | patch of TXPath.Destroy | 30 |

Not owned: XPath `.5` (0x85BB78, the tkArray of FLists, 20 B): no installed body references it (only TXPath's
InitTable, class metadata) and no paired record names it as an element, so neither placement reaches it.

Scratch `C:/Temp/anonb/s`: HEAD 6b67789af, then the source revision
[game-template-bodies-XPath-20261202](../game-template-bodies-XPath-20261202/README.md) frozen. Discovery read the
guarded inventory of that tree (record v2 row and views group of the revision emulated,
`.local/wave11/ANONB/tools/scratch_record.py`): 225 targets, 180 layers compiled, 3 records paired, 24 fields, 90 B,
no mismatch. The records were in ANONU2's TPersistentObjectList group: the unit's first class TXAStarList is a
TPersistentObjectList descendant, which the revision declares through META4's OSWPersistentClasses (V1).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
