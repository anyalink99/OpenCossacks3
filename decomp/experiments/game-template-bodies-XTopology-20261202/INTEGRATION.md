# Integrating game-template-bodies-XTopology-20261202 (source revision, no byte credit)

Proposal by ANONU (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu/s`: HEAD 87fa9ce6b with
deliverable 1 (the XStateMachine revision and compiled-typeinfo-tails-3) installed first
(`.local/wave10/ANONU/tools/mkscratch.py`: manifest and `recovery/` of the HEAD by `git archive`, real copies of
`tools/` and `decomp/toolchain/`). Logs: `.local/wave10/ANONU/evidence/xtop-revision-*.log`. Nothing was claimed or
committed. It does not depend on deliverable 1 (other unit, other round); only the revision index and the views group
below assume that deliverable 1 landed first.

It must land before compiled-typeinfo-tails-4-20261202 (that family's records are emitted by this revision's compile).

1. Copy the files (all LF, byte for byte):
   * `decomp/recovered/pascal-game-template-bodies-XTopology-20261202/`: XTopology.pas,
     GameTemplateBodiesXTopology.dpr, README.md;
   * this directory: build.py, verify.py, selection.json, targets.json, README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none). In a fresh clone run `mkdir .local` first
   (build.py archives under `.local/game-template-bodies-XTopology`).
2. Base check: round 231 (game-template-bodies-231-20261123) must still own 0x7DAEF0 (199 B,
   `GB007DAEF0_Q2.TXTopology.Destroy`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XTopology-NAME --task "Source revision: TXTopology.Destroy in its real unit XTopology (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XTopology-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 199, "behavior_tested": false}` (scratch: 31 s).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x7DAEF0 from round 231 (layer index 1335 on
   87fa9ce6b) to the new layer (`evidence/xtop-revision-retirements.log`, which also lists deliverable 1's row).
6. Ledger: the entry of 0x7DAEF0 stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XTopology-20261202/proof.json` next to round 231's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json` (12 revisions joined if deliverable 1 is in; this one the last).
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count (12 after deliverable 1). The adapters of group 5 (deliverable 1, `first_revision` 10) already see this
   revision undone. For the adapters registered after deliverable 1 and before this revision, as for every earlier
   revision, add a group with `first_revision` = joined count - 1 (11), `first_layer`
   `game-template-bodies-XTopology-20261202` and those adapters (after deliverable 1: compiled-typeinfo-tails-3-20261202
   plus anything INTEG3 registered in between). On scratch tails-3's own verify.py passes on the manifest with this
   revision installed (it compiles only the XStateMachine layer), so it would also pass outside a group. Then run the
   guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-4-20261202 (its INTEGRATION.md): on this base its discover selects 256 B.
