# In-Game Replay Toolbar, Timeline Scrubber & Observer HUD (`XReplayHudController`)

**Module:** [`src/engine_ext/XReplayHudController.pas`](../../src/engine_ext/XReplayHudController.pas)  
**Target Toolchains:** Free Pascal 3.2.2 (`x86_64-win64`, `-Mdelphi`) **and** Borland Delphi 7.1 (`DCC32.EXE`, `i386-win32`)  
**Dependencies:** Standard RTL only (`SysUtils`, `Classes`) — zero VCL, LCL, OpenGL, or `XReplayScrubber` compile-time dependencies.

---

## 1. Motivation

Classic Cossacks 3 replay playback (`XRecordManager.pas`) offers forward-only playback with minimal playback controls and no caster/observer UI. Modern RTS esports and replay analysis workflows (StarCraft II, Age of Empires II DE / IV) expect:

1. **Instant transport & bi-directional scrubbing:** Play/Pause, fine-grained speed stepping (`0.25x` through `32.0x`), bi-directional time skips (`±10s`, `±30s`, `±60s`), single-tick frame stepping (`,` / `.`), and click/drag timeline scrubbing with hover timestamp & delta previews.
2. **Event & Battle Bookmark Navigation:** Jumping cleanly between auto-detected battles, century advances, town falls, or custom user bookmarks (`[` / `]` / `B`).
3. **Pro RTS Observer Overlay (`TObserverHudState`):** Instant Player POV & Fog-of-War switching (`F1..F8`, `F9` / `0`, `F`) alongside 6 live-sorted comparison tabs (`Overview`, `Economy`, `Army`, `Production`, `APM`, `Upgrades`) tailored to Cossacks 3's 6-resource economy (`Food`, `Wood`, `Stone`, `Gold`, `Iron`, `Coal`) and 17th/18th Century progression.

`XReplayHudController.pas` implements the complete UI-agnostic controller, state model, hotkey/mouse dispatcher, and text HUD formatters in a single standalone unit that plugs straight into `XReplayScrubber.TReplayScrubber` without any compile-time dependency race.

---

## 2. Decoupled Transport Architecture (`IReplayTransport`)

To keep `XReplayHudController` 100% standalone while enabling zero-friction integration with `XReplayScrubber.TReplayScrubber` (or `TXRecordManager`), all replay playback operations go through `IReplayTransport`:

```pascal
type
  IReplayTransport = interface(IInterface)
    ['{6A4E3B7D-9F1C-4C2A-8B5D-7E3A2F1C9057}']
    function GetCurrentTick: Int64;
    function GetTotalTicks: Int64;
    function GetTicksPerSecond: Double;
    function GetIsPaused: Boolean;
    procedure SetPaused(APaused: Boolean);
    function GetPlaybackSpeed: Double;
    procedure SetPlaybackSpeed(ASpeed: Double);
    function SeekToTick(ATargetTick: Int64): Boolean;
    function StepTicks(ADeltaTicks: Int64): Boolean;
    function GetSeekInProgress: Boolean;
    function GetSeekProgress: Single;
    function GetBookmarkCount: Integer;
    function GetBookmark(AIndex: Integer; out ABookmark: TReplayBookmark): Boolean;
  end;
```

