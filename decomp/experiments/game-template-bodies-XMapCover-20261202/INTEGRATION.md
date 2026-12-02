# Integrating game-template-bodies-XMapCover-20261202 (source revision, no byte credit)

Proposal by ANONA (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anona/s` (HEAD 91d7939b2 with ANONA's
deliverables 1-4 installed first: the XDScriptSteamAPP, XGameObjectsGrid, XMapGenerator and XAnimation revisions and
compiled-typeinfo-tails-9/-11/-13/-15-20261202; `.local/wave11/ANONA/tools/chain.sh`, `chain2.sh`, then `chain3.sh`).
Logs: `.local/wave11/ANONA/evidence/chain/`. Nothing was claimed or committed. It does not depend on the other
deliverables (round 96's row; the layer compiles its own copy of the XMapGenerator unit, with the curves public); only
the revision index and the views group below assume that deliverables 1-4 landed first.

It must land before compiled-typeinfo-tails-17-20261202 (that family's records are emitted by this revision's compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONA/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-XMapCover-20261202/`: XMapCover.pas, XMapGenerator.pas,
     XTileSmooth.pas, GameTemplateBodiesXMapCover.dpr, README.md;
   * `experiments/game-template-bodies-XMapCover-20261202/`: build.py, verify.py, selection.json, targets.json,
     README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none).
2. Base check: round 96 must still own 0x72F808 (139 B, `GB0072F808.TX.Notify`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XMapCover-NAME --task "Source revision: TXTerrainLocalParamsCollection.Notify in its real unit XMapCover (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XMapCover-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 139, "behavior_tested": false}`.
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x72F808 from round 96 to the new layer
   (`evidence/chain/retirements-3.log`; index 1466 there after deliverables 1-4).
6. Ledger: the entry of 0x72F808 stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XMapCover-20261202/proof.json` next to round 96's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json`.
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count and add a group with `first_revision` = this revision's index (20 after deliverables 1-4), `first_layer`
   `game-template-bodies-XMapCover-20261202` and the adapters registered after the previous revision
   (compiled-typeinfo-tails-15-20261202 after deliverable 4, plus anything registered in between). Then run the
   guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-17-20261202 (its INTEGRATION.md).

