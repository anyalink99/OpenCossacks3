# Compiled TypeInfo, batch 5: the anonymous records of the XStretchBrush revision (owner decision 2026-12-01, elType witness v2)

Batch 5 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
3's (compiled-typeinfo-tails-3-20261202, ANONU) with the chunk prefix `compiled_typeinfo_tails_5_31/` and the
module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version 1's
plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

| Record | Pairing | Bytes |
| --- | --- | ---: |
| XStretchBrush `.3` (0x7911AC, TXStretchGroupInfo's field at 0x6C: array of `.2`) | patch of TXStretchGroupInfo.Destroy | 38 |
| XStretchBrush `.2` (0x791184, array of Boolean) | element of `.3` | 38 |
| **total** | layer game-template-bodies-XStretchBrush-20261202, 2 records | **76** |

Scratch `C:/Temp/anonu/s`: HEAD 87fa9ce6b plus deliverables 1 and 2 plus the source revision
[game-template-bodies-XStretchBrush-20261202](../game-template-bodies-XStretchBrush-20261202/README.md). Discovery read
the guarded inventory v4 of 87fa9ce6b with batches 3 and 4 (294 B) marked owned (`.local/wave10/ANONU/tools/invmask.py`;
the revisions own no byte): 255 targets, 229 layers compiled, 2 records paired, 16 fields, 76 B, no mismatch.

## Not covered

XStretchBrush `.6` (0x791334, TXStretchGroupCollection's array of Integer): the unit's list class
TXStretchGroupInfoList (parent: the OSW fork's TPersistentObjectList) must be declared before it. Everything else as
in batch 2.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