### Three Ways to Connect a Backend
1. **Direct Interface Implementation:** Have `TReplayScrubber` implement `IReplayTransport` and pass it directly to `TReplayHudController.Create(Scrubber)`.
2. **Callback Delegate Adapter (`TReplayDelegateTransport`):** Wire any existing class (such as `TReplayScrubber` or `TXRecordManager`) using method-of-object callbacks without altering its inheritance hierarchy:
   ```pascal
   var
     Bridge: TReplayDelegateTransport;
     Hud: TReplayHudController;
   begin
     Bridge := TReplayDelegateTransport.Create;
     Bridge.OnGetCurrentTick    := Scrubber.GetCurrentTick;
     Bridge.OnGetTotalTicks     := Scrubber.GetTotalTicks;
     Bridge.OnGetTicksPerSecond := Scrubber.GetTicksPerSecond;
     Bridge.OnGetIsPaused       := Scrubber.GetIsPaused;
     Bridge.OnSetPaused         := Scrubber.SetPaused;
     Bridge.OnGetPlaybackSpeed  := Scrubber.GetPlaybackSpeed;
     Bridge.OnSetPlaybackSpeed  := Scrubber.SetPlaybackSpeed;
     Bridge.OnSeekToTick        := Scrubber.SeekToTick;
     Bridge.OnStepTicks         := Scrubber.StepTicks; { optional; falls back to SeekToTick }
     Bridge.OnGetSeekInProgress := Scrubber.GetSeekInProgress;
     Bridge.OnGetSeekProgress   := Scrubber.GetSeekProgress;
     Bridge.OnGetBookmarkCount  := Scrubber.GetBookmarkCount;
     Bridge.OnGetBookmark       := Scrubber.GetBookmark;

     Hud := TReplayHudController.Create(Bridge);
   end;
   ```
3. **In-Memory Transport (`TMemoryReplayTransport`):** Built-in deterministic transport with real-time advancement (`AdvanceRealtime`), seek/rewind counters, and bookmark storage for unit tests and offline UI previews.

---

## 3. Hotkey & Command Reference

`TReplayHudController.HandleKeyDown(AVirtualKey, AModifiers)` resolves cross-compiler `REPLAY_VK_*` key codes (requiring no `Windows.pas` dependency) and dispatches `TReplayHudCommand` actions. Alt-chords are intentionally left unconsumed so engine camera/control-group shortcuts remain unobstructed.

| Hotkey | Command (`TReplayHudCommand`) | Behavior |
|---|---|---|
| `Space` | `rhcTogglePause` | Toggle Play / Pause |
| `+` / `=` / Numpad `+` | `rhcSpeedUp` | Step up through `0.25x, 0.5x, 1.0x, 2.0x, 4.0x, 8.0x, 16.0x, 32.0x` (clamped) |
| `-` / Numpad `-` | `rhcSpeedDown` | Step down through speed presets (clamped at `0.25x`) |
| `Backspace` / `Ctrl+0` | `rhcSpeedReset` | Reset playback speed to `1.0x` |
| `Left` / `Right` | `rhcSkipBackSmall` / `rhcSkipForwardSmall` | Bi-directional skip `±10s` (`SkipSmallSec`) |
| `Shift+Left` / `Shift+Right` | `rhcSkipBackMedium` / `rhcSkipForwardMedium` | Bi-directional skip `±30s` (`SkipMediumSec`) |
| `Ctrl+Left` / `Ctrl+Right` | `rhcSkipBackLarge` / `rhcSkipForwardLarge` | Bi-directional skip `±60s` (`SkipLargeSec`) |
| `,` / `.` | `rhcStepBackTick` / `rhcStepForwardTick` | Single-tick frame step `-1` / `+1` tick (auto-pauses when `AutoPauseOnStep = True`) |
| `Home` / `End` | `rhcJumpStart` / `rhcJumpEnd` | Jump to tick `0` or `TotalTicks` |
| `[` / `]` | `rhcPrevBookmark` / `rhcNextBookmark` | Jump to previous / next sorted Battle or Event Bookmark |
| `B` | `rhcAddBookmark` | Drop a custom bookmark at the current tick |
| `F1`..`F8` | `rhcPovPlayer1`..`rhcPovPlayer8` | Follow Player 1..8 POV (`rpmPlayerPov` + `rfmSelectedPlayerPov`) |
| `F9` / `0` | `rhcPovObserverAll` | Return to Full Map Observer View (`rpmObserverAll` + `rfmFullMap`) |
| `F` | `rhcToggleFogOfWar` | Cycle Fog-of-War (`Player FoW` -> `Team FoW` -> `Full Map`) while in Player POV |
| `Tab` / `Shift+Tab` | `rhcNextObserverTab` / `rhcPrevObserverTab` | Cycle Observer Comparison Tabs |
| `1`..`6` | `rhcTabOverview`..`rhcTabUpgrades` | Directly select Observer Tab (`Overview`, `Economy`, `Army`, `Production`, `APM`, `Upgrades`) |
| `H` / `O` | `rhcToggleHudVisibility` / `rhcToggleObserverPanel` | Toggle entire replay HUD / observer comparison panel |

