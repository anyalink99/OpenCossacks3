# Template round 100: two very large game routines (22-25 KB) and wave-24 retries

27 game routines (52,241 bytes) written by hand on 2026-11-26: 00755F30 (TXPattern.Stand, 25,191 bytes with its finally
tail) and 007829A4 (XTerrainBorders, 22,669 bytes), written with generators over the native instruction stream, and 25
small routines of earlier pools that no wave had reached.

`build.py` is round 95's plus two rules: the TypeInfo-object rule of round 96, and the large-body bounds fallback. The
frozen bit-set/finally walk of regex-62 stops at 8192 bytes and 4096 instructions; for bodies over those resource limits
(or with the one-byte `movsb` tail of an inline record copy) the bounds come from
[d7_large_bounds](../../toolchain/c3/d7_large_bounds.py), profile `d7-large-body-bounds-v1`, which runs the SHA-pinned
frozen source with exactly those limits replaced. The rows' `bounds` field names the profile used. Every body is compiled
fresh and proved by the unchanged strict prove_body and exact replay. Source edits and runtime behavior are pending.
