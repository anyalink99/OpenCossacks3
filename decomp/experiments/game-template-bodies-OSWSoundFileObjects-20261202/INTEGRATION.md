# Integrating game-template-bodies-OSWSoundFileObjects-20261202 (source revision, no byte credit)

Proposal by ANONB (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonb/s`: HEAD 6b67789af with ANONB's
XPath revision and compiled-typeinfo-tails-10-20261202 installed first, then this one. Logs:
`.local/wave11/ANONB/evidence/sound/`. Nothing was claimed or committed. It does not depend on the XPath deliverable
(other bodies, other unit; round 96 loses one row to each revision, rows 0x85BE98 and 0x5134F0); only the revision
index and the views group below assume that it lands after it.

It must land before compiled-typeinfo-tails-12-20261202 (that family's records are emitted by this revision's
compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONB/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-OSWSoundFileObjects-20261202/`: OSWApplicationFileIO.pas,
     OSWSoundFileObjects.pas, GameTemplateBodiesOSWSoundFileObjects.dpr, README.md;
   * `experiments/game-template-bodies-OSWSoundFileObjects-20261202/`: build.py, verify.py, selection.json,
     targets.json, README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none; the freeze writes them).
2. Base check: round 96 must still own 0x5134F0 (70 B, `GB005134F0.TX.sub_005134F0`) and round 142 0x5135C8 (245 B,
   `GB005135C4t.TOgg.sub_005135C4`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-OSWSoundFileObjects-NAME --task "Source revision: the MP3 and OGG loaders in their real unit OSWSoundFileObjects (2 accepted bodies)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-OSWSoundFileObjects-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 2, "bytes": 315, "behavior_tested": false}` (scratch: 12 s,
   `evidence/sound/freeze.log`).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x5134F0 from round 96 and 0x5135C8 from round 142
   (layer indexes 1191 and 1241 on 6b67789af) to the new layer (`evidence/sound/retirements.log`, which also lists
   the XPath revision's 0x85BE98 against the same HEAD base).
6. Ledger: the entries of the two VAs stay identical except that their proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-OSWSoundFileObjects-20261202/proof.json` next to their round's proof; no
   credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json`.
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count and, if adapters were registered after the previous revision, add a group with `first_revision` = this
   revision's joined index, `first_layer` `game-template-bodies-OSWSoundFileObjects-20261202` and those adapters. After
   the XPath revision those are compiled-typeinfo-tails-10-20261202 plus anything registered in between (on scratch:
   group first_revision 17 with tails-10). Then run the guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-12-20261202 (its INTEGRATION.md).

Not part of it: OSWSoundFileObjects `.4` (TOSWWAVFile's data, 44 B) stays unowned: its loader 0x513284 is the only row
of round 294 (source revision v1 requires the revised layer to keep a row), and its CreateCopy 0x51323C calls the
fork's virtual TDataFile.CreateCopy, which this layer would have to declare with a placeholder body (V2 not approved).
