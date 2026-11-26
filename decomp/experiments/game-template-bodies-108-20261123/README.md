# Template round 108: XMiniMap routines with stacked exception frames

2 game routines (4,781 bytes) written by hand on 2026-11-26: 0077275C (XMiniMap, 4 chunks; withheld from round 106)
and 00771E0C (XMiniMap, 2 chunks),
whose try frames need the accepted [d7_except_link_v2](../../toolchain/c3/d7_except_link_v2.py) profile
(`d7-except-multiframe-stack-v2`), as in rounds 99 and 103.

`build.py` is round 95's with the exception profile switched to v2, plus the TypeInfo-object rule of round 96. Source
edits and runtime behavior are pending.
