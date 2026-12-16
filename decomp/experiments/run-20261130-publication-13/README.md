# FG Thirteenth Publication Route — November 30, 2026 (Combined Checkpoint)

Template rounds 247–326, `XDScriptSteamAPP` source revision, and 24 November 30 data/metadata descriptions on top of
`938a58bf` (publication 12). Established: **5,566,775 / 5,621,248 bytes (99.030944730%)** of the primary DRM-free binary
(+120,490 over publication 12: 61,305 bytes of new Pascal bodies, ledger 27,375 → 27,747 bodies, and 59,185 bytes of
data); of installed procedure code, BASM accounts for 53,990 bytes across 560 procedures (`tools/d7_lifter/basm_split.py`,
BASM rule in [PROGRESS.md](../../../PROGRESS.md)). Per owner instruction, this route performs one full checkpoint and
**stops before publication**.

## Contents

- 81 new Pascal layers ([batch.json](batch.json) `rounds`), each with its own fresh verifier in the ledger.
- Zero-credit source revisions (owner decision of November 30,
  [tools/recovery_source_revision.py](../../../tools/recovery_source_revision.py)): rounds 248, 249, 250, 258, 260, 290,
  and `XDScriptSteamAPP`; record [source-revisions.json](../../recovered/source-revisions.json) and views for frozen
  adapters in [source-revision-views-20261130](../source-revision-views-20261130/README.md).
- Retiring prebuilt DCU slots of layer `0003-pascal-stock-rtl` to RTL sources (rounds 301, 302, 304, 306) via
  `recovery_dcu_retirement_v2` on pinned v1, as in routes 11 and 12.
- `index-merge-v1` (rounds 261, 262 onward): a body owns index entries inside its span.
- Rule-wave 1–3 profiles (`INT1` `bd9bf58ae`, `RULES2` `bd372b9c4`, `RULES3` `12e9fc76b`) registered in
  `installed_profiles.EXTENSIONS`; the full EXE builds through iteration 149 head, entry
  [checkpoint-speed-3](../checkpoint-speed-3-20261127/README.md).
- Delphi 7.1 Update compiler (`tools/delphi71_update.py`, `decomp/recovered/tools/Delphi71`) and official VCL `.res` files.

| Data description (in installation order) | Established bytes |
| --- | ---: |
| [pe-linker-structures-20261130](../pe-linker-structures-20261130/README.md) | 2,547 |
| [property-accessor-pointers-20261130](../property-accessor-pointers-20261130/README.md) | 6,364 |
| [dynamic-method-pointers-20261130](../dynamic-method-pointers-20261130/README.md) | 396 |
| [class-metadata-witness-20261130](../class-metadata-witness-20261130/README.md) | 3,319 |
| [initialized-globals-20261130](../initialized-globals-20261130/README.md) | 6,561 |
| [pascal-operand-relocations-18-20261130](../pascal-operand-relocations-18-20261130/README.md) | 516 |
| [vmt-method-slots-11-20261130](../vmt-method-slots-11-20261130/README.md) | 16 |
| [installed-ansi-literals-14-20261130](../installed-ansi-literals-14-20261130/README.md) | 263 |
| [linker-alignment-fill-19-20261130](../linker-alignment-fill-19-20261130/README.md) | 277 |
| [linker-alignment-fill-20-20261130](../linker-alignment-fill-20-20261130/README.md) | 808 |
| [data-alignment-zero-fill-2-20261130](../data-alignment-zero-fill-2-20261130/README.md) | 3,408 |
| [class-metadata-witness-2-20261130](../class-metadata-witness-2-20261130/README.md) | 798 |
| [literal-pool-zero-fill-20261130](../literal-pool-zero-fill-20261130/README.md) | 3,846 |
| [linker-alignment-fill-typed-20261130](../linker-alignment-fill-typed-20261130/README.md) | 1,059 |
| [class-typeinfo-counts-20261130](../class-typeinfo-counts-20261130/README.md) | 1,426 |
| [method-typeinfo-tails-20261130](../method-typeinfo-tails-20261130/README.md) | 203 |
| [anonymous-dynarray-typeinfo-20261130](../anonymous-dynarray-typeinfo-20261130/README.md) | 6,850 |
| [compiled-typeinfo-tails-20261130](../compiled-typeinfo-tails-20261130/README.md) | 6,065 |
| [compiled-data-values-20261130](../compiled-data-values-20261130/README.md) | 1,378 |
| [compiled-literal-operands-20261130](../compiled-literal-operands-20261130/README.md) | 947 |
| [initialized-globals-2-20261130](../initialized-globals-2-20261130/README.md) | 1,244 |
| [compiled-string-literals-20261130](../compiled-string-literals-20261130/README.md) | 2,012 |
| [owned-field-relocations-2-20261130](../owned-field-relocations-2-20261130/README.md) | 5,462 |
| [relocation-block-layout-20261130](../relocation-block-layout-20261130/README.md) | 3,420 |

