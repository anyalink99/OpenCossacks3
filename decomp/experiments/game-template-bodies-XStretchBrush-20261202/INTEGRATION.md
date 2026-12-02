# Integrating game-template-bodies-XStretchBrush-20261202 (source revision, no byte credit)

Proposal by ANONU (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu/s`: HEAD 87fa9ce6b with
deliverables 1 and 2 (XStateMachine and XTopology revisions, compiled-typeinfo-tails-3 and -4) installed first
(`.local/wave10/ANONU/tools/mkscratch.py`). Logs: `.local/wave10/ANONU/evidence/xsb-revision-*.log`. Nothing was
claimed or committed. It does not depend on deliverables 1 and 2 (other unit, other round); only the revision index
and the views below assume that they landed first.

It must land before compiled-typeinfo-tails-5-20261202 (that family's records are emitted by this revision's compile).

1. Copy the files (all LF, byte for byte):
   * `decomp/recovered/pascal-game-template-bodies-XStretchBrush-20261202/`: XStretchBrush.pas,
     GameTemplateBodiesXStretchBrush.dpr, README.md;
   * this directory: build.py, verify.py, selection.json, targets.json, README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none). In a fresh clone run `mkdir .local` first
   (build.py archives under `.local/game-template-bodies-XStretchBrush`).
2. Base check: round 96 (game-template-bodies-96-20261123) must still own 0x792260 (51 B, `GB00792260.TX.Destroy`);
   verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XStretchBrush-NAME --task "Source revision: TXStretchGroupInfo.Destroy in its real unit XStretchBrush (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XStretchBrush-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 51, "behavior_tested": false}` (scratch: 33 s).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x792260 from round 96 (layer index 1191 on
   87fa9ce6b) to the new layer (`evidence/xsb-revision-retirements.log`, which also lists deliverables 1 and 2).
6. Ledger: the entry of 0x792260 stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XStretchBrush-20261202/proof.json` next to round 96's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json` (13 revisions joined after deliverables 1 and 2; this one the last).
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count (13) and, as for deliverable 2, add a group with `first_revision` = joined count - 1 (12), `first_layer`
   `game-template-bodies-XStretchBrush-20261202` and the adapters registered after the previous revision
   (compiled-typeinfo-tails-4-20261202 plus anything INTEG3 registered in between). Round 96's layer key changes with
   this revision; every adapter registered before it that compiles layer 96 is already in an earlier group. Then run
   the guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-5-20261202 (its INTEGRATION.md): on this base its discover selects 76 B.
