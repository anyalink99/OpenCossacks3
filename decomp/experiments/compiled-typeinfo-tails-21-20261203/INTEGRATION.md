# Integrating the XPattern revision and compiled-typeinfo-tails-21-20261203

Proposal by ANONC (wave 12), 2026-12-03. Proved in the scratch clone `C:/Temp/w12-ANONC`, branch
`work/anonc-xpattern`, on base 01cf06bab (route 16 published). Logs: `.local/wave12/ANONC/` (rev-xpattern.log,
record-xpattern.log, xpattern-record-*.log, ctt21-*.log). The repository's main checkout and the coordination branch
were not changed by ANONC; the two shared claims below were taken by ANONC (actor FG) and stay active for the
install.

| Claim | Covers |
| --- | --- |
| 3c12414a-9b5b-43a4-aa28-c68099879528 | resource `source-revision-XPattern-FG` (the revision freeze) |
| 1ddc6918-823a-4b63-99ae-c27c2dc8c0c4 | the ranges of `compiled-typeinfo-tails-21-20261203/recovery-targets.json` (0x754390..0x7544F7) |

Bytes: the revision 0 (no credit; 82 B of round 136 move into the revision layer), batch 21 +335 B
(inventory v4 5,596,182 -> 5,596,517 on the clone, `C:/Temp/w12-ANONC-inv/inv-ctt21.log`, deleted after logging).

Clone commits (on 01cf06bab, in order):

