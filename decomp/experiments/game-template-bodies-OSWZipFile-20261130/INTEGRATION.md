# Integrating game-template-bodies-OSWZipFile-20261130 (source revision, no byte credit)

## Wave 8 rebase (DATAR, 2026-12-01): current base

Re-proved on the scratch ROOT `C:/Temp/datar/s` (manifest and `recovery/` of HEAD f0dc7da75 = origin/main bd75a9cf9
+ coverage map, rounds 327-329, alignment fill batch 21 and compiled literal pools), after the DATA7 families and initialized-globals-3 (`.local/wave8/DATAR/tools/
chain_anon.sh`, logs `.local/wave8/DATAR/evidence/`). ANON's SteamAPP revision and anonymous-dynarray-typeinfo v1 are
committed on this base, so their steps below are done. Run `mkdir .local` in a fresh clone first (build.py writes its
archive under `.local/game-template-bodies-<unit>`).

Result: `--freeze` and check mode pass (1 function, 443 B, `revision-OSWZipFile-*.log`); retirements as in the
XTerrainDataLite revision's note. Steps 7-8 need the integrator's commits (see there).


Proposal by ANON2 (wave 7), 2026-11-30. Proved on the scratch ROOT `C:/Temp/anon2/s`. It is independent of the
other revisions (other layers, other VAs). It must land before anonymous-dynarray-typeinfo-2-20261130.

1. Copy the files. All are LF.
   * `decomp/recovered/pascal-game-template-bodies-OSWZipFile-20261130/`: OSWZipFile.pas,
     GameTemplateBodiesOSWZipFile.dpr, README.md.
   * This directory: build.py, verify.py, selection.json, targets.json, README.md.

   Do not copy proof.json or inputs-sha256.json.
2. Base check: game-template-bodies-228-20261123 must still own 0x4A1174 (443 B). verify.py asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-OSWZipFile-NAME --task "Source revision: TZipFile.AddFile in the real unit OSWZipFile (1 accepted body)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-OSWZipFile-20261130/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 1, "bytes": 443, "behavior_tested": false}`.
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 1 row from layer 228.
6. Ledger: an identical entry whose proof source moves to this layer's label and proof.json; no credit.
7. Commit the round. Then run `python tools/recovery_source_revision_history.py build` and `check`, and commit
   `decomp/recovered/source-revisions.json`.
8. Update source-revision-views-20261130/views.json as for the XTerrainDataLite revision (INTEGRATION.md
   step 8), and run the guarded inventory. The owned total must not change.
