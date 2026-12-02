# Integrating initialized-globals-7-20261202

Proposal by LITS (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/lits/s` (local main **91d7939b2**:
manifest and `recovery/` by `git archive`, real copies of the inventory experiments, inventory.py of that commit;
`.local/wave11/LITS/tools/mkscratch.py`), after compiled-literal-pools-3-20261202 was installed there (independent:
CODE rows vs this DATA row). Nothing in the repository or Git state was changed and nothing was claimed. LF.

Files: batch 5's data.py, discover.py, physical.py, verify.py with the substitutions `initialized-globals-5` ->
`initialized-globals-7`, `initialized_globals_5_01/` -> `initialized_globals_7_01/`, `initialized_globals5_` ->
`initialized_globals7_`, scratch dir `C:/Temp/ig5/c` -> `C:/Temp/lits/ig7c`, `ig5-` -> `ig7-`, `(IG5)` -> `(IG7)`;
plan.py additionally changes `layers`, `compile_layer` and `resolve_address` (README.md). `diff -r` against
batch 5 shows only these.

New DATA chunk row `initialized_globals_7_01/008f207c.asm` (no existing chunk is rewritten).

## Steps (integrator, under the normal claim)

1. Copy `decomp/experiments/initialized-globals-7-20261202/` from `.local/wave11/LITS/proposal/` (no proof.json).
2. Fresh guarded inventory INV (`python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`).
3. Selection (compiles only the System source layers, about 10 s):

   ```
   set C3_TMP=<short scratch dir>
   python decomp/experiments/initialized-globals-7-20261202/discover.py INV --workers 1 --check
   ```

   On 91d7939b2 (+ pools-3) it prints
   `{"targets": 13, "layers_compiled": 2, "pointer_bytes_by_rule": {}, "objects": 2, "fields": 2, "bytes": 40, "pointers": 0, "layers": 1, "mismatch_bytes": 0}`
   and reproduces selection.json, placements.json (`{}`), pairings.json, layers.json and recovery-targets.json.
   If the base moved, run without `--check` and rewrite inputs-sha256.json with
   `.local/wave11/LITS/tools/pins_ig7.py <repo root>` (batch 5's pin set renamed, without batch 5's owner-evidence
   proofs, plus `decomp/toolchain/c3/{d7_system_compile,address_link,fixed_image}.py`).
4. Claim and install (fresh compile of the System layer by d7_system_compile.py):

   ```
   python tools/recovery.py claim --actor NAME --task "Initialized DATA globals, batch 7: System unit objects from the System source layer (initialized-globals-7-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/initialized-globals-7-20261202/recovery-targets.json -- python decomp/experiments/initialized-globals-7-20261202/verify.py --install --inventory INV --workers 1
   ```

   Scratch: `{"bytes": 40, "fields": 2, "pointer_bytes": 0, "chunks": 1, "witness": {"layers": 1, "objects": 2, "placements": 0}}`;
   then `python tools/project_manifest.py check` passed.
5. Register the adapter at the top of `storage_adapters()` (text `.local/wave11/LITS/registration-ig7.py.txt`):

   ```python
       initialized_globals_7_20261202 = 'initialized-globals-7-20261202'
       if any(r['source'].startswith('initialized_globals_7_01/') for r in manifest['chunks']):
           adapter = load_storage_adapter(initialized_globals_7_20261202, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-7 chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield initialized_globals_7_20261202, adapter
           return
   ```

6. Fresh guarded inventory: +40 B `source_owned_data`; `verify.py --inventory INV2` must pass.
7. Ledger: `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`.
8. Documentation: SOURCE_DATA.md next to batches 1-6 (System's `errCaption` / `runErrMsg` typed constants no
   longer come from the original image; remaining System DATA cells: README "Not covered"), PROGRESS.md,
   RECOVERY_HISTORY.

## Expected bytes and evidence

40 B, recovery-targets 0x8F207C..0x8F20A4: `4572726f72008bc0` (errCaption + fill) and
`52756e74696d65206572726f7220202020206174203030303030303030008bc0` (runErrMsg + fill). Compiled DLL: DATA+0x54
and +0x5C (D7SystemProbe.map publics `errCaption`, `runErrMsg`; next public `dig` at +0x7C); readers
WriteErrorMessage (0x4051D8, offsets 51/109/114) and MakeErrorMessage (0x40514C, offset 4).
Logs: `.local/wave11/LITS/evidence/initialized-globals-7-20261202/` and `evidence/chain.log` (inventory before/after).

## Owner check

The only new element is the compile route: the System source layer compiled by its own accepted producer
(d7_system_compile.py, the producer the build route uses for that profile) instead of recovery_carriers'
`compile_workspace`, which takes only the default and save-closure profiles. No new binding rule; the `object` /
`class` bindings of batch 5 are switched off (nothing records another family's owner).

Pending: full EXE checkpoint, source-edit build, runtime.

## Final re-proof (14:20, local main 9c7b5c499)

Fresh scratch on 9c7b5c499 (after round 348, compiled TypeInfo 9/10 and the XDScriptSteamAPP/XPath revisions),
guarded inventory finv0 5,594,577: `discover.py finv0 --check` reproduced every file of this proposal unchanged, pins
matched, `verify.py --install --inventory finv0` passed and the manifest check passed; the installed view
(`verify.py --inventory finv2`) is in `.local/wave11/LITS/evidence/final/chain.log` together with the other LITS
families (`.local/wave11/LITS/tools/chain6.sh`, `chain7.sh`).
