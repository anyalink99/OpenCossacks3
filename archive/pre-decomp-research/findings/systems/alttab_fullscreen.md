# Alt-Tab: Crash on Load + Desync in Match

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: 2026-05-20. **IMPORTANT CORRECTION** — see §"Three Display Modes" below.
The initial hypothesis (exclusive fullscreen `ChangeDisplaySettings`)
covers only `dmFullScreen` mode. The bugs are observed in the default
`dmWindowFullScreen` (borderless) mode, where `ChangeDisplaySettings` is NOT
called — there the cause lies in focus-loss handling, not yet fully analyzed.

## Symptoms

1. **Alt-tab during match loading** → the game may crash / behave erratically.
2. **Alt-tab during a match** → desynchronization (desync) with other players.

Observed in **`dmWindowFullScreen`** (borderless fullscreen window) mode —
the game's default.

## Three Display Modes (`profile.script`)

| Mode | Meaning | `ChangeDisplaySettings`? |
|---|---|---|
| `dmFullScreen` | exclusive fullscreen | **YES** (changes desktop resolution) |
| `dmWindow` | windowed with border | no |
| `dmWindowFullScreen` | borderless fullscreen window, **default** | **no** |

Log line `OnResize : mode=3` = `dmWindowFullScreen`.

Direct evidence that GSC knew about context crashes (`profile.script:221`):
```pascal
if (GetDisplayMode='dmFullScreen') and (displaymode='dmWindow') then
  SetDisplayMode('dmWindowFullScreen'); // first, ... without crash
```

## ⚠ Correction to Hypothesis

The section below about `ChangeDisplaySettingsA` applies ONLY to
`dmFullScreen`. The user plays in `dmWindowFullScreen`, where no
resolution flip occurs. Therefore:
- The `borderless` plugin (no-op CDS) is a **no-op** for borderless users
  (CDS is never called → nothing to suppress). Useful only for `dmFullScreen`.
- The real cause of alt-tab crashes/desyncs in borderless mode is
  **focus-loss handling** (`WM_ACTIVATEAPP` / `Application.OnDeactivate` /
  main-loop pause-throttle + GL viewport on minimize). **Not yet fully
  analyzed** — next pass.

Candidates for RE of the focus path (Delphi VCL `WndProc`):
- `0047.c:7030/7079` — `WndProc` handlers with `IsIconic` + `SetActiveWindow` + `DefWindowProcA`
- main game loop: does it gate `cadencer.Progress` on active-state?
- cadencer `sleep_length_ms` (`+0x44`) — does it change on defocus?

## Root Cause: Exclusive Fullscreen via `ChangeDisplaySettings`

C3 uses **true exclusive fullscreen** — it changes the Windows desktop
resolution:

| Function | Address | What It Does |
|---|---|---|
| `FUN_0057a5a4` | `0x0057a5a4` | selects/applies mode, `ChangeDisplaySettingsA(&mode, 6)` (`TEST\|FULLSCREEN`) |
| `FUN_0057a890(modeIdx, freq)` | `0x0057a890` | **set fullscreen**: `ChangeDisplaySettingsA(&mode, 4)` (`CDS_FULLSCREEN`) |
| `FUN_0057a958` | `0x0057a958` | **restore desktop**: `ChangeDisplaySettingsA(NULL, 4)` |

The window is created with style **`WS_POPUP`** (`0x80000000`, see `0057.c:6006`) —
a borderless popup stretched to the chosen resolution.

GL context: `wglMakeCurrent` on the window DC (`0057.c:6445`).

## Why Alt-Tab Breaks Things

Exclusive fullscreen means the app "owns" the display. On alt-tab:
1. Windows forcibly takes back the display, **restores the native desktop
   resolution**, and minimizes/deactivates the popup.
2. On re-focus, the game calls `FUN_0057a890` → `ChangeDisplaySettings`
   again → reclaims the display and flips the resolution back.

**Crash on load:** if the resolution flip / GL context loss happens while
the game is still creating resources (textures/buffers for the loading
match), some code hits invalid GL state → AV.

**Desync in match:** on alt-tab the window deactivates. Between deactivation
and re-focus, the game loop is either throttled (Windows throttles background
fullscreen apps) or rendering stalls while the cadencer accumulates time.
On re-focus, the cadencer gets a huge `elapsed` → large `current_dt` (`+0xc0`).
In server-authoritative C3, this causes "quantum tunneling" (see
[collision_and_cadencer.md](collision_and_cadencer.md)) — unit positions on
this client jump differently than on the server → divergence until the next
sync, and if a unit tunnels through an obstacle or alters its path, the
topology/route divergence becomes persistent.

That covers `dmFullScreen`. The prototype `borderless` plugin (no-op CDS)
was built and **deleted** — useless for borderless users (CDS is never
called). If needed for `dmFullScreen`, it can be recovered from git history
(the `alttab_fullscreen` commit).

## Real Problem: Focus Loss in `dmWindowFullScreen` (Partially Analyzed)

Default mode. `WS_POPUP` window filling the screen; resolution does not
change. On alt-tab there is NO device loss / res flip. Yet both the
load-time crash and in-match desync STILL reproduce. Thus the cause is what
the engine does on **window focus loss**:

Hypotheses (investigation order decided 2026-05-20):

### 1. Focus Loss → Cadencer Pause → Catch-Up Spike (→ Desync) ✓ ANALYZED

