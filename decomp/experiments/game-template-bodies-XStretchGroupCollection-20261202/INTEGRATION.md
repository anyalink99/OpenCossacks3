# Integrating game-template-bodies-XStretchGroupCollection-20261202 (source revision, no byte credit)

Proposal by ANONU2 (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu2/s`: HEAD 4db42f7f6 with ANONU's
four revisions, the OSWWin32Context revision and compiled-typeinfo-tails-7-20261202 installed first, then this one
(`.local/wave10/ANONU2/tools/chain1.sh` with `UNITS=XStretchGroupCollection`). Logs:
`.local/wave10/ANONU2/evidence/xsgc/`. Nothing was claimed or committed. It does not depend on the earlier deliverables
(other bodies, other rounds); only the revision index and the views group below assume that they landed first.

It must land before compiled-typeinfo-tails-8-20261202 (that family's record is emitted by this revision's compile).
It does not need META4's class-metadata-witness-7-20261202 installed: `OSWPersistentClasses.pas` is a copy of META4's
declaration inside this layer (owner decision V1).

1. Copy the files (all LF, byte for byte):
   * `decomp/recovered/pascal-game-template-bodies-XStretchGroupCollection-20261202/`: OSWPersistentClasses.pas,
     XStretchBrush.pas, GameTemplateBodiesXStretchGroupCollection.dpr, README.md;
   * this directory: build.py, verify.py, selection.json, targets.json, README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none). In a fresh clone run `mkdir .local` first.
2. Base check: round 142 must still own 0x79AE44 (98 B, `GB0079AE44a.TX.M`) and round 140 0x79AFBC (54 B,
   `GB0079AFBC.TX.sub_0079AFBC`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XStretchGroupCollection-NAME --task "Source revision: TXStretchGroupCollection routines in their real unit XStretchBrush (2 accepted bodies)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XStretchGroupCollection-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 2, "bytes": 152, "behavior_tested": false}`.
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x79AFBC from round 140 and 0x79AE44 from round 142
   (layer indexes 1239 and 1241 on 4db42f7f6) to the new layer (`evidence/xsgc/retirements.log`).
6. Ledger: the entries of the two VAs stay identical except that their proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XStretchGroupCollection-20261202/proof.json` next to their round's proof;
   no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json` (16 revisions joined after the OSWWin32Context revision; this one the
   last).
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count (16) and add a group with `first_revision` 15, `first_layer`
   `game-template-bodies-XStretchGroupCollection-20261202` and the adapters registered after the previous revision
   (compiled-typeinfo-tails-7-20261202 plus anything INTEG3 registered in between). Then run the guarded inventory: the
   owned total must not change.

Then integrate compiled-typeinfo-tails-8-20261202 (its INTEGRATION.md): on this base its discover selects 38 B.
