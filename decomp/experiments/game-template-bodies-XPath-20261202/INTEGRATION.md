# Integrating game-template-bodies-XPath-20261202 (source revision, no byte credit)

Proposal by ANONB (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonb/s` (HEAD 6b67789af; built by
`.local/wave11/ANONB/tools/mkscratch.py --fresh`, manifest and ledger from the committed HEAD, HEAD's inventory.py).
Logs: `.local/wave11/ANONB/evidence/xpath/`. Nothing was claimed or committed. Independent of every earlier revision
(other body, other round, other unit); only the revision index and the views group below depend on the landing order.

It must land before compiled-typeinfo-tails-10-20261202 (that family's records are emitted by this revision's
compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONB/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-XPath-20261202/`: OSWPersistentClasses.pas (identical to the
     XStretchGroupCollection revision's copy of META4's declaration), XPath.pas, GameTemplateBodiesXPath.dpr, README.md;
   * `experiments/game-template-bodies-XPath-20261202/`: build.py, verify.py, selection.json, targets.json, README.md,
     INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none; the freeze writes them).
2. Base check: round 96 must still own 0x85BE98 (113 B, `GB0085BE98.TX.Destroy`, proved outside the index); verify.py
   asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XPath-NAME --task "Source revision: TXPath.Destroy in its real unit XPath (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XPath-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 113, "behavior_tested": false}` (scratch: 16 s,
   `evidence/xpath/XPath-freeze.log`).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x85BE98 from round 96 (layer index 1191 on
   6b67789af) to the new layer (index 1462 there; `evidence/xpath/retirements.log`).
6. Ledger: the entry of 0x85BE98 stays identical except that its proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XPath-20261202/proof.json` next to round 96's proof (as for 0x792260 of
   the XStretchBrush revision); no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json` (17 revisions joined if this is the first revision after the
   XStretchGroupCollection revision; ANONA's revisions of wave 11 may land before it).
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count and add a group with `first_revision` = this revision's joined index (16 when it is the first wave-11
   revision), `first_layer` `game-template-bodies-XPath-20261202` and the adapters registered after the previous
   revision. On 6b67789af those are: class-metadata-witness-7-20261202, compiled-typeinfo-tails-7-20261202,
   compiled-typeinfo-tails-8-20261202, initialized-globals-5-20261202, initialized-globals-6-20261202,
   owned-field-relocations-6-20261202; on 91d7939b2 also linker-alignment-fill-24-20261202; plus anything registered
   in between. If another wave-11 revision lands first with its own group, this revision needs a group only for the
   adapters registered after that revision (none: no group). Then run the guarded inventory: the owned total must not
   change (scratch: 5,593,135 on 6b67789af before and after, `evidence/xpath/inventory-revision.log`).

Then integrate compiled-typeinfo-tails-10-20261202 (its INTEGRATION.md).
