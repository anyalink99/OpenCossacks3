# Template round 107: 2.2 KB game routines (wave 25)

3 game routines (6,668 bytes) written by hand on 2026-11-26: 0080E26C (XTerrain), 007E7A34 (XLightPatterns, an XML
loader generated from the native instruction stream) and 0084757C (_Unit354).

Correction to round 106: its README and commit message state 5 routines / 12,137 bytes; the round installs 4 routines
/ 9,730 bytes (its proof.json and ledger rows are authoritative). The fifth, 0077275C (XMiniMap, 2,407 bytes), needs the
stacked exception profile and is installed by round 108.

`build.py` is round 95's plus the TypeInfo-object rule of round 96 and the large-body bounds fallback of round 100.
Every body is compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are
pending.
