# Compiled TypeInfo, batch 72: the anonymous dynamic arrays of XAIRegion, XPlayer and OSWAnimatedSprite from their source revisions (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 72 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
70's ([compiled-typeinfo-tails-70-20261205](../compiled-typeinfo-tails-70-20261205/README.md)) with the chunk prefix
`compiled_typeinfo_tails_72_31/` and the module/scratch names changed (wave 13, ANONM); discover.py is version 3
unchanged. Same models, encoding, element witness, whole-record rule and emitter. It composes by peeling.

## What it owns

Four anonymous dynamic arrays (locals of accepted bodies) that the three source revisions compile with the native
names. In each unit the number missing so far is a typed constant of an anonymous managed array type (it takes one
number and emits no TypeInfo record; its finalization passes the element TypeInfo and the count), evidenced by its
literals, cells, readers and finalization in the native unit; DCC32 7.0/7.1 numbering and literal placement oracle in
the unit READMEs:

| Record | Unit / local | Revision (body) | Paired by | Range (end-exclusive) |
| --- | --- | --- | --- | --- |
| `.6` 0x7682A4 | XAIRegion, `array of Pointer` | [XAIRegion](../game-template-bodies-XAIRegion-20261205/README.md) (TXAIRegion.sub_007682C4 0x7682C4) | patch | 0x7682A0..0x7682C2 |
| `.7` 0x768384 | XAIRegion, `array of Pointer` | same (TXAIRegion.sub_007683A4 0x7683A4) | patch | 0x768380..0x7683A2 |
| `.11` 0x78D8B8 | XPlayer, `array of Pointer` | [XPlayer](../game-template-bodies-XPlayer-20261205/README.md) (TXProgressSection.sub_0078D8D8 0x78D8D8) | patch | 0x78D8B4..0x78D8D5 |
| `.41` 0x7F16A0 | OSWAnimatedSprite, `array of Integer` | [OSWAnimatedSprite](../game-template-bodies-OSWAnimatedSprite-20261205/README.md) (TOSWBAnimatedSpriteFX.sub_007F16C8 0x7F16C8) | patch | 0x7F169C..0x7F16C7 |

144 B (tkDynArray anonymous), 32 fields, 4 records from 3 layers. Each range runs from the record's self
pointer to the end of its unit name; the alignment bytes before/after the records (15: 0x76829D 3, 0x7682C2 2, 0x76837E 2, 0x7683A2 2, 0x78D8D5 3, 0x7F169A 2, 0x7F16C7 1 B) stay for the alignment
fill families, the relocations of the self pointer cells (and of `.41`'s element type cell) for the relocation
families.

Ranges (end-exclusive, recovery-targets.json): 0x7682A0..0x7682C2, 0x768380..0x7683A2, 0x78D8B4..0x78D8D5,
0x7F169C..0x7F16C7.

Discovery (wave 13 ANONM, clone C:/Temp/w13-ANONM on main 6a0761767 with the three revisions frozen and recorded,
record v7 108): read a copy of FILLS3's guarded inventory v7 inv-r18 (main 2e2bd849a, 5,614,304; the revisions change
no ownership); excluded-reservations.json holds batch 71's thirteen ranges (pending, XTerrainData; no overlap): 49
targets, 15 witnesses, 39 layers compiled, 4 paired, 32 fields, 144 B, no mismatch; pins 803; tests 10/10 (batch
70's ten, unchanged); `--check` identical. Clone-only `verify.py --install --workers 1` (no claim, reverted):
{"bytes": 144, "kinds": {"tkDynArray": 144}, "witness": {"layers": 3, "records": 4, "placements": 5, "element": 0}};
view identical; project_manifest check passed. On the integrator's inventory, rediscover (excluded-reservations as
needed) and compare: the selection must stay these 4 records.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values, so
verify.py refuses the edit until discover.py regenerates the selection.
