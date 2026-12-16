# FG Fourteenth Publication Route — December 1, 2026 (Combined Checkpoint)

Rounds, wave 8 data descriptions (`FRAG`, `DATAR`, `META`), and tooling commits (rules wave 4, `RULES4`) on top of
`bd75a9cf9` (publication 13, `origin/main`), including coverage-map commit `88a49837a`. Like route 13, this route runs
one full checkpoint and **stops before publication**.

Local `main` keeps advancing until preparation finishes, so [batch.json](batch.json),
[reviewed-inputs.json](reviewed-inputs.json), and [inputs-sha256.json](inputs-sha256.json) are not hand-authored:
[prepare.py](prepare.py) derives them from Git objects at `HEAD` and `BASE` (not the working tree) and prints every
derived list for inspection. Before checkpoint, the lead runs it on the final `HEAD` (commands below). Numbers in this
README reflect a trial run and are replaced by `prepare.py` output.

## What prepare.py Derives

| Field / file | Rule |
| --- | --- |
| `rounds`, `fresh_verifiers` | Experiments and their verifiers added to `recovery/accepted.json` after `BASE`, in ledger order |
| `source_revisions`, `dcu_retirements` | New Pascal layers with `source_revision` / `dcu_retirement`; any `source_extension` layer is rejected (source extension v1 / `RULES4` is not applied by this route and its round `r1` is not installed) |
| `data_overlays` | Adapters added to `storage_adapters()` in `native-index-audit-20261116/physical/inventory.py` after `BASE`, in installation order (newest at top of file); any new directory containing `physical.py` that is neither registered nor a ledger experiment is rejected |
| `layer_checks` | Route 13 convention: `replay.py` / `compile_literals.py` first if present; `verify.py INV` if the verifier takes the inventory positionally; otherwise `verify.py` and, if bare `--inventory` is accepted, also `verify.py --inventory INV`. Exceptions go in `OVERRIDES` (currently empty) |
| `ledger_at_freeze` | New families whose frozen `proof.json` counts ledger readers (`readers_in_ledger`), like `initialized-globals-20261130` in route 13 |
| `source_bytes` | Numerator of inventory v4 (inventory v3—inventory v2 with `index-split-v1` ledger view, below—over combined revision record and views v1 + v2) in `.local/coverage30p14/physical`, fresh for the current tree (`--run-inventory` builds it; `--source-bytes N` records the number as given, later checked by `check_data` and `route_precheck`) |
| `reviewed-inputs.json` | Every `BASE` file modified at `HEAD` and every new file in an existing historical directory or outside `decomp/experiments` and `decomp/recovered` (`allowed_addition` of `validation-policy-80`), excluding outputs handled directly by the audit chain (ledger, manifest shards, catalog overlay, map, docs) and this route directory; rows are exact Git identities (`before` = `BASE` blob or `null`, `after` = `HEAD` blob); deleted files are rejected |
| `inputs-sha256.json` | SHA-256 of `HEAD` blobs: all files of new data families, revision-view code (v2 and v4) and `index-split`, Delphi71 manifest, transport v1, reused route 13 modules, and EXE build chain; excludes `UNPINNED`—revision record and view files (extended by each subsequent revision) and `tools/d7_lifter/probe.py`, `rules_wave.py` (updated by each rule wave), since a published pin freezes for all future audits. Their transitions remain in `reviewed-inputs`; v1 files remain route 13 pins and SHA-256 checks in v2 readers |

`prepare.py` then runs the tree portion of the audit (`audit_trees`: `reviewed-inputs` rows, historical tree comparison,
frozen pins, route pins against `HEAD`; takes seconds, no manifests). `--check` regenerates everything (`source_bytes`
from existing `batch.json`) and fails on any mismatch with committed files.

Rules were validated against route 13's own transition (`938a58bf` → `bd75a9cf9`): `reviewed-inputs.json` (1,365 rows),
`data_overlays` (24), `layer_checks` for all 24 families, `rounds`/`fresh_verifiers` (81), and `dcu_retirements`
match route 13's files ([test_route.py](test_route.py), `Route13RuleTests`).

## Route Files

