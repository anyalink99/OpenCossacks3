# compiled-typeinfo-tails v2: pinned-layout fresh compile

No source credit and no install. This directory holds the v2 compile step of
`compiled-typeinfo-tails-20261130/plan.py` (`layout.py`) and a v2 check of that published family (`verify.py`);
v1 stays byte for byte as published (bd75a9cf9).

## Why

DCC32 7.0 does not always emit the same code for the same pinned sources. On the SynEdit carrier
`pascal-synedit79` (SynLocaleProbe.dpr) 16 of 100 fresh compiles (2026-12-01, `.local/wave8/FLAKE/rate79.log`)
encode the `Exit` at SynEditHighlighter.pas line 507 (nested `LoadNewStyle` of
`TSynHighlighterAttributes.LoadFromBorlandRegistry`, inside try..finally / try..finally / try..except) as
`pop dword ptr fs:[0]; add esp, 8` (10 bytes) instead of `xor eax, eax; pop edx; pop ecx; pop ecx; mov fs:[eax], edx`
(8 bytes). The six other `Exit`s of the same block are encoded identically in both outcomes. After 4-byte procedure alignment every later routine,
literal and table moves by 4 bytes (SynEditHighlighter CODE 0x18D7 -> 0x18DB bytes), so the link proofs
(`compiled_va`, `compiled_sha256`) of all 52 installed bodies of the layer fail in that image. Sources, settings,
compiler and library DCUs are identical in both outcomes, and no other module segment of the MAP changes size; it is
the "two layouts" that fixed-map-bindings-127/mixed.py
`synedit_artifact` already selects for the whole-EXE build. Families that compile layers through v1
`plan.compile_layer` read whichever layout DCC32 produced, so their checks failed now and then:
`Pairing not reproduced: 008a530c` (this family), `Literal not reproduced by the fresh compile:
trailer@008a2c57.Initialization` (compiled-body-trailers-20261201). The other 166 layers of the four affected
families showed no other layout in 3 compiles each (`survey3.log`).

## layout.compile_layer(plan, settings, functions, scratch)

Compiles with the SHA-pinned v1 `plan.compile_layer` and returns the first image of at most five fresh compiles in
which every installed body of the layer with a link-proof `compiled_va` and `compiled_sha256` hashes, over its `size`
bytes at `compiled_va`, to `compiled_sha256` (the identity those bodies' accepted proofs already pinned). If no
compile holds it, it raises. Rejected compiles are reported on stderr (`layout: ...`). The family checks that read the
image are unchanged; the identity only chooses which DCC32 output they read. The chance that five compiles all miss
is about 0.16^5 = 1e-4 per layer check.

Users: compiled-body-trailers-20261201, compiled-literal-pools-20261201, compiled-body-heads-20261201 (verify.py
and discover.py; they pin `layout.py` in their inputs-sha256.json) and this directory's `verify.py`.

## verify.py

`python decomp/experiments/compiled-typeinfo-tails-v2-20261201/verify.py [--workers N]` runs on the manifest view of
compiled-typeinfo-tails-20261130, like v1's `verify.py` without `--install`. It is v1's file with one call changed:
`plan.compile_layer(layers[k], scratch)` becomes `layout.compile_layer(plan, layers[k], installed[k][1], scratch)`.
Before it runs, it checks its own pins (`inputs-sha256.json`: v1 verify.py, plan.py, describe.py, physical.py,
inputs-sha256.json and layout.py), then `derived()` compares the ASTs. v1's `fresh_models` with that single call
replaced must equal this file's `fresh_models`, and `native_checks` and `main` must be identical. Then every v1 check
runs: v1 pins, layer settings, pairings, placements, models, native bytes and the accepted chunk replay.
