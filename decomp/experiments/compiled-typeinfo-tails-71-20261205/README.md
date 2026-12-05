# Compiled TypeInfo, batch 71: XTerrainData's anonymous dynamic arrays from the XTerrainData source revision (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 71 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
70's ([compiled-typeinfo-tails-70-20261205](../compiled-typeinfo-tails-70-20261205/README.md)) with the chunk prefix
`compiled_typeinfo_tails_71_31/` and the module/scratch names changed (wave 13, TERRAIN); discover.py is version 3
unchanged. Same models, encoding, element witness, whole-record rule and emitter. It composes by peeling.

## What it owns

The thirteen anonymous dynamic arrays of the native unit XTerrainData, which the
[XTerrainData source revision](../game-template-bodies-XTerrainData-20261205/README.md) compiles with the native names
(the unit declares, before its classes, the typed constant `array[0..12] of string` whose anonymous array type takes
`.1`; DCC32 numbering oracle and native evidence in the
[unit README](../../recovered/pascal-game-template-bodies-XTerrainData-20261205/README.md)):

| Records | Type | Paired by | Range (end-exclusive) |
| --- | --- | --- | --- |
| `.5`/`.6` 0x82D7F0/0x82D818 | TXTerrainData's tiles, `array of array of TTile` (element size 24) | patch of TXTerrainData.Destroy 0x82EA30 (outer), element (inner) | 0x82D7EC..0x82D811, 0x82D814..0x82D839 |
| `.7`/`.8` 0x82D840/0x82D868 | heights, `array of array of Single` | same | 0x82D83C..0x82D861, 0x82D864..0x82D889 |
| `.9`/`.10` 0x82D890/0x82D8B8 | blocks, `array of array of TBlock` (12) | same | 0x82D88C..0x82D8B1, 0x82D8B4..0x82D8DA |
| `.11`/`.12` 0x82D8E0/0x82D908 | cells, `array of array of TCell` (13) | same | 0x82D8DC..0x82D902, 0x82D904..0x82D92A |
| `.13`/`.14` 0x82D930/0x82D958 | cliffs, `array of array of TXCliffProxy` | same | 0x82D92C..0x82D952, 0x82D954..0x82D97A |
| `.15`/`.16` 0x82D980/0x82D9A8 | waters, `array of array of TXWaterProxy` | same | 0x82D97C..0x82D9A2, 0x82D9A4..0x82D9CA |
| `.18` 0x82DA90 | the routine's local `array of Integer` | patch of XTerrainData.sub_0082DB18 0x82DB18 | 0x82DA8C..0x82DAB2 |

489 B (tkDynArray anonymous), 104 fields, 13 records from 1 layer (the seven outer records by the patches of the two
bodies, the six inner records as elements; witness: 1 layer, 13 records, 17 placements, 6 element). Each range runs
from the record's self pointer to the end of its unit name `XTerrainData`; the 2-3 alignment bytes after each record
(31 B) and the 3 B before `.5` (0x82D7E9) stay for the alignment fill families, TXTerrainData's InitTable entries
(0x82DA22, 48 B) and InstanceSize cell for the class metadata families, and the relocations of these cells (64 B
of `.reloc`) for the relocation families (RELOC3 after this batch's inventory).
Ranges (end-exclusive, recovery-targets.json): 0x82D7EC..0x82D811, 0x82D814..0x82D839, 0x82D83C..0x82D861,
0x82D864..0x82D889, 0x82D88C..0x82D8B1, 0x82D8B4..0x82D8DA, 0x82D8DC..0x82D902, 0x82D904..0x82D92A,
0x82D92C..0x82D952, 0x82D954..0x82D97A, 0x82D97C..0x82D9A2, 0x82D9A4..0x82D9CA, 0x82DA8C..0x82DAB2.

Discovery (wave 13 TERRAIN, clone C:/Temp/w13-TERRAIN on main fea051d7f with the XTerrainData revision frozen and
recorded): read a copy of RELOC3's guarded inventory v7 inv-r14 (main 6b7bf147a, 5,613,459; the revision changes no
ownership); excluded-reservations.json holds batch 70's seven ranges (installed in main after inv-r14): 59 targets,
21 witnesses, 56 layers compiled, 13 paired, 104 fields, 489 B, no mismatch; pins 803; tests 10/10 (batch 70's ten,
unchanged); `--check` identical. Clone-only `verify.py --install --workers 1` (no claim, reverted): {"bytes": 489,
"kinds": {"tkDynArray": 489}, "witness": {"layers": 1, "records": 13, "placements": 17, "element": 6}}; view
identical; project_manifest check passed. On the integrator's inventory, rediscover (excluded-reservations as
needed) and compare: the selection must stay these 13 records.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values, so
verify.py refuses the edit until discover.py regenerates the selection.
