# Integrating the OSWOctree and OSWAtmosphere revisions and compiled-typeinfo-tails-41-20261203

Proposal by ANONF (wave 13), 2026-12-03. Proved in the scratch clone `C:/Temp/w13-ANONF`, branch
`work/anonf-octree`, on main 3e61e6402, WITHOUT any claim (wave-13 rule): freezes by `verify.py --freeze` directly,
batch install by `verify.py --install` directly; the clone was then reverted to the proposal (see below). Logs:
`.local/wave13/ANONF/` (rev-oswoctree.log, rev-oswatmosphere.log, record-octatm.log, ctt41-*.log). The main checkout
and the coordination branch were not changed by ANONF.

No owner question is pending for these deliverables (owner decisions used: V1, V5 (OSWOctree MeshCount), B2
(OSWAtmosphere colors)).

## Claims (INTEG6 takes them from main)

| Step | Command | Covers |
| --- | --- | --- |
| A | `python tools/recovery.py claim --actor FG --task "Source revision: TOctree.InitializeTree in its real unit OSWOctree (1 accepted body)" --resource source-revision-OSWOctree-FG` | revision 1 freeze |
| B | `python tools/recovery.py claim --actor FG --task "Source revision: TOSWCustomAtmosphere.SetSlices in its real unit OSWAtmosphere (1 accepted body)" --resource source-revision-OSWAtmosphere-FG` | revision 2 freeze |
| C | `python tools/recovery.py claim --actor FG --task "Compiled TypeInfo batch 41: OSWOctree .1 and OSWAtmosphere .3 from their revisions (compiled-typeinfo-tails-41-20261203)" --ownership "Compiled TypeInfo batch 41: OSWOctree .1 and OSWAtmosphere .3, compiled-typeinfo-tails-41-20261203" --range 4f3344:4f3366 --range 7fe548:7fe56e` | the two ranges of `recovery-targets.json`: 0x4F3344..0x4F3366 (34 B, OSWOctree .1), 0x7FE548..0x7FE56E (38 B, OSWAtmosphere .3) |

