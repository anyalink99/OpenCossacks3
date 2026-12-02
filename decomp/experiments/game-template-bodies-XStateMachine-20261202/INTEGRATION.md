# Integrating game-template-bodies-XStateMachine-20261202 (source revision, no byte credit)

Proposal by ANONU (wave 10), 2026-12-02, following ANON3's RealUnits revision (game-template-bodies-RealUnits-20261201,
installed in ef1f27cad). Proved on the scratch ROOT `C:/Temp/anonu/s` (HEAD 87fa9ce6b): manifest and `recovery/` of the
HEAD by `git archive`, real copies of `tools/` and `decomp/toolchain/` (`.local/wave10/ANONU/tools/mkscratch.py`).
Logs: `.local/wave10/ANONU/evidence/xsm-revision-*.log`. Nothing was claimed or committed.

It must land before compiled-typeinfo-tails-3-20261202 (that family's only record, XStateMachine `.2`, 38 B, is
emitted by this revision's compile).

1. Copy the files (all LF, byte for byte):
   * `decomp/recovered/pascal-game-template-bodies-XStateMachine-20261202/`: XStateMachine.pas,
     GameTemplateBodiesXStateMachine.dpr, README.md;
   * this directory: build.py, verify.py, selection.json, targets.json, README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none). In a fresh clone run `mkdir .local` first
   (build.py archives under `.local/game-template-bodies-XStateMachine`).
2. Base check: round 133 (game-template-bodies-133-20261123) must still own 0x865458 (169 B,
   `GB00865458.TX.sub_00865458`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XStateMachine-NAME --task "Source revision: TXStateMachineStack.sub_00865458 in its real unit XStateMachine (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XStateMachine-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 169, "behavior_tested": false}` (scratch: 18 s).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 1 row: 0x865458 from round 133 (layer index 1232 on
   87fa9ce6b) to the new layer (`.local/wave10/ANONU/tools/retire.py`, `evidence/xsm-revision-retirements.log`).
6. Ledger: the entry of 0x865458 stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XStateMachine-20261202/proof.json` next to round 133's proof, as for the
   RealUnits rows; no credit.
7. Commit the round. Then record v2 (record v1 is frozen):

   ```
   python tools/recovery_source_revision_history_v2.py build
   python tools/recovery_source_revision_history_v2.py check
   ```

   and commit `decomp/recovered/source-revisions-2.json` (expected: 11 revisions joined, this one the 4th of record v2).
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to 11 and add
   group 5 with `first_revision` 10, `first_layer` `game-template-bodies-XStateMachine-20261202` and as `adapters`
   every data adapter registered in the inventory chain after the RealUnits revision and before this revision. On
   87fa9ce6b these are: anonymous-dynarray-typeinfo-2-20261130, owned-field-relocations-3-20261201,
   class-metadata-witness-5-20261201, compiled-typeinfo-tails-2-20261201, linker-alignment-fill-22-20261201,
   compiled-literal-pools-2-20261201, compiled-body-trailers-2-20261201, owned-field-relocations-4-20261201, plus any
   family INTEG3 registered before this revision; on 93ef81fe6 these six more:
   compiled-typeinfo-library-elements-20261201, system-builtin-typeinfo-20261201, class-metadata-witness-4-20261201,
   initialized-globals-4-20261201, linker-alignment-fill-23-20261202, owned-field-relocations-5-20261202 (14 in all).
   (They pinned the manifest with layer 133 still holding 0x865458; compiled-typeinfo-tails-2 compiles layer 133 for
   its pairings.) The scratch emulation of this step (`.local/wave10/ANONU/tools/scratch_record.py`, also the record
   rows and ledger sources) let the guarded inventory run on scratch: `evidence/rebase/`. Then run the guarded inventory
   (`python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`): the owned total must not
   change.

Then integrate compiled-typeinfo-tails-3-20261202 (its INTEGRATION.md): on this base its discover selects 38 B.
