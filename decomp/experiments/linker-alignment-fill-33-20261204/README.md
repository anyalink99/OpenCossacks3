# Alignment fill before interface thunks, batch 33 (linker-alignment-fill-33-20261204)

Rule, generator, replay, verify and storage adapter of linker-alignment-fill-29-20261204, with the extension approved by the
coordinator as Q-FILLS3-1 (2026-12-05): an interface thunk emitted by interface-thunk-witness(-2/-3)
(`VMT.<class>@<va>.thunk_lead`, executable `add [esp+4],-N; jmp` code placed by the linker like a procedure) is a `code`
neighbour, so the gap before it carries the Delphi code fill (`90`, `8BC0`, `8D4000`), not zero bytes.
Changes against fill-29: `THUNK_EVIDENCE`/`thunk()` and `kind()` in generate.py and verify.py, a scope filter in generate.py
(only gaps whose following item is such a thunk, so the batch cannot overlap the plain fill copies), and replay.py accepts a
declared `code` neighbour that is not a manifest item (verify.py checks it against the inventory owner). Every gap is still
compared byte for byte with the generated fill and both neighbours stay owned. Found by MAP's fill diagnosis (F1 item 2).

Base: main 339d417e3 + typed-10 + fill-32 (FILLS3 r8 proved state); selection on inventory 5,611,364 (inv-pack-C).
`generate.py INV`: `{"chunks": 7, "fills": 11, "bytes": 20, "skipped": 0}`.
Gaps (VA, size): 0x401227 1, 0x42251D 3, 0x4232FE 2, 0x430407 1, 0x430563 1, 0x43B1F6 2, 0x4883AE 2, 0x89D093 1,
0x8DA55F 1, 0x8E6A35 3, 0x8E6B3D 3.
The chunk rows carry `prior_row_sha256`: regenerate on the current tree/inventory before the install.

Proved in the scratch clone C:/Temp/w13-FILLS3 (no claim). Full-EXE checkpoint, source-edit and runtime stages pending.
