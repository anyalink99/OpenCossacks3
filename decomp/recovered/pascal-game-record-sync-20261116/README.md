# Game record synchronization

These callbacks connect script variable names, a current or named state, and
tagged, game-object or player handles to the native record manager. The script
root, execution context, state, objects, player and record manager are borrowed
views. The source does not take ownership of any of them.

Native variable lookup, state lookup, handle validation, sync-context access
and record-manager methods remain external boundaries. The exact baseline
source proof is in the experiment. To edit a callback, change `RecordSync.pas`,
rerun the experiment verifier under its shared claim, then build and verify the
aggregate full EXE. Edited behavior and live record/replay operation are not
yet tested; the broader recording subsystem remains incomplete.