## Checks

Same steps as route 12, none removed: manifest/ledger/input transition audit, fresh proof of each new round, each data
layer on its own manifest view, catalog, full EXE via canonical cache compared against the reference binary (5,768,048
bytes, SHA-256 `1a88936e…`), and `ledger --check`. Route additions are versioned files in this directory; frozen modules
are untouched:

| File | Purpose |
| --- | --- |
| [runner.py](runner.py) | `revise()`: declared revisions resolve under the same rule as `tools/recovery_preflight.py` (`retirements`, `revised_entry`), and revised ledger entries are compared in accepted form across the historical chain; checks manifest keys beyond `chunks`/`pascal_layers` |
| [compiler_paths_v2.py](compiler_paths_v2.py) | DCC transport v1 authenticates only Delphi 7.0 and rejects every Delphi 7.1 round (`Unauthenticated DCC path transport`); v2 permits exactly one more compiler—the `bin/DCC32.EXE` row of the Delphi71 manifest pinned in [inputs-sha256.json](inputs-sha256.json) |
| [build.py](build.py) | Full EXE build: unchanged chain `checkpoint-speed-3` → iteration 149 → `validation-manifest-121` → `canonical-cache95`, with iteration 149's `TRANSPORT` pointing to transport v2 instead of v1 (see amendment below) |
| [check_data.py](check_data.py) | [check_data v2](../source-revision-views-20261130/check_data.py) with this route's `batch.json`: inventory v2 must match `source_bytes`, then all 24 data layers on their own views |
| `ledger_at_freeze` in [batch.json](batch.json) | `initialized-globals-20261130` freezes the count of accepted bodies reading its cells (`pointer_cells.readers_in_ledger` = 5,415); later rounds added readers (5,440), causing the verifier to fail (`Frozen proof differs`). Its check reads the ledger from the commit that froze `proof.json` (`0766d2c4`; `proof.json` is byte-identical) via standard `C3_LEDGER`; the current ledger is verified by inventory, `ledger --check`, and manifest row checks |
| [mixed_runner.py](mixed_runner.py) | `C3_MIXED_RUNNER` for `initialized-globals(-2)` verifiers: their private mixed builds invoke `decomp.py`, whose startup updates shared `project.json` and rejects a manifest view (`project.json contains local edits`); this runner executes the same `main()` skipping `ensure()` only for shared `decomp/recovered` |
| [map.py](map.py), [history_inventory.py](history_inventory.py) | Coverage map on inventory v2 (separate timed step, see below) |
| [test_route.py](test_route.py) | Tests `revise()`, transport v2 identities, history views, frozen-time ledger, and the mixed-build runner |
| [reviewed-inputs.json](reviewed-inputs.json) | Modified/new tools and new files in historical directories: Delphi71 tree (809), `decomp/reference/delphi7-update1` sources (54), VCL `.res` (3), `decomp/toolchain/c3` modules and fixtures (75), `initialized-globals` `.asm` files in `decomp/recovered/asm` (404), `source-initialized-data`, revision record—exact before/after identities, no path exclusions |
| [inputs-sha256.json](inputs-sha256.json) | All files of the 24 data descriptions, views directory, revision record, Delphi71 manifest, transport v1, and EXE build-chain files wrapped by `build.py` |

`decomp/.gitignore` is pinned (as `decomp/` + `.gitignore`) in frozen `inputs-sha256.json` of `glscene-data-01` and
`object-graph-01/02`, so the audit rejects modifying it (`Modified frozen proof input`). Its November 30 additions
(`!…` un-ignores for Delphi71, `.RES`, and fixtures) do not change tree contents because those files are already tracked.
Before checkpoint, the file is restored to its `938a58bf` contents; new files at those paths are staged with `git add -f`.

## Commands

```powershell
git checkout 938a58bfd5d4586a80ce9d219dbb7696216e007c -- decomp/.gitignore
git add decomp/.gitignore decomp/experiments/run-20261130-publication-13
git commit -m "Publication route 13: full checkpoint of rounds 247-326, source revisions and the 2026-11-30 data families"
python decomp/experiments/run-20261130-publication-13/test_route.py
python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261130-publication-13/runner.py --gates-only --fix-markers
python tools/d7_lifter/route_precheck.py decomp/experiments/run-20261130-publication-13
python tools/recovery.py claim --actor FG --task "combined checkpoint route 13" --resource main-publication-window
python decomp/experiments/run-20261130-publication-13/runner.py validate --claim UUID --cache .local/cache310
```

Publication (`python tools/recovery.py publish --claim UUID`) is not part of this route.

