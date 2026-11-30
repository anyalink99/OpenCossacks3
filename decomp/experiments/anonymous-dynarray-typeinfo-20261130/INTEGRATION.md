# Integrating anonymous-dynarray-typeinfo-20261130 (step 2 of 2)

Proposal by ANON (wave 6), 2026-11-30. The repository, Git state and coordination branch were not changed,
and no claim was made. The family was proved on the scratch ROOT `C:/Temp/anon/s`, after step 1
(game-template-bodies-SteamAPP-20261130) had been frozen there. Logs: `.local/wave6/ANON/evidence-family-*.log`.

**Order: the source revision round game-template-bodies-SteamAPP-20261130 first** (its INTEGRATION.md,
including the source-revisions.json record and the views.json group). This family's witness is that layer's
compile. Before the revision no accepted source reproduces the names `.3`..`.147`.

## Steps

1. Copy the directory from the proposal; all files are LF. Do not copy proof.json: the install writes it
   for the integration base. The chunk-row hashes in it change whenever the base has moved.
2. Build a fresh guarded inventory on the base that carries the revision round:

   ```
   python decomp/experiments/source-revision-views-20261130/inventory.py --output INV
   ```

   Refresh `excluded-reservations.json` from `tools/recovery.py status`: the sorted `[start, end)` target
   ranges of all active claims, as `discover.py` reads them. Leave out this family's own claim (step 4).
3. Run `python decomp/experiments/anonymous-dynarray-typeinfo-20261130/discover.py INV --check`.
   * If it differs, run it without `--check` and review records.json, selection.json and
     recovery-targets.json. On the scratch ROOT it gave 152 records, 6,850 B:
     * XDScriptSteamAPP: 143 records, 6,531 B;
     * stock units: 9 records, 319 B (SysUtils, Classes, ComCtrls, IdStackWindows, IdGlobal);
     * of the total, 6,354 B are record bytes and 496 B code fill.
   * A witness refusal means that the layer is not the round's compile, or that a name differs: stop.
   * Then regenerate inputs-sha256.json over:
     * this family's `.py` and `.json` files, except verify.py, proof.json, recovery-targets.json and
       inputs-sha256.json (README.md and INTEGRATION.md are not pinned);
     * `editor-type-declarations-20261126/{producer.py,physical.py,verify.py}`;
     * `save-replay-38/carrier_compile.py`;
     * `decomp/toolchain/c3/fixed_image.py`;
     * `decomp/reference/delphi7/Source/Rtl/Common/TypInfo.pas`;
     * `decomp/recovered/tools/nasm.exe`.

     `.local/wave6/ANON/tools/mkpins.py ROOT` writes exactly this set.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Anonymous dynamic-array TypeInfo from the compiler (anonymous-dynarray-typeinfo-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/anonymous-dynarray-typeinfo-20261130/recovery-targets.json -- python decomp/experiments/anonymous-dynarray-typeinfo-20261130/verify.py --install
   ```

   The install writes:
   * six chunk rewrites under `decomp/recovered/anonymous_dynarray_typeinfo_30/`: chunk_00401000,
     00421002, 00451002, 005a1012, 006f101f and 0070101f. On the scratch base they rewrote chunks of
     class_typeinfo_counts_30, method_typeinfo_tails_30 and literal_pool_fill_30. The rewrites compose by
     peeling.
   * the manifest rows and proof.json, and it packs the manifest.

   It took about 2 minutes. Then run `python tools/project_manifest.py check`.
5. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py`, above method-typeinfo-tails:

   ```python
       anonymous_dynarray_typeinfo_20261130 = 'anonymous-dynarray-typeinfo-20261130'
       if any(r['source'].startswith('anonymous_dynarray_typeinfo_30/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(anonymous_dynarray_typeinfo_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed anonymous TypeInfo chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield anonymous_dynarray_typeinfo_20261130, adapter
           return
   ```

   The adapter is registered after the revision, so it is not listed in views.json and sees the current
   manifest.
6. Build a fresh guarded inventory. Expected: 1,489 rows (fields), 6,850 B, with evidence
   `decomp/experiments/anonymous-dynarray-typeinfo-20261130/proof.json`.
   * The scratch ROOT could not run the guarded inventory. Its revision is not recorded in
     source-revisions.json, because that record needs the round's commit.
   * The adapter's own `owners()` total was checked by the install: "Physical inventory total differs"
     did not fire.
7. Record the ledger with
   `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`. The metric gains
   +6,850 owned bytes in the data/metadata row.
8. Re-run the generators of linker-alignment-fill-typed-20261130 and data-alignment-zero-fill. The code
   fill in front of slot 143's and slot 144's records stays unowned with those records. Other fills next to
   the newly owned records may become eligible.
9. Documentation:
   * SOURCE_DATA.md, **eliminated:** 152 local dynamic-array TypeInfo records now come, with their names and
     unit, from the accepted sources' compile: 143 of XDScriptSteamAPP and 9 of stock units;
   * **remaining:** slots 143 and 144, `.148` and `.149`, and the other units (see README);
   * PROGRESS.md and RECOVERY_HISTORY.

   The checkpoint and publish go through the integrator.

## Notes

* **Module name of the revision.** The integrator may package the revision under another module name, for
  example as a numbered template round. In that case, change the first entry of `LAYERS` in discover.py to
  that name and rerun discover.py. records.json stores each record's witness layer.
* **Composition.** The emitter is the accepted editor-type-declarations producer and verifier. Only its
  `fields` function is replaced, as class-typeinfo-counts-20261130 does. The chunk plan peels by
  `prior_manifest`.
* **Witness cost.** verify.py and discover.py compile the seven witness layers with DCC32, about 30 s in
  all. The stock-unit layers are the ones listed in discover.py's LAYERS.
* **Claims.** None of the selected ranges overlaps the 79 active claims of the 20:23 status snapshot
  (`excluded-reservations.json`).
