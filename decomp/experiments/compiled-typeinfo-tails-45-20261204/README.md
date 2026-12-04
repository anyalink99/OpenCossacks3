# Compiled TypeInfo, batch 45: the anonymous records of the XTopology and OSWPak revisions (C3 layers, record v3) (owner decision 2026-12-01, elType witness v2)

Batch 45 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
42's (compiled-typeinfo-tails-42-20261204, i.e. batch 41's/25's/20's) with the chunk prefix
`compiled_typeinfo_tails_45_31/` and the module/scratch names changed. Same models, encoding, element witness,
whole-record rule and emitter; version 1's plan.py and describe.py are imported unchanged from
compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

| Record | Unit | Type | Paired by | Bytes |
| --- | --- | --- | --- | ---: |
| `.2` 0x7D9D54 | XTopology | TXTopZone's neighbour array, `array of TXNeighbour` | patch of TXTopZone.Destroy 0x7DA104 ([XTopology zone revision](../game-template-bodies-XTopZone-20261202/README.md)) | 34 |
| `.3` 0x7D9D78 | XTopology | TXTopZone's hop array | patch of TXTopZone.Destroy | 34 |
| `.4` 0x89C16C | OSWPak | TOSWPak's file table, `array of TOSWPakFileTable` | patch of TOSWPak.Clear 0x89C664 ([OSWPak revision](../game-template-bodies-OSWPak-20261202/README.md)) | 31 |
| TOSWPakFileTable 0x89C024 (its unowned tail: size, managed field count, field type/offset) | OSWPak | `tkRecord` | element type of `.4` (unique declared name) | 16 |

115 B, 28 fields, 4 records, 2 layers. Both revised rows come from C3 layers (save-replay-20-storage,
save-replay-13), so their revisions are recorded with record v3 (owner decision Q-ANONF-3) and inventories use
inventory v5 (source-revision-record-v3-20261204) or a later version. See selection.json for the exact fields and
ranges (recovery-targets.json).

Discovery (wave 13 ANONH, clone C:/Temp/w13-ANONH on main 78edb7eab with both revisions frozen): read INTEG6's
guarded inventory E of 78edb7eab (5,602,504; the revisions change no ownership): 156 targets, 23 witnesses, 170
layers compiled, 4 records paired, 28 fields, 115 B, no mismatch.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
