# Integrating initialized-globals-2-20261130

Proposal by DATA8 (wave 7), 2026-11-30. Proved on the scratch ROOT `C:/Temp/d8/s`:
* the manifest and `recovery/` are the committed HEAD d80890d93 (Round 318), expanded by `git archive`;
* DATA6's three wave-6 families were then installed there by their own INTEGRATION.md steps.

Nothing in the repository, Git state or coordination branch was changed, and nothing was claimed. Logs are in
`.local/wave7/DATA8/evidence/`.

Install order:
1. compiled-typeinfo-tails-20261130 (DATA6);
2. compiled-data-values-20261130 (DATA6);
3. compiled-literal-operands-20261130 (DATA6);
4. **this family**.

It needs batch 1 (initialized-globals-20261130, committed). It adds new chunk rows in its own directory
`initialized_globals_2_30/` and rewrites no existing chunk. It composes with every family by removing its own rows
(`prior_manifest`).

## Steps

1. Copy `decomp/experiments/initialized-globals-2-20261130/` and
   `decomp/recovered/source-initialized-data/InitializedGlobals2.pas` from the proposal. All files are LF.
   There is no proof.json in the proposal; the install writes it.
2. Build a fresh guarded inventory on the integration base, which carries DATA6's three families and their
   registration:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
3. Refresh the reservations of other actors. Get the current claims from the coordination status JSON, then
   regenerate the selection:

   ```
   python decomp/experiments/initialized-globals-2-20261130/reservations.py STATUS_JSON --own <this claim, once made>
   python decomp/experiments/initialized-globals-2-20261130/discover.py --inventory INV --reservations decomp/experiments/initialized-globals-2-20261130/excluded-reservations.json
   python decomp/experiments/initialized-globals-2-20261130/generate.py --unit decomp/recovered/source-initialized-data/InitializedGlobals2.pas
   ```

   On the proof base this reproduces the proposal files byte for byte. If the base moved, review the printed
   summary and the diff of selection.json and the unit. The verifier freezes the new pins.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Initialized DATA globals, batch 2 (initialized-globals-2-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/initialized-globals-2-20261130/recovery-targets.json -- python decomp/experiments/initialized-globals-2-20261130/verify.py --install
   ```

   verify.py makes one fresh DCC32 compile of the unit (54 support units) and two private mixed builds (the
   inverted template and the edit). It takes about 1.5 minutes. Set `C3_TMP` to a scratch directory if
   `.local/` should stay untouched. Afterwards, write `inputs-sha256.json` from the frozen proof:
   `python -c "import json;p=json.load(open('decomp/experiments/initialized-globals-2-20261130/proof.json'));open('decomp/experiments/initialized-globals-2-20261130/inputs-sha256.json','wb').write((json.dumps(p['inputs'],indent=2,sort_keys=True)+chr(10)).encode())"`.
   The proposal's inputs-sha256.json is that file at the proof base.
5. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py`, above DATA6's
   compiled-literal-operands block. The text is also in `.local/wave7/DATA8/registration-IG2.py.txt`:

   ```python
       initialized_globals_2_20261130 = 'initialized-globals-2-20261130'
       if any(r['source'].startswith('initialized_globals_2_30/globals_') for r in manifest['chunks']):
           adapter = load_storage_adapter(initialized_globals_2_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield initialized_globals_2_20261130, adapter
           return
   ```

6. Build a fresh guarded inventory. Expected: 306 rows, 1,244 B of `source_owned_data` with this proof as
   evidence. On scratch the numerator went from 5,540,859 to 5,542,103 (`evidence/inventory-IG2.log`).
7. Record the ledger with `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`. The
   metric gains +1,244 owned bytes (DATA rows).
8. Documentation:
   * a SOURCE_DATA.md line next to batch 1;
   * PROGRESS.md and RECOVERY_HISTORY.

   The checkpoint and the publish go through the integrator. After installation, wave-7 RELOC's `.reloc`
   classification can take the 301 newly owned DATA cells (602 B of `.reloc` entries).

## Composition notes

* Batch 1's adapter and this one are independent. Their prefixes `asm/initialized_globals_` and
  `initialized_globals_2_30/globals_` do not overlap.
* `verify.py` refuses an object that is already produced by another installed chunk, a Pascal body, a ledger
  range, EPSILON2 or SetDown. If a later family (for example a v2 of compiled-data-values) takes some of these
  bytes first, rerun step 3. It drops them from the selection.
