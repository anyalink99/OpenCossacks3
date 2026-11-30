# Integrating the SteamAPP source revision (step 1 of 2)

Proposal by ANON (wave 6), 2026-11-30. The repository, Git state and coordination branch were not changed,
and no claim was made. The proof ran on the scratch ROOT `C:/Temp/anon/s`. That ROOT holds junctions to the
working tree and a copy of project.json taken at 20:17, when the tree had 1,409 layers (round 304 plus the
data families of the day). Logs: `.local/wave6/ANON/evidence-revision-*.log`.

This round must land **before** anonymous-dynarray-typeinfo-20261130 (step 2), because that family's
witness is this layer's compile.

## Files

Copy the files as they are; all are LF:

* `decomp/recovered/pascal-game-template-bodies-SteamAPP-20261130/`:
  * `XDScriptSteamAPP.pas`;
  * the companion units `OSWMisc`, `OSWCadencer`, `OSWVectorLists`, `OSWPersistentClasses`, `dsBase`,
    `OSWModLibrary` and `steamwraptypes`;
  * `GameTemplateBodiesSteamAPP.dpr`;
  * `README.md`.
* `decomp/experiments/game-template-bodies-SteamAPP-20261130/`:
  * `build.py`, `verify.py`;
  * `selection.json` (143 rows, each with `revises`);
  * `callback-entries.json` (all 145 slots);
  * `targets.json`;
  * `README.md`.

Do not copy proof.json and inputs-sha256.json from the scratch. `--freeze` writes them on the integration
base.

## Steps

1. Check the base. The three earlier layers must still hold their rows unchanged:
   * game-template-bodies-SteamEvents-20261124: 126 rows;
   * game-template-bodies-SteamEventRecords-20261124: 18 rows;
   * game-template-bodies-167-20261123: 7 rows, with slot 80 at 0x6FFCAC.

   No other layer may own a VA in selection.json. verify.py's ownership check asserts both.
2. Claim. The resource name follows the earlier revision rounds:

   ```
   python tools/recovery.py claim --actor NAME --resource source-revision-SteamAPP-NAME --task "Source revision: XDScriptSteamAPP callback adapters in one unit with the real TSteamCallbacksManager (143 accepted bodies)"
   ```
3. Freeze. This is the first install: it compiles and proves 143 rows, appends the layer with
   `source_revision`, and drops the 143 retired rows from their layers. It took 21 s on the scratch ROOT.

   ```
   python tools/recovery.py run --claim ID -- python decomp/experiments/game-template-bodies-SteamAPP-20261130/verify.py --freeze
   ```

   Expected output: `{"passed": true, "functions": 143, "bytes": 27308, "behavior_tested": false}`.
4. Check mode. Run `python decomp/experiments/game-template-bodies-SteamAPP-20261130/verify.py`; it must
   pass. Then pack and check the manifest with `python tools/project_manifest.py pack` and `check`.
   `recovery_source_revision.retirements(base, new)` must report 143 retired rows:
   * 125 from SteamEvents;
   * 17 from SteamEventRecords;
   * 1 from layer 167.

   It was run on the scratch ROOT; see `evidence-revision-retirements.log`.
5. Ledger. Record the 143 VAs as round 290 did: identical entries whose proof source moves to the new
   layer's label and this proof.json. No credit is added.
6. Commit the round. Then run:

   ```
   python tools/recovery_source_revision_history.py build
   python tools/recovery_source_revision_history.py check
   ```

   Commit `decomp/recovered/source-revisions.json` as for round 290.
7. Update the inventory views.
   * In `decomp/experiments/source-revision-views-20261130/views.json`, set `recorded_revisions` to 7.
   * Add a group with `first_revision` 6 and `first_layer` game-template-bodies-SteamAPP-20261130. It lists
     every storage adapter registered after round 290 and before this round, for example the
     class-metadata-witness, MIDX and initialized-globals families.
   * Then run the guarded inventory. The owned total must not change, because a revision adds no bytes.
8. Documentation: the layer README, CAMERA/PROGRESS notes as for the earlier revision rounds, and
   RECOVERY_HISTORY.

## Notes

* **Two rows stay.** Slot 144 (0x703770) stays in SteamEvents and slot 143 (0x703654) in SteamEventRecords,
  because tools/recovery_source_revision.py requires a revised layer to keep at least one row. The new unit
  compiles both, so the unit's anonymous-type ordinals are complete.
* **Builder.** build.py is SteamEvents' builder with two additions:
  * round 167's d7-large-body-bounds-v1 fallback, which slot 80's stack-probed 9.6 KB argument copy needs;
  * round 290's handling of stock overloads in the MAP. `System.AddModuleUnloadProc` is linked twice,
    because the unit now uses Classes. Ambiguous names are dropped, and the builder asserts that none is a
    target or the finally handler.
* **No other actor's claim** lies in 0x6FB224..0x70385F (status snapshot of 20:23, 79 active claims).
