# Compiled TypeInfo, batch 76: OSWFileOSS `.3`-`.5` and XDScriptProject `.2`-`.4` from two source revisions (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 76 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
74's ([compiled-typeinfo-tails-74-20261205](../compiled-typeinfo-tails-74-20261205/README.md)) with the chunk prefix
`compiled_typeinfo_tails_76_31/` and the module/scratch names changed (wave 14 ANON14); discover.py is version 3
unchanged (batch 75 is TAILS14's x64_InstrStream batch). Same models, encoding, element witness, whole-record rule and
emitter. It composes by peeling.

## What it owns

Six anonymous dynamic arrays, local variables of three accepted bodies that were compiled under template or probe
unit names (so their unit name and number did not match). Two source revisions compile the bodies in their real units
with the native anonymous numbering (measured with DCC32 7.0 and 7.1):
[OSWFileOSS](../game-template-bodies-OSWFileOSS-20261206/README.md) (one class, `.1`; implementation `.2`) and
[XDScriptProject](../game-template-bodies-XDScriptProject-20261206/README.md) (no class; implementation `.1`).

| Record | Unit, type | Revision (body) | Paired by | Range (end-exclusive) |
| --- | --- | --- | --- | --- |
| `.3` 0x558114 | OSWFileOSS, `array of TVertexBoneWeight` (element size 8) | OSWFileOSS (TOSWOSSVectorFile.LoadFromStream 0x55817C) | body patch | 0x558110..0x558133 |
| `.4` 0x558138 | OSWFileOSS, `array of .3` | same | body patch | 0x558134..0x558157 |
| `.5` 0x55815C | OSWFileOSS, `array of TOSSFrame` (element size 28) | same | body patch | 0x558158..0x55817B |
| `.2` 0x6A9314 | XDScriptProject, `array of Byte` | XDScriptProject (sub_006A9744 0x6A9744) | element of `.3` | 0x6A9310..0x6A9338 |
| `.3` 0x6A933C | XDScriptProject, `array of .2` | same | body patch | 0x6A9338..0x6A9360 |
| `.4` 0x6AFED0 | XDScriptProject, `array of Integer` | XDScriptProject (GetMapMostFrequentTile 0x6AFEF4) | body patch | 0x6AFECC..0x6AFEF4 |

225 B (tkDynArray anonymous), 48 fields, 6 records from 2 layers: OSWFileOSS 3 x 35 B (self cell, kind/name, element
size, element cell, variant type, element type 2, unit name), XDScriptProject 2 x 40 B + 40 B. The bytes before the
self cells (0x55810D..0x55810F, 0x6A930D..0x6A930F, 0x6AFEC9..0x6AFECB) and the nop fill after the OSWFileOSS records
stay for the alignment fill families; the relocations of the self cells and element cells for the relocation
families.

Ranges (end-exclusive, recovery-targets.json): 0x558110..0x558133, 0x558134..0x558157, 0x558158..0x55817B,
0x6A9310..0x6A9360, 0x6AFECC..0x6AFEF4.

Discovery (wave 14 ANON14, clone C:/Temp/w14-ANON14 on main fe4d54d96 with both revisions frozen): read the guarded
inventory v7 of fe4d54d96 (5,616,889; the revisions change no ownership); excluded-reservations.json is batch 74's
list (installed batches, no effect): 30 targets, 6 witnesses, 24 layers compiled, 6 paired, 48 fields, 225 B, no
mismatch; pins 803; tests 10/10 (batch 70's ten, unchanged).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values, so
verify.py refuses the edit until discover.py regenerates the selection.