| File | Purpose |
| --- | --- |
| [runner.py](runner.py) | Route 13 steps unchanged: audit, fresh round proofs via transport v2, data checks, catalog, EXE, image compare, ledger; route 13 `revise()`; rejects `source_extension` layers |
| [build.py](build.py) | Route 13 [build.py](../run-20261130-publication-13/build.py) unchanged (chain `checkpoint-speed-3` → iteration 149 → `validation-manifest-121` → `canonical-cache95`); verifies chain files against this route's `inputs-sha256.json`, with iteration 149's `TRANSPORT` set to [cache_inputs.py](cache_inputs.py) (below) |
| [cache_inputs.py](cache_inputs.py) | Appends the two `RULES4` replay modules (pinned here) and itself to iteration 149's `added_inputs`, then executes route 13 transport v2 unchanged |
| [check_data.py](check_data.py) | Route 13 `check_data` using this route's `batch.json`, inventory `.local/coverage30p14/physical`, `C3_MIXED_RUNNER` = route 13 `mixed_runner.py`, and data check v4 ([source-revision-views-20261201/check_data.py](../source-revision-views-20261201/check_data.py): v3 on inventory v4 and revision records v1 + v2) |
| [map.py](map.py) | Route 13 `map.py` with `OUTPUT` `.local/coverage30p14`, `--accepted-base` `bd75a9cf9`, [history_inventory.py v4](../source-revision-views-20261201/history_inventory.py) (route 13 `history_inventory.py` for snapshots without v2 record), inventory v4, and inventory v3 ledger view (`index_split.py`) |
| [prepare.py](prepare.py) | Generates the three route files from `HEAD` (above) |
| [test_route.py](test_route.py) | Tests `prepare.py` rules on route 13, route files = `prepare.py` output on `HEAD`, tree audit, `cache_inputs.py`, `revise()`, build/data/map entry points |

Route 13 modules (`compiler_paths_v2.py`, `mixed_runner.py`, `history_inventory.py`, `build.py`) are imported from its
directory without copying and pinned in `inputs-sha256.json`.

## RULES4 Inputs in Build Cache Context (Lead Decision, December 1)

Route 13's `inputs-sha256.json` pins not only the 24 frozen data descriptions but also six files of its EXE build chain,
including `recovery-iteration-149-20261127/baseline.py`, and the audit (`combined-53-20261124/checkpoint.py audit`) holds
every historical `inputs-sha256.json` frozen. Commit `RULES4` (`bd4868096`) appended two replay modules
(`d7_basm_dead_end_ret.py`, `d7_basm_indirect_dead_end_ret.py`) to `added_inputs` in that file, which would fail audit:
`Modified frozen proof input: decomp/experiments/run-20261130-publication-13/inputs-sha256.json`. Per lead decision,
historical pins are not touched: the `baseline.py` edit is reverted to `bd75a9cf9` bytes (pinned by route 13), while
[cache_inputs.py](cache_inputs.py)—iteration 149's `TRANSPORT` hook assigned by `build.py`—adds the same two inputs.
When called, `backend.inputs.implementation` is the `implementation(root)` closure from iteration 149's `main()`;
`cache_inputs.py` verifies its exact identity (name and source file), checks that neither entry is present yet and that
both modules match this route's pins, inserts them plus itself into `added_inputs`, and runs route 13 transport v2
unchanged. Cache context and task eligibility (`LeafStore.eligible` excludes `added_inputs` from producer inventory)
therefore match the `RULES4` edit plus `cache_inputs.py`. `prepare.py` refuses while any chain file differs from `BASE`.

## Ledger View index-split-v1 in Inventory (December 1)

`RULES4` rounds using `index-split-v1` (`splits` in `selection.json`: a row owns index-entry chunks lying wholly inside
it, while the partner owns the rest) stopped inventory v2 under the `index-merge-v1` ledger view:
`00405B18 overlaps index entries outside index-merge-v1: 00405B84`. Therefore this route uses inventory v3
([index-split-views-20261201](../index-split-views-20261201/README.md)): inventory v2 and its adapter views unchanged
(SHA-256 pinned), with ledger view `index_split.py` (exact `index-merge-v1` plus `index-split-v1` per
`decomp/toolchain/c3/d7_index_split.py`, pinned there and in `FIXED_PINS`). On ledgers without split rows, the view is
byte-identical to v1. Inventory v3 is called by `check_data.py` (via `check_data` v3), `prepare.py --run-inventory`,
numerator freshness (`fresh_numerator` requires a v3 report), and `map.py` (view for `git show HEAD:recovery/accepted.json`
and report `index-split-views.json`).

## Checks

