# Template round 127: game routines with code after a finally handler between index chunks

7 indexed game routines (6,093 bytes) written by hand on 2026-11-27 (agent waves 28-29). In each, Delphi 7 placed the
statements that follow a try/finally block after the block's finally handler, and the index split the routine there.

`build.py` is round 95's plus the TypeInfo-object rule of round 96, the large-body bounds fallback of round 100 and a
chunk-gap rule: a gap between the chunks of the entry must start with the checked finally handler pair
(`jmp System.@HandleFinally; jmp` back into the row), decode completely and belong to no other index entry; the row is
then one contiguous extent and the strict prover owns every byte. Every body is compiled fresh and proved by the strict
checkers and exact replay. Source edits and runtime behavior are pending.