---

## 4. Interactive Timeline Scrubber Bar & Toolbar Hit-Testing

### Hover Preview, Click-to-Seek & Drag Scrubbing
- `HandleTimelineHover(NormX: Single): TTimelineHoverPreview` clamps `NormX` to `[0.0, 1.0]` and returns `TargetTick`, `TimestampSec`, `FormattedTime`, `DeltaTicks`, `FormattedDelta` (e.g. `"+02:26"` / `"-01:15"`), plus `HasNearbyBookmark` / `NearbyBookmark` whenever the cursor falls within `BookmarkSnapToleranceNorm` (default `1.5%`) of a bookmark.
- `HandleTimelineClick(NormX: Single): Int64` clamps `NormX`, updates hover state, and immediately invokes `Transport.SeekToTick`.
- `BeginTimelineDrag` / `UpdateTimelineDrag` / `EndTimelineDrag(NormX, ACommit)` / `CancelTimelineDrag` provide full mouse drag lifecycle support:
  - When `LiveScrubWhileDragging = False` (default — ideal for heavy keyframe-based replay scrubbing), dragging smoothly previews timestamps without issuing expensive mid-drag seeks until mouse release (`ACommit = True`).
  - When `LiveScrubWhileDragging = True`, each drag movement seeks live, and `CancelTimelineDrag` (or `ACommit = False`) restores the pre-drag tick and pause state.

### Mouse Toolbar Hit-Testing (`TReplayToolbarLayout`)
Renderers can populate `TReplayToolbarLayout` with screen-space button rectangles and forward mouse clicks to `HandleToolbarClick(Layout, MouseX, MouseY)`. Clicks inside `TimelineBarRect` automatically compute `NormX = (MouseX - Left) / (Right - Left)` and call `HandleTimelineClick`.

### Compact & Extended Timeline Bar Strings
All numeric formatting is **100% locale-independent** (always uses `.` as decimal separator regardless of Windows regional settings).

```text
Compact:  [====|------] 12:34 / 30:00 | 4.0x | POV: All
Extended: [====*=====|----*--------] 12:34 / 30:00 | 4.0x | POV: All (Full Map)
```

When paused, speed displays as `PAUSED 4.0x`. `FormatTimelineBarEx` additionally overlays `*` bookmark ticks, live seek progress (`[Seeking 45%]`), and hover preview text (`[Hover 15:00 (+02:26) * River Skirmish]`).

---

## 5. Pro RTS Observer Overlay (`TObserverHudState`)

### Snapshot State & Callbacks
- `GetObserverHudState: TObserverHudState` synchronizes live transport metrics (`CurrentTick`, `TotalTicks`, `NormalizedProgress`, `IsPaused`, `PlaybackSpeed`, `SeekInProgress`, `SeekProgress`, `BookmarkCount`, `ActiveBookmarkIndex`) alongside observer UI state (`PovMode`, `SelectedPlayerSlot`, `FogMode`, `ActiveTab`, `Players[1..8]`).
- Engine renderers/cameras can subscribe to:
  - `OnBookmarkJumped(Sender, Bookmark)` — pan camera directly to `(Bookmark.WorldX, Bookmark.WorldY)` when jumping with `[` / `]`.
  - `OnPovChanged(Sender, PovMode, PlayerSlot, FogMode)` — update FoW visibility mask and player-colored UI highlights.
  - `OnCommandExecuted(Sender, Command)` — optional telemetry / HUD toast feedback.

### Deterministic Tab-Specific Ranking
`GetSortedPlayersForTab(ATab)` sorts active players deterministically (by default placing defeated players at the bottom via `SortDefeatedLast = True`, with `TotalScore desc` and `PlayerSlot asc` tie-breakers):

