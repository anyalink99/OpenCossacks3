# Integrating game-template-bodies-XWorld-20261202 (source revision, no byte credit)

Proposal by ANONB (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonb/s`: HEAD 6b67789af with ANONB's
XPath and OSWSoundFileObjects revisions and compiled-typeinfo-tails-10/-12-20261202 installed first, then this one.
Logs: `.local/wave11/ANONB/evidence/xworld/`. Nothing was claimed or committed. It does not depend on the earlier
ANONB deliverables (other body, other round, other unit); only the revision index and the views group below assume
that it lands after them.

It must land before compiled-typeinfo-tails-14-20261202 (that family's records are emitted by this revision's
compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONB/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-XWorld-20261202/`: OSWPersistentClasses.pas (identical to the
     XStretchGroupCollection revision's copy of META4's declaration), XPathTypes.pas, XWorld.pas,
     GameTemplateBodiesXWorld.dpr, README.md;
   * `experiments/game-template-bodies-XWorld-20261202/`: build.py, verify.py, selection.json, targets.json,
     README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none; the freeze writes them).
2. Base check: round 133 must still own 0x7D9A98 (345 B, `GB007D9A98.TX.sub_007D9A98`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XWorld-NAME --task "Source revision: TXWorld.sub_007D9A98 in its real unit XWorld (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XWorld-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 345, "behavior_tested": false}` (`evidence/xworld/freeze.log`).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x7D9A98 from round 133 to the new layer
   (`evidence/xworld/retirements.log`).
6. Ledger: the entry of 0x7D9A98 stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XWorld-20261202/proof.json` next to round 133's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json`.
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count and, if adapters were registered after the previous revision, add a group with `first_revision` = this
   revision's joined index, `first_layer` `game-template-bodies-XWorld-20261202` and those adapters (after ANONB's
   OSWSoundFileObjects revision: compiled-typeinfo-tails-12-20261202 plus anything registered in between; on scratch:
   group first_revision 18 with tails-12). Then run the guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-14-20261202 (its INTEGRATION.md).
