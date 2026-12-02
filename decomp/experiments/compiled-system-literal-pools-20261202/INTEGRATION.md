# Integrating compiled-system-literal-pools-20261202

Proposal by LITS (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/lits/s`: local main 91d7939b2 with the
LITS families installed before it (compiled-literal-pools-3, initialized-globals-7, compiled-body-trailers-3,
compiled-body-heads-2, compiled-literal-operands-2, literal-pool-zero-fill-3; all registered), guarded inventory of
that tree (inv3). Independent of all of them (other bytes, other chunk). Nothing in the repository or Git state was
changed, nothing claimed. LF.

Files: batch 2's (compiled-literal-pools-2-20261201) discover.py / physical.py / verify.py with the chunk prefix
`compiled_system_literal_pools_31/`, spec names `..system_literal31_..`, and the two call sites
`plan.layers(manifest)` -> `system.layers(plan, manifest)`, `layout.compile_layer(...)` -> `system.compile_layer(...)`
(`diff` shows only these and the docstring lines); new `system.py` (README.md).

## Steps

1. Copy the directory from `.local/wave11/LITS/proposal/decomp/experiments/compiled-system-literal-pools-20261202/`.
2. If the base moved: fresh guarded inventory INV, refresh excluded-reservations.json, then
   `python decomp/experiments/compiled-system-literal-pools-20261202/discover.py INV --workers 1` (one System compile,
   seconds). Proof tree: `{"layers_compiled": 1, "pieces": 1, "bytes": 13, "layers": 1, "mismatch_pieces": 0, "mismatch_bytes": 0, "code_piece_bytes": 0}`;
   `--check` passes. Regenerate inputs-sha256.json: batch 2's 795 paths renamed plus `system.py`,
   `decomp/toolchain/c3/d7_system_compile.py` and `address_link.py` (798 pins;
   `.local/wave11/LITS/tools/pins_rename.py ROOT compiled-literal-pools-2-20261201 compiled-system-literal-pools-20261202 decomp/experiments/compiled-system-literal-pools-20261202/system.py decomp/toolchain/c3/d7_system_compile.py decomp/toolchain/c3/address_link.py decomp/toolchain/c3/fixed_image.py`).
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Literal pools of the System source layer (compiled-system-literal-pools-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-system-literal-pools-20261202/recovery-targets.json -- python decomp/experiments/compiled-system-literal-pools-20261202/verify.py --install --workers 1
   ```

   Scratch: `{"fields": 1, "groups": {"literal": 13}, "chunks": 1}` and `{"bytes": 13, "witness": {"layers": 1, "literals": 1}}`;
   manifest check passed. Rewritten chunk: `system_builtin_typeinfo_31/chunk_00401000.asm` ->
   `compiled_system_literal_pools_31/chunk_00401000.asm` (peeling).
4. Register the adapter at the top of `storage_adapters()` (text `.local/wave11/LITS/registration-syspools.py.txt`):

   ```python
       compiled_system_literal_pools_20261202 = 'compiled-system-literal-pools-20261202'
       if any(r['source'].startswith('compiled_system_literal_pools_31/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_system_literal_pools_20261202, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled System literal-pool chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_system_literal_pools_20261202, adapter
           return
   ```

5. Fresh guarded inventory: +13 B (recovery-targets 0x405257..0x405264; value `00ffffffff020000000d0a0000`).
6. Ledger (`--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`): +13 B.
7. Documentation as batches 1/2; owner check: the System compile route (d7_system_compile.py, the producer of that
   profile), the same route as initialized-globals-7-20261202; no new binding rule.

Evidence: `.local/wave11/LITS/evidence/compiled-system-literal-pools-20261202/`, inventory before/after in
`evidence/chain.log` (inv3 -> inv4).

## Final re-proof (14:40-14:47, local main 9c7b5c499)

Fresh scratch on 9c7b5c499 (after round 348, compiled TypeInfo 9/10 and the XDScriptSteamAPP/XPath revisions), with
initialized-globals-7/-8, compiled-body-trailers-3, compiled-body-heads-2 and compiled-literal-operands-2 installed
before it (`.local/wave11/LITS/tools/chain6.sh`, `chain7.sh`; discover on finv0 5,594,577): the same selection as
above was re-derived, pins regenerated, `--check` passed, install and manifest check passed. Guarded inventory after
all eight families: 5,594,577 -> 5,594,891 (+314 = 40 + 125 + 44 + 4 + 4 + 2 + 13 + 82); installed views in
`.local/wave11/LITS/evidence/final/chain.log`.
