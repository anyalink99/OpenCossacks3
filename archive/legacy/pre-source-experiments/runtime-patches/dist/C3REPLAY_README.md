# c3replay — Quick Start

Only a single file is needed to run: `c3replay.exe`.

1. Launch `c3replay.exe` — either before or after starting Cossacks 3.
2. Open the desired replay in the game.
3. Control the timeline from c3replay: Play/Pause, +/-10/+/-60 seconds,
   dragging the scrub position, 0.5x-10x playback speed, and a separate
   2x-20x exact seek speed. Hovering over the timeline previews the timestamp.
   Amber ticks mark ready checkpoints, and the status line below the bar
   indicates in advance whether a rewind will restore from a checkpoint or
   from the beginning of the replay.

The c3replay window is a standard window: it appears in the taskbar and
Alt+Tab, and is not pinned always-on-top over the game.

If c3replay is launched before selecting a replay, the `.rep` filename is
captured automatically. Typically, rewinding restores the nearest automatic
checkpoint and replays only the remaining delta to the target time. Checkpoints
are created at a configurable interval (default 150 seconds) during normal
playback and exact seeking. By default there is no checkpoint count limit; one
can be enabled in the UI. Fast batch seeking does not create checkpoints. Files
are stored in `%TEMP%\c3replay-checkpoints\<PID>` and do not appear in the
game's save list. They are cleaned up when the game exits or as a stale session
on the next c3replay launch. If no checkpoint exists before the target time,
the replay is loaded once from the start.

`c3patch.exe` and edits to `c3patch.ini` are not required. Supported build:
Cossacks 3 `2.0.0.1199` (x86). The embedded controller and diagnostics are
extracted into `%TEMP%\c3replay-runtime`.

Sources and technical documentation: `replay/README.md`.
