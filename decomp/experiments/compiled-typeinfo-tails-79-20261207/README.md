# Compiled TypeInfo, batch 79: OSWVectorFileObjects `.35` and OSWScene `.18`/`.19`/`.29`/`.30` from the OSWVFO BuildList and OSWScene RenderPoint source revisions (owner decision 2026-12-01, elType witness v2; InitTable witness v3)

Batch 79 of [compiled-typeinfo-tails-2-20261201](../compiled-typeinfo-tails-2-20261201/README.md); the files are batch
78's ([compiled-typeinfo-tails-78-20261207](../compiled-typeinfo-tails-78-20261207/README.md)) with the chunk prefix
`compiled_typeinfo_tails_79_31/` and the module/scratch names changed; excluded-reservations.json adds batch 78's
ranges (wave 14 ANON15). discover.py is version 3 unchanged.

## What it owns

| Record | Unit | Revision (body) | Paired by | Range (end-exclusive) |
| --- | --- | --- | --- | --- |
| `.18` 0x4C7A58 | OSWScene, dynamic array (el 8, TDirectRenderEvent) | [OSWScene RenderPoint](../game-template-bodies-OSWSceneRenderPoint-20261207/README.md) (TOSWRenderPoint.RegisterCallBack 0x4CEF34) | body patch | 0x4C7A54..0x4C7A76 |
| `.19` 0x4C7A7C | OSWScene, dynamic array (el 8, TNotifyEvent) | OSWScene RenderPoint (RegisterCallBack) | body patch | 0x4C7A78..0x4C7A9A |
| `.29` 0x4C8B18 | OSWScene, dynamic array (el 64, TMatrix) | OSWScene RenderPoint (TOSWSceneBuffer.PopModelViewMatrix 0x4D19AC) | body patch | 0x4C8B14..0x4C8B36 |
| `.30` 0x4C8B3C | OSWScene, dynamic array (el 64, TMatrix) | OSWScene RenderPoint (TOSWSceneBuffer.PushProjectionMatrix 0x4D19F8) | body patch | 0x4C8B38..0x4C8B5A |
| `.35` 0x4FA834 | OSWVectorFileObjects, dynamic array (el 1) | [OSWVFO BuildList](../game-template-bodies-OSWVFOBuildList-20261207/README.md) (TMeshObject.BuildList 0x4FA860) | body patch | 0x4FA830..0x4FA85E |

182 B (tkDynArray anonymous), 40 fields, 5 records from 2 layers: per record self cell 4 + kind/name 4 + element
size 4 + element type cell 4 + varType 4 + element type 2 cell 4 + unit name (OSWScene 9, OSWVectorFileObjects 21).
The records stayed unowned because the installed bodies were compiled in template/library units (round 146's
GB004FA860, the view unit RenderPointCallbacks). The two source revisions compile the bodies in the real units, whose
anonymous numbering includes the owner-decided unexplained ordinals (2026-12-07: OSWVectorFileObjects `.34`, OSWScene
`.15`/`.16` and `.25`-`.27`, each a `Gap: record end;` with an honest comment, on the post-100% naturalness audit list). Alignment
bytes and the InitTable cells (0x4C7BA2/0x4C7BAA, 0x4C8BC6/0x4C8BCE) stay with their families; relocations with the relocation families.
TOSWSceneBuffer's `.29`/`.30` come from the amended OSWScene revision (6 bodies: the render point's three routines and
the buffer's PopModelViewMatrix/PushProjectionMatrix/PopProjectionMatrix; coordinator decision 2026-12-07).

Discovery (wave 14 ANON15, clone C:/Temp/w14-ANON15 branch work/anon15-v3 with both revisions frozen and recorded,
no claim): guarded inventory v7 of 03cc923b3 (5,617,794): 18 targets, 2 witnesses, 15 layers compiled, 5 paired, 40
fields, 182 B, no mismatch; tests 10/10.

Full EXE checkpoint, source-edit and runtime stages are pending.
