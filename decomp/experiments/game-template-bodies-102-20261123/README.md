# Template round 102: a case-table game routine with an inline record copy

1 game routine (2,582 bytes) written by hand on 2026-11-26: 0073DC30 (_Unit268), a guarded dense case table whose body
assigns a 196-byte record (`rep movsd`).

`build.py` is round 95's plus the guarded dense-case rule, with the profile
[d7_case_record_copy](../../toolchain/c3/d7_case_record_copy.py) (`d7-guarded-dense-case-record-copy-v1`): the
SHA-pinned accepted d7_case_link source admitting exactly the inline copy encodings `movsd`, `rep movsd` and `movsb`
(exempt from the segment-operand check, as in the regex-62 walk); tables, guards, coverage, the strict proof and replay
are the accepted code. The TypeInfo-object rule of round 96 is included. Source edits and runtime behavior are pending.
