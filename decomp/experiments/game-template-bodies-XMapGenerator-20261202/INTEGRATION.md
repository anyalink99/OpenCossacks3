# Integrating game-template-bodies-XMapGenerator-20261202 (source revision, no byte credit)

Proposal by ANONA (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anona/s` (HEAD 91d7939b2 with ANONA's
deliverables 1 and 2 installed first: the XDScriptSteamAPP and XGameObjectsGrid revisions and
compiled-typeinfo-tails-9/-11-20261202; `.local/wave11/ANONA/tools/chain.sh`). Logs:
`.local/wave11/ANONA/evidence/chain/`. Nothing was claimed or committed. It does not depend on deliverables 1-2 (other
body, round 315, other units); only the revision index and the views group below assume that they landed first.

It must land before compiled-typeinfo-tails-13-20261202 (that family's records are emitted by this revision's compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONA/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-XMapGenerator-20261202/`: XMapGenerator.pas, XMapCover.pas,
     XTileSmooth.pas, GameTemplateBodiesXMapGenerator.dpr, README.md;
   * `experiments/game-template-bodies-XMapGenerator-20261202/`: build.py, verify.py, selection.json, targets.json,
     README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none).
2. Base check: round 315 must still own 0x71D67C (544 B, `GB0071D67C_OUT3.TXMapGenerator.Destroy`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XMapGenerator-NAME --task "Source revision: TXMapGenerator.Destroy in its real unit XMapGenerator (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XMapGenerator-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 544, "behavior_tested": false}`.
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x71D67C from round 315 (layer index 1419 on
   91d7939b2) to the new layer (`evidence/chain/retirements.log`; index 1464 there after deliverables 1-2).
6. Ledger: the entry of 0x71D67C stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XMapGenerator-20261202/proof.json` next to round 315's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json`.
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count and add a group with `first_revision` = this revision's index (18 after deliverables 1-2), `first_layer`
   `game-template-bodies-XMapGenerator-20261202` and the adapters registered after the previous revision
   (compiled-typeinfo-tails-11-20261202 after deliverable 2, plus anything registered in between). Then run the
   guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-13-20261202 (its INTEGRATION.md).

Note for ANONB and the integrator: the layer declares XTileSmooth's first type TXTileMap, so batch 13 also owns
XTileSmooth `.1` (0x72D628) and TXTileMap's element/unit fields (announced in `.local/wave11/ANONA/SPLIT.txt`).
