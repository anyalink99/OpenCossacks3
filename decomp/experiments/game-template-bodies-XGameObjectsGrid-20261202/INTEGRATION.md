# Integrating game-template-bodies-XGameObjectsGrid-20261202 (source revision, no byte credit)

Proposal by ANONA (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anona/s` (HEAD 91d7939b2 with ANONA's
deliverable 1 installed first: the XDScriptSteamAPP revision and compiled-typeinfo-tails-9-20261202). Logs:
`.local/wave11/ANONA/evidence/xgog/`. Nothing was claimed or committed. It does not depend on deliverable 1 (other
body, round 190, other unit); only the revision index and the views group below assume that deliverable 1 landed first.

It must land before compiled-typeinfo-tails-11-20261202 (that family's records are emitted by this revision's compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONA/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-XGameObjectsGrid-20261202/`: XGameObjectsGrid.pas, XGameObject.pas,
     OSWScene.pas, OSWMisc.pas, GameTemplateBodiesXGameObjectsGrid.dpr, README.md;
   * `experiments/game-template-bodies-XGameObjectsGrid-20261202/`: build.py, verify.py, selection.json, targets.json,
     README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none).
2. Base check: round 190 must still own 0x7C3004 (291 B, `GB007C3004.TXGameObjectsGrid.Normalize`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XGameObjectsGrid-NAME --task "Source revision: TXGameObjectsGrid.Normalize in its real unit XGameObjectsGrid (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XGameObjectsGrid-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 291, "behavior_tested": false}`.
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x7C3004 from round 190 (layer index 1294 on
   91d7939b2) to the new layer (`evidence/xgog/revision-retirements.log`; index 1463 there after deliverable 1).
6. Ledger: the entry of 0x7C3004 stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XGameObjectsGrid-20261202/proof.json` next to round 190's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json`.
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count and add a group with `first_revision` = this revision's index (17 after deliverable 1), `first_layer`
   `game-template-bodies-XGameObjectsGrid-20261202` and the adapters registered after the previous revision
   (compiled-typeinfo-tails-9-20261202 after deliverable 1, plus anything registered in between). If no adapter was
   registered since the previous revision, the previous group covers it (as group 14 covers revisions 14 and 15).
   Then run the guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-11-20261202 (its INTEGRATION.md): on this base its discover selects 62 B.
