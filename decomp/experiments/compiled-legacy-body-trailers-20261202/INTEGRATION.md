# Integrating compiled-legacy-body-trailers-20261202

Proposal by LITS (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/lits/s`: local main 91d7939b2 with the
LITS families pools-3, initialized-globals-7, trailers-3, heads-2, operands-2, zero-fill-3, system literal pools and
alignment-25 installed and registered, guarded inventory of that tree (inv5); independent of all of them (other
bytes). Nothing in the repository or Git state was changed, nothing claimed. LF.

Files: compiled-body-trailers-2-20261201's discover.py / physical.py / verify.py with the chunk prefix
`compiled_legacy_body_trailers_31/`, spec names `..legacy_trailers31_..`, and the two call sites
`plan.layers(manifest)` -> `legacy.layers(plan, manifest)`, `layout.compile_layer(...)` -> `legacy.compile_layer(...)`
(plus docstring lines); new `legacy.py` (README.md).

## Steps

1. Copy the directory from `.local/wave11/LITS/proposal/decomp/experiments/compiled-legacy-body-trailers-20261202/`.
2. If the base moved: fresh guarded inventory INV, refresh excluded-reservations.json, then
   `python decomp/experiments/compiled-legacy-body-trailers-20261202/discover.py INV --workers 1` (one compile of the
   base layer, seconds). Proof tree: `{"layers_compiled": 1, "pieces": 10, "bytes": 82, "layers": 1, "mismatch_pieces": 0, "mismatch_bytes": 0}`;
   `--check` passes. Regenerate inputs-sha256.json: batch 2's paths renamed plus legacy.py
   (`.local/wave11/LITS/tools/pins_rename.py ROOT compiled-body-trailers-2-20261201 compiled-legacy-body-trailers-20261202 decomp/experiments/compiled-legacy-body-trailers-20261202/legacy.py`).
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Body trailers of the base Pascal layer (compiled-legacy-body-trailers-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-legacy-body-trailers-20261202/recovery-targets.json -- python decomp/experiments/compiled-legacy-body-trailers-20261202/verify.py --install --workers 1
   ```

   Scratch: `{"fields": 10, "groups": {"trailer": 82}, "chunks": 2}` and `{"bytes": 82, "witness": {"layers": 1, "literals": 10}}`;
   manifest check and recheck passed.
4. Register the adapter at the top of `storage_adapters()` (text `.local/wave11/LITS/registration-legacytrailers.py.txt`,
   the usual block with prefix `compiled_legacy_body_trailers_31/chunk_`).
5. Fresh guarded inventory: +82 B (recovery-targets.json: 0x4A510C+4, 0x4A5214+4, 0x4A5ACC+8, 0x4A5D85+19,
   0x4A5E68+4, 0x4A7584+8, 0x4A76E4+8, 0x4A77F2+6, 0x4A7C68+4, 0x4C457B+17).
6. Ledger and documentation as compiled-body-trailers (eliminated: the OSWGeometry constant pools and the '%s[%d]'
   pool no longer come from the original image). Owner check: the base layer read through its own accepted compiler
   (compile_workspace with fixed_image's defaults); no new binding rule.

Evidence: `.local/wave11/LITS/evidence/compiled-legacy-body-trailers-20261202/`, `evidence/chain.log` (inv5 -> inv6,
together with initialized-globals-8).

## Final re-proof (14:40-14:47, local main 9c7b5c499)

Fresh scratch on 9c7b5c499 (after round 348, compiled TypeInfo 9/10 and the XDScriptSteamAPP/XPath revisions), with
initialized-globals-7/-8, compiled-body-trailers-3, compiled-body-heads-2 and compiled-literal-operands-2 installed
before it (`.local/wave11/LITS/tools/chain6.sh`, `chain7.sh`; discover on finv0 5,594,577): the same selection as
above was re-derived, pins regenerated, `--check` passed, install and manifest check passed. Guarded inventory after
all eight families: 5,594,577 -> 5,594,891 (+314 = 40 + 125 + 44 + 4 + 4 + 2 + 13 + 82); installed views in
`.local/wave11/LITS/evidence/final/chain.log`.
