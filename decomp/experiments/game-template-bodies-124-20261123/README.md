# Template round 124: routines with nested exception frames

2 indexed routines (1,176 bytes) written on 2026-11-27 (agent waves 25 and 28): 005B7BE0 (a try/finally inside a
try/except) and 007170A4. They are proved by the accepted d7-except-multiframe-stack-v2 profile.

`build.py` is round 95's plus the TypeInfo-object rule of round 96, with the exception profile switched to
d7-except-multiframe-stack-v2. Every body is compiled fresh and proved by the strict checkers and exact replay. Source
edits and runtime behavior are pending.
