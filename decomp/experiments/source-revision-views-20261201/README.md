# Revision Record and Views v2 (December 1, 2026)

Publication route 13 pinned the source-revision record `decomp/recovered/source-revisions.json` (v1, 7 revisions) and
views [source-revision-views-20261130/views.json](../source-revision-views-20261130/views.json) (v1, 3 groups) in its
`inputs-sha256.json`, and `combined-53-20261124/checkpoint.py audit` keeps every historical pin frozen. Appending
revisions `XTerrainDataLite`, `OSWZipFile`, and `RealUnits` to those files halted route 14's audit
(`Modified frozen proof input: decomp/experiments/run-20261130-publication-13/inputs-sha256.json`). Weakening the audit
is disallowed, so we version them just like v2 profiles on pinned v1: both v1 files are restored byte-for-byte
(`bd75a9cf9`) and continuations live in new files.

| File | Purpose |
| --- | --- |
| `decomp/recovered/source-revisions-2.json` | Record v2: revisions 8–10 in v1 row format; `continues` names record v1, its SHA-256, and revision count (7) |
| [tools/recovery_source_revision_history_v2.py](../../../tools/recovery_source_revision_history_v2.py) | `load_record`: reads both records via caller's reader, checks v1 against pinned SHA-256, validates merged list via v1 `load_record`; remaining functions reuse v1 unchanged; CLI `build`, `check`, `history` |
| [tools/test_recovery_source_revision_history_v2.py](../../../tools/test_recovery_source_revision_history_v2.py) | Merging and failure controls (modified v1, foreign continuation, empty v2, revision duplicated in both files) |
| [views.json](views.json) | Views v2: group 4 (21 adapters after `SteamAPP` revision); `continues` pins views v1; `recorded_revisions` counts the combined record (10) |
| [inventory.py](inventory.py) | Inventory v4: inventory v3 ([index-split-views-20261201](../index-split-views-20261201/inventory.py), SHA-pinned, unchanged) with two substitutions—`history` = v2 module, `Views` = v3 `Views` over combined views; `load()` = v2 `load()` reading both view files and both records via the inventory reader (all four enter `input_sha256`) |
| [check_data.py](check_data.py) | Data checks v4: `check_data` v3 (SHA-pinned) with `HERE` = this directory and `history` = v2 module |
| [history_inventory.py](history_inventory.py) | Snapshot inventory for `collect.py` under route 14 `map.py`: snapshots with record v2 use v4 views and record; snapshots without it invoke route 13 `history_inventory.py` (SHA-pinned) unchanged |

Merging the records equals the `HEAD` `7c678b3d6` record (10 revisions) as an object, and merging views equals its views
(groups and `recorded_revisions`), leaving the inventory numerator unchanged (5,582,041 at `7c678b3d6`). Subsequent
revisions append to `source-revisions-2.json` (`python tools/recovery_source_revision_history_v2.py build`, then `check`)
and, when a new group is needed, to `views.json` in this directory; v1 files are never modified. Route 14 keeps these
files unpinned (`UNPINNED` in `prepare.py`) so future revisions do not repeat the blocker; v1 files stay pinned by route
13 and by SHA-256 in v2 readers.

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
& $py tools/recovery_source_revision_history_v2.py check
& $py -m unittest tools/test_recovery_source_revision_history_v2.py
& $py decomp/experiments/source-revision-views-20261201/inventory.py --output .local/source-revision-views-2/physical
```
