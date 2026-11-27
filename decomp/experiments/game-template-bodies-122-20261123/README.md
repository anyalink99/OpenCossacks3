# Template round 122: game routines with guarded dense case tables

4 indexed routines (3,600 bytes) written by hand on 2026-11-27 (agent wave 28) whose bodies contain guarded dense case
jump tables. They are proved by the accepted d7-guarded-dense-case-v1 profile, which walks the CFG and owns the code and
every table cell of the extent.

`build.py` is round 95's plus the TypeInfo-object rule of round 96. Every body is compiled fresh and proved by the
strict checkers and exact replay. Source edits and runtime behavior are pending.
