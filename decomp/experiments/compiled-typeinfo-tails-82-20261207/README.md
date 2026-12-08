# Compiled TypeInfo, batch 82: OSWObjects `.21`/`.22` (TOSWLines.BuildList's node and colour buffers) from the OSWObjects source revision (owner decisions 2026-12-07)

Batch 82 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
81's ([compiled-typeinfo-tails-81-20261207](../compiled-typeinfo-tails-81-20261207/README.md)) with the chunk prefix
`compiled_typeinfo_tails_82_31/` and the module/scratch names changed; excluded-reservations.json adds batch 81's
claimed range and the range claimed by batch 79's amendment (OSWScene `.29`/`.30`) (wave 14 ANON17). discover.py is
version 3 unchanged.

## What it owns

OSWObjects' anonymous dynamic arrays `.21` (element size 12, native record 0x877EF4, self cell 0x877EF0) and `.22`
(element size 16, record 0x877F18, self cell 0x877F14): the local buffers `nodeBuffer: array of TAffineVector` and
`colorBuffer: array of TVector` of TOSWLines.BuildList (0x877F38). They stayed unowned because the installed body
(round 236) was compiled in its template unit GB00877F38_P11. The [OSWObjects source
revision](../game-template-bodies-OSWObjectsLines-20261207/README.md) compiles the body in the real unit OSWObjects
(16 classes and TOSWPlane's mesh `.1`-`.18`, implementation `.19`, the owner-decided gap local `.20`), which numbers the
locals `.21`/`.22` as natively; the body's DynArraySetLength TypeInfo patches pair them.

Expected and discovered: 72 B, two records of 36 B each (self cell 4 + kind/name 4 + element size 4 + element type
cell 4 + varType 4 + element type 2 cell 4 + unit name 11 + 1 B padding to the next self cell), 0x877EF0..0x877F37;
the fill 0x877EED..0x877EEF stays for the fill families, the relocations of the self and type cells for the
relocation families.

Discovery (wave 14 ANON17, clone C:/Temp/w14-ANON17 with the OSWObjects revision frozen): the guarded inventory v7 of
962be831c (C:/Temp/w14-ANON14-inv/inv-main-ctt78, 5,617,794): 18 targets, 2 witnesses, 18 layers compiled, 2 paired,
16 fields, 72 B (0x877EF0..0x877F37), no mismatch; tests 10/10.

Full EXE checkpoint, source-edit and runtime stages are pending.

Integration note (wave 14 INTEG15, pack 7): the XManager source revision was frozen before this batch was installed, so batch 83's six TXBrush/TXEvent tails became selectable here too; excluded-reservations.json adds batch 83's claimed ranges (the batch-81 convention), and the rediscovered targets must still equal this batch's queued range 0x877EF0..0x877F38.
