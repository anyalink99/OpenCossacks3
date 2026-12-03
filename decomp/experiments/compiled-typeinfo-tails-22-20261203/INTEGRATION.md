# Integrating the XHeightField revision and compiled-typeinfo-tails-22-20261203

Proposal by ANONC (wave 12), 2026-12-03, for INTEG5. Proved in the scratch clone `C:/Temp/w12-ANONC`, branch
`work/anonc-xheightfield`, on top of `work/anonc-xpattern` (XPattern revision + batch 21, see
[batch 21's INTEGRATION.md](../compiled-typeinfo-tails-21-20261203/INTEGRATION.md)). Logs in `.local/wave12/ANONC/`
(rev-xheightfield.log, record-xheightfield2.log, tails22.log, ctt22-*.log).

Prerequisite: the XPattern revision and batch 21 are installed on main (batch 21 is the adapter of this revision's
views group).

Claims: none held by ANONC for this work (ANONC's freeze claim 75089edf was released after the clone freeze).
INTEG5 takes on main:

| Claim | Covers |
| --- | --- |
| resource `source-revision-XHeightField-<actor>` | the revision freeze (`run --claim ... --maintenance`) |
| ranges of `decomp/experiments/compiled-typeinfo-tails-22-20261203/recovery-targets.json` | 0x8123C8..0x8123EC, 0x812570..0x81265D (7 records) |

Bytes: the revision 0 (no credit; 139 B of round 185 and 194 B of round 96 move into the revision layer), batch 22
+261 B (expected inventory v4 5,596,517 -> 5,596,778 on the clone's base; not measured in the clone, no install there).

Clone commits (in order, after 0423a5553 / a7a4d40cf of batch 21's branch):

| Commit | Step |
| --- | --- |
| 1be60043f, f5a62ada5, ef3d4d25a | revision sources + READMEs (new files only: `decomp/experiments/game-template-bodies-XHeightField-20261203/`, `decomp/recovered/pascal-game-template-bodies-XHeightField-20261203/`) |
| d5c2c9c1f | revision frozen (`verify.py --freeze`: 2 functions / 333 B; rounds 185 and 96 keep their other rows) |
| ee9565373 | record v2 (29 revisions joined) |
| b15dfa118 | views v2: recorded_revisions 29, group first_revision 28 / first_layer XHeightField revision / adapters [compiled-typeinfo-tails-21-20261203] |
| ebb901b69 | batch 22 experiment (discover output, pins, tests) |
| this commit | READMEs, INTEGRATION.md |

## Steps

A. Source revision game-template-bodies-XHeightField-20261203 (no credit)

1. `git cherry-pick 1be60043f f5a62ada5 ef3d4d25a` (new files only).
2. Freeze on main (main has moved since the clone base, so do not cherry-pick d5c2c9c1f), under the resource claim,
   as `.local/wave12/ANONC/tools/revision.sh` does (cd at its top points at the clone):

   ```
   python tools/d7_lifter/check_frozen.py
   python tools/recovery.py run --claim <claim> --maintenance -- python decomp/experiments/game-template-bodies-XHeightField-20261203/verify.py --freeze
   python decomp/experiments/game-template-bodies-XHeightField-20261203/verify.py
   python tools/d7_lifter/audit_inputs.py game-template-bodies-XHeightField-20261203
   python tools/d7_lifter/check_frozen.py
   python tools/project_manifest.py pack && python tools/project_manifest.py check
   python tools/recovery.py ledger --experiment decomp/experiments/game-template-bodies-XHeightField-20261203/proof.json --experiment-verifier decomp/experiments/game-template-bodies-XHeightField-20261203/proof.json=decomp/experiments/game-template-bodies-XHeightField-20261203/verify.py
   python decomp/experiments/native-index-integration-20261122/generate.py
   python tools/recovery.py preflight
   ```

   Expected: verify --freeze 2 functions / 333 B; check_frozen passes; preflight passed. Commit subject as d5c2c9c1f.
3. Record v2: `python tools/recovery_source_revision_history_v2.py build` then `check`; commit
   `decomp/recovered/source-revisions-2.json` (joined count N = main's count + 1).
4. Views v2: `python .local/wave12/ANONC/tools/views.py C:/cossacks-deep N N-1 game-template-bodies-XHeightField-20261203 "BASIS"`
   (first_revision is the 0-based index N-1). It adds one group with every adapter registered above the newest grouped
   adapter (clone: batch 21 only; on main also whatever else was registered after the XPattern revision's views).
   Clone basis: "registered in the inventory chain after the XPattern source revision of 2026-12-03 and before the
   XHeightField source revision of 2026-12-03 (compiled TypeInfo tails 21)"; list the real adapters.
5. Fresh guarded inventory: numerator unchanged; commit views.json.

B. compiled-typeinfo-tails-22-20261203 (+261 B)

6. Copy `decomp/experiments/compiled-typeinfo-tails-22-20261203/` from the clone commit of this file (no proof.json
   exists yet). All files are LF. Refresh `excluded-reservations.json` from other actors' active claims (proposal `[]`).
7. `python decomp/experiments/compiled-typeinfo-tails-22-20261203/tests.py` (5 tests).
8. `python decomp/experiments/compiled-typeinfo-tails-22-20261203/discover.py INV --check --workers 2` on step 5's
   inventory. Expected (clone): `{"targets": 184, "witnesses": 36, "layers_compiled": 173, "paired": 7, "fields": 56,
   "bytes": 261, "kinds": {"tkDynArray anonymous": 261}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (target
   and layer counts move with the base; the selection must not). On `Different ...` run without `--check`, review
   that the selection is unchanged, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-22-20261203`.
9. Claim the ranges of recovery-targets.json, then install:
   `python tools/recovery.py run --claim <claim> --batch decomp/experiments/compiled-typeinfo-tails-22-20261203/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-22-20261203/verify.py --install --workers 2`.
   Expected bytes 261, tkDynArray, 7 records.
10. `python decomp/experiments/compiled-typeinfo-tails-22-20261203/verify.py` (installed view) and
    `python tools/project_manifest.py check`.
11. Register the adapter at the very top of `storage_adapters()` in
    `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (batch 21's block with `22`).
12. Fresh guarded inventory: +261 B.
13. No ledger row (data family; as batches 20/21).
14. Documentation: SOURCE_DATA.md (XHeightField `.2`, `.6`-`.11` now come from the revision's compile), PROGRESS.md,
    docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages pending.
15. Finish both claims after publication.

Notes for META6: the InstanceSize cells 0x812414, 0x81249C, 0x812500, 0x812684 of the four XHeightField classes are
unowned; the revision's XHeightField.pas has their complete layouts (0x1CC, 0x10, 0x30, 0x1A4).
