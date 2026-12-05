# Compiled TypeInfo, batch 70: the anonymous arrays of five source revisions (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 70 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
55's ([compiled-typeinfo-tails-55-20261204](../compiled-typeinfo-tails-55-20261204/README.md)) with the chunk prefix
`compiled_typeinfo_tails_70_31/` and the module/scratch names changed (wave 13, ANONL), and discover.py version 3.
Same models, encoding, element witness, whole-record rule and emitter (elements.py, physical.py, routes.py and
verify.py unchanged except for the names). It composes by peeling.

discover.py version 3 (InitTable witness; Q-ANONJ-2 of ANONJ revived as Q-ANONL-1, COORDINATOR extension of the
approved element witness): a native class VMT whose InitTable entry (`init_<k>_type` of describe.vmt_layout version 1,
unchanged) names an anonymous target record is offered as a witness too, so the unchanged element witness of
elements.py reaches an anonymous static or dynamic array that only an InitTable names. The VMT is paired like any
outer record (pinned patch, or version 1's unique declared name) and is a witness only: none of its bytes is selected
(VMT and InitTable bytes stay with the class metadata families). The element rule is version 2's: same role at the
same distance from the VMT (so the compiled VMT must have the native slot count), same kind and `.NN` name, the class
declared in a Pascal source of the layer, whole-record rule, and verify.py replays the placement from a fresh compile.
Every selected byte is still compared with the native image. tests.py: version 2's five tests on pascal-commctl plus
five on the XCliff v2 and XMapCover v2 layers (positive InitTable witness; no witness without the VMT; class not
declared; another entry's role; a second layer).

## What it owns

| Record | Unit | Type | Paired by | Bytes |
| --- | --- | --- | --- | ---: |
| `.91` 0x4BF830 | OSWContext | TOSWContextManager's notifications, `array of TOSWContextNotification` | patch of TOSWContextManager.DestroyingContextBy 0x4C1E34 ([OSWContext revision](../game-template-bodies-OSWContext-20261205/README.md)) | 36 |
| `.11` 0x4E7630 | OSWTexture | TOSWCubeMapImage's face file names, `array[cmtPX..cmtNZ] of string` | InitTable entry 0 of VMT TOSWCubeMapImage 0x4E7690 (name) ([OSWTexture revision](../game-template-bodies-OSWTexture-20261205/README.md)) | 21 |
| `.6` 0x58FB0C | XClouds | TXCloudsBlock's cloud lists, `array[0..3, 0..99] of array of Word` | InitTable entry 2 of VMT TXCloudsBlock 0x58FB68 (name) ([XClouds v2 revision](../game-template-bodies-XClouds2-20261205/README.md)) | 20 |
| `.4` 0x72E2FC | XMapCover | TXTileCoverItem's covers, `array[0..3] of TXTileCover` | InitTable entry 0 of VMT TXTileCoverItem 0x72E358 (name) ([XMapCover v2 revision](../game-template-bodies-XMapCover2-20261205/README.md)) | 20 |
| `.9` 0x72E6C8 | XMapCover | TXAngleTileZoneItem's covers, `array[0..3] of TXTileCover` | InitTable entry 0 of VMT TXAngleTileZoneItem 0x72E724 (name) (same revision) | 20 |
| `.4` 0x84E54C | XCliff | TXCliffBlockSet's blocks, `array[0..112] of array of TXCliffBlock` (offset 8) | InitTable entry 1 of VMT TXCliffBlockSet 0x84E5DC (name) ([XCliff v2 revision](../game-template-bodies-XCliff2-20261205/README.md)) | 20 |
| `.6` 0x84E580 | XCliff | TXCliffBlockSet's clients, `array[0..112] of array of TList` (offset 1CC) | InitTable entry 2 of the same VMT | 20 |

157 B (tkDynArray 36, tkArray 121), 44 fields, 7 records from 5 layers (12 pairings with the 5 witness VMTs).
Ranges (end-exclusive, from each record's self pointer; recovery-targets.json): 0x4BF82C..0x4BF850,
0x4E762C..0x4E7641, 0x58FB08..0x58FB1C, 0x72E2F8..0x72E30C, 0x72E6C4..0x72E6D8, 0x84E548..0x84E55C,
0x84E57C..0x84E590. The InitTable entries that name these records (8 B each, still opaque) stay with the class
metadata families.

Discovery (wave 13 ANONL, clone C:/Temp/w13-ANONL on main 06047dcb7 with the five revisions frozen and recorded):
read a copy of INTEG12's guarded inventory inv-pack-E (5,613,378; the revisions change no ownership);
excluded-reservations.json is empty (no pending batch overlaps): 59 targets, 21 witnesses, 56 layers compiled, 12
paired, 44 fields, 157 B, no mismatch; pins 803; tests 10/10; `--check` identical. Clone-only
`verify.py --install --workers 1` (no claim, reverted): {"bytes": 157, "kinds": {"tkDynArray": 36, "tkArray": 121},
"witness": {"layers": 5, "records": 12, "placements": 17, "element": 6}}; view identical; project_manifest check
passed.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values, so
verify.py refuses the edit until discover.py regenerates the selection.
