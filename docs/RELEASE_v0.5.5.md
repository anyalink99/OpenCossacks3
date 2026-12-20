## What's New in v0.5.5

### Large battles on Win64

- Single-player battles can prepare movement for groups of units in parallel. The engine rechecks the affected terrain and collision data before applying a prepared move.
- Native helpers handle common unit script operations, including enemy searches and idle unit updates. The bundled Performance Scripts mod includes the updated idle unit hook.
- The renderer skips an extra copy when animated units are already grouped for drawing. On low unit detail with the fastest graphics preset, a new 3D detail level reduces geometry for very small units in large crowds.
- Extra camera frames between simulation ticks no longer run the full game update a second time.

### Multiplayer and replays

The engine disables speculative movement preparation, idle script throttling and extra camera frames during network games and replay playback. The network protocol is unchanged. Compatibility with the original client has not yet been verified in a live match.

### Performance reports

Press **Ctrl+F11** during a battle to capture a report in `logs/oc3_perf_report.txt` and `logs/oc3_perf_report.json`. The report now shows how many prepared moves were applied, how often paths were reused and which detail levels were drawn.

Performance varies with battle activity and camera position. For a useful comparison, capture the same part of a replay at the same zoom level on both versions.

Use the in-game updater or the complete Win64 package to update the executable and bundled scripts together.
