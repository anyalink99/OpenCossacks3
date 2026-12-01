# Integrating game-template-bodies-RealUnits-20261201 (source revision, no byte credit)

Proposal by ANON3 (wave 8), 2026-12-01, following ANON2's XTerrainDataLite/OSWZipFile revisions (rebased by DATAR).
Proved on the scratch ROOTs `C:/Temp/anon3/s2` (HEAD 4509b4335) and `C:/Temp/anon3/s4` (HEAD b7c9a5eed): manifest
and `recovery/` of the HEAD by `git archive`, real copies of `tools/` and `decomp/toolchain/`
(`.local/wave8/ANON3/tools/mkscratch.py`). Logs: `.local/wave8/ANON3/evidence/s4-revision-*.log` and `evidence/early-s-s2/revision-*.log`.
Nothing was claimed or committed.

It must land before compiled-typeinfo-tails-2-20261201 if both are taken: that family's discover then owns the
units' five anonymous records (175 B) in addition to its 497 B.

1. Copy the files (all LF):
   * `decomp/recovered/pascal-game-template-bodies-RealUnits-20261201/`: XWideTable.pas, XCollisionMask.pas,
     OSWGui.pas, GameTemplateBodiesRealUnits.dpr, README.md;
   * this directory: build.py, verify.py, selection.json, targets.json, README.md, INTEGRATION.md.

   Do not copy proof.json or inputs-sha256.json. In a fresh clone run `mkdir .local` first (build.py archives under
   `.local/game-template-bodies-RealUnits`).
2. Base check: rounds 133, 136 and 140 must still own 0x5DEA50 (216 B), 0x849FCC (91 B) and 0x86D4D4 (58 B); verify.py
   asserts it.
3. Claim:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-RealUnits-NAME --task "Source revision: TXWideStack/TXCollisionMask/TOSWGuiHitMask bodies in their real units XWideTable, XCollisionMask, OSWGui (3 accepted bodies)"
   ```
4. Freeze:

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-RealUnits-20261201/verify.py --freeze
   ```

   Expected: `{"passed": true, "functions": 3, "bytes": 365, "behavior_tested": false}` (scratch: 10-40 s).
5. Run check mode `verify.py`, then `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 3 rows: 0x5DEA50 from round 133, 0x849FCC from
   round 136, 0x86D4D4 from round 140 (scratch: `evidence/early-s-s2/revision-retirements.log`).
6. Ledger: identical entries whose proof source moves to this layer's label and proof.json; no credit.
7. Commit the round. Then `python tools/recovery_source_revision_history.py build` and `check`, and commit
   `decomp/recovered/source-revisions.json`.
8. Update source-revision-views-20261130/views.json as for the earlier revisions (the data adapters registered
   before this revision see the manifest with it undone) and run the guarded inventory. The owned total must not
   change.

Then integrate compiled-typeinfo-tails-2-20261201 (its INTEGRATION.md): on this base its discover selects 672 B
(497 B without this revision).
