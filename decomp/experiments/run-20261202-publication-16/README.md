# FG Sixteenth Publication Route — December 2, 2026 (Combined Checkpoint)

Rounds 339+, wave 9 and 10 data families, and wave 10 tooling commits (`TOOLS` `93ef81fe6`:
`d7-case-table-gap-v1`, `d7-rtl-except-handler-v1`, probe cache v27; `TOOLS2` `7fc472a6d`:
`d7-except-compiler-tail-dead-done-v1`, probe cache v28) on top of `60005bf87` (publication 15, `origin/main`). Like
routes 13–15, this route runs one full checkpoint and **stops before publication**.

Local `main` keeps advancing until preparation finishes, so [batch.json](batch.json),
[reviewed-inputs.json](reviewed-inputs.json), and [inputs-sha256.json](inputs-sha256.json) are not hand-authored:
[prepare.py](prepare.py) derives them from Git objects at `HEAD` and `BASE` and prints every derived list for
inspection. Numbers in this README reflect a trial run and are replaced by `prepare.py` output on the final `HEAD`.

## What prepare.py Derives

Route 14 rules (table in [route 14 README](../run-20261201-publication-14/README.md)) without relaxation, with two
refinements:

| Field / file | Difference from route 15 |
| --- | --- |
| `data_overlays` | Adapter registration in `storage_adapters()` permits assignment without a space after `=` (`NAME ='experiment'`), as written by wave 9 generator reruns (`linker-alignment-fill-22/23`, `compiled-literal-pools-2`, `compiled-body-trailers-2`). Form stays the same (literal → `load_storage_adapter(NAME, read)`); experiment literals outside it are still rejected |
| `cache_replays` (output) and `inputs-sha256.json` | Replay modules added to cache context by [cache_inputs.py](cache_inputs.py) are derived from `HEAD` rather than hand-listed: `decomp/toolchain/c3` modules imported by installer head `d7_case_record_copy_install.py` that are not listed in `recovery-iteration-149-20261127/baseline.py`. `prepare.py` prints and pins them; the build adds exactly those head imports outside the tuple and rejects any unpinned module |
| `inputs-sha256.json` | Route 14's `build.py` and `cache_inputs.py` are no longer pinned (route 16 does not run them; route 15 pins already froze them). `UNPINNED` adds the installer head, `tools/d7_lifter/pack.py`, and `installed_profiles.py`, which every rule wave updates |

## Wave 10 Inputs in Build Cache Context

