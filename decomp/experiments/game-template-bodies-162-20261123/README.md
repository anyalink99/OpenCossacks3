# Template round 162: retries of indexed game routines

140 routines (20,251 bytes) written by hand on 2026-11-27 (agent waves) and proved by the strict prover.

`build.py` is round 95's plus the TypeInfo-object rule of round 96, the large-body bounds fallback of round 100 (with `cmc` admitted when only the opcode set refuses, d7-large-body-cmc-bounds-v1) and the chunk-gap rule of round 127 (code after the checked finally handler between index chunks) and the duplicate-MAP rule of round 128 (overloaded stock names linked by Variants are unbindable), with the checked RTL identity revision of the System record/array helpers (tools/d7_lifter/rtl_identity.py). Every body is compiled fresh and proved by the strict checkers and exact replay.
Source edits and runtime behavior are pending.
