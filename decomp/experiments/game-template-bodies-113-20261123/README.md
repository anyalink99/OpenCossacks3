# Template round 113: six near-miss giant routines closed by compiler-oracle experiments

6 game routines (15,888 bytes) written by hand on 2026-11-27: 00562F24 (XLODActor, 3,835 bytes; three globals are
imported-data cells of static AnsiString arrays declared in a companion unit), 00776850 (XWorldViewer), 005D7AA8
(XGroupDataViewer), 0085C8D4 (XPath), 0072B7D8 (XCastleGenerator) and 0081D88C (XShadowMap). Each had matched 96-99.8%
of the native stream in an earlier wave; the last register, load-order and frame-slot differences were closed by
controlled dcc32 experiments (rules recorded in the agents' work notes).

`build.py` is round 95's plus the TypeInfo-object rule of round 96 and the large-body bounds fallback of round 100.
Every body is compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are
pending.
