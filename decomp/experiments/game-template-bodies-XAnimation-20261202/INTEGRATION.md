# Integrating game-template-bodies-XAnimation-20261202 (source revision, no byte credit)

Proposal by ANONA (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anona/s` (HEAD 91d7939b2 with ANONA's
deliverables 1-3 installed first: the XDScriptSteamAPP, XGameObjectsGrid and XMapGenerator revisions and
compiled-typeinfo-tails-9/-11/-13-20261202; `.local/wave11/ANONA/tools/chain.sh`, then `tools/chain2.sh`). Logs:
`.local/wave11/ANONA/evidence/chain/`. Nothing was claimed or committed. It does not depend on deliverables 1-3 (another
body of round 315, other units); only the revision index and the views group below assume that they landed first.

It must land before compiled-typeinfo-tails-15-20261202 (that family's records are emitted by this revision's compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONA/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-XAnimation-20261202/`: XAnimation.pas, XTypes.pas,
     XTrackPointPreset.pas, GameTemplateBodiesXAnimation.dpr, README.md;
   * `experiments/game-template-bodies-XAnimation-20261202/`: build.py, verify.py, selection.json, targets.json,
     README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none).
2. Base check: round 315 must still own 0x86E8CC (66 B, `GB0086E8CC_OUT3.TXAnimationCyclesList.Destroy`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XAnimation-NAME --task "Source revision: TXAnimationCyclesList.Destroy in its real unit XAnimation (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XAnimation-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 66, "behavior_tested": false}`.
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x86E8CC from round 315 (layer index 1419 on
   91d7939b2) to the new layer (`evidence/chain/retirements-2.log`; index 1465 there after deliverables 1-3).
6. Ledger: the entry of 0x86E8CC stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XAnimation-20261202/proof.json` next to round 315's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json`.
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count and add a group with `first_revision` = this revision's index (19 after deliverables 1-3), `first_layer`
   `game-template-bodies-XAnimation-20261202` and the adapters registered after the previous revision
   (compiled-typeinfo-tails-13-20261202 after deliverable 3, plus anything registered in between). Then run the
   guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-15-20261202 (its INTEGRATION.md).

