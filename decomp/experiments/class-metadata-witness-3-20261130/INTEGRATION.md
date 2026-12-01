# Integrating class-metadata-witness-3-20261130

> Wave 8 (META, 2026-12-01): rebased on origin/main bd75a9cf9 and re-proved on the scratch ROOT `C:/Temp/w8m/s`; the
> current steps, order, pins tools and expected bytes are in `.local/wave8/META/proposal/INTEGRATION.md`. The
> owner approved this family on 2026-12-01; the scratch numbers below are DATA7's (base d80890d93).

Proposal by DATA7 (wave 7), 2026-11-30. Proved on the scratch ROOT `C:/Temp/d7/s` only: manifest of the committed
HEAD d80890d93 (Round 318, expanded by `git archive`), DATA6's compiled-typeinfo-tails, compiled-data-values and
compiled-literal-operands installed there first by their INTEGRATION.md (logs `.local/wave7/DATA7/evidence/`,
script `.local/wave7/DATA7/tools/chain_abc.sh`). The repository, Git state and coordination branch were not
changed; nothing was claimed.

## What it adds (scratch)

| Part | Fields | Bytes |
| --- | ---: | ---: |
| vmtInstanceSize of 15 classes with RTTI-evidenced own fields | 15 | 60 |
| tkClass property count of 3 forms (TFormDbgCtrl, TFormHelloScreen, TProgressForm) | 3 | 6 |
| **Total** | **18** | **66** |

9 affected chunks (`decomp/recovered/class_metadata_witness_30c/`). Inventory: 5,540,859 B owned before
(`inventory-C.log`), 5,540,925 B after (`inventory-W.log`), +66. Four declared classes (TXTerrainLocalParamsItem,
TXBlockVariationItem, TXWallBlockItem, TXCastleItem) reproduce too, but their InstanceSize is owned by another
family at this base; their declarations stay (natural, same evidence).

## Steps (integrator, under the normal claim)

1. Install DATA6's three families first (their INTEGRATION.md). Copy
   `decomp/experiments/class-metadata-witness-3-20261130/` from this proposal (LF; keep `declarations/`; do not
   copy a proof.json). The proposal's `selection.json`, `groups.json`, `bindings.json`, `witness/`,
   `recovery-targets.json` and `inputs-sha256.json` are the scratch outputs; step 3 regenerates them.
2. Build a fresh guarded inventory: `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
3. `set C3_CLASS_WITNESS_STORAGE=<short existing dir>` and run
   `python decomp/experiments/class-metadata-witness-3-20261130/discover.py --inventory INV --check --workers 6`
   (about 1 minute). If it reports `Changed witness selection` because the base moved, run it without `--check`,
   review the diff, delete DPRs under `witness/` that groups.json no longer names, and regenerate the pins with
   `python .local/wave7/DATA7/tools/pins3.py <ROOT>` (the second route's pin set for this directory).
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Class metadata witnesses 3 (class-metadata-witness-3-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/class-metadata-witness-3-20261130/recovery-targets.json -- python decomp/experiments/class-metadata-witness-3-20261130/verify.py --install
   ```

   Then `python decomp/experiments/class-metadata-witness-3-20261130/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
5. Register the adapter at the top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py`, above the DATA6 blocks (all DATA7 blocks,
   newest first: `.local/wave7/DATA7/registration-DATA7.py.txt`; install only the blocks of installed families):

   ```python
       class_witness_3_20261130 = 'class-metadata-witness-3-20261130'
       if any(r['source'].startswith('class_metadata_witness_30c/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(class_witness_3_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed class witness 3 chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield class_witness_3_20261130, adapter
           return
   ```

6. Fresh guarded inventory: expected +66 B `source_owned_data` (scratch `inventory-W.log`).
7. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/class-metadata-witness-3-20261130/proof.json --experiment-verifier decomp/experiments/class-metadata-witness-3-20261130/proof.json=decomp/experiments/class-metadata-witness-3-20261130/verify.py`
   (data/metadata row, not Pascal code bytes).
8. Documentation: the class-metadata section of `decomp/recovered/SOURCE_DATA.md` (new description: the
   declaration units with RTTI-evidenced fields; eliminated: InstanceSize of 15 classes and prop counts of 3 forms
   no longer read from the original; remaining: the classes listed under "Why so few classes" in README.md),
   PROGRESS.md and docs/RECOVERY_HISTORY.md. Checkpoint and publish through the integrator.

## Scratch evidence (`.local/wave7/DATA7/evidence/`)

`w3-discover.log`, `w3-pins.log` (816 pins), `w3-install.log`, `w3-view.log`, `w3-pm-check.log`,
`w3-discover-check.log` (identical selection after install), `w3-edit-tests.log`: an edit of XClouds.pas is
refused until declarations.json records it; with the pin, adding an Integer field changes exactly
`XClouds.TXCloudItem.instance_size` (0x44 -> 0x48), and Single -> Double for one property field changes it to 0x4C.

## Review points

* The code is the second route's (accepted); only the description grows. The `natural()` gate, the RTTI/IDR unit
  rule and the ancestor rule apply unchanged to the new classes.
* Private property-backed fields are named `F<Property>`; the image has no field names for them. Published fields
  keep their RTTI names. Methods are not declared (as in the second route).
* Pending: full EXE checkpoint, source-edit build and runtime.
