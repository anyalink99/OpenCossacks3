# Compiled TypeInfo, batch 46: the grids of the XWorld destructor revision (XWorld .2, XPathTypes .1/.2 and their named arrays) (owner decision 2026-12-01, elType witness v2)

Batch 46 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
45's (compiled-typeinfo-tails-45-20261204, i.e. batch 42's/41's) with the chunk prefix
`compiled_typeinfo_tails_46_31/` and the module/scratch names changed (staged by ANONH, wave 13). Same models,
encoding, element witness, whole-record rule and emitter; version 1's plan.py and describe.py are imported unchanged
from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

| Record | Unit | Type | Paired by | Bytes |
| --- | --- | --- | --- | ---: |
| TXWorldCells 0x7D6FE0 (its unowned tail) | XWorld | `array of array of TXCell` | name; patch of TXWorld.Destroy 0x7D73C0 ([XWorld destructor revision](../game-template-bodies-XWorldDestroy-20261204/README.md)) | 11 |
| `.2` 0x7D6FC0 | XWorld | TXWorldCells' inner level, `array of TXCell` | element type of TXWorldCells | 31 |
| TXAStarCellArray 0x541780 (its unowned tail) | XPathTypes | `array of array of TXAStarCell` | name; patch of TXWorld.Destroy | 27 |
| `.1` 0x54175C | XPathTypes | its inner level (12-byte cells, no element TypeInfo) | element type of TXAStarCellArray | 35 |
| TXPathCellChangedArray 0x5417D8 (its unowned tail) | XPathTypes | `array of array of TXPathCellChanged` | name; patch of TXWorld.Destroy | 27 |
| `.2` 0x5417B4 | XPathTypes | its inner level (2-byte cells) | element type of TXPathCellChangedArray | 35 |

166 B, 36 fields, 6 records, 1 layer. The revised row comes from a C3 layer (save-replay-34-lifetime), so the
revision is recorded with record v3 and inventories use inventory v6 (or a later record-v3 version). Ranges
(end-exclusive): 0x54175C-0x54177F, 0x541796-0x5417B1, 0x5417B4-0x5417D7, 0x5417F4-0x54180F, 0x7D6FC0-0x7D6FDF,
0x7D6FF6-0x7D6FFA, 0x7D7002-0x7D7009; see selection.json for the exact fields (recovery-targets.json).

Discovery (wave 13 COLL, clone C:/Temp/w13-COLL on main c1eeea247 with the XWorld destructor revision frozen): read a
copy of INTEG6's guarded inventory v6 B of main c1eeea247 (5,604,406; the revision changes no ownership; the ctt44/ctt45
ranges listed in excluded-reservations.json as in batch 47): 148 targets, 23 witnesses, 128 layers compiled,
6 records paired, 36 fields, 166 B, no mismatch.

## Re-discovery in main (wave 13 INTEG9): batches 47 and 48 absorbed

In main the XWorld destructor, OSWLensFlare, XCliff and XPatternMask revisions were recorded together (record v3, 42
revisions joined, views 78abac738) before this batch ran. On the guarded inventory v6 of main 78abac738 (5,605,295)
`discover.py --check` therefore refused the proposal ("Different selection.json"): the unchanged code now also pairs
the OSWLensFlare `.3`/`.4`, XCliff `.3`/`.5` and XPatternMask `.2`/`.3` records that the proposals
compiled-typeinfo-tails-47-20261204 (136 B, wave 13 ANONI e38b85807) and -48 (74 B, 155bec700) had staged separately.
discover.py was rerun without --check on that inventory (148 targets, 23 witnesses, 129 layers compiled, 12 records
paired, 84 fields, 376 B, 4 layers, no mismatch). The new selection.json, pairings.json, placements.json and
layers.json are exactly the union of the three proposals' files (row-for-row and key-for-key equal; the three range
sets are disjoint and their union is the new recovery-targets.json), so the owned bytes and their pairing provenance
are unchanged; only the batch boundary moved. inputs-sha256.json was re-pinned (same 803 paths; only the four
discovery outputs changed hash) and `discover.py --check` then passed. Batches 47 and 48 are not installed (superseded,
same bytes), as initialized-globals-12 was superseded by initialized-globals-11 (2026-12-04 03:51).

This batch therefore owns 376 B in 84 fields: the 166 B tabled above plus batch 47's 136 B (OSWLensFlare `.3`
0x57F220 and `.4` 0x57F248, XCliff `.3` 0x84E528 and `.5` 0x84E55C) and batch 48's 74 B (XPatternMask `.3` 0x764B50
and `.2` 0x764B28), with the pairings described in those proposals' READMEs.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
