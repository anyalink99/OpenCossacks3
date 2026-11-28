# Template round 187: routines with nested exception frames

1 routines (200 bytes) written by hand on 2026-11-27 (agent waves) and proved by the strict prover under the accepted d7-except-multiframe-stack-v2 profile.

`build.py` is round 95's plus the TypeInfo-object rule of round 96, with the exception profile switched to d7-except-multiframe-stack-v2 and the duplicate-MAP rule of round 128 (overloaded stock names linked by Variants are unbindable), with the checked RTL identity revision of the System record/array helpers (tools/d7_lifter/rtl_identity.py). Every body is compiled fresh and proved by the strict checkers and exact replay.
Source edits and runtime behavior are pending.
