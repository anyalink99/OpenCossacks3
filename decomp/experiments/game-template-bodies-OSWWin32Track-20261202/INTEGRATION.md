# Integrating game-template-bodies-OSWWin32Track-20261202 (source revision, no byte credit)

Proposal by ANONB (wave 11), 2026-12-02. First proved on the scratch ROOT `C:/Temp/anonb/s` (HEAD 6b67789af with
ANONB's XPath, OSWSoundFileObjects and XWorld revisions and batches 10-14 installed first, and the OSWPak revision
that was dropped later, `evidence/track/`), then again on a fresh scratch `C:/Temp/anonb/r` at HEAD 9c7b5c499 after
the OSWSoundFileObjects and XWorld revisions and batches 12/14 (`tools/rebase_chain.sh`, `evidence/rebase/`). Nothing
was claimed or committed. It does not depend on the earlier ANONB deliverables (other body, other round; unit
OSWWin32Context, whose ANONU2 revision it repeats unchanged as a declaration); only the revision index and the views
group below assume that it lands after them.

It must land before compiled-typeinfo-tails-18-20261202 (that family's records are emitted by this revision's
compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONB/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-OSWWin32Track-20261202/`: OSWContext.pas (identical to the
     OSWWin32Context revision's), OSWWin32Context.pas, GameTemplateBodiesOSWWin32Track.dpr, README.md;
   * `experiments/game-template-bodies-OSWWin32Track-20261202/`: build.py, verify.py, selection.json, targets.json,
     README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none; the freeze writes them).
2. Base check: round 185 must still own 0x577CD4 (193 B, `GB00577CD4.F`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-OSWWin32Track-NAME --task "Source revision: UnTrackWindow in its real unit OSWWin32Context (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-OSWWin32Track-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 193, "behavior_tested": false}` (`evidence/rebase/OSWWin32Track-freeze.log`).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x577CD4 from round 185 to the new layer
   (`evidence/rebase/retirements.log`).
6. Ledger: the entry of 0x577CD4 stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-OSWWin32Track-20261202/proof.json` next to round 185's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json`.
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count and, if adapters were registered after the previous revision, add a group with `first_revision` = this
   revision's joined index, `first_layer` `game-template-bodies-OSWWin32Track-20261202` and those adapters (after ANONB's
   XWorld revision: compiled-typeinfo-tails-14-20261202 plus anything registered in between; rebase scratch: group
   with tails-14). Then run the guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-18-20261202 (its INTEGRATION.md).