| Tab (`TObserverTab`) | Primary Sort Key(s) | Displayed Columns |
|---|---|---|
| `otOverview` | `TotalScore` desc, `Population` desc | `Player`, `Nation`, `Score`, `Pop`, `Peas`, `Mil`, `Cent` |
| `otEconomy` | `IncomePerMin` desc, sum of 6 resources desc, `Peasants` desc | `Player`, `Food`, `Wood`, `Stone`, `Gold`, `Iron`, `Coal`, `Inc/m` |
| `otArmy` | `MilitaryUnits` desc, `ArmyValue` desc, `Kills` desc | `Player`, `Mil`, `Inf`, `Cav`, `Art`, `Nav`, `Value`, `K/D` |
| `otProduction` | `ActiveQueueCount` desc, `UnitsTrainedTotal` desc | `Player`, `Queue`, `B/S/A`, `Trained`, `Active Queue` |
| `otAPM` | `CurrentAPM` desc, `AverageAPM` desc, `PeakAPM` desc | `Player`, `APM`, `Avg`, `Peak`, `EAPM`, `Cmds` |
| `otUpgrades` | `Century` desc, `UpgradesCompleted` desc, `UpgradesInProgress` desc | `Player`, `Cent`, `Done`, `Prog`, `GoldInv`, `Active Research` |

### Example Formatted Output (`FormatObserverPanel`)
```text
=== Observer [Overview] | POV: P2 Sobieski | FoW: Player FoW ===
  Player           Nation       Score       Pop   Peas   Mil  Cent
  ----------------------------------------------------------------
> P2 Sobieski      Poland       21400   480/650    150   330   18c
  P1 Bohdan        Ukraine      18500   420/600    160   260   17c

=== Observer [Economy] | POV: P2 Sobieski | FoW: Player FoW ===
  Player            Food    Wood   Stone    Gold    Iron    Coal  Inc/m
  ---------------------------------------------------------------------
  P1 Bohdan        12.0k    8000    4500    3200    2100    1900   4200
> P2 Sobieski       9000    6000    3000    5100    3000    2400   3900
```

---

## 6. Built-In Self-Test & Verification

`RunReplayHudSelfTest(out AReport: AnsiString): Boolean` executes **121 deterministic checks** with zero filesystem or GUI side effects, covering:
1. Initial sync and `Space` Play/Pause toggle.
2. Full 8-step speed preset traversal (`0.25x`..`32.0x`), clamping, `+`/`-`/Numpad, and `Ctrl+0` reset.
3. Bi-directional skips (`±10s`, `±30s`, `±60s`), `Home`/`End`, and `[0, TotalTicks]` boundary clamping.
4. Single-tick frame stepping (`,` / `.`) with auto-pause and tick-0 clamping.
5. Timeline hover timestamp/delta previews, click clamping (`< 0.0` and `> 1.0`), non-live drag commit, and live-scrub drag cancel/restore.
6. Out-of-order bookmark sorting, `[` / `]` traversal, hover bookmark detection, custom `B` bookmark insertion, and `OnBookmarkJumped` callback.
7. Exact compact timeline bar formatting (`[====|------] 12:34 / 30:00 | 4.0x | POV: All`), paused state, and extended bar bookmark/seek indicators.
8. Observer POV (`F1..F8`, `F9`, `0`), Fog-of-War cycling (`F`), unoccupied slot rejection, defeated-last sorting across all 6 tabs, `Tab`/`Shift+Tab`/`1..6` navigation, HUD visibility toggle (`H`), and formatted panel verification for all 6 tabs.
9. Toolbar rectangle hit-testing (`HandleToolbarClick`).
10. `TReplayDelegateTransport` callback bridge wiring (including fallback `StepTicks -> SeekToTick`).

### Dual-Toolchain Verification
- **FPC 3.2.2 (`x86_64-win64`, `-Mdelphi -vw`):** 0 errors, 0 warnings, 121/121 checks PASS.
- **Delphi 7.1 (`DCC32.EXE -B -W+ -H+`, Win32):** 0 errors, 0 warnings, 0 hints, 121/121 checks PASS.
