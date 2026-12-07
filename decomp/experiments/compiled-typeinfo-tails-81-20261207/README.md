# Compiled TypeInfo, batch 81: XFOWRender `.8` (TLOSData.GetRadius's argument array) from the XFOWRender source revision (owner decisions 2026-12-07)

Batch 81 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
78's ([compiled-typeinfo-tails-78-20261207](../compiled-typeinfo-tails-78-20261207/README.md)) with the chunk prefix
`compiled_typeinfo_tails_81_31/` and the module/scratch names changed; excluded-reservations.json adds batch 78's
ranges and the ranges claimed by batches 79/80 (wave 14 THUNK16). discover.py is version 3 unchanged.

## What it owns

XFOWRender's anonymous dynamic array `.8` (element size 4, native record 0x762004, self cell 0x762000): the local
argument array `Args: array of Pointer` of TLOSData.GetRadius (0x762024). It stayed unowned because the installed body
(round 100) was compiled in its template unit GB00762024. The [XFOWRender source
revision](../game-template-bodies-XFOWRender-20261207/README.md) compiles the body in the real unit XFOWRender (classes
`.1`-`.5`, implementation `.6`, the owner-decided gap local `.7`), which numbers the local `.8` as natively; the
body's DynArraySetLength TypeInfo patch pairs it.

Expected: 35 B (self cell 4 + kind/name 4 + element size 4 + element type cell 4 + varType 4 + element type 2 cell 4 +
unit name 11), 0x762000..0x762023; the fills 0x761FFE..0x761FFF and 0x762023 stay for the fill families, the
relocations of the self and type cells for the relocation families.


Discovery (wave 14 THUNK16, clone C:/Temp/w14-THUNK16 with the XFOWRender revision frozen): the guarded inventory v7
of 962be831c (C:/Temp/w14-ANON14-inv/inv-main-ctt78, 5,617,794): 18 targets, 2 witnesses, 18 layers compiled,
1 paired, 8 fields, 35 B (0x762000..0x762023), no mismatch; tests 10/10.

Full EXE checkpoint, source-edit and runtime stages are pending.
