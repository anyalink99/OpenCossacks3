# Source revision record v3 tool (4 December 2026)

Owner decision Q-ANONF-3 (2026-12-03 23:40): a versioned record v3 tool on the SHA-pinned record v2 tool, so that
rows of C3 layers can be revised; no proof is relaxed.

Record v2's check ([tools/recovery_source_revision_history_v2.py](../../../tools/recovery_source_revision_history_v2.py),
unchanged) requires a retired row's original proof to be `decomp/experiments/<retired layer module>/proof.json` with
the same `module`, and compares the row's MAP symbol with the proof function's `symbol`. C3 layers fail one or both:
save-replay-20-storage, -26-update, -33-collision, -34-lifetime (layer module != experiment directory: their proofs
are `decomp/experiments/save-replay-NN/proof.json`) and save-replay-13 (proof functions name `map_symbol`/`name`
only), so their readers of anonymous TypeInfo (XTopology `.2/.3`, OSWPak `.4`, XWorld `.2`, XPathTypes `.1/.2`,
XDMScript `.8-.15`, ...) could not be revised (wave-11 ANONB, wave-13 ANONF).

| File | What |
| --- | --- |
| [tools/recovery_source_revision_history_v3.py](../../../tools/recovery_source_revision_history_v3.py) | record v3: pins the v2 tool by SHA-256 (v2 pins v1's code); `build`: the original proof is the experiment proof among the row's ledger proof sources in the revision's parent commit (the entry must name the retired layer's label `recovered/project.json:set<n>`) whose `module` is its directory and whose single function at the VA equals the row on all of v1's proof and link fields; record v2's path wins if it qualifies, otherwise exactly one must; the stored record v2 rows must be rebuilt unchanged. `check_record`: v2's check with the recorded path required to be an experiment proof the row's current ledger entry names, the proof's `module` equal to its directory, and the symbol read as `symbol`, else `map_symbol`, else `name`; every other tie is v2's. Record files, `load_record`, views and Git replay are v2's/v1's code. |
| [tools/test_recovery_source_revision_history_v3.py](../../../tools/test_recovery_source_revision_history_v3.py) | 12 tests: same summary as v2 on the tree; v2 pin; symbol order; proof path form; synthetic revisions of save-replay-20-storage and save-replay-13 rows accepted (v2 refuses both); negatives: wrong proof path (proof not named by the ledger, v2's derived path, non-proof file, a ledger-named proof of other rows), wrong digest (recorded and changed file), proof module other than its directory, wrong symbol (row, proof `map_symbol`, proof `symbol` precedence), ledger without the revision layer; build-side location through the ledger (C3 rows, missing layer label, no matching proof) and v2's path for every recorded row. |
| [inventory.py](inventory.py) | guarded physical inventory v5: inventory v4 (SHA-pinned, executed unchanged) with its `history` (and inventory v3's) rebound to record v3; both tools and this file pinned in every inventory's input_sha256; extra report `source-revision-record-v3.json`. |
| [check_data.py](check_data.py) | data checks v5: data checks v4 (SHA-pinned, unchanged) with the v2 sequence's `HERE` = this directory and `history` = record v3. |

The views files (source-revision-views-20261130/views.json, source-revision-views-20261201/views.json) and the record
files (decomp/recovered/source-revisions.json, -2.json) are unchanged and keep their roles: a new revision is
appended to `source-revisions-2.json` by `python tools/recovery_source_revision_history_v3.py build` (then `check`),
and views groups go to source-revision-views-20261201/views.json as before. Once a revision of a C3 layer is recorded,
record v2's check and therefore inventory v4 / data checks v4 refuse the tree: use inventory v5 and data checks v5.

Pending (not done here): the publication route's history inventory for docs/recovery-progress-history (route 15's
source-revision-views-20261202/history_inventory.py binds inventory v4) and the route runner (route 16's runner
imports the v2 tool) need their record v3 counterparts when a C3-layer revision is published; a snapshot without such
a revision is unaffected.

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
& $py tools/test_recovery_source_revision_history_v3.py
& $py tools/recovery_source_revision_history_v3.py check
& $py decomp/experiments/source-revision-record-v3-20261204/inventory.py --output .local/source-revision-record-v3/physical
```