The coverage map runs as a separate timed step after `validate`: `map.py` builds inventory v2 in
`.local/coverage30p13/physical` (`--reuse-inventory` reuses the one left in the main tree by `route_precheck`/`check_data.py`;
`build.py` fails on any input change), then runs `map-speed-2` and writes `.local/coverage30p13/map-receipt.json`
(step timings, diffs against HEAD); `--copy` copies the four artifacts to `decomp/experiments/semantic-coverage-map/index.html`,
`…/preview.svg`, `docs/recovery-progress-history/daily.csv`, and `…/progress.svg` for committing.

```powershell
Measure-Command { python decomp/experiments/run-20261130-publication-13/map.py --copy }
```

Preparation on `05ee1b7d2` (December 1, 2026, 00:31): `route_precheck` passed in 17 min 51 s (input audit ≈5 min,
inventory v2 and 24 data layers ≈11.5 min, catalog and ledger ≈1 min), numerator 5,566,783; `map.py --reuse-inventory`
took 200 s with a warm snapshot cache (cold HEAD snapshot ≈5 min), census: revision = HEAD, source 5,566,783, ledger
`c45c266d…` / view `b9b93ca0…`; history rows for November 28, 29 (5,446,285), and 30 (5,566,783 = 99.031087047%).
Delphi 7.1 rounds via transport v2 took 14 s (247) and 27 s (260, 82 bodies); v1 on the same round fails with
`Unauthenticated DCC path transport`.

The routes 10–12 map does not build on this tree; `map.py` runs `map-speed-2` unchanged with the same views as inventory
v2: the ledger is read as an `index-merge-v1` view (`index_merge.py`) bound to the ledger file for both inventory
staleness checks and daily-history reconciliation; the current-day snapshot in `collect.py` is computed by frozen
adapters with `views.json` ([history_inventory.py](history_inventory.py)); the `anonymous-dynarray-typeinfo` adapter
reads `project.json` (not in Git) through the reader, which answers a snapshot with materialization of its own shards.
The November 29 daily row uses snapshot `988c8f45`, where `vmt-method-slots-9/10` pins held CRLF hashes of committed LF
files (frozen adapter fails even without a wrapper); `938a58bf` fixed solely those pins, and `PIN_CORRECTIONS` supplies
them after validation (descendant commit, same keys, new values match committed bytes). Source edits and in-game behavior
remain pending; a byte-exact EXE does not substitute for them.

## Amendment December 1, 2026: DownMessage

The first full validation reached the EXE build and stopped in `setdown_data.load_template`: `"DownMessage overlaps a
generated interval"`. Family `compiled-data-values-20261130` claimed 8 bytes of `ComCtrls.DownMessage` (`008F39F0`),
even though the build already emits them from layer `vcl-setdown`. The family was fixed to exclude build-route bytes:
row `008f39bc.asm` shrank from 60 to 52 bytes, total 1,378 bytes. The numerator became 5,566,775. The precheck numbers
above (5,566,783) refer to the initial revision.

## Amendment December 1, 2026: EXE Build with Delphi 7.1 Layers

This is the first full image containing Delphi 7.1 layers (29 layers from rounds 247–325). The EXE step invoked
`checkpoint-speed-3-20261127/build_speed.py`, whose chain (iteration 149, `baseline.py`) hardcoded `canonical-cache95`
through DCC transport v1, which accepts only `pascal.compiler_sha256` (Delphi 7.0) and rejected the first Delphi 7.1
layer (`Unauthenticated DCC path transport`). Now the EXE step invokes [build.py](build.py): the same modules from the
same files, each via its own `main()`, pinned in [inputs-sha256.json](inputs-sha256.json) (`build_speed`,
`profile_baseline`, and `baseline` of iteration 149, transport v1, `validation-manifest-121` baseline, and
`validation-baseline-95`); only one name is reassigned: iteration 149's `TRANSPORT` →
[compiler_paths_v2.py](compiler_paths_v2.py). Dispatcher `run_path` accepts only the next file in the chain.
Transport v2 permits exactly two compilers (the manifest's Delphi 7.0 and `bin/DCC32.EXE` of the pinned Delphi71
manifest) and preserves the v1 special case for `validation-manifest-121/baseline.py`: the cache context (implementation
inventory) includes both transport files (v1 and v2), authenticating the cache for the exact input set. Cache keys,
task eligibility, per-layer compilers (each checked against its `compiler_sha256`), installers, replay, byte-for-byte
image comparison, and `canonical-cache95` receipt remain unchanged; post-EXE runner checks are untouched.

Direct run of `build.py --cache .local/cache310 --workers 1` from the main tree on `83d9843f0` (December 1, 2026,
`project.json` matches HEAD shard materialization): 549 s, 5,768,048-byte image byte-identical to
`decomp/game/cossacks.exe`, SHA-256 `1a88936e…`, `canonical-cache95` receipt with matching nonce and
`whole_file_byte_exact`; compiles: 664 misses / 541 hits / 7 fresh; NASM builds: 1,125 misses. Delphi 7.1 layers
passed transport v2 (`toolchain: delphi71` in `.local/compiler-paths.jsonl`), with both transport files in cache context.
