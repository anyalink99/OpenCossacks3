# FG Fifth Publication — November 26, 2026

Template rounds 82–95 (2,284 game-code procedures, 231,915 Pascal bytes) on top of `9b8c86e7`. Agent waves 13–21:
small and large indexed procedures, retries using dcc32 rules derived from compiler experiments, `case` jump tables
(round 84, strict profile `d7-guarded-dense-case-v1`, installed via the `fixed_image_cases` case dispatcher),
procedures with `try`/`except` (rounds 85 and 95), nested procedures (rounds 91–93), off-index procedures from the
working index (rounds 87–89), and newly discovered entries from relocated addresses and call targets (rounds 94–95).
No data changes (`batch.json` has no data layers). Reviewed historical inputs: discovery prover `tools/d7_lifter/probe.py`
(reverted to strict case-table profile) and `tools/d7_lifter/check_frozen.py` (CRLF matching the committed blob).

```powershell
python decomp/experiments/run-20261126-publication-5/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route replays proofs for all new rounds, checks the catalog, builds the full EXE via the canonical cache and
compares it against the reference binary, and checks the ledger and coverage map. Established: 4,203,926 / 5,768,048 bytes.
Source edits and in-game behavior verification remain pending.
