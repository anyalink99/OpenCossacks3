# Compiled TypeInfo, batch 73: OSWSound's anonymous dynamic array from its source revision (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 73 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
70's ([compiled-typeinfo-tails-70-20261205](../compiled-typeinfo-tails-70-20261205/README.md)) with the chunk prefix
`compiled_typeinfo_tails_73_31/` and the module/scratch names changed (wave 13, ANONM); discover.py is version 3
unchanged. Same models, encoding, element witness, whole-record rule and emitter. It composes by peeling.

## What it owns

TOSWSoundManager's dynamic array of category records, which the
[OSWSound source revision](../game-template-bodies-OSWSound-20261205/README.md) compiles with the native name. The
number missing so far is the inline record of the manager's per-category data (it takes `.8` and emits no TypeInfo
record), the form the native anonymous numbering requires (owner decision Q-ANONM-1; DCC32 numbering oracle in the
[unit README](../../recovered/pascal-game-template-bodies-OSWSound-20261205/README.md)):

| Record | Unit / type | Revision (body) | Paired by | Range (end-exclusive) |
| --- | --- | --- | --- | --- |
| `.9` 0x5145B0 | OSWSound, `array of TOSWSoundGroupInfo` (element size 12) | OSWSound (TOSWSoundManager.sub_00515E40 0x515E40) | patch | 0x5145AC..0x5145CD |

33 B (tkDynArray anonymous), 8 fields, 1 record from 1 layer (witness: 1 layer, 1 record, 1 placement, 0 element).
The range runs from the record's self pointer to the end of its unit name; the alignment bytes before and after the
record (0x5145AA 2 B, 0x5145CD 3 B) stay for the alignment fill families, TOSWSoundManager's InitTable entry
(0x51468E, 8 B) for the class metadata families, and the relocation of the self pointer cell for the relocation
families.

Ranges (end-exclusive, recovery-targets.json): 0x5145AC..0x5145CD.

Discovery (wave 13 ANONM, clone C:/Temp/w13-ANONM on main 6a0761767 with the revision frozen and recorded, record
v7 109): read a copy of the published pack F inventory inv-pack-F (main 62d060e92, 5,614,793; the revisions change no
ownership); excluded-reservations.json holds batch 71's thirteen ranges (owned in pack F) and batch 72's four
(pending; no overlap): 36 targets, 8 witnesses, 34 layers compiled, 1 paired, 8 fields, 33 B, no mismatch; pins 803;
tests 10/10 (batch 70's ten, unchanged); `--check` identical. Clone-only `verify.py --install --workers 1` (no claim,
reverted): {"bytes": 33, "kinds": {"tkDynArray": 33}, "witness": {"layers": 1, "records": 1, "placements": 1,
"element": 0}}; view identical; project_manifest check passed. On the integrator's inventory, rediscover
(excluded-reservations as needed) and compare: the selection must stay this record.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values, so
verify.py refuses the edit until discover.py regenerates the selection.
