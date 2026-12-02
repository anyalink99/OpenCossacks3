# Compiled TypeInfo, batch 12: the anonymous records of the OSWSoundFileObjects revision (owner decision 2026-12-01, elType witness v2)

Batch 12 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
10's (compiled-typeinfo-tails-10-20261202, itself batch 8's) with the chunk prefix `compiled_typeinfo_tails_12_31/`
and the module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter; version
1's plan.py and describe.py are imported unchanged from compiled-typeinfo-tails-20261130. It composes by peeling.

## What it owns

| Record | Pairing | Bytes |
| --- | --- | ---: |
| OSWSoundFileObjects `.6` (0x512CC0, TOSWMP3File.Data at 0x10: array of Byte: self, kind, name, element size/type, varType, element type 2, unit) | patch of TOSWMP3File.LoadFromStream | 44 |
| OSWSoundFileObjects `.8` (0x512DCC, TOSWOGGFile.Data at 0x10: array of Byte) | patch of TOSWOGGFile.LoadFromStream | 44 |

Not owned: `.4` (0x512BB4, TOSWWAVFile.Data, 44 B): the revision does not take its readers (see its INTEGRATION.md).

Scratch `C:/Temp/anonb/s`: HEAD 6b67789af, ANONB's XPath revision and batch 10 installed, then the source revision
[game-template-bodies-OSWSoundFileObjects-20261202](../game-template-bodies-OSWSoundFileObjects-20261202/README.md)
frozen. Discovery read the guarded inventory taken after batch 10 (`C:/Temp/anonb/inv/x2`; the revision changes no
ownership): 222 targets, 179 layers compiled, 2 records paired, 16 fields, 88 B, no mismatch. The records were in
ANONU's blocked list (fork classes TDataFile/TOSWSoundSampling); the revision declares the GLScene-named TDataFile of
the fork (B3) with its abstract LoadFromStream.

Rebase check on a fresh scratch `C:/Temp/anonb/r` at HEAD 9c7b5c499 (XPath deliverable integrated;
`tools/rebase_chain.sh`): the revision froze again and `discover --check` reproduced the selection (220 targets, 178
layers compiled, 88 B; `evidence/rebase/`).

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.
