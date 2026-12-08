# Integrating game-template-bodies-dsCompiler-20261202 (source revision, no byte credit)

Proposal by ANONU (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu/s2`: HEAD 93ef81fe6 with
deliverables 1-3 (XStateMachine, XTopology, XStretchBrush revisions and compiled-typeinfo-tails-3/-4/-5) installed
first (`.local/wave10/ANONU/tools/chain.sh`, `mkscratch.py`). Logs: `.local/wave10/ANONU/evidence/dsc/`. Nothing was
claimed or committed. It does not depend on deliverables 1-3 (other unit; round 136 like RealUnits' 0x849FCC); only the
revision index and the views below assume that they landed first.

It must land before compiled-typeinfo-tails-6-20261202 (that family's record is emitted by this revision's compile).

1. Copy the files (all LF, byte for byte):
   * `decomp/recovered/pascal-game-template-bodies-dsCompiler-20261202/`: dsCompiler.pas,
     GameTemplateBodiesdsCompiler.dpr, README.md;
   * this directory: build.py, verify.py, selection.json, targets.json, README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none). In a fresh clone run `mkdir .local` first
   (build.py archives under `.local/game-template-bodies-dsCompiler`).
2. Base check: round 136 (game-template-bodies-136-20261123) must still own 0x52F200 (101 B,
   `GB0052F200.TX.sub_0052F200`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-dsCompiler-NAME --task "Source revision: TDSVarsList.sub_0052F200 in its real unit dsCompiler (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-dsCompiler-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 101, "behavior_tested": false}` (scratch: 17 s).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x52F200 from round 136 (layer index 1235 on
   93ef81fe6) to the new layer (`evidence/dsc/retirements.log`, which also lists deliverables 1-3).
6. Ledger: the entry of 0x52F200 stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-dsCompiler-20261202/proof.json` next to round 136's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json` (14 revisions joined after deliverables 1-3; this one the last).
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count (14) and add a group with `first_revision` 13, `first_layer` `game-template-bodies-dsCompiler-20261202` and
   the adapters registered after the previous revision (compiled-typeinfo-tails-5-20261202 plus anything INTEG3
   registered in between). Round 136's layer key changes with this revision; the adapters registered before it already
   see it undone through their groups. Then run the guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-6-20261202 (its INTEGRATION.md): on this base its discover selects 35 B.
