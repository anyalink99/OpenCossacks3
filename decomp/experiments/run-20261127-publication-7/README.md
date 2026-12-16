# FG Seventh Publication — November 27, 2026

Template round 112 (3 game-code procedures, 5,427 Pascal bytes) on top of `f31700ca`: `0079CAD8` (`XStretchBrush`,
nested procedure), `00825714` (`XSpacePartition`, `esp` frame), and `005DAB28` (`XRenderer`) from the final agent wave
of November 26. Two other procedures from that wave (`007730CC`, `00773848`) and giant `0077CC40` were meanwhile
recovered upstream and are excluded here. No data or tooling changes.

```powershell
python decomp/experiments/run-20261127-publication-7/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route replays the proof of the new round, checks the catalog, builds the full EXE via the canonical cache and
compares it against the reference binary, and checks the ledger and coverage map. Established: 4,535,908 / 5,768,048 bytes.
Source edits and in-game behavior verification remain pending.
