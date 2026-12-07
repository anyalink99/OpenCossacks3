# Compiled TypeInfo, batch 77: SynEdit `.9` (TokenAccu) from the SynEdit 2.0.3 source revision (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 77 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
76's ([compiled-typeinfo-tails-76-20261206](../compiled-typeinfo-tails-76-20261206/README.md)) with the chunk prefix
`compiled_typeinfo_tails_77_31/` and the module/scratch names changed; excluded-reservations.json adds batch 76's five
ranges (wave 14 ANON14). discover.py is version 3 unchanged.

## What it owns

SynEdit's anonymous inline record `.9` (native record 0x8AE434, self cell 0x8AE430), the local TokenAccu of
TCustomSynEdit.PaintTextLines (`Len, MaxLen, CharsBefore: Integer; s: string; FG, BG: TColor; Style: TFontStyles`,
size 28, one managed field AnsiString at 12). It stayed unowned because the installed body was compiled from SynEdit
2.0.6, which numbers the record `.7`. The [SynEdit source revision](../game-template-bodies-SynEdit-20261206/README.md)
compiles the body from SynEdit 2.0.3, which numbers it `.9` as natively; the body's InitializeRecord/FinalizeRecord
TypeInfo patches pair it.

| Record | Unit | Revision (body) | Paired by | Range (end-exclusive) |
| --- | --- | --- | --- | --- |
| `.9` 0x8AE434 | SynEdit, inline record (28 B) | SynEdit 2.0.3 (TCustomSynEdit.PaintTextLines 0x8AF904) | body patch | 0x8AE430..0x8AE448 |

24 B (tkRecord anonymous), 7 fields, 1 record from 1 layer: self cell 4 + kind/name 4 + size 4 + managed count 4 +
field type cell 4 + field offset 4. The three alignment bytes 0x8AE42D..0x8AE42F stay for the fill families; the
relocations of the self cell and the field type cell for the relocation families.

Discovery (wave 14 ANON14, clone C:/Temp/w14-ANON14 with the SynEdit revision frozen): the guarded inventory v7 of
fe4d54d96 (5,616,889): 30 targets, 6 witnesses, 24 layers compiled, 1 paired, 7 fields, 24 B, no mismatch; pins
803; tests 10/10.

Full EXE checkpoint, source-edit and runtime stages are pending.
