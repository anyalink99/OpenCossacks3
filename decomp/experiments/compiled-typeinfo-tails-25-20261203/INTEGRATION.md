# Integrating the XGlobalMap revision and compiled-typeinfo-tails-25-20261203

Proposal by ANONE (wave 12), 2026-12-03. Proved in the scratch clone `C:/Temp/w12-ANONE`, branch
`work/anone-xglobalmap`, on main a87790b45 (Round 350 + owned-field-relocations-9 + ANONC's two XPattern WIP source
commits; the XPattern revision itself was not frozen in the clone). Logs: `.local/wave12/ANONE/` (rev-xglobalmap.log,
record-xglobalmap.log, ctt25-tails.log, ctt25-discover.log, ctt25-tests.log, ctt25-install.log, ctt25-inv.log). The
main checkout and the coordination branch were not changed by ANONE (except the claim rows below).

Pending owner question Q-ANONE-1 (`.local/wave12/ANONE/QUESTIONS.md`): twelve XGlobalMap classes that the game's
linker dropped are declared from the Cossacks 3 editor (GOG editor.exe, SHA-256 6501a96b...2228) and Real Warfare's
editor.exe (declarations only, no bytes; precedent: editor-published-schema-20261126). Integrate after the owner's
YES (or the lead's ruling that it is covered).

## Claims

Main cannot use claims taken in a clone. Claim a60d2d55 (revision resource) is RELEASED: take claim A from main.
Claim e0f09e8f (batch 25's range) could NOT be released: `recovery.py release` refuses with `awaiting_publication`
("Batch recovery started; keep ownership until finish verifies the ranges in remote main"), as ctt21's 1ddc6918. It
stays active and blocks a new claim of the same range. Path (as for ctt21): the owner copies the capability file
`C:/Temp/w12-ANONE/.local/recovery/e0f09e8f-d291-4649-8fde-fe827f7cf2ea.owner.json` (130 B, SHA-256
23a117c37d79abf61e3fc0b5e92ec974a2f6828bb76ebf56ef7469f5298ac245) into `C:/cossacks-deep/.local/recovery/`; INTEG5 then
installs under e0f09e8f (step 9) and finishes it after publication. Claim B below applies only if the owner prefers
another route (e0f09e8f must end first).

| Step | Command (actor as used by INTEG5) | Covers |
| --- | --- | --- |
| A | `python tools/recovery.py claim --actor FG --task "Source revision: TXGlobalMapGenerator.Create in its real unit XGlobalMap (1 accepted body)" --resource source-revision-XGlobalMap-FG` | the revision freeze (clone claim a60d2d55, released 2026-12-03) |
| B | `python tools/recovery.py claim --actor FG --task "Compiled TypeInfo batch 25: XGlobalMap .20-.37 from the XGlobalMap revision (compiled-typeinfo-tails-25-20261203)" --ownership "Compiled TypeInfo batch 25: XGlobalMap .20-.37 from the XGlobalMap revision, compiled-typeinfo-tails-25-20261203" --range 71887c:718b04` | the one range of `recovery-targets.json`, 0x71887C..0x718B04 (648 B) (held by e0f09e8f, awaiting_publication: use it via the handed-over capability) |

Bytes: the revision 0 (no credit; round 117's 1410 B move into the revision layer; round 117's manifest layer is
retired: it held only this body), batch 25 +648 B (clone inventory v4 5,596,822 -> 5,597,470, `C:/Temp/w12-ANONE-inv/inv-ctt25.log`; the directory is deleted after logging).

## Clone commits (on a87790b45, in order)

| Commit | Step |
| --- | --- |
| f56f99cb6, 1422e1a27, 8a84314bc, 589feb419 | revision sources + READMEs (new files only: `decomp/experiments/game-template-bodies-XGlobalMap-20261203/`, `decomp/recovered/pascal-game-template-bodies-XGlobalMap-20261203/`) |
| e1dec74cf | revision frozen (`verify.py --freeze` under the clone claim; project manifest, overlay v2, accepted.json; round 117's layer retired) |
| c881dd417 | record v2 (`decomp/recovered/source-revisions-2.json`, 28 revisions joined in the clone) |
| f652aaa73 | views v2 (clone only: recorded_revisions 28, a group for relocations 9 + witness 9 with first_layer XGlobalMap; on main these two are already grouped under the XPattern revision) |
| 8dcdec639 | batch 25 experiment (discover output, pins, tests) |
| f65987cb7 | batch 25 installed (proof.json, chunk, project manifest, adapter registration, README) |
| this commit | INTEGRATION.md |

Order: the XGlobalMap revision, its record v2 row and its views first, then batch 25. Without the revision batch 25
selects 0 B. Batch 25 is independent of the XPattern/XHeightField revisions and of ctt21/ctt22 (other cells, other
chunks); its one chunk (`chunk_0071101f`) sat on witness-9's `class_metadata_witness_31e/` source in the clone.

## Steps on main

A. Source revision game-template-bodies-XGlobalMap-20261203 (no credit)

1. `git cherry-pick f56f99cb6 1422e1a27 8a84314bc 589feb419` (new files only, LF).
2. Freeze on main (as `.local/wave12/ANONE/tools/revision.sh`, = ANONC's / INTEG4's revision11.sh, does in the clone):

   ```
   python tools/d7_lifter/check_frozen.py
   python tools/recovery.py run --claim <claim A> --maintenance -- python decomp/experiments/game-template-bodies-XGlobalMap-20261203/verify.py --freeze
   python decomp/experiments/game-template-bodies-XGlobalMap-20261203/verify.py
   python tools/d7_lifter/audit_inputs.py game-template-bodies-XGlobalMap-20261203
   python tools/d7_lifter/check_frozen.py
   python tools/project_manifest.py pack && python tools/project_manifest.py check
   python tools/recovery.py ledger --experiment decomp/experiments/game-template-bodies-XGlobalMap-20261203/proof.json --experiment-verifier decomp/experiments/game-template-bodies-XGlobalMap-20261203/proof.json=decomp/experiments/game-template-bodies-XGlobalMap-20261203/verify.py
   python decomp/experiments/native-index-integration-20261122/generate.py
   python tools/recovery.py preflight
   ```

   Expected (clone): verify --freeze `{"passed": true, "functions": 1, "bytes": 1410}`; audit 1 layer, 0 refused;
   check_frozen passes; ledger unique bodies / full-proved bytes unchanged; preflight passed. Commit
   `decomp/experiments/game-template-bodies-XGlobalMap-20261203 decomp/recovered/pascal-game-template-bodies-XGlobalMap-20261203 decomp/recovered/project-manifest decomp/recovered/project-manifest.json decomp/reference/native_index_recovery_overlay_v2.json recovery/accepted.json`
   as `Source revision: TXGlobalMapGenerator.Create in its real unit XGlobalMap (1 accepted body) (source revision v1, no credit)`.
3. Record v2: `python tools/recovery_source_revision_history_v2.py build` then `... check`; commit
   `decomp/recovered/source-revisions-2.json` (joined count = main's count + 1). The build takes ~15 min.
4. Views v2: `python .local/wave12/ANONE/tools/views.py C:/cossacks-deep N N-1 game-template-bodies-XGlobalMap-20261203 "BASIS"`
   (= ANONC's views.py), N = the joined count of step 3, N-1 its 0-based index (first_revision). It sets
   `recorded_revisions` and adds a group for every adapter registered above the newest grouped adapter (e.g. ctt21,
   ctt22 or DATA7 families if they were installed after the previous revision); BASIS in the existing style
   ("registered in the inventory chain after the ... source revision of 2026-12-03 and before the XGlobalMap source
   revision of 2026-12-03 (...)").
5. Fresh guarded inventory (`decomp/experiments/source-revision-views-20261201/inventory.py --output INV`): numerator
   unchanged by the revision; commit views.json.

B. compiled-typeinfo-tails-25-20261203 (+648 B)

6. Copy `decomp/experiments/compiled-typeinfo-tails-25-20261203/` from the clone commit of this file without
   proof.json (the install writes it): `git checkout <this commit> -- decomp/experiments/compiled-typeinfo-tails-25-20261203`,
   then `git rm --cached -q .../proof.json && rm .../proof.json`. All files are LF. Refresh `excluded-reservations.json`
   from the active claims of other actors (the proposal has `[]`).
7. `python decomp/experiments/compiled-typeinfo-tails-25-20261203/tests.py` (5 tests).
8. `python decomp/experiments/compiled-typeinfo-tails-25-20261203/discover.py INV --check --workers 2` on the inventory of
   step 5. Expected (clone): `{"targets": 194, "witnesses": 41, "layers_compiled": 173, "paired": 18, "fields": 144,
   "bytes": 648, "kinds": {"tkDynArray anonymous": 648}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (target
   and layer counts move with the base; the selection must not). If it reports `Different ...` (pins include
   decomp/recovered/source-data.json and the project manifest), run it without `--check`, check that selection,
   pairings and placements are unchanged, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-25-20261203` (803 pins).
9. With claim e0f09e8f handed over (or claim B), install:

   ```
   python tools/recovery.py run --claim e0f09e8f-d291-4649-8fde-fe827f7cf2ea --batch decomp/experiments/compiled-typeinfo-tails-25-20261203/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-25-20261203/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 648, "kinds": {"tkDynArray": 648}, "witness": {"layers": 1, "records": 18, "placements": 21,
   "element": 9}}`; one chunk rewrite `decomp/recovered/compiled_typeinfo_tails_25_31/chunk_0071101f.asm` (in the clone on
   top of `class_metadata_witness_31e/chunk_0071101f.asm`; if another batch installed into that chunk first, the
   install composes by peeling).
10. `python decomp/experiments/compiled-typeinfo-tails-25-20261203/verify.py` (installed view: 144 fields, 1 chunk) and
    `python tools/project_manifest.py check`.
11. Register the adapter at the very top of `storage_adapters()` in
    `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
    `.local/wave12/ANONE/registration-ANONE-ctt25.py.txt`, batch 21's block with `25`).
12. Fresh guarded inventory: +648 B.
13. The ledger does not take data/metadata families (as for batches 20/21).
14. Documentation: SOURCE_DATA.md (eliminated: XGlobalMap `.20`-`.37` now come from the compile of the XGlobalMap
    revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages are pending.
15. Views: a later source revision lists this family among the adapters registered after the XGlobalMap revision in
    its own views group.
16. Finish claim A after the freeze is published and e0f09e8f (or B) after publication of the install (`python tools/recovery.py finish`; it needs the ranges in the remote accepted ledger).
