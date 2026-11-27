# Template round 149: 2 routines with guarded dense case tables and inline record copies (4,651 bytes)

0073DC30 (2,582 bytes) and 006D4C78 (2,069 bytes), written by hand (agent waves 25 and 28) and proved by the strict
prover under `d7-guarded-dense-case-record-copy-v1`: the accepted guarded dense-case profile with only the inline record
copy encodings (`movsd`, `rep movsd`, `movsb`) admitted in case bodies. Round 102 had to withdraw 0073DC30 because the
whole-image installer had no replay for this profile; builder iteration 149
(`decomp/experiments/recovery-iteration-149-20261127`) installs such a dedicated layer. `build.py` is round 95's plus
the TypeInfo-object rule of round 96, the duplicate-MAP rule of round 128 and the record-copy case profile.
Every body is compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are pending.
