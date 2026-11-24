# Template round 63: try/finally inside routines with managed locals

4 bodies (643 bytes; 2 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 62's unchanged apart from names.

Each has an explicit `try ... finally ... end` nested inside the try/finally that the compiler adds
for its string locals, and returns a function result. The block lifter now reads an inner
try/finally (body, unlink, `push AFTER`, finally statements, `ret`, handler stub, `AFTER`), and the
try lifter picks as the outer finally the one whose handler stub the outer try registered.

    python decomp/experiments/game-template-bodies-63-20261123/verify.py

Source edits and runtime behavior are pending.
