# Template round 103: a giant tag reader with stacked exception frames

1 game routine (8,004 bytes) written by hand on 2026-11-26: 005B7F58 (_Unit208), 33 tag branches inside try..except
with string temps, extended to its real epilogue after the outer string-finally tail.

`build.py` is round 95's with the exception profile switched to the accepted
[d7_except_link_v2](../../toolchain/c3/d7_except_link_v2.py) (`d7-except-multiframe-stack-v2`), as in round 99, plus the
TypeInfo-object rule of round 96. Source edits and runtime behavior are pending.