**Confirmed by decompiling `_TCadencer_Progress` (`0x0050b090`):**

Line 33: all of `Progress` is gated by an active flag:
```c
if ((-1 < *(int*)(cad + 0x90)) && (*(char*)(cad + 0x40) != 0)) { ...tick... }
```
- `cad+0x40` = **active flag**. Set to `0` on `WM_ACTIVATEAPP`(deactivate),
  to `1` on activate (`WndProc` `0x0047ba80`, msg `0x1c` → `FUN_0047b888`/`FUN_0047b898`).
- On alt-tab: `cad+0x40 = 0` → `Progress` is **completely skipped**, and
  `cad+0xa8` (`last_time`) stays frozen.

On re-focus: `current_dt (+0xc0) = now (+0xc8) − last_time (+0xa8)` =
**the entire duration of the alt-tab**. Next (lines 88–128):
- **If `max_step (+0x60) > 0`:** `current_dt` is clamped to `+0x60`,
  excess time is DISCARDED (`+0xc8 = +0xa8 + clamped_dt`), and the subtick
  loop runs once. → spike is absorbed, **no catch-up** → no desync.
- **If `max_step == 0` (default?):** clamp is skipped → `current_dt` is
  huge → the subtick loop (lines 125–128) `while (clamped <= local_14)`
  runs `elapsed/substep` times → **catch-up spiral** → local simulation
  diverges from the server → quantum tunneling (`collision_and_cadencer.md`)
  → persistent desync.

### FIX for Desync: Set Cadencer `max_step` (`+0x60`) to a Small Value

Pointer chain to the cadencer (see `meta/global_state.md` §1–2):
```
root = GetDMScriptRoot()          // @ 0x705944
sub  = *(root + 0x4c)             // TGameSubManager
cad  = *(sub  + 0x70)             // TCadencer
cad + 0x60 = max_step (double)    // ← write here, e.g. 0.1 (sec game-time)
```
There is NO native `SetCadencerMaxStep` (only `Mode`/`SleepLength`/
`TimeMultiplier` @ `0x006b3c40/c90/ce0`) → requires a **raw write** to `cad+0x60`.

Effect: the re-focus spike is clamped and excess time is discarded (the
world does not "replay" the alt-tab → server sync corrects positions).
**Bonus:** also fixes general tunneling on weak PCs
(`desync_sources.md` §C, rank #1).

Implementation: `cadencer_cap` plugin (raw write, INI-gated, default-off,
saves/restores original value, validates pointers). Risk: raw write into a
sim-critical struct — test carefully.

### BETTER MP Solution: Synchronized Pause (`WritePause`)

**C3 HAS built-in networked pause.** `ExecuteState('WritePause')`
(`writepause.inc`):
- offline/server → `SetProgressingPauseMode(not pause)`
- online → sends a `ReadPause` record packet → server broadcasts it →
  pauses **synchronously for ALL players**.

Anti-abuse is built in (`onshortcut.inc` "Pause"/"Ctrl+Shift+P"):
`gc_pause_countlimit = 4` pauses per `gc_pause_timelimit = 120` sec;
exceeding it disallows pausing.

**Idea (`pause_on_alttab` plugin):** on focus loss, call `WritePause` →
the match pauses for everyone together → nobody falls behind → **desync
is structurally impossible** (better than `cadencer_cap`, which only caps
the spike of an already-lagging client). On focus regain, unpause.

Focus detection = the same `cad+0x40` (active byte). Guards in DWS eval are
atomic: `if not GetProgressingPauseMode then WritePause` (pause),
`if GetProgressingPauseMode then WritePause` (unpause).

`cadencer_cap` vs `pause_on_alttab`:
- `cadencer_cap` — client does NOT pause, dt spike is clamped, re-syncs.
  Also good for slow-PC tunneling. Does not needlessly pause SP.
- `pause_on_alttab` — entire match pauses synchronously. Ideal for co-op /
  casual MP. In rated matches auto-pause on alt-tab is a matter of taste
  (and rate-limited).
- Can use either or both (both default-off).

**Other candidates:** reset `cad+0xa8 = now` only on the active `0→1`
transition (targeted), though `max_step` is simpler.

## Remaining Issue: Alt-Tab During LOADING (Not Ideal, But Does Not Crash)

Map-gen (`dogenerate.inc`) pumps `ApplicationProcessMessages` dozens of
times → alt-tab works there. "Cannot switch away" happens during the
**native resource-load phase** (textures/models in C++/native code), which
does NOT pump messages → blocks alt-tab for those seconds. The crash is
gone (`cadencer_cap`). Making it "ideal" would mean injecting a message
pump into the native load loop (main-thread engine hook; cannot be done
cleanly from a worker-thread plugin). Low priority since there is no crash.

### 2. GL Viewport on Minimize (→ Crash on Load)
Borderless `WS_POPUP` can be minimized on alt-tab → client area `0×0` →
`glViewport(0,0)` / FBO recreation during resource loading → AV.
**Where to look:** `WM_SIZE` handler, `glViewport` call sites, `IsIconic`
guard around render/resize.

## Cross-References
- `collision_and_cadencer.md` — dt / quantum tunneling
- `desync_sources.md` §C — variable-dt desync
- `freeze_glitch.md` — sync-wait (separate issue)