Route 14 added the two `RULES4` replay modules to iteration 149's `added_inputs` via its `cache_inputs.py` (iteration
149's `TRANSPORT` hook) without touching `baseline.py` pinned by route 13. Route 15 pinned and froze route 14's
`cache_inputs.py` and `build.py`, whose `REPLAYS` list covers only `RULES4`. Route 16 therefore has its own
[cache_inputs.py](cache_inputs.py) (v2 modeled on route 14) and [build.py](build.py) (route 14's `build.py` wired to
this route's files: route 13 `build.py` unchanged, `HERE` → this route's pins, `TRANSPORT` → this route's `cache_inputs.py`).

Route 16 `cache_inputs.py`:

- reads the source of the loaded installer head (imported by iteration 149's `main()` before invoking `TRANSPORT`;
  `cache_inputs.py` verifies it comes from `decomp/toolchain/c3` in this tree), parses imports via `ast`, and picks `c3`
  modules not yet in `added_inputs` (iteration 149's tuple). At `4db42f7f6` these are `d7_basm_dead_end_ret.py`,
  `d7_basm_indirect_dead_end_ret.py` (`RULES4`, as in route 14), `d7_rtl_except_handler.py` (`TOOLS`), and
  `d7_except_tail_dead_done.py` (`TOOLS2`)—`KNOWN`, checked by tests;
- appends them with SHA-256 hashes, each matching this route's pin (`prepare.py` derives and pins the same set from
  `HEAD`), plus its own file. An unpinned module (e.g., a later rule wave's replay committed after `prepare.py`) stops
  the build before the first task; it also refuses if the hook is not iteration 149's `implementation` closure, lacks
  the installer head, or already contains the entries. It then invokes route 13 transport v2 unchanged.

The set is not hardcoded in route files because `main` keeps growing until 05:00: the next rule wave enters the cache
context via the same `prepare.py` derivation without editing the route (as `TOOLS2` did), appearing in `cache_replays`
and pins. `PROG` (`d7-program-block-v1`, `d7_program_block.py`, not yet on `main` at 03:55): on a head with its
`delta.patch`, derivation yields 5 modules—the four above plus `d7_program_block.py`—needing no route edit.
`d7_program_block.py` verifies `address_link.py` and `decomp/game-g/cossacks.exe` (DRM-free reference placed by
`recovery.py setup`, including in the validator worktree) by SHA-256. A round with a program carrier (`cossacks.dpr` →
`cossacks.exe`) compiles via the installer's shared `compile_layer` using the layer's `entry_point`/`output_image`; the
route build entry needs nothing extra (full build with two `PROG` layers has not run yet and will be verified by direct
build/`validate` on final `HEAD`).

Cache context and task eligibility (`LeafStore.eligible` excludes `added_inputs` from producer inventory) thus match
having iteration 149 list those modules directly, plus `cache_inputs.py` itself. The head itself
(`d7_case_record_copy_install.py`, whose `_RULES_WAVE` gained `d7-rtl-except-handler-v1` and
`d7-except-compiler-tail-dead-done-v1`) is already in iteration 149's `added_inputs`, so editing it updates context
automatically.

**`d7_case_table_gap.py` is not needed in context.** `d7-case-table-gap-v1` is a round-packaging ownership rule
(`rules_wave.CASEGAP_EDITS`, applied by `pack.py` only to `d7-guarded-two-level-case-v2` rounds). Rows of such rounds
keep `cfg_profile` `d7-guarded-two-level-case-v2`, which the head replays via `d7_case_byte_link_v2.py` (already in
iteration 149's tuple); the head never imports `d7_case_table_gap` and the full-image installer never reads it. The rule
is verified by the round's fresh proof (verifier via transport v2 in `validate`), and `check_frozen` freezes the module
after packing. Test `test_case_table_gap_rule_is_not_a_replay` enforces this.

`d7_rtl_except_handler.py` itself SHA-256 pins the modules it invokes (`d7_basm_label_entry.py`, `d7_basm_seh_bounds.py`,
`d7_tls_link.py`, `address_link.py`); the first three are already in iteration 149's tuple.
`d7_except_tail_dead_done.py` reads and SHA-256 checks three bases on import (`d7_except_emitted_tails.py`,
`d7_except_link_v4.py`, `d7_except_dead_tail_link.py`); all three are already in iteration 149's tuple and need not be
added separately (`test_tools2_bases_are_listed`). `address_link.py` (imported by `RULES4` `d7_basm_dead_end_ret.py`,
`d7_rtl_except_handler.py`, and `d7_program_block.py`, the latter two verifying its SHA-256) is a shared `c3` module,
not a head replay module; route 14 omitted it too, and modifying it would halt those modules on import.

## What the Route Does Not Pin

A published pin stays frozen for all future audits (`Modified frozen proof input`), so this route pins only items that
must stay immutable: the EXE build chain (same bytes as route 13), route 13 modules, Delphi71 manifest, cache-context
replay modules, `d7_index_split.py`, already-frozen `NEST` files and view directories (as in route 15), and all files of
new data families (as in routes 13–14). Excluded from pins:

- revision records and views (v1, v2)—extended by each revision; history inventory v5—loaded only by `map.py`;
- installer head, `probe.py`, `rules_wave.py`, `pack.py`, `installed_profiles.py`—updated by every rule wave;
- `d7_case_table_gap.py`, tests, and `TOOLS`/`TOOLS2` fixtures—not build or route data-check inputs (their transitions
  appear as `reviewed-inputs.json` rows);
- route 14 `build.py` and `cache_inputs.py`.

## Route Files

| File | Purpose |
| --- | --- |
| [prepare.py](prepare.py) | Route 15 `prepare.py` with `BASE` `60005bf87`, inventory `.local/coverage30p16/physical`, derivation of cache replay modules from `HEAD`, and refined adapter-registration syntax (above) |
| [runner.py](runner.py) | Route 15 `runner.py` with `BASE` `60005bf87`, `OUTPUT` `.local/coverage30p16`, and this route's `build.py`; same steps (audit, fresh round proofs via transport v2, `check_data`, catalog, EXE, image compare, ledger), route 14 `revise()` and `source_extension` refusal |
| [build.py](build.py) | Route 13 `build.py` unchanged with this route's pins and this route's `cache_inputs.py` as iteration 149 `TRANSPORT` |
| [cache_inputs.py](cache_inputs.py) | Adds `c3` modules imported by the installer head outside iteration 149's tuple (currently `RULES4`, `TOOLS`, `TOOLS2`), each verified against a route pin, plus itself to `added_inputs`; then invokes route 13 transport v2 |
| [check_data.py](check_data.py) | Route 15 `check_data` with inventory `.local/coverage30p16/physical` and this route's `batch.json` |
| [map.py](map.py) | Route 15 `map.py` with `OUTPUT` `.local/coverage30p16` and `--accepted-base` `60005bf87`; history inventory v5 |
| [test_route.py](test_route.py) | Tests `prepare.py` rules on route 14 and 15 transitions (`reviewed-inputs`, data layers, `layer_checks`, rounds, revisions; replay-module derivation on route 14 tree = its two `RULES4` pins), route files = `prepare.py` output, tree audit, route 13–15 pins byte-identical at `HEAD`, `cache_inputs.py` (head modules covered, refusals: foreign closure, missing head, duplicate entry, unpinned or mismatched SHA-256 module), `revise()`, build/data/map entry points, and non-pinned items |

## Commands for Lead (on Final HEAD, After Integrator)

Python is `C:/cossacks-deep/.local/recovery310/Scripts/python.exe` (absolute path; `$py` below). Run steps sequentially
with no parallel tasks in the main tree (`check_data` temporarily swaps `decomp/recovered/project.json`).

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
$r = 'decomp/experiments/run-20261202-publication-16'
# 1. generate route files (clean tree; inventory v4 ≈3 min); inspect output: rounds, data_overlays,
#    layer_checks, ledger_at_freeze, source_revisions, cache_replays (4 modules; 5 with PROG), reviewed
& $py "$r/prepare.py" --run-inventory
git add $r
git commit -m "Publication route 16: full checkpoint route on 60005bf87 (rounds, wave 9/10 data families, wave 10 tooling)"
# 2. gates
& $py "$r/prepare.py" --check
& $py "$r/test_route.py"
& $py tools/checkpoint_prepare.py --runner "$r/runner.py" --gates-only --fix-markers
& $py decomp/experiments/combined-53-20261124/checkpoint.py audit --stage run-20261202-publication-16 --previous 60005bf87837fa890474f530c565671d2f37607b --head HEAD
& $py tools/d7_lifter/route_precheck.py $r
# 3. direct EXE build (≈9 min)
& $py "$r/build.py" --cache .local/cache310 --workers 1 --nonce ([guid]::NewGuid().ToString('N'))
# 4. publication window and validate
& $py tools/recovery.py claim --actor FG --task "combined checkpoint route 16" --resource main-publication-window
& $py "$r/runner.py" validate --claim UUID --cache .local/cache310
# 5. coverage map as a separate timed step
Measure-Command { & $py "$r/map.py" --reuse-inventory --copy }
```

If `HEAD` moves after step 1, `prepare.py --check` and `test_route.py` fail: repeat step 1 and commit.
`--source-bytes N` instead of `--run-inventory` skips building inventory when the numerator is known (integrator's latest
`"Guarded inventory numerator"` after the last install); a wrong value stops `check_data` in `route_precheck`. Even if
`route_precheck` already ran `check_data` on this `HEAD`, `validate` repeats it inside its own worktree. Publication
(`tools/recovery.py publish --claim UUID`) is not part of this route.

The `checkpoint_prepare` gate requires ≥ 20 GB free disk space (at 03:40 only 15–17 GB was free); otherwise it exits
with a single line `only N GB free`, while all other gates pass at `4db42f7f6`.

### Direct Build Before Committing the Route (for Integrator)

`build.py` can run from an uncommitted route directory: it does not inspect Git and reads only its own files
(`inputs-sha256.json` for chain and replay-module pins, plus `cache_inputs.py`). Precondition: `prepare.py` ran on the
same `HEAD` being built (`--source-bytes` does not affect the build)—route 13 `build.py` checks chain pins and
`cache_inputs.py` checks replay pins. If a new replay module is committed or a pinned one changes after `prepare.py`, the
build halts before the first task (`"Replay input differs from the route pin"`) instead of building without it; re-run
`prepare.py`. Because `cache_inputs.py`'s cache-context entry is its file SHA-256, committing the identical file later
keeps the exact same context.

If the build fails in the installer with `No unique or proof-bound MAP code entry for SynEdit…` (layer `synedit79`), that
is a non-deterministic fresh-compile layout in the `SynEdit` carrier (`FLAKE`), not a route bug: retry the same command
with a new nonce (at `4db42f7f6`, attempt 1 hit this and the retry passed).

If the build fails after 30 s with `TimeoutError: Cache entry remains locked`, inspect
`.local/cache310/entries/workspace/canonical-edit.lock`: with no active build running, it is left over from an aborted
process (this occurred after machine shutdown at 02:20 from a 02:10:15 lock of a trial build; removed at 03:43 once no
process held `cache310`). Because `workspace.prepare()` re-prepares `workspaces/edit` and verifies the copy against
source, an interrupted run does not corrupt it.

## Trial Run (December 2, 2026, 01:39–04:09, Temporary Detached Worktree)

All runs took place in temporary worktree `.local/wave10/ROUTE16/wt` (validator layout: clean checkout, exact IDR map
blob, `recovery.py setup --skip-venv`); the integrator's main tree was untouched and route files were committed only as
temporary commits there. The machine powered off 02:20–03:35; the trial build running at 02:20 was interrupted and
repeated.

1. `61a20fd4b` + `TOOLS` `delta.patch` (temporary commit; same content landed in `93ef81fe6`): `prepare.py --run-inventory`—
   inventory v4 `passed`, numerator 5,583,695 (= integrator numerator), 7 min 28 s under load.
2. `3618f7343` (rounds 339 `d7-guarded-two-level-case-v2` + `d7-case-table-gap-v1`, 340 `d7-rtl-except-handler-v1`;
   10 wave 9–10 data layers), `--source-bytes 5585532`: `prepare.py --check`, `test_route.py`, full `combined-53` audit
   (34 s)—pass; **route `check_data.py`—9 min 15 s, pass**: inventory v4 = 5,585,532 and all 10 data layers on their own
   views (`initialized-globals-4` with freeze-time ledger).
3. **`4db42f7f6`** (rounds 339–345, including 340 RTL and 345 `d7-except-compiler-tail-dead-done-v1`; `TOOLS` and `TOOLS2`
   on `main`), `--source-bytes 5588862` (estimate: 5,585,532 + rounds 341–345): 7 rounds, 7 fresh verifiers, 10 data
   layers, 25 `reviewed-inputs` rows, 168 pins, `cache_replays` = 4 modules (`RULES4` ×2, `d7_rtl_except_handler.py`,
   `d7_except_tail_dead_done.py`); `prepare.py --check`, `test_route.py` (39 tests), audit (43 s)—pass;
   `checkpoint_prepare --gates-only --fix-markers`—all gates pass except free space (15.4 GB < 20 GB; with
   `--min-free-gb 10`—`gates passed`).
   **Direct build via route `build.py`** (`--cache C:/cossacks-deep/.local/cache310 --workers 1`): attempt 1 (03:44)—
   6 min 19 s, installer failure `No unique or proof-bound MAP code entry for
   SynEditMiscClasses.TSynMethodChain.DoHandleException` in legacy layer `0839-pascal-synedit79` (the `SynEdit` carrier
   always recompiles fresh via `carrier_sources.compile_layer`; known non-deterministic DCC32 7.0 layout for
   `synedit79`, `FLAKE`, ≈16%, unrelated to the route or new replay modules); unchanged retry (03:53)—**10 min 53 s,
   pass**: full 5,768,048-byte EXE byte-identical to `decomp/game/cossacks.exe`, SHA-256 `1a88936e…`, `canonical-cache95`
   receipt with matching nonce (compile: 676 misses, 541 hits, 7 fresh). Stale `canonical-edit.lock` (02:10:15) from the
   aborted build was cleared before attempt 1 (see above).
4. `4db42f7f6` + `PROG` `delta.patch` (`d7-program-block-v1`, not yet on `main`) via temporary commit: without editing
   the route, `cache_replays` = 5 modules (+ `d7_program_block.py`), 169 pins, 31 `reviewed-inputs` rows;
   `prepare.py --check`, `test_route.py` (39), audit—pass.
5. **`f7d46f500`** (`main` at 04:06: + `class-metadata-witness-6` and three source revisions `XStateMachine`, `XTopology`,
   `XStretchBrush`), `--source-bytes 5589135` (estimate): 10 rounds/verifiers (7 + 3 revision layers), `source_revisions` =
   3, 11 data layers, 228 pins, `cache_replays` = 4; `prepare.py --check`, `test_route.py` (39), audit (43 s, manifest
   transition with `revise()` of three revisions)—pass; gates—again only disk space (14.2 GB).

The first `validate` on `820e756a6` (`validation-3e4ef7cc`) failed in `check_data`: `compiled-pool-pointers-20261202/verify.py
--inventory`—"Owner differs in the inventory: 0x8fbd50". `bindings.json` recorded six Indy `resourcestring` import cells
as unowned, whereas later-installed `initialized-globals-6` owns them (`InitializedGlobals6.G<VA>`).
Fix (`76050a934`): re-ran the family's `discover.py` on its own route 16 manifest view with the HEAD inventory (only its
1,472 bytes free), `discover --check`, pins, and in-place reinstall under its claim; only `chunk_005b1012` and its
manifest row changed: nine Indy pool cells at `005B136E` bound as `resstring_cell`, 1,472 → 1,508 bytes. Fresh
inventory: 5,592,221 (+36); `prepare.py --source-bytes 5592221`. `POOLS` verification on its view with this inventory passed.

Not verified here: inventory/`check_data` after `3618f7343` (numerators in steps 3 and 5 are estimates; `check_data` in
`route_precheck` and `validate` checks the true count), build with `PROG` rounds, `route_precheck`, `validate`, and map.

Source edits and in-game behavior are not tested by this route; a byte-exact EXE does not substitute for them.

Wave 11 (2026-12-02, `INTEG4`): route repinned to `94c046638` (`prepare.py --run-inventory`, then `--check` and
`test_route.py`): `source_bytes` 5596182.

Wave 11 (2026-12-02, `INTEG4`): route repinned to `9855706e0` (`prepare.py --run-inventory`, then `--check` and
`test_route.py`): `source_bytes` 5596182.

Wave 11 (2026-12-02, `INTEG4`): route repinned to `47e5ef6de` (`prepare.py --run-inventory`, then `--check` and
`test_route.py`): `source_bytes` 5596182.