Same steps as route 13, none removed: manifest/ledger/input transition audit, fresh proof of each new round, each new
data layer on its own manifest view, catalog, full EXE via canonical cache compared against the reference binary
(5,768,048 bytes, SHA-256 `1a88936e…`), and `ledger --check`.

## Commands for Lead (on Final HEAD, After Integrator)

Precondition: `main` has committed the revert of `recovery-iteration-149-20261127/baseline.py` to `bd75a9cf9` and the
`RULES4` fixtures (otherwise `prepare.py` fails with `"differs from BASE (route 13 pinned it)"`).

Python is `C:/cossacks-deep/.local/recovery310/Scripts/python.exe` (absolute path; `$py` below). Run steps sequentially
with no parallel tasks in the main tree (`check_data` temporarily swaps `decomp/recovered/project.json`).

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
$r = 'decomp/experiments/run-20261201-publication-14'
# 1. generate route files (clean tree; inventory v3 ≈3 min)
& $py "$r/prepare.py" --run-inventory
git add $r
git commit -m "Publication route 14: full checkpoint route (rounds, wave 8 data families, rules wave 4)"
# 2. gates
& $py "$r/prepare.py" --check
& $py "$r/test_route.py"
& $py tools/checkpoint_prepare.py --runner "$r/runner.py" --gates-only --fix-markers
& $py decomp/experiments/combined-53-20261124/checkpoint.py audit --stage run-20261201-publication-14 --previous bd75a9cf9f74dae1e683ec103ff5e5aed9bc63aa --head HEAD
& $py tools/d7_lifter/route_precheck.py $r
# 3. direct EXE build (≈9 min)
& $py "$r/build.py" --cache .local/cache310 --workers 1 --nonce ([guid]::NewGuid().ToString('N'))
# 4. publication window and validate (≈40 min)
& $py tools/recovery.py claim --actor FG --task "combined checkpoint route 14" --resource main-publication-window
& $py "$r/runner.py" validate --claim UUID --cache .local/cache310
# 5. coverage map as a separate timed step
Measure-Command { & $py "$r/map.py" --reuse-inventory --copy }
```

If `HEAD` moves after step 1, `prepare.py --check` and `test_route.py` fail: repeat step 1 and commit.
`--source-bytes N` instead of `--run-inventory` skips building inventory when the numerator is known (integrator's latest
`"Guarded inventory numerator"` after the last install); a wrong value stops `check_data` in `route_precheck`.
Publication (`tools/recovery.py publish --claim UUID`) is not part of this route.

## Trial Run (December 1, 2026, 06:06)

On HEAD `4ad13b908` (rounds 327–329, FRAG 1–6: `linker-alignment-fill-21`, `compiled-literal-pools`,
`linker-alignment-fill-emitted`, `literal-pool-zero-fill-2`, `compiled-body-trailers`, `compiled-body-heads`; integrator
numerator 5,575,540): `prepare.py --source-bytes 5575540` in 4 s—3 rounds, 6 data layers in installation order,
1 `reviewed-inputs` row (`inventory.py`), 84 pins, tree audit passes; full `combined-53-20261124/checkpoint.py audit`
(manifest transition peeling 6 families, ledger, 1,431 historical pin manifests, route pins)—54 s, pass;
`prepare.py --check` and `test_route.py` (31 tests)—pass. Inventory v2, data checks (`route_precheck`), EXE build, and
`validate` were not run because the integrator was actively working in the main tree and `check_data` swaps `project.json`.

On HEAD `bd4868096`–`350b98b2b` (round 330, `RULES4` commit, round 331—first `index-split-v1` round), the initial route
draft passed full audit only by relaxing route 13's `baseline.py` pin; per lead decision, the edit was reverted instead
(above). Testing the updated design in a temporary detached worktree at `49c561c9d` (rounds 327–333, with 331–333 using
`index-split-v1`) with `baseline.py` reverted to `bd75a9cf9` and four `RULES4` fixtures (temporary commit in that
worktree only): `prepare.py`—7 rounds, 6 data layers, 23 `reviewed-inputs` rows (without `baseline.py`, with fixtures),
86 pins; full audit—41 s, pass with zero pin substitution; `test_route.py` (29 tests) and `prepare.py --check`—pass;
`RULES4` tests: `test_d7_*.py` in `c3`—272 OK (36 new), tooling (`test_recovery_source_extension`, `_source_revision`,
`_source_revision_history`, `_preflight`, `_preflight_reuse`, `_dcu_retirement`)—59 OK (16 new). Route files in the
directory were generated for that tree (`source_bytes` 5,576,152 is an estimate, not an inventory).

Four binary `RULES4` fixtures (`decomp/toolchain/c3/fixtures/d7_rules4/delphi7{0,1}/GameProbe.{dll,map}`) were omitted
from commit `bd4868096` (`decomp/.gitignore`: `*.dll`, `*.map`); the integrator adds them (`git add -f`, `.map` with LF
as in `RULES3`), and `prepare.py` includes them in `reviewed-inputs`.

Inventory v3 in a temporary detached worktree at `ddf7f3286` (rounds 327–336, with 331–336 using `index-split-v1`;
`index-split-views-20261201` and route files via temporary commits in that worktree only): inventory v3—`passed`,
numerator 5,577,690 = 5,576,005 + 1,685 (3 min 17 s); `prepare.py` without `--source-bytes` (freshness from v3 report)—
10 rounds, 6 data layers, 92 pins; `prepare.py --check`, `test_route.py` (30 tests), and full route audit (36 s)—pass;
route `check_data.py`—inventory v3 and all 6 FRAG data layers, pass (8 min 55 s; the first run hit one non-reproducible
witness flake in `compiled-body-trailers`, `"Literal not reproduced by the fresh compile: trailer@008a2c57.Initialization"`;
four reruns on the same view—three standalone and a full `check_data`—all passed); ledger-view binding in `map.py`
(`bound_view` and `git show HEAD:recovery/accepted.json`)—pass, map itself was not built.

## Final HEAD 7c678b3d6 (December 1, 08:55): Audit Blocker

`prepare.py --source-bytes 5582041` (integrator inventory v3 numerator): 15 fresh verifiers (rounds 327–338 plus three
revisions `XTerrainDataLite`, `OSWZipFile`, `RealUnits`), 17 data layers, `ledger_at_freeze` = `initialized-globals-3`,
31 `reviewed-inputs` rows, 304 pins; added `NEST` pins (`d7_catch_class.py`, fixture, `probe.py`, `rules_wave.py`) and
`FLAKE` (`compiled-typeinfo-tails-v2-20261201`), applied `route14.patch` `SPLITV` (inventory v3). `checkpoint_prepare
--gates-only`—pass. Manifest/ledger transition (revisions via `revise()`, 17 peels), ledger intervals, and route pins—
pass (separate diagnostic run of those audit steps). **`combined-53` audit fails**:
`Modified frozen proof input: decomp/experiments/run-20261130-publication-13/inputs-sha256.json`—route 13 pinned
`decomp/recovered/source-revisions.json` and `source-revision-views-20261130/views.json`, and the revision procedure
appended revisions 7–9 into them (strict append: `revisions` 7 → 10, `groups` 3 → 4, all other keys unchanged except
`recorded_revisions`). Route 13 has no mechanism for this: both files appeared inside its window (`before = null`), and
its only precedent for a pinned shared file—restoring `decomp/.gitignore`—is impossible here. Requires lead/owner
decision; `prepare.py --check` and `test_route.py` (29 of 30) hit the same refusal.

### Resolution: Revision Record and Views v2 (REVV2, December 1)

Weakening the audit was rejected; following the v2-on-pinned-v1 profile pattern, both files were restored byte-for-byte
to `bd75a9cf9`, and the continuation lives in new files ([source-revision-views-20261201](../source-revision-views-20261201/README.md)):
`decomp/recovered/source-revisions-2.json` (revisions 8–10, `continues` pins record v1) and `views.json` in the same
directory (group 4, `continues` pins views v1). All readers switch to the merged view via new modules
(`tools/recovery_source_revision_history_v2.py`, inventory v4, `check_data` v4, `history_inventory` v4); frozen modules
are untouched. Route `revise()` and `tools/recovery_preflight.py` do not read the records (they compare manifests via
`tools/recovery_source_revision.py`). The merged result equals the record and views at `7c678b3d6`, keeping the same
numerator.

Not yet checked and awaiting final HEAD: catalog and historical ledger transition with `index-split-v1` rounds after
repacking; `DATAR`/`META` families (their `layer_checks` are rule-derived—inspect `prepare.py` output).
Source edits and in-game behavior remain pending; a byte-exact EXE does not substitute for them.
