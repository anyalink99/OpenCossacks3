# Alignment fill before an InitWideStrings table, batch 36 (linker-alignment-fill-36-20261204)

Rule, generator, replay, verify and storage adapter of linker-alignment-fill-29-20261204 with one neighbour declaration:
the InitWideStrings table that DCC32 emits in CODE after a unit's last routine (`<unit>.<name>.init_table`, owned by
compiled-wide-literal-pools-2-20261205) is a `struct` neighbour, so the gap before it carries the Delphi code fill.
Evidence: CWLP-2's own DCC32 derive emits `8B C0` before the _Unit354 table at 0x848566 (owned there as "fill + table"),
equal to the native image; the OSWSpaceText table 0x5413B0 has the same shape, but its preceding routine (round 80's
0x541310) is not in that compile, so its fill 0x5413AE was left to a fill batch (CWLP-2 README, WSTR, MAP2 map.md).
Changes against fill-29: `TABLE_EVIDENCE`/`init_table()` and `kind()` in generate.py and verify.py, and a scope filter in
generate.py (only gaps before such a table). The gap is still compared byte for byte with the generated fill and both
neighbours stay owned. Same kind of producer-list extension as Q-FILLS3-1 (decided by FILLS3 as an extension; logged).

Base: FILLS3 r12 proved state (main e50791db9 + fill-35), inventory 5,613,380 (inv-r12-proved).
`generate.py INV`: `{"chunks": 1, "fills": 1, "bytes": 2, "skipped": 0}`. Gap: 0x5413AE-0x5413B0 (`8B C0`).
Regenerate on the current tree/inventory before the install. Full-EXE checkpoint, source-edit and runtime stages pending.
