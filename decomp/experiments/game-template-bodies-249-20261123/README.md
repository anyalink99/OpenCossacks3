# Template round 249: source revision of 2 accepted case-table bodies

Natural sources (wave 3 rewrites R1/R2, 2026-11-29) for 2 accepted routines (guarded dense case tables, profile d7-guarded-dense-case-v1) whose accepted sources relied on codegen
levers (`Self := Self`, `X := X`, `repeat ... until True`, `while False`, `+ 0`). Each body is installed again at its
identical interval by source revision v1 (tools/recovery_source_revision.py, owner decision 2026-11-30): the accepted
rows leave their earlier layers, the earlier sources and proofs stay as frozen history, and no credit is added.
The rewrites model what the levers stood for: real class declarations (the Self register follows the called method's
declaration position mod 64), real callee signatures and field types, globals of other units in companion units.

`build.py` is round 246's; `verify.py` adds the revision: it declares `source_revision` in the installed layer and drops
the revised rows from their layers. Every body is compiled fresh and proved by the strict checkers and exact replay.
Source edits and runtime behavior are pending.
