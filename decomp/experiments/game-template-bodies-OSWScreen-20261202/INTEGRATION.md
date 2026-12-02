# Integrating game-template-bodies-OSWScreen-20261202 (source revision, no byte credit)

Proposal by ANONB (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonb/r`: HEAD 9c7b5c499 (XPath
deliverable integrated) with ANONB's OSWSoundFileObjects, XWorld and OSWWin32Track revisions and
compiled-typeinfo-tails-12/-14/-18-20261202 installed first (`tools/rebase_chain.sh`), then this one
(`tools/addendum.sh`). Logs: `.local/wave11/ANONB/evidence/rebase/`. Nothing was claimed or committed. It does not
depend on the earlier ANONB deliverables (other bodies, other rounds, other unit); only the revision index and the
views group below assume that it lands after them.

It must land before compiled-typeinfo-tails-20-20261202 (that family's records are emitted by this revision's
compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONB/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-OSWScreen-20261202/`: OSWScreen.pas, GameTemplateBodiesOSWScreen.dpr,
     README.md;
   * `experiments/game-template-bodies-OSWScreen-20261202/`: build.py, verify.py, selection.json, targets.json,
     README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none; the freeze writes them).
2. Base check: round 76 must still own 0x57A5A4 (322 B, `GB0057A5A4.sub_0057A5A4`) and round 143 0x57A9A8 (78 B,
   `GB0057A9A8.Finalization`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-OSWScreen-NAME --task "Source revision: TryToAddToList and the finalization in their real unit OSWScreen (2 accepted bodies)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-OSWScreen-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 2, "bytes": 400, "behavior_tested": false}` (`evidence/rebase/freeze.log`).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x57A5A4 from round 76 and 0x57A9A8 from round 143 to the new layer
   (`evidence/rebase/retirements.log`).
6. Ledger: the entries of the two VAs stay identical except that their proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-OSWScreen-20261202/proof.json` next to their round's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json`.
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count and, if adapters were registered after the previous revision, add a group with `first_revision` = this
   revision's joined index, `first_layer` `game-template-bodies-OSWScreen-20261202` and those adapters (after ANONB's
   OSWWin32Track revision: compiled-typeinfo-tails-18-20261202 plus anything registered in between; on scratch:
   group first_revision 21 with tails-18). Then run the guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-20-20261202 (its INTEGRATION.md).
