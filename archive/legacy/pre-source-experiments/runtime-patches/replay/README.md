# c3replay — External Replay Timeline for Cossacks 3

`c3replay.exe` is a standalone native application for controlling a replay
already playing in Cossacks 3. It finds `cossacks.exe`, extracts its embedded
controller DLL into a temporary directory, injects it, and connects over a
local named pipe. Neither `c3patch.exe`, a separate DLL, nor changes to
`c3patch.ini` are required.

## Usage

1. Run the single executable `c3replay.exe`.
2. Launch Cossacks 3 and open a replay normally.
3. Use the timeline, Play/Pause, +/-10/+/-60 second steps, 0.5x/1x/2x/4x/10x
   playback speeds, and a separate 2x-20x exact seek speed. Hovering over the
   timeline previews the timestamp and rewind source. Amber ticks mark ready
   checkpoints.

The app can be launched before the game: it waits for the process and attaches
automatically. `c3replay` is a standard window: it appears in the taskbar and
Alt+Tab, is not pinned always-on-top over the game, and takes focus normally.

## How seeking works

- Forward, "Exact" mode: the controller temporarily switches to the selected
  2x-20x speed so commands, production, and unit movement run through full
  simulation ticks. Upon reaching the target, previous speed and pause state
  are restored.
- Forward, "Fast" mode: a replay-consumer hook advances internal clocks in
  small steps while the stock consumer applies packets up to the target time.
  Nearly instantaneous, but unit movement lags behind the applied packets.
- Backward: the controller restores the nearest earlier full world checkpoint
  and then exact-replays only the remaining delta to the target. Checkpoints
  are taken at a configurable replay-time interval (default 150 seconds)
  during both normal playback and exact seeking. By default there is no count
  limit; a limit can be enabled in the UI. Fast package seeking does not
  create checkpoints. Files are stored outside the profile in
  `%TEMP%\c3replay-checkpoints\<PID>`, so they do not appear in the game's
  save list or sync to OneDrive. The current session folder is deleted when
  Cossacks exits while c3replay is open. If both processes crash or c3replay
  is closed before the game, the leftover session is cleaned up on the next
  c3replay launch.
- If no suitable checkpoint exists yet (usually early during a first viewing),
  the fallback reloads the original `.rep` and exact-replays from the start.
  A `.rep` file only contains the initial snapshot and command stream, so an
  unsaved past state cannot be restored otherwise.
- Before releasing the scrubber, the GUI explicitly indicates "from checkpoint
  HH:MM" or "from replay start". The -10/-60 buttons show the same tooltips.
- Outside replay mode, control commands are blocked.

So that fallback rewind knows the filename, it is best to launch `c3replay.exe`
before picking a replay — the controller captures `.rep` automatically.
Forward seeking works even without a captured filename.

Engine time is stored in 1/10-second units; the GUI displays seconds.

## Compatibility and safety

Supports the analyzed 32-bit Steam build `2.0.0.1199` with ASLR disabled.
Before installing hooks, the DLL verifies the exact function signature at
`0x00732078`; on another build it stays connected solely to report a clear
error without patching game code.

The embedded controller makes no network requests and never modifies the
replay file. It uses the game's stock OSWMap13 serializer for temporary
checkpoints. The runtime DLL and log are created in `%TEMP%\c3replay-runtime`.

## Building

```bat
cd replay
build.bat
```

Requires MSVC 2022, Win32 toolchain, and Windows SDK. The build places the
self-contained `c3replay.exe` in `dist/`. The top-level `build_all.bat` also
builds `c3replay`.

## Current MVP boundaries

- Replays are selected inside the game first; an external file picker is not
  needed for the primary workflow and does not bypass the engine's profile
  resolver.
- The first rewind to a region without a checkpoint is slower because it
  reloads the original replay; subsequent rewinds restore from the nearest
  checkpoint.
- Unlimited checkpoint mode consumes temporary disk space during the session;
  a limit can be configured in the UI for long sessions.
- If the game updates, addresses and signatures must be refreshed.
