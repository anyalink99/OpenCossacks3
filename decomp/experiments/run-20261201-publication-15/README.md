# FG Fifteenth Publication Route — December 1, 2026 (Combined Checkpoint)

Delivers to `origin` the coverage map at 5,582,041 / 5,621,248 bytes (99.302521433%) on top of `2f6a2c770`
(publication 14, `origin/main`). There are no new rounds, source revisions, or data layers in this transition: only
[history inventory v5](../source-revision-views-20261202/history_inventory.py) for map snapshots, map outputs, and
documentation. Like routes 13–14, this route runs one full checkpoint and **stops before publication**.

## Why v5 Instead of Editing v4

Route 14 pinned the entire `source-revision-views-20261201/` directory in `inputs-sha256.json`, including
`history_inventory.py` (v4), and `combined-53-20261124/checkpoint.py audit` holds every published pin frozen.
Fixing map snapshots (snapshot `7c678b3d6` appended record v1 and views v1 in place before they were restored in
`ac21f8655`, and v4 fed it the working tree's restored v1 views which did not match its record) had been done by editing
v4 and route 14's pin, which would fail audit (`Modified frozen proof input`). Both files were therefore restored
byte-for-byte to `2f6a2c770`, and the fix lives in the new v5 file: route 13's `history_inventory.py` and inventory v4
are SHA-256 pinned inside it and run unchanged, while a snapshot with in-place extended v1 views receives its own v1
views after verifying `"pinned v1 views + v2 views prefix"` and `"v1 record + v2 record prefix"`. Only `map.py` (a
separate post-checkpoint step) loads v5, so route 15 **does not pin** it: future map fixes will not require v6.

## Route Files

| File | Purpose |
| --- | --- |
| [prepare.py](prepare.py) | Route 14 `prepare.py` with `BASE` `2f6a2c770`, inventory at `.local/coverage30p15/physical`, and two added pins (route 14 `build.py` and `cache_inputs.py`); same rules, empty round/layer lists accepted as-is, nothing relaxed |
| [runner.py](runner.py) | Route 14 `runner.py` with `BASE`, `OUTPUT` `.local/coverage30p15`, and this route's `build.py`; same steps (audit, 0 fresh proofs, `check_data`, catalog, EXE, image compare, ledger) |
| [build.py](build.py) | Verifies pins of route 14's `build.py` and `cache_inputs.py` and invokes route 14's `build.py` unchanged: identical cache context to verified route 14 |
| [check_data.py](check_data.py) | Route 14 `check_data` with inventory `.local/coverage30p15/physical`; with zero data layers it recomputes inventory v4 against `source_bytes` and verifies the revision record |
| [map.py](map.py) | Route 14 `map.py` with `OUTPUT` `.local/coverage30p15`, `--accepted-base` `2f6a2c770`, and history inventory v5 |
| [test_route.py](test_route.py) | Tests `prepare.py` rules on route 14 transition (`bd75a9cf9` → `2f6a2c770`: `reviewed-inputs`, data layers, `layer_checks`, rounds, revisions), empty route 15 transition, route files = `prepare.py` output, tree audit, route 14 `cache_inputs.py`, `revise()`, build/data/map entry points, and byte-exact restoration of the two files |

`inputs-sha256.json` excludes route 14's `UNPINNED` files (revision records and views, `probe.py`, `rules_wave.py`) and
v5; everything else in it is already frozen by route 13–14 pins except route 14's `build.py` and `cache_inputs.py` which
this route executes.

## Commands for Lead (on Final HEAD)

Python is `C:/cossacks-deep/.local/recovery310/Scripts/python.exe` (absolute path). Run steps sequentially with no
parallel tasks in the main tree (`check_data` temporarily swaps `decomp/recovered/project.json`).

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
$r = 'decomp/experiments/run-20261201-publication-15'
# gates
& $py "$r/prepare.py" --check
& $py "$r/test_route.py"
& $py tools/checkpoint_prepare.py --runner "$r/runner.py" --gates-only --fix-markers
& $py decomp/experiments/combined-53-20261124/checkpoint.py audit --stage run-20261201-publication-15 --previous 2f6a2c770d19b5d54c837480b8cc9899083ccac5 --head HEAD
# publication window and validate
& $py tools/recovery.py claim --actor FG --task "combined checkpoint route 15" --resource main-publication-window
& $py "$r/runner.py" validate --claim UUID --cache .local/cache310
```

The map is built separately: `& $py "$r/map.py" --copy` (fresh inventory v4) or `--reuse-inventory`. Publication
(`tools/recovery.py publish --claim UUID`) is not part of this route. Source edits and in-game behavior are not tested
by this route; a byte-exact EXE does not substitute for them.
