# Template round 150: 1 routine with a guarded dense case table and cmc (3,660 bytes)

006D1854 (XObjectEffect, 3,660 bytes, two index chunks and a dense case table), written by hand in wave 25 and proved by
the strict prover under `d7-guarded-dense-case-copy-cmc-v1`: the record-copy case profile with the one-byte `cmc` of a
Boolean-to-ByteBool conversion (`cmp b, 1; cmc; sbb eax, eax`) also admitted. Builder iteration 149
(`decomp/experiments/recovery-iteration-149-20261127`) installs such a dedicated layer. `build.py` is round 95's plus the
TypeInfo-object rule of round 96, the duplicate-MAP rule of round 128, the RTL identity revision and this case profile.
The body is compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are pending.
