# Template round 105: a 24 KB game routine (XGroup, esp frame)

1 game routine (24,432 bytes) written by hand on 2026-11-26: 007B7D4C (XGroup `TX.Run(V: TVec3)`), an esp-frame routine
with about 100 locals, inline record copies and x87 vector math, written section by section over the native stream.
A companion unit (GC007B7D4C) declares the shared record types and alternative signatures of two native callees.

`build.py` is round 95's plus the TypeInfo-object rule of round 96 and the large-body bounds fallback of round 100
([d7_large_bounds](../../toolchain/c3/d7_large_bounds.py), `d7-large-body-bounds-v1`). Every body is compiled fresh and
proved by the unchanged strict prove_body and exact replay. Source edits and runtime behavior are pending.
