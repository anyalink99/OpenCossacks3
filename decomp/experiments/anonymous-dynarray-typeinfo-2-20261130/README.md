# anonymous-dynarray-typeinfo-2-20261130: element records and XTerrainDataLite

Second batch of the family anonymous-dynarray-typeinfo-20261130: local anonymous dynamic-array TypeInfo
records (`.NN`) whose name, elSize, varType, element pointers and DynUnitName come from a fresh compile of an
accepted source, then are replayed through the accepted editor-type-declarations emitter.

| Records | Unit | Bytes | Witness |
| --- | --- | ---: | --- |
| `.3` 0x59B5EC, `.5` 0x59B644 | XTerrainDataLite | 82 | read by `Destroy` 0x59B724 and 0x59BA44 of game-template-bodies-XTerrainDataLite-20261130 |
| `.2` 0x59B5C0, `.4` 0x59B618, 2 x 3 B fill | XTerrainDataLite | 82 + 6 | element records of `.3`/`.5` (new in v2) |
| `.2` 0x4A06CC, `.3` 0x4A06F0 | OSWZipFile | 70 | read by `TZipFile.AddFile` 0x4A1174 of game-template-bodies-OSWZipFile-20261130 |
| **total** | | **240** (234 record + 6 fill) | |

## What is new against v1

* **Witness layers:** two source revisions that use the real unit names and real class layouts (see their
  READMEs). No other layer is a witness in v2:
  * game-template-bodies-XTerrainDataLite-20261130: class `TXTerrainDataLite`;
  * game-template-bodies-OSWZipFile-20261130: SciZipFile's `TZipFile`.
* **OSWZipFile element types:** the elTypes of the OSWZipFile records are the named records TLocalFile and
  TFileHeader. Each is bound by its unique name, as in v1.
* **Element records.** A field `array of array of T` makes Delphi 7 emit the inner `array of T` record right
  before the outer one; the outer record's elType points to it and no routine reads it. v2 witnesses such a
  record through its outer record: the compiled inner record is the one the compiled outer elType names, and it
  must equal the native inner record that the native outer elType names (same rules as v1, element pointers
  bound recursively). The outer elType field is then bound by that equality (`17:.2`), not by a unique name.
  The fill between the inner and the outer record is included when it is identical in both images.
* Everything else (declare.py field model, physical.py adapter over the editor-type-declarations producer,
  verify.py pins/witness/replay) is v1's, with this family's prefix `anonymous_dynarray_typeinfo_2_30/chunk_`.

## Scratch proof

Scratch ROOT `C:/Temp/anon2/s`: working tree at round 322, then ANON's SteamAPP revision (frozen) and v1 family
(installed, 6,850 B), then the XTerrainDataLite and OSWZipFile revisions (frozen), then this family
(`.local/wave7/ANON2/tools/run_chain.sh`).

* `discover.py INV`: 6 records, 240 B (INV: guarded inventory `.local/wave7/RELOC/inv-base`, 21:17);
  `--check` passes.
* `verify.py --install`: 50 fields, two chunk rewrites (`chunk_00491002`, `chunk_00591011`); check mode passes;
  `project_manifest.py check` passes; v1's check mode still passes after v2.
* Negative tests (`.local/wave7/ANON2/evidence/tests-family.txt`): an element record paired with the wrong outer
  record, an element record without an outer record, and the old template compiles (GB0059BA44 of round 136,
  GB004A1174_P6 of round 228) are refused.
