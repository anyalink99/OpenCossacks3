# Integrating game-template-bodies-XTerrainDataLite-20261130 (source revision, no byte credit)

## Wave 8 rebase (DATAR, 2026-12-01): current base

Re-proved on the scratch ROOT `C:/Temp/datar/s` (manifest and `recovery/` of HEAD f0dc7da75 = origin/main bd75a9cf9
+ coverage map, rounds 327-329, alignment fill batch 21 and compiled literal pools), after the DATA7 families and initialized-globals-3 (`.local/wave8/DATAR/tools/
chain_anon.sh`, logs `.local/wave8/DATAR/evidence/`). ANON's SteamAPP revision and anonymous-dynarray-typeinfo v1 are
committed on this base, so their steps below are done. Run `mkdir .local` in a fresh clone first (build.py writes its
archive under `.local/game-template-bodies-<unit>`).

Result: `--freeze` and check mode pass (2 functions, 197 B, `revision-XTerrainDataLite-*.log`); retirements on this
base: 3 rows together with OSWZipFile (layer 96 -> XTerrainDataLite, layer 136 -> XTerrainDataLite, layer 228 ->
OSWZipFile), ordinary prefix equal after normalization (`revision-retirements.log`). Steps 7-8 (commit, history
record, views.json group) need the integrator's commits; without them the guarded inventory refuses the scratch
(`.local/wave8/DATAR/evidence-88a49837a/inventory-A.log`, first run on 88a49837a: unrecorded source revision layers), as expected.


Proposal by ANON2 (wave 7), 2026-11-30. Proved on the scratch ROOT `C:/Temp/anon2/s`, after ANON's SteamAPP
revision and v1 family. It does not depend on them (other layers, other VAs) and may land before or after
them, but it must land before anonymous-dynarray-typeinfo-2-20261130.

1. Copy the files. All are LF.
   * `decomp/recovered/pascal-game-template-bodies-XTerrainDataLite-20261130/`: XTerrainDataLite.pas,
     GameTemplateBodiesXTerrainDataLite.dpr, README.md.
   * This directory: build.py, verify.py, selection.json, targets.json, README.md.

   Do not copy proof.json or inputs-sha256.json; `--freeze` writes them.
2. Base check: game-template-bodies-96-20261123 must still own 0x59B724 (92 B) and
   game-template-bodies-136-20261123 must own 0x59BA44 (105 B). verify.py's ownership check asserts it.
3. Claim, with a resource as for the earlier revision rounds:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-XTerrainDataLite-NAME --task "Source revision: TXTerrainDataLite.Destroy and 0x59BA44 in the real unit XTerrainDataLite (2 accepted bodies)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-XTerrainDataLite-20261130/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 2, "bytes": 197, "behavior_tested": false}` (12 s on the scratch).
5. Run check mode `verify.py` (it passed on the scratch), then `python tools/project_manifest.py pack` and
   `check`. `recovery_source_revision.retirements(base, new)` must report 2 rows: one from layer 96 and one from
   layer 136. On the scratch it reported 145 together with ANON's 143, and the prefix was equal after
   normalization (`.local/wave7/ANON2/evidence/revision-retirements.log`).
6. Ledger as for round 290 and the SteamAPP revision: identical entries whose proof source moves to this
   layer's label and proof.json. No credit is added.
7. Commit the round. Then run `python tools/recovery_source_revision_history.py build` and `check`, and commit
   `decomp/recovered/source-revisions.json`.
8. In `decomp/experiments/source-revision-views-20261130/views.json`, raise `recorded_revisions` and add a group
   for this revision that lists the storage adapters registered after the previous revision (as ANON's
   INTEGRATION.md step 7 describes). Run the guarded inventory; the owned total must not change.
9. Documentation: the layer README (included), PROGRESS/RECOVERY_HISTORY notes as for earlier revisions.