(Check the exact `--range` syntax against INTEG6's claim.py; the ranges are end-exclusive.)

Bytes: the two revisions 0 (no credit; round 173 keeps its other bodies, round 100 its other bodies); batch 41
+72 B (clone guarded inventory v4 5,601,244 -> 5,601,316, `.local/wave13/ANONF/ctt41-inv.log`).

## Clone commits (on 3e61e6402, in order)

| Commit | Step |
| --- | --- |
| 553d8136b | OSWOctree revision sources + READMEs (new files only: `decomp/experiments/game-template-bodies-OSWOctree-20261203/`, `decomp/recovered/pascal-game-template-bodies-OSWOctree-20261203/`) |
| 6037e09a1 | OSWOctree revision frozen (`verify.py --freeze` 1 fn / 198 B; manifest, overlay v2, accepted.json) |
| 4f5765bb1 | OSWAtmosphere revision sources + READMEs (new files only: `decomp/experiments/game-template-bodies-OSWAtmosphere-20261203/`, `decomp/recovered/pascal-game-template-bodies-OSWAtmosphere-20261203/`) |
| 83c5cdf9a | OSWAtmosphere revision frozen (1 fn / 200 B) |
| 40835da86 | record v2 (32 revisions joined in the clone) |
| 6ada66109 | views v2 (recorded_revisions 32; group first_revision 30, first_layer OSWOctree, adapters relocation-block-layout-4, owned-field-relocations-10, compiled-typeinfo-tails-25) |
| a828fc65d | batch 41 experiment (discover output, pins, tests) |
| 154adfca4 | clone-only proof: batch 41 installed (REVERTED by the next commit; do not cherry-pick) |
| (revert) | revert of 154adfca4 |
| (this file) | INTEGRATION.md + batch 41 README |

## Steps on main

A. Source revision game-template-bodies-OSWOctree-20261203 (claim A), then B. game-template-bodies-OSWAtmosphere-20261203
(claim B): for each, `git cherry-pick` the sources commit (553d8136b, resp. 4f5765bb1), then freeze as
`.local/wave13/ANONF/tools/revision.sh` does (= ANONC's revision.sh; on main under the claim):

```
python tools/d7_lifter/check_frozen.py
python tools/recovery.py run --claim <claim> --maintenance -- python decomp/experiments/game-template-bodies-<U>-20261203/verify.py --freeze
python decomp/experiments/game-template-bodies-<U>-20261203/verify.py
python tools/d7_lifter/audit_inputs.py game-template-bodies-<U>-20261203
python tools/d7_lifter/check_frozen.py
python tools/project_manifest.py pack && python tools/project_manifest.py check
python tools/recovery.py ledger --experiment decomp/experiments/game-template-bodies-<U>-20261203/proof.json --experiment-verifier decomp/experiments/game-template-bodies-<U>-20261203/proof.json=decomp/experiments/game-template-bodies-<U>-20261203/verify.py
python decomp/experiments/native-index-integration-20261122/generate.py
python tools/recovery.py preflight
```

Expected (clone): verify --freeze `{"passed": true, "functions": 1, "bytes": 198}` (OSWOctree, 0x4F4410 from round
173) and `... "bytes": 200}` (OSWAtmosphere, 0x7FFB50 from round 100); audit 1 layer, 0 refused; ledger unique bodies
27,779 / full-proved 3,810,023 unchanged; preflight passed. Commit each as
`Source revision: TOctree.InitializeTree in its real unit OSWOctree (1 accepted body) (source revision v1, no credit)`
resp. `Source revision: TOSWCustomAtmosphere.SetSlices in its real unit OSWAtmosphere (1 accepted body) (source revision v1, no credit)`
(paths: the experiment + layer dirs, decomp/recovered/project-manifest, project-manifest.json,
decomp/reference/native_index_recovery_overlay_v2.json, recovery/accepted.json).

C. Record v2 once for both: `python tools/recovery_source_revision_history_v2.py build` and `check` (~15 min); commit
`decomp/recovered/source-revisions-2.json`. Views v2: `python .local/wave13/ANONF/tools/views.py C:/cossacks-deep N N-2
game-template-bodies-OSWOctree-20261203 "BASIS"` (N = joined count; N-2 = OSWOctree's 0-based index because both
revisions are recorded together); it adds a group for every adapter registered since the newest grouped one (on the
clone base: relocation-block-layout-4, owned-field-relocations-10, compiled-typeinfo-tails-25; on main also whatever
INTEG6 registered meanwhile). Guarded inventory (INV.lock): numerator unchanged; commit views.json.

D. compiled-typeinfo-tails-41-20261203 (claim C, +72 B)

1. `git checkout <INTEGRATION commit> -- decomp/experiments/compiled-typeinfo-tails-41-20261203` (no proof.json in the
   proposal; all LF). Refresh `excluded-reservations.json` from other actors' active claims if needed (proposal `[]`).
2. `python decomp/experiments/compiled-typeinfo-tails-41-20261203/tests.py` (5 tests).
3. `python decomp/experiments/compiled-typeinfo-tails-41-20261203/discover.py INV --check --workers 1` on the inventory
   of step C. Expected (clone): `{"targets": 159, "witnesses": 24, "layers_compiled": 172, "paired": 2, "fields": 16,
   "bytes": 72, "kinds": {"tkDynArray anonymous": 72}, "layers": 2, "mismatches": [], "mismatch_count": 0}` (target and
   layer counts move with the base). If `Different ...`, run without `--check`, confirm selection/pairings/placements
   unchanged, re-pin with `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-41-20261203` (803).
4. Install under claim C:
   `python tools/recovery.py run --claim <C> --batch decomp/experiments/compiled-typeinfo-tails-41-20261203/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-41-20261203/verify.py --install --workers 1`
   Expected: `{"bytes": 72, "kinds": {"tkDynArray": 72}, "witness": {"layers": 2, "records": 2, "placements": 4, "element": 0}}`,
   two chunks under `decomp/recovered/compiled_typeinfo_tails_41_31/`.
5. `verify.py` (installed view 16 fields, 2 chunks) and `python tools/project_manifest.py check`.
6. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave13/ANONF/registration-ANONF-ctt41.py.txt`).
7. Guarded inventory: +72 B. Ledger: not applicable (data family).
8. Docs (SOURCE_DATA.md eliminated: OSWOctree `.1`, OSWAtmosphere `.3` now come from the revisions' compiles),
   PROGRESS.md, docs/RECOVERY_HISTORY.md at checkpoint time. Full EXE checkpoint, source-edit and runtime stages pending.
9. Finish claims A/B after the freezes are published, C after publication of the install.
