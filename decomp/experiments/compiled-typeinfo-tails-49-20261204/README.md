# Compiled TypeInfo, batch 49: the WAV data array of the second OSWSoundFileObjects revision (owner decision 2026-12-01, elType witness v2)

Batch 49 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
46's (wave 13 ANONH lab; batch 45's/42's/41's) with the chunk prefix `compiled_typeinfo_tails_49_31/` and the
module/scratch names changed. Same models, encoding, element witness, whole-record rule and emitter. It composes by
peeling.

## What it owns

| Record | Unit | Type | Paired by | Bytes |
| --- | --- | --- | --- | ---: |
| `.4` 0x512BB4 | OSWSoundFileObjects | TOSWWAVFile's data, `array of Byte` | patch of TOSWWAVFile.CreateCopy 0x51323C ([second OSWSoundFileObjects revision](../game-template-bodies-OSWSoundFileObjects-20261204/README.md)) | 44 |

44 B, 8 fields, 1 record, 1 layer (recovery-targets.json).

Discovery (wave 13 ANONI, clone C:/Temp/w13-ANONI with the OSWLensFlare, XCliff, XPatternMask and second
OSWSoundFileObjects revisions frozen): read a copy of INTEG6's guarded inventory v6 of main dc184aa34 (5,604,092;
excluded-reservations = ranges of batches 44, 45, 47, 48): 148 targets, 23 witnesses, 129 layers compiled, 1 record
paired, 8 fields, 44 B, no mismatch.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values,
so verify.py refuses the edit until discover.py regenerates the selection.

Integration note (INTEG11, wave 13): Main moved after the proposal (wave-13 installs and the 23-revision chain). `discover.py` was rerun without --check on the guarded inventory
inv-chain of main 28ee31b8d; the result replaced the proposal's selection (recovery-targets.json
and outputs) and inputs-sha256.json was re-pinned with .local/wave10/ANONU2/tools/pins.py. Same scripts, no rule change.