| Commit | Step |
| --- | --- |
| 586f549e8, b521fca95 | XPattern revision sources + READMEs (new files only: `decomp/experiments/game-template-bodies-XPattern-20261203/`, `decomp/recovered/pascal-game-template-bodies-XPattern-20261203/`) |
| 1ef32b481 | revision frozen (`verify.py --freeze` under claim 3c12414a; project manifest, overlay v2, accepted.json; round 136's manifest layer retired: it held only this body) |
| 9e1846f0e | record v2 (`decomp/recovered/source-revisions-2.json`, 28 revisions joined) |
| f718c42f9 | views v2: `recorded_revisions` 28, no new group (no adapter was registered after the XDScriptSteamAPPProgress group at 01cf06bab) |
| 2ffd31f77 | batch 21 experiment (discover output, pins, tests) |
| ebdb15f7a | batch 21 installed (proof.json, chunk, project manifest, adapter registration) |
| d174d6a2a, this commit | README, INTEGRATION.md |

Order: the XPattern revision, its record v2 row and its views first, then batch 21. Without the revision batch 21
selects 0 B. Batch 21 is independent of META6's class-metadata-witness-9 (other cells, other chunks) and of round 349.

## Steps

A. Source revision game-template-bodies-XPattern-20261203 (no credit)

1. `git cherry-pick 586f549e8 b521fca95` (new files only).
2. If `decomp/recovered/project-manifest*`, `decomp/reference/native_index_recovery_overlay_v2.json` and
   `recovery/accepted.json` are unchanged since 01cf06bab: `git cherry-pick 1ef32b481`. Otherwise (main moved:
   witness-9, round 349, ...) freeze on main as `.local/wave12/ANONC/tools/revision.sh` does (it is INTEG4's
   revision11.sh; the cd at its top points at the clone):

   ```
   python tools/d7_lifter/check_frozen.py
   python tools/recovery.py run --claim 3c12414a-9b5b-43a4-aa28-c68099879528 --maintenance -- python decomp/experiments/game-template-bodies-XPattern-20261203/verify.py --freeze
   python decomp/experiments/game-template-bodies-XPattern-20261203/verify.py
   python tools/d7_lifter/audit_inputs.py game-template-bodies-XPattern-20261203
   python tools/d7_lifter/check_frozen.py
   python tools/project_manifest.py pack && python tools/project_manifest.py check
   python tools/recovery.py ledger --experiment decomp/experiments/game-template-bodies-XPattern-20261203/proof.json --experiment-verifier decomp/experiments/game-template-bodies-XPattern-20261203/proof.json=decomp/experiments/game-template-bodies-XPattern-20261203/verify.py
   python decomp/experiments/native-index-integration-20261122/generate.py
   python tools/recovery.py preflight
   ```

   Expected (clone, `rev-xpattern.log`): verify --freeze 1 function / 82 B; check_frozen passes; preflight passed.
   Commit as 1ef32b481 (`Source revision: TXPattern.sub_0075CF18 in its real unit XPattern (1 accepted body)
   (source revision v1, no credit)`).
3. Record v2: `python tools/recovery_source_revision_history_v2.py build` then `... check`; commit
   `decomp/recovered/source-revisions-2.json` (clone: 28 revisions joined; the count is main's count + 1).
4. Views v2: `python .local/wave12/ANONC/tools/views.py C:/cossacks-deep N N game-template-bodies-XPattern-20261203 "BASIS"`
   with N = the joined count of step 3 (the revision's own number, as first_revision; BASIS in the style of the
   existing groups: "registered in the inventory chain after ... and before the XPattern source revision of
   2026-12-03 (...)"). It sets `recorded_revisions` and adds a group for every adapter registered
   above the newest grouped adapter. At 01cf06bab there was none (clone: no group). If META6's witness-9 (or any
   other adapter) has been registered on main before this revision, the tool adds that group with first_layer the
   XPattern layer; that is required, not optional.
5. Fresh guarded inventory (`decomp/experiments/source-revision-views-20261201/inventory.py --output INV`): numerator
   unchanged by the revision; commit views.json (`Source revision views v2: recorded_revisions N ...`).

B. compiled-typeinfo-tails-21-20261203 (+335 B)

6. Copy the directory `decomp/experiments/compiled-typeinfo-tails-21-20261203/` from the clone commit of this file,
   without proof.json (the install writes it): e.g. `git checkout <this commit> -- decomp/experiments/compiled-typeinfo-tails-21-20261203`
   then `git rm --cached -q ... proof.json && rm .../proof.json`. All files are LF. Refresh
   `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
7. `python decomp/experiments/compiled-typeinfo-tails-21-20261203/tests.py` (5 tests).
8. `python decomp/experiments/compiled-typeinfo-tails-21-20261203/discover.py INV --check --workers 2` on the inventory
   of step 5. Expected (clone on inv-xpattern): `{"targets": 194, "witnesses": 41, "layers_compiled": 173,
   "paired": 10, "fields": 80, "bytes": 335, "kinds": {"tkDynArray anonymous": 335}, "layers": 1, "mismatches": [],
   "mismatch_count": 0}` (target and layer counts move with the base; the selection must not). If it reports
   `Different ...` (e.g. pins: they include decomp/recovered/source-data.json and the project manifest), run it
   without `--check`, review that selection/pairings/placements are unchanged, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-21-20261203` (803 pins; batch 20's key set).
9. Install:

   ```
   python tools/recovery.py run --claim 1ddc6918-823a-4b63-99ae-c27c2dc8c0c4 --batch decomp/experiments/compiled-typeinfo-tails-21-20261203/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-21-20261203/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 335, "kinds": {"tkDynArray": 335}, "witness": {"layers": 1, "records": 10, "placements": 12,
   "element": 5}}`; one chunk rewrite `decomp/recovered/compiled_typeinfo_tails_21_31/chunk_00751025.asm` (on top of
   `compiled_body_heads_31/chunk_00751025.asm`; if another batch installed into that native chunk first, its source
   is the old one and the install still composes by peeling).
10. `python decomp/experiments/compiled-typeinfo-tails-21-20261203/verify.py` (installed view: 80 fields, 1 chunk) and
    `python tools/project_manifest.py check`.
11. Register the adapter at the very top of `storage_adapters()` in
    `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
    `.local/wave12/ANONC/registration-ANONC-ctt21.py.txt`, batch 20's block with `21`).
12. Fresh guarded inventory: +335 B (clone: 5,596,182 -> 5,596,517).
13. The ledger does not take data/metadata families (`recovery.py ledger` on this proof.json stops with
    `KeyError: 'functions'`, as for batch 20, which was installed without a ledger row).
14. Documentation: SOURCE_DATA.md (eliminated: XPattern `.5`-`.14` now come from the compile of the XPattern
    revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages are pending.
15. Views: a later source revision lists this family among the adapters registered after the XPattern revision in
    its own views group.
16. After the install, ANONC (or INTEG5) finishes both claims with `python tools/recovery.py finish`.
