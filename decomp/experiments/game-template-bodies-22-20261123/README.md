# Straight-line and relocation pools with typed views, round 22

107 game and OSW routines (3,743 bytes, all indexed). The emitter changes of
[round 21](../game-template-bodies-21-20261123/README.md) (two-pass typing, cast-free object
comparisons, call results typed by use) applied to the pools that round did not cover: the
straight-line and relocation pools of rounds 8 and 14, the field read-back variant of the
branch pool, and the second try/finally pool. The generators are those of round 21.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-22-20261123/verify.py

Source edits and runtime behavior are pending.
