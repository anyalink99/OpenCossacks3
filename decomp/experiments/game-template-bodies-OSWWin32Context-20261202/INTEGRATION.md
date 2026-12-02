# Integrating game-template-bodies-OSWWin32Context-20261202 (source revision, no byte credit)

Proposal by ANONU2 (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu2/s`: HEAD 4db42f7f6 with ANONU's
four revisions (XStateMachine, XTopology, XStretchBrush, dsCompiler) frozen first, then this one
(`.local/wave10/ANONU2/tools/chain1.sh`, `mkscratch.py`). Logs: `.local/wave10/ANONU2/evidence/oswwin32/`. Nothing was
claimed or committed. It does not depend on ANONU's deliverables (other unit, other round); only the revision index
and the views group below assume that they landed first.

It must land before compiled-typeinfo-tails-7-20261202 (that family's records are emitted by this revision's compile).

1. Copy the files (all LF, byte for byte):
   * `decomp/recovered/pascal-game-template-bodies-OSWWin32Context-20261202/`: OSWContext.pas, OSWWin32Context.pas,
     GameTemplateBodiesOSWWin32Context.dpr, README.md;
   * this directory: build.py, verify.py, selection.json, targets.json, README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none). In a fresh clone run `mkdir .local` first
   (build.py archives under `.local/game-template-bodies-OSWWin32Context`).
2. Base check: round 162 (game-template-bodies-162-20261123) must still own 0x578038, 0x578154 and 0x578178 (36 B
   each; `GB00578038.TX.M`, `GB00578154.TX.M`, `GB00578178A.TX.sub_00578178`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-OSWWin32Context-NAME --task "Source revision: TOSWWin32Context attribute clear routines in their real unit OSWWin32Context (3 accepted bodies)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-OSWWin32Context-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 3, "bytes": 108, "behavior_tested": false}` (scratch: about 1 min).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x578038, 0x578154 and 0x578178 from round 162
   (layer index 1261 on 4db42f7f6) to the new layer (`evidence/oswwin32/retirements.log`, which also lists ANONU's
   four).
6. Ledger: the entries of the three VAs stay identical except that their proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-OSWWin32Context-20261202/proof.json` next to round 162's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json` (15 revisions joined after ANONU's four; this one the last).
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count (15) and add a group with `first_revision` 14, `first_layer` `game-template-bodies-OSWWin32Context-20261202`
   and the adapters registered after the previous revision (compiled-typeinfo-tails-6-20261202 plus anything INTEG3
   registered in between). Round 162's layer key changes with this revision; the adapters registered before it
   already see it undone through their groups. Then run the guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-7-20261202 (its INTEGRATION.md): on this base its discover selects 120 B.
