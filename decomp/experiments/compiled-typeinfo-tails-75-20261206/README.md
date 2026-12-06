# Compiled TypeInfo, batch 75: x64_InstrStream `.4`/`.5` from the x64_InstrStream source revision (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 75 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
74's ([compiled-typeinfo-tails-74-20261205](../compiled-typeinfo-tails-74-20261205/README.md)) with the chunk prefix
`compiled_typeinfo_tails_75_31/` and the module/scratch names changed (wave 14 TAILS14); discover.py is version 3
unchanged. Same models, encoding, element witness, whole-record rule and emitter. It composes by peeling.

## What it owns

The two anonymous dynamic arrays of TX64_InstrStream (InitTable 0x52D958: `.4` at +1C, `.5` at +24), compiled by the
[x64_InstrStream source revision](../game-template-bodies-x64_InstrStream-20261206/README.md), whose two bodies grow
them with `SetLength` and so reference their TypeInfo cells:

| Record | Unit / field | Revision (body) | Paired by | Range (end-exclusive) |
| --- | --- | --- | --- | --- |
| `.4` 0x52D8BC | x64_InstrStream, FFixups: array of inline record (16 B, unmanaged) | TX64_InstrStream.RecordFixup 0x52E378 | patch (cell 0x52D8B8) | 0x52D8B8..0x52D8E0 |
| `.5` 0x52D8E4 | x64_InstrStream, FSymbols: array of TX64_CodeSymbol (12 B, unmanaged) | TX64_InstrStream.RecordSymbol 0x52E3E4 | patch (cell 0x52D8E0) | 0x52D8E0..0x52D908 |

80 B (tkDynArray anonymous), 16 fields, 2 records from 1 layer; each range runs from the record's self pointer to
the end of its unit name. The InitTable entries (0x52D962, 16 B) stay for the class metadata families, the
relocations of the self pointer cells for the relocation families.

Ranges (end-exclusive, recovery-targets.json): 0x52D8B8..0x52D908.

Discovery (wave 14 TAILS14, clone C:/Temp/w14-TAILS14 on main 2ff67dc33 with the XCollisionMask and x64_InstrStream
revisions frozen and recorded (record v7 111) and batch 74 installed): read the clone's guarded inventory v7
inv-clone-ctt74 (5,615,707): 30 targets, 6 witnesses, 23 layers compiled, 2 paired, 16 fields, 80 B, no mismatch;
pins 803; tests 10/10 (batch 70's ten, unchanged); `--check` identical.

Full EXE checkpoint, source-edit and runtime stages are pending. Editing a declaration changes the compiled values, so
verify.py refuses the edit until discover.py regenerates the selection.
