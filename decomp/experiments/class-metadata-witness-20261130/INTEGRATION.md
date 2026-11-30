# Integrating class-metadata-witness-20261130

Proposal by DATA3, 2026-11-30. Proved on scratch copies only (C:/Temp/d3r: copies of project.json, project-manifest*,
junctions to the read-only trees); nothing in the repository, Git state or coordination branch was changed.
`verify.py --install`, `verify.py`, `discover.py --check`, `project_manifest.py check` and `physical.owners` passed on
two bases: the HEAD ba72c8496 manifest and the 14:21 working tree in which other workers had installed
`property_accessors_30a/`, `dynamic_methods_30b/` and `pe_linker_30/` (proof.json here is from that second run;
regenerate it on the integration base). Logs and scratch tests: `.local/rules/DATA3/evidence/`.

## What it adds

| Part (census of unowned class metadata) | Unowned now | This batch | Remaining |
| --- | ---: | ---: | ---: |
| InstanceSize cells | 5,228 | 1,588 (397 classes) | 3,640 |
| Class-name ShortStrings | 4,192 | 1,638 | 2,554 |
| Class TypeInfo (tkClass header) | 1,555 | 16 | 1,539 |
| Enumeration TypeInfo | 392 | 13 | 379 |
| Record / init TypeInfo | 736 | 0 | 736 |
| Field tables + field class tables | 114 | 0 | 114 |
| VMT header pointers (IntfTable 88, TypeInfo 16, Destroy 12, FieldTable 4, ClassName 4) | 124 | 64 (IntfTable) | 60 |
| **Total** | **12,341** | **3,319** | **9,022** |

Measured with the synthetic inventory `.local/rules/D2/inv-synth` (pub12 + 59 bodies) on HEAD ba72c8496; all 3,319 B
lie inside opaque reads of the current mixed assembly, none overlaps an active claim (status of 2026-11-30 13:58).
The remaining TypeInfo/init/field-table bytes belong almost entirely to game classes (X*, OSW*, unnamed units), for
which no accepted declaration exists.

## Steps (integrator, under the normal claim)

1. Wait for a guarded inventory that accepts HEAD (INV1, commit bcadabf9e "Source revision views" and follow-ups).
   The D2 pointer batches now in the working tree (`property-accessor-pointers-20261130` -> `property_accessors_30a/`,
   `dynamic-method-pointers-20261130` -> `dynamic_methods_30b/`, `pe-linker-structures-20261130`) touch other bytes
   of the same chunks; whichever installs later simply composes on the newer manifest (the producer peels and
   rewrites only opaque reads).
2. Claim the ranges: `python tools/recovery.py claim --actor NAME --task "class metadata witnesses"` and
   `python tools/recovery.py run --claim UUID --batch decomp/experiments/class-metadata-witness-20261130/recovery-targets.json -- ...`
   (ranges are the 522 field extents; `reserve` if the selection grows).
3. Copy `decomp/experiments/class-metadata-witness-20261130/` from this proposal. Build a fresh inventory and run
   `python decomp/experiments/class-metadata-witness-20261130/discover.py --inventory INVENTORY_DIR --check`.
   If the inventory or manifest moved, run it without `--check`, review the diff of selection.json/bindings.json,
   then regenerate inputs-sha256.json (same file set: experiment files, witness DPRs, every group file and its
   upstream.json, DCC32 and all `tools/Delphi7/lib` files, the reused editor-type-declarations scripts,
   delphi_metadata.json, IDR map).
4. `python decomp/experiments/class-metadata-witness-20261130/verify.py --install` writes 19 chunks under
   `decomp/recovered/class_metadata_witness_30/`, the manifest rows and proof.json, and packs the manifest
   (`python tools/project_manifest.py check` passes). Re-run `verify.py` without `--install` for the installed view.
5. Register the adapter in `native-index-audit-20261116/physical/inventory.py` at the top of `storage_adapters()`:

   ```python
   class_witness_20261130 = 'class-metadata-witness-20261130'
   if any(r['source'].startswith('class_metadata_witness_30/chunk_') for r in manifest['chunks']):
       adapter = load_storage_adapter(class_witness_20261130, read)
       prior = adapter.prior_manifest(read, manifest)
       for name, original in storage_adapters(prior, read):
           def composed(reader, current, blob, previous=original):
               require(current["chunks"] == manifest["chunks"], "Different installed class witness chunks")
               return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
           yield name, SimpleNamespace(owners=composed)
       yield class_witness_20261130, adapter
       return
   ```

   `physical.owners` yields 522 `source_owned_data` rows, 3,319 bytes, evidence `.../proof.json` (checked on scratch).
6. Ledger and metric: `python tools/recovery.py ledger --experiment decomp/experiments/class-metadata-witness-20261130/proof.json --experiment-verifier decomp/experiments/class-metadata-witness-20261130/proof.json=decomp/experiments/class-metadata-witness-20261130/verify.py`;
   +3,319 owned bytes on the DRM-free axis (data/metadata row, not Pascal code bytes, not indexed bytes); a PROGRESS.md
   row, the README metric and docs/RECOVERY_HISTORY.md stage line.
7. Module guide: a short section in `decomp/recovered/SOURCE_DATA.md` (eliminated: class-name and InstanceSize bytes of
   397 library classes are no longer read from the original image; remaining: fixed addresses of the native interface
   tables/TypeInfo cells used by the 64 + 4 B of pointer bindings, the rest of each VMT/RTTI record with its current
   owners; pending: full EXE checkpoint, source-edit build and runtime).
8. One integrator checkpoint (full EXE via the canonical cache, ledger check) and guarded publish as usual.

## Review points

- Build cost: the producer compiles eleven witness libraries (about 30-40 s, cached per process by input digest).
  The physical inventory calls the same producer. Temp paths must be short (`C3_CLASS_WITNESS_STORAGE`).
- Value provenance: non-pointer bytes are taken from the compiled witness only; verify.py separately requires each to
  equal the native bytes and each class row to resolve to its unique native VMT. Tampering a binding, moving a field
  to a group that does not lay out the class, or editing a declaration without recorded provenance is refused
  (scratch negative tests).
- Strictness kept: units compiled from stock DCUs never supply values; a class seen differently by two groups is out;
  the GLScene fork, renamed or edited copies with a different native unit, and classes with unwitnessed ancestors are out.
- Delphi 7.0 sources vs the 7.1 RTL of the game: any layout difference shows as a mismatch and excludes the class.

## Measured follow-ups (not in this batch)

| Next route | Bytes (estimate) | What it needs |
| --- | ---: | --- |
| B: game classes without own fields (InstanceSize = parent's, parent witnessed), e.g. the TX*Collection family | 495 (46 classes: InstanceSize 184, names 311) | a declaration unit `TName = class(TParent);` with the real unit names; TypeInfo of the 25 RTTI classes needs their published property declarations |
| Official D7 units not yet in an accepted layer (ZLib, ComObj, TCommonDialog TypeInfo, System classes) | about 263 | accept the units as layers first, then add groups |
| GLScene-declared classes kept out | up to 243 | a decision whether GLScene declarations may stand for the renamed OSW fork |
| C: RTTI classes whose own fields are fully covered by published fields/field accessors | about 360 (60 classes) | declare the fields; private field names are not evidenced, needs an owner rule |
| All other game-class metadata (InstanceSize, names, TypeInfo, init tables, field tables) | about 7,700 | real class declarations of the game units (layout recovery), not reachable naturally today |
