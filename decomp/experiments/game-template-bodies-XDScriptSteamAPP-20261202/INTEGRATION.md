# Integrating game-template-bodies-XDScriptSteamAPP-20261202 (source revision, no byte credit)

Proposal by ANONA (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anona/s` (HEAD 91d7939b2, mutable files
from `git archive`, `.local/wave11/ANONA/tools/mkscratch.py`). Logs: `.local/wave11/ANONA/evidence/xsa/`. Nothing was
claimed or committed. It is independent of other wave-11 proposals (own bodies, rounds 270/277, own unit).

It must land before compiled-typeinfo-tails-9-20261202 (that family's records are emitted by this revision's compile).

1. Copy the files (all LF, byte for byte) from `.local/wave11/ANONA/proposal/decomp/`:
   * `recovered/pascal-game-template-bodies-XDScriptSteamAPP-20261202/`: XDScriptSteamAPP.pas, OSWModLibrary.pas,
     OSWMisc.pas, OSWCadencer.pas, OSWVectorLists.pas, OSWPersistentClasses.pas, dsBase.pas, steamwraptypes.pas,
     GC00705024_CL2.pas, GameTemplateBodiesXDScriptSteamAPP.dpr, README.md;
   * `experiments/game-template-bodies-XDScriptSteamAPP-20261202/`: build.py, verify.py, selection.json, targets.json,
     README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json (the proposal has none). In a fresh clone run `mkdir .local` first
   (the builder archives under ROOT/.local).
2. Base check: round 270 must still own 0x70444C (190 B, `GB0070444C_CL2.TSteamCallbacksManager.sub_0070444C`) and
   round 277 0x705024 (712 B, `GB00705024_CL2.TSteamCallbacksManager.sub_00705024`); verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XDScriptSteamAPP-NAME --task "Source revision: two TSteamCallbacksManager routines in their real unit XDScriptSteamAPP (2 accepted bodies)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XDScriptSteamAPP-20261202/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 2, "bytes": 902, "behavior_tested": false}` (35 s on scratch).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 0x70444C from round 270 and 0x705024 from round 277
   (layer indexes 1374 and 1381 on 91d7939b2) to the new layer (index 1462 there): `evidence/xsa/revision-retirements.log`.
6. Ledger: the entries of the two VAs stay identical except that their proof sources name this layer's label and
   `decomp/experiments/game-template-bodies-XDScriptSteamAPP-20261202/proof.json` next to their round's proof; no credit.
7. Commit the round. Then record v2: `python tools/recovery_source_revision_history_v2.py build` and `check`; commit
   `decomp/recovered/source-revisions-2.json` (17 revisions joined if this is the first revision after the
   XStretchGroupCollection revision; its revision index is then 16).
8. Views v2 (`decomp/experiments/source-revision-views-20261201/views.json`): set `recorded_revisions` to the joined
   count (17 in that case) and add a group with `first_revision` 16 (this revision's index), `first_layer`
   `game-template-bodies-XDScriptSteamAPP-20261202` and the adapters registered after the XStretchGroupCollection
   revision: at 91d7939b2 these are class-metadata-witness-7-20261202, compiled-typeinfo-tails-7-20261202,
   compiled-typeinfo-tails-8-20261202, initialized-globals-5-20261202, initialized-globals-6-20261202 and
   owned-field-relocations-6-20261202, plus every adapter INTEG4 registers before this revision lands. If another
   revision (for example ANONB's) lands first, use its index + 1 and only the adapters registered after it.
   Then run the guarded inventory: the owned total must not change.

Then integrate compiled-typeinfo-tails-9-20261202 (its INTEGRATION.md): on this base its discover selects 86 B.

Reservations: ANONA uses compiled-typeinfo-tails-9, -11, -13, -15 (odd numbers); ANONB the even numbers from -10
(`.local/wave11/ANONA/SPLIT.txt`).
