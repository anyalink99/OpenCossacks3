# FG Seventeenth Publication Route — December 5, 2026 (Combined Checkpoint of Waves 12 and 13)

Waves 12 and 13 on top of `e74791b47` (`origin/main`: published route 16, `01cf06bab`, plus README update by
`anyalink99`): template rounds 349–356, zero-credit source revisions (anonymous `TypeInfo`, `XTerrainData`,
`OSW`/`GLScene`, `OSWSound`, etc.), `System` interfaced-object layers, `SynEdit` `LoadNewStyle` (`delphi71-xpvm`
profile), `TNT` and `GLScene` `clr*`, absorbing rounds 353–355 (source absorption v1), DCU slot retirement in round 350,
and wave 12–13 data batches (exact lists and counts in [batch.json](batch.json)). The route runs one full checkpoint
(`runner.py validate`); publication is a separate `tools/recovery.py publish` command.

Route 16 rejects a different remote base (`"Upstream changed"`), and its files are published and frozen, so this is a
new route with `BASE` `e74791b47`. Files are route 16's with this route's constants and the tools added in waves 12–13;
no check from route 16 is removed or relaxed.

## Differences from Route 16

| File | Difference |
| --- | --- |
| [prepare.py](prepare.py) | `BASE` `e74791b47`, inventory `.local/coverage30p17/physical`; numerator from guarded inventory v7 (`source-inventory-v7-20261205`); layers with `source_absorption` listed in `source_absorptions` (route 16 knew none), `source_extension` still rejected; pins extended with versioned code executed by route steps that is not later edited (inventory directories v5/v5-absorption/v6/v7, record v3–v7, source revision v3, source absorption v1); `absorption-views.json` grows with each absorption and stays unpinned (like `views.json`) |
| [runner.py](runner.py) | `revise()` follows `tools/recovery_preflight.py` order: first source absorption v1—each absorbed ledger entry is verified by `absorbed_entry` (as in preflight) and absorbed rows are removed from earlier base layers; then source revision v3 (fully retired layers, `Q-ANONI3`) via `revised_entry`. The historical chain (`epoch62` append-only contract) compares accepted entries of both revised and absorbed VAs. Revision chains and records go through record v7 |
| [check_data.py](check_data.py) | Sequence v2 (inventory → numerator; record and views; data-layer checks newest-to-oldest on each layer's own manifest view; peeling chunk rows; byte-exact restoration of `project.json`) over inventory v7; each layer's manifest view matches what inventory v7's `Views` object gives the corresponding experiment adapter: first undo absorptions from `absorption-views.json` group, then revisions from `views.json` group (v6/v7 README: `"Pending: data checks … counterparts"`—these are they) |
| [build.py](build.py), [cache_inputs.py](cache_inputs.py) | Route 16's wired to this route's files; installer-head replay modules derived from `HEAD`: now 7 (new `d7_except_pop_leave.py`—`Q-SYNPROF-1`, `d7_rtl_except_handler_v2.py`—`Q-EXECC-2`) |
| [compiler_paths_v3.py](compiler_paths_v3.py) | DCC transport v3: runs route 13 transport v2 unchanged from pinned bytes; adds a third compiler to its two—`bin/DCC32.EXE` of pinned manifest `decomp/recovered/tools/Delphi71-xpvm` (`delphi71-xpvm` profile, `Q-SYNORD4-1 = A`), verified by SHA-256; v2 rejected the `SynEdit` xpvm layer and build (`"Unauthenticated DCC path transport"`). Coordinator decision `Q-PUB-1` (extension of approved rule; every compiler path is SHA-256 pinned) |
| `runner.py`: `owned_temp()` | Fresh proofs run with `TMP`/`TEMP` inside `.local/route17-tmp` within the checkout: transport permits compilation only inside the owned checkout, while two transition verifiers (`delphi-system-interfaced-object`, `glscene-bitmap-wincolors`) compile in the temp directory; only temp-file location changes (`Q-PUB-1`) |
| `runner.py`: catalog | Catalog step uses generator v3 (`native-index-integration-20261203`, `Q-DATA8-1`), running v2 from pinned bytes and permitting label updates from recorded revisions; v2 fails on this transition |
| [test_route.py](test_route.py) | Route 16 tests adapted to this route (+ `prepare` rules on route 16 transition, absorption tests in `revise()` including negative cases, data views on `HEAD`) |

Coverage map is outside the route (as in route 16): separate post-publication step.

## Commands (on Final HEAD, After Integrator)

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
$r = 'decomp/experiments/run-20261205-publication-17'
& $py "$r/prepare.py" --source-bytes N        # N = integrator's latest inventory numerator; check_data verifies
& $py "$r/prepare.py" --check
& $py "$r/test_route.py"
& $py tools/checkpoint_prepare.py --runner "$r/runner.py" --gates-only --fix-markers
& $py decomp/experiments/combined-53-20261124/checkpoint.py audit --stage run-20261205-publication-17 --previous e74791b47cda63e9525368b58d03da4f0f3a72fd --head HEAD
# route_precheck invokes catalog generator v2, which fails on this transition; run its steps manually:
& $py tools/project_manifest.py materialize
& $py tools/d7_lifter/audit_inputs.py
& $py decomp/experiments/native-index-integration-20261203/generate.py --check
& $py tools/recovery.py ledger --check
& $py "$r/build.py" --cache .local/cache310 --workers 1 --nonce ([guid]::NewGuid().ToString('N'))
& $py tools/recovery.py claim --actor INTEGRATOR --task "combined checkpoint route 17" --resource main-publication-window
& $py "$r/runner.py" validate --claim UUID --cache .local/cache310
& $py tools/recovery.py publish --claim UUID
```

No parallel tasks in the main tree: `check_data` temporarily swaps `decomp/recovered/project.json`.

## Trial Runs

December 5–6 trial runs (`PUB`; not a certificate—only `runner.py validate` issues one):

- Clone `C:/Temp/w13-PUB` (LF, `core.autocrlf=input`) at `b7c4789cb`: 90 fresh verifiers through transport—87 passed;
  `glscene-bitmap-wincolors` and `delphi-system-interfaced-object` failed due to temp dir outside checkout
  (→ `owned_temp()`), `synedit xpvm` due to transport v2 (→ v3). Inventory v7 = 5,615,231 = batch; data checks v8:
  127/127 rc 0, layer peeling matched, `project.json` restored byte-for-byte (2,484 s).
- With v3 and `owned_temp()`, both verifiers (`delphi-system-interfaced-object`, `synedit xpvm`) passed transport but
  failed `"Different frozen … inputs"`: their frozen pins hold CRLF bytes of three maps
  (`fast-script-98ad/98af/98ag/native-idr-evidence.map`) from a Windows working tree, while Git and the validator's clean
  checkout are LF. Coordinator decision `Q-PUB-2` (modeled on `zlib-104/verify_checkpoint.py`): `verify_checkpoint.py` in
  each of the two experiments runs unchanged `verify.py` on CRLF form after verifying LF bytes and pin; both rc 0.
  Reassigning the verifier changes the SHA of `recovery/accepted.json`, so the catalog overlay was regenerated.
- Detached worktree `.local/wave13/PUB/wt` (validator layout) at `3356aaa67` + route: direct build via `cache310`—
  `whole_file_byte_exact: true`, SHA-256 `1a88936e…`, 5,768,048 bytes, 464 s; new `OSWSound` verifier, inventory v7
  (5,615,497), and four new data batches—rc 0; `prepare --check`, `test_route` (56), gates, `combined-53` audit,
  `audit_inputs` (491 layers), catalog v3, and `ledger --check`—all pass.

Source edits and in-game behavior are not tested by this route; a byte-exact EXE does not substitute for them.
