# Integrating class-metadata-witness-2-20261130

Proposal by META (wave 5), 2026-11-30. Proved on a scratch copy only (`C:/Temp/m5`: copies of project.json,
project-manifest*, `decomp/recovered/.local`, inventory.py, editor-type-declarations-20261126 and
class-metadata-witness-20261130; junctions to the other read-only trees). Nothing in the repository, Git state or
coordination branch was changed; no claim was taken. Base: HEAD 0766d2c44 (first route and initialized globals
installed; the scratch manifest bundle equals HEAD's, sha256 `78f27d48...`). proof.json here is from that run;
regenerate it on the integration base. Logs and the scratch tools: `.local/wave5/META/`.

## What it adds

| Part | Bytes | Fields | Content |
| --- | ---: | ---: | --- |
| 1. game classes without own fields (`declared`, real RTTI/IDR unit names) | 170 | 45 | InstanceSize 96, class names 36, tkClass prop counts 38 |
| 2. official Delphi units outside the first route (`official-interface` + `upstream` classes) | 109 | 17 | ZLib, ComObj, StdActns, WSDLIntf, Classes.TIntConst, TntStdActns (InstanceSize 44, names 59, IntfTable 4, prop count 2) |
| 3. natural game declarations of accepted layers (`accepted-layer`) | 258 | 28 | InstanceSize 56, class names 202 |
| 4. enumeration TypeInfo of accepted declarations | 261 | 43 | TSynpasVersion, TEdgeBorder, TEdgeStyle, TAlignment, TBiDiMode, THelpType |
| record / class InitTable TypeInfo | 0 | 0 | gated (shape, bytes, bound type cells); no game class passes |
| **Total** | **798** | **133** | 21 affected chunks, 7 pointer bindings |

On the census of the first route (9,022 B unowned class metadata), 721 B are taken and 8,301 B remain; 77 B are
enumeration names / EnumUnitName bytes outside the census labels. All bytes lie inside opaque reads of the current
mixed assembly and are unowned in the inventory used (`.local/rules/D2/inv-synth`, the synthetic inventory DATA3
used; rerun discover against a guarded inventory of the integration base).

## Steps (integrator, under the normal claim)

1. Copy `decomp/experiments/class-metadata-witness-2-20261130/` from this proposal (LF line endings; keep
   `declarations/` and `witness/`). Do not copy proof.json blindly: step 4 rewrites it.
2. Claim the ranges: `python tools/recovery.py claim --actor NAME --task "class metadata witnesses 2"`, then reserve
   the batch `decomp/experiments/class-metadata-witness-2-20261130/recovery-targets.json` (133 field extents) under
   that claim as in the first route.
3. Build a fresh inventory and run
   `python decomp/experiments/class-metadata-witness-2-20261130/discover.py --inventory INVENTORY_DIR --check`
   (set `C3_CLASS_WITNESS_STORAGE` to a short existing directory; about 2 minutes with the default 4 workers,
   `--workers 6` is faster). If the inventory, manifest or a layer moved, run it without `--check`, review the diff
   of selection.json/bindings.json/groups.json/witness/*.dpr, then regenerate inputs-sha256.json (same file set:
   the experiment files including declarations/ and declarations.json, witness DPRs, every group file and unit-dir
   file, every provenance pin except the layer bundle files, the official reference units named by
   `official-interface`, DCC32 and all `tools/Delphi7/lib` files, the reused editor-type-declarations scripts,
   delphi_metadata.json, IDR map; `.local/wave5/META/tools/pins2.py ROOT` writes exactly this set).
4. Install with the guarded runner:
   `python tools/recovery.py run --claim ID -- python decomp/experiments/class-metadata-witness-2-20261130/verify.py --install`.
   It writes 21 chunks under `decomp/recovered/class_metadata_witness_30b/`, the manifest rows and proof.json, and
   packs the manifest (`python tools/project_manifest.py check` passes). Re-run `verify.py` without `--install` for
   the installed view.
5. Register the adapter in `decomp/experiments/native-index-audit-20261116/physical/inventory.py` at the top of
   `storage_adapters()` (above the initialized-globals block):

   ```python
   class_witness_2_20261130 = 'class-metadata-witness-2-20261130'
   if any(r['source'].startswith('class_metadata_witness_30b/chunk_') for r in manifest['chunks']):
       adapter = load_storage_adapter(class_witness_2_20261130, read)
       prior = adapter.prior_manifest(read, manifest)
       for name, original in storage_adapters(prior, read):
           def composed(reader, current, blob, previous=original):
               require(current["chunks"] == manifest["chunks"], "Different installed class witness chunks")
               return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
           yield name, SimpleNamespace(owners=composed)
       yield class_witness_2_20261130, adapter
       return
   ```

   Checked on scratch with the composed view: this adapter yields 133 `source_owned_data` rows / 798 B (evidence
   `.../proof.json`), the first route still yields 522 rows / 3,319 B and initialized globals 1,077 rows / 6,561 B
   (several first-route chunks are rewritten by this route; without the registration the first route's adapter
   refuses with "Incomplete property overlay").
6. Ledger and metric:
   `python tools/recovery.py ledger --experiment decomp/experiments/class-metadata-witness-2-20261130/proof.json --experiment-verifier decomp/experiments/class-metadata-witness-2-20261130/proof.json=decomp/experiments/class-metadata-witness-2-20261130/verify.py`;
   +798 owned bytes on the DRM-free axis (data/metadata row, not Pascal code bytes, not indexed bytes); a PROGRESS.md
   row, the README metric and the docs/RECOVERY_HISTORY.md stage line.
7. Module guide: extend the class-metadata section of `decomp/recovered/SOURCE_DATA.md` (eliminated: class names,
   InstanceSize, enumeration TypeInfo and prop counts of 49 classes / 6 enumerations no longer read from the original;
   new description: the 13 declaration units of declarations/; remaining: fixed native addresses of the 7 bound
   TypeInfo/VMT/interface-table cells, the rest of each record with its current owners; pending: full EXE checkpoint,
   source-edit build and runtime).
8. One integrator checkpoint (full EXE via the canonical cache, ledger check) and guarded publish as usual.

## Review points

- Re-verifying the first route after this install: its `verify.py` and `discover.py --check` see the manifest with
  this route installed and refuse (its chunks were rewritten); run them on the view peeled by this route's
  `physical.prior_manifest`, as the inventory composition does.
- Provenance kinds are new: `official-interface` accepts an implementation-only edit of an official unit
  (pascal-zlib-104/ZLib.pas drops the `.obj` links; pascal-com-activation-20261120/ComObj.pas differs only in line
  endings); `accepted-layer` reads natural game declarations; `declared` adds 13 short units. Layer bundle files are
  not hash-pinned (they change with every manifest edit); `check_provenance` re-reads them and requires the unit's
  SHA-256 in its layer at every compile.
- Gate change against the first route: a witness laid out in a unit other than the native one is ignored instead of
  vetoing the class, except for upstream/official declarations (the first route's veto is kept for renamed library
  copies such as VariantView98af). Enumerations now also need the native EnumUnitName to equal the witness module;
  two template enumerations (TOSWAntiAliasing in OSWContext, TMapTexCoordMode in OSWXOpenGL) are therefore out.
- `declared` units hold only `TName = class(TParent);`: the native InstanceSize equals the parent's, the unit name is
  the RTTI unit (or IDR method prefix), the tkClass prop count is compared byte for byte. Their methods are not
  described here; they keep their current owners. 16 classes without an evidenced unit are not declared.
- GLScene: no GLScene unit is a declaration, and a game unit cannot stand for a class name declared by an official,
  upstream or GLScene unit. Two accepted project units reconstructed after historical GLScene sources stay in:
  C3OBJText.EGLOBJFileError (20 B) and C3LWObjects.TLWContentDir (18 B); drop them if the owner counts these as
  GLScene declarations.
- Scratch tests (`.local/wave5/META/logs/neg_test.log`): editing declarations/XFont.pas is refused until
  declarations.json records it, then exactly one of 133 fields changes (`XFont.TXFontCollection.instance_size`,
  0x18 -> 0x1C); an interface edit of the ZLib copy and an edit of C3CastleImport.pas without its layer pin are
  refused; a tampered binding makes the emitted value differ from the native one.
