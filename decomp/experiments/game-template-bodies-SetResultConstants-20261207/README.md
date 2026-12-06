# Source revision: a set-valued function with its set constants as set literals

No byte credit. The accepted row 0x8649F8 (round 88, 54 B, `GB008649F8.TX.sub_008649F8`) moves into the revision
layer [pascal-game-template-bodies-SetResultConstants-20261207](../../recovered/pascal-game-template-bodies-SetResultConstants-20261207/README.md)
(unit GB008649F8, the round's). The round read three `dep_00864A30/34/38: TS` variables; natively they are the
routine's literal pool right after its RET (0x864A30 = [6], 0x864A34 = [7], 0x864A38 = [16] of `set of 0..31`, after
two zero bytes from 0x864A2E). The revision writes `Result := [6]` / `[7]` and `Result := Result + [16]`; the compile
emits the same pool (the bytes after the compiled body equal native 0x864A2E..0x864A3C). The builder is round 315's
with the names changed (as in the XPatternPaths revision); verify.py is that revision's verifier with COUNT/BYTES
1/54. Dry build: 1 function, 54 B matched.

Purpose: a compiled-body-trailers batch owns the 14-byte trailer 0x864A2E..0x864A3C from this layer's compile.
Behavior and source-edit tests: pending.
