# Checkpoint Handoff and Batch Claim Closing

If publication permission is already held, run `validate` and `publish` under a single active `main-publication-window`. If the local checkpoint's window has already been released, acquire a new one and adopt the verification onto it.

```powershell
python tools/recovery.py claim --actor ACTOR --task "Publish verified HEAD" --resource main-publication-window
python decomp/experiments/publication-handoff-20261119/publication.py adopt-checkpoint --claim NEW_WINDOW --from-claim RELEASED_WINDOW
python tools/recovery.py publish --claim NEW_WINDOW
```

Adoption supports saved `iteration126` checkpoints from the same clone. It requires a clean working tree, the same `HEAD`, the same `origin/main`, access to both claims, and the saved detached checkout with the EXE and logs. The command repeats the pinned-input audit, checks completed proofs, and verifies the size and SHA-256 of the full EXE. The original receipt is preserved, while the new receipt stores a reference and hashes of the reused records. Publication is performed by the standard guard. If inputs have changed or the archive is incomplete, run `validate --claim NEW_WINDOW`.

Once ranges appear in the remote ledger, close all fully accepted claims in a single update to the `recovery-coordination` branch:

```powershell
python decomp/experiments/publication-handoff-20261119/publication.py finish-many --claim FIRST_VA_CLAIM --claim SECOND_VA_CLAIM --reason "Accepted in main"
```

List only claims belonging to your clone that are completely covered by `origin/main`. Authority, state, and full interval coverage are checked for each claim. If even one claim fails validation, the entire request is rejected. Retrying after an interruption preserves the reasons and timestamps of already-finished claims. On contention, standard transactional retry with fresh state read is used.

Run local regressions with an isolated Git remote via `python decomp/experiments/publication-handoff-20261119/test_publication.py`.
