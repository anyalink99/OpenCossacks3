# Modern RTS Input, Remappable Hotkeys & Control Groups (`XInputModern`)

**Module:** [`src/engine_ext/XInputModern.pas`](../../src/engine_ext/XInputModern.pas)  
**Target Toolchains:** Free Pascal 3.2.2 (`x86_64-win64`, `-Mdelphi`) **and** Borland Delphi 7.1 (`DCC32.EXE`, Win32)  
**Dependencies:** Standard RTL only (`Windows`, `SysUtils`, `Classes`, `IniFiles`) — zero VCL, LCL, or OpenGL dependencies.

---

## 1. Motivation

Classic Cossacks 3 input handling (`OSWKeyboard.pas`, `XGroup.pas`, `XSelectionBrush.pas`) relies on fixed key bindings, legacy control-group overwrite semantics (`Ctrl+N` / `N` only, no StarCraft II / AoE4 control-group stealing), and manual selection management across mixed peasant/military formations.

`XInputModern.pas` provides a self-contained, drop-in modern RTS input layer featuring:

1. **Remappable Hotkey Registry (`THotkeyMap`)** with modifier chords (`Ctrl`/`Shift`/`Alt` + Virtual-Key), Primary + Secondary slots, context-aware and global conflict detection, `[Hotkeys]` INI persistence, and built-in **Classic** vs **Modern QWER Grid** presets.
2. **Modern RTS Control-Group Manager (`TControlGroupManager`)** supporting `Assign` (`Ctrl+N`), `Add` (`Shift+N`), `StealAssign` (`Alt+N`), `StealAdd` (`Alt+Shift+N`), `Select` (`N`), configurable double-tap center-camera detection (`DoubleTapWindowMs`), and dead-unit pruning.
3. **Smart Selection Filter Helpers & Idle Worker Cycler (`TIdleWorkerCycler`)** for separating military vs economic units, cycling idle peasants deterministically, filtering by `TypeId`, subgroup Tab cycling, and modern box-select combat prioritization.
4. **Camera Bookmark Manager (`TCameraBookmarkManager`)** backing `F1..F8` recall and `Ctrl+F1..Ctrl+F8` save slots.
5. **Built-in Deterministic Self-Test (`RunModernInputSelfTest`)** exercising every subsystem with zero filesystem side effects.

---

## 2. Subsystem Reference

### 2.1 Remappable Hotkey Registry (`THotkeyMap`)

#### Key Chords & Cross-Compiler Virtual-Key Constants
Because Delphi 7's `Windows.pas` omits newer `VK_OEM_*` constants, `XInputModern` defines cross-compiler `INPUT_VK_*` constants (`INPUT_VK_0..9`, `INPUT_VK_A..Z`, `INPUT_VK_OEM_1..7`, `INPUT_VK_OEM_PERIOD`, `INPUT_VK_OEM_COMMA`, `INPUT_VK_OEM_PLUS`, `INPUT_VK_OEM_MINUS`).

```pascal
type
  THotkeyModifier  = (hmCtrl, hmShift, hmAlt);
  THotkeyModifiers = set of THotkeyModifier;

  THotkeyChord = record
    VirtualKey: Word;
    Modifiers: THotkeyModifiers;
  end;

  THotkeyPreset  = (hpClassic, hpModernGrid, hpCustom);
  THotkeyContext = (hcGlobal, hcUnitCommand, hcBuildMenu);
  THotkeySlot    = (hsPrimary, hsSecondary);
```

**Chord parsing & formatting:**
```pascal
function MakeChord(AVirtualKey: Word; AModifiers: THotkeyModifiers = []): THotkeyChord;
function ChordToString(const AChord: THotkeyChord): AnsiString;
function TryParseChord(const AText: AnsiString; out AChord: THotkeyChord): Boolean;
function GetCurrentWin32Modifiers: THotkeyModifiers;
```

`TryParseChord` is case-insensitive, trims whitespace, and supports standard names and aliases (`Ctrl`/`Control`, `Shift`, `Alt`/`Menu`, `A..Z`, `0..9`, `F1..F24`, `Space`/`Spacebar`, `Esc`/`Escape`, `Del`/`Delete`, `Back`/`Backspace`, `.`/`Period`/`Dot`, `,`/`Comma`, `` ` ``/`~`/`Grave`/`Tilde`, `Numpad0..9`, `None`/`Unbound`, and `VK_$XX`/`0xXX` hex fallback).

#### Built-in Presets: Classic vs Modern QWER Grid

Both presets ship with **0 conflicts** (verified by `RunModernInputSelfTest`).

| Action (`THotkeyAction`) | Context | Classic (`hpClassic`) | Modern Grid (`hpModernGrid`) |
|---|---|---|---|
| `haIdlePeasant` | `hcGlobal` | `Ctrl+P` | `Period` (`.`) |
| `haSelectAllIdlePeasants` | `hcGlobal` | `Ctrl+Shift+P` | `Ctrl+Period` |
| `haSelectAllMilitary` | `hcGlobal` | `Ctrl+M` | `Comma` (`,`) |
| `haSelectIdleMilitary` | `hcGlobal` | `Ctrl+I` | `Ctrl+Comma` |
| `haSelectScreenMilitary` | `hcGlobal` | `Ctrl+Shift+M` | `Shift+Comma` |
| `haSelectTownHall` | `hcGlobal` | `Ctrl+H` | `Grave` (`` ` ``) |
| `haSelectAllBarracks` | `hcGlobal` | `Ctrl+B` | `Ctrl+Shift+B` |
| `haCycleSubgroupNext` / `Prev` | `hcGlobal` | `Tab` / `Shift+Tab` | `Tab` / `Shift+Tab` |
| `haOpenBuildMenu` | `hcUnitCommand` | `B` | `Q` |
| `haStandGround` | `hcUnitCommand` | `D` | `W` |
| `haAttackMove` | `hcUnitCommand` | `A` | `A` |
| `haStop` | `hcUnitCommand` | `S` | `S` |
| `haHoldPosition` | `hcUnitCommand` | `H` | `D` |
| `haPatrol` | `hcUnitCommand` | `P` | `F` |
| `haGuard` | `hcUnitCommand` | `G` | `G` |
| `haDeleteUnit` | `hcUnitCommand` | `Delete` | `Delete` |
| `haBuildGridRow1Col1..4` | `hcBuildMenu` | `H`, `M`, `O`, `B` | `Q`, `W`, `E`, `R` |
| `haBuildGridRow2Col1..4` | `hcBuildMenu` | `K`, `T`, `U`, `A` | `A`, `S`, `D`, `F` |
| `haBuildGridRow3Col1..4` | `hcBuildMenu` | `C`, `D`, `F`, `L` | `Z`, `X`, `C`, `V` |
| `haBuildCancel` | `hcBuildMenu` | `Esc` | `Esc` |
| `haCameraCenterSelection` | `hcGlobal` | `Space` | `Space` |
| `haCameraReset` / `CycleBase` | `hcGlobal` | `Home` / `Backspace` | `Home` / `Backspace` |
| `haCameraBookmarkRecall1..8` | `hcGlobal` | `F1..F8` | `F1..F8` |
| `haCameraBookmarkSave1..8` | `hcGlobal` | `Ctrl+F1..Ctrl+F8` | `Ctrl+F1..Ctrl+F8` |

#### Context-Aware Resolution & Conflict Detection

Actions belong to one of three contexts (`hcGlobal`, `hcUnitCommand`, `hcBuildMenu`):
- `MatchChord(Chord, ActiveContext)` checks actions in `ActiveContext` first, then falls back to `hcGlobal` actions. Thus, in `hpModernGrid`, pressing `A` executes `haAttackMove` in `hcUnitCommand` and `haBuildGridRow2Col1` when `hcBuildMenu` is open, while `.` (`haIdlePeasant`) works in all contexts.
- `FindConflictingAction`, `FindConflicts`, and `HasConflicts` detect chord collisions across overlapping contexts (`ContextA = ContextB` or either is `hcGlobal`), or strictly across all contexts when `IgnoreContext = True`.
- `Bind(..., AllowConflict := False)` rejects conflicting bindings without mutating the map; `ResolveConflictsByUnbinding(KeepAction, Chord)` unbinds any prior owners when the user confirms a rebind.

#### `[Hotkeys]` INI Format

`LoadFromIni` / `SaveToIni` (and `LoadFromFile` / `SaveToFile`) persist bindings under `[Hotkeys]` in `cossacks.ini`:

```ini
[Hotkeys]
Preset=ModernGrid
DoubleTapWindowMs=350
IdlePeasant=Period
IdlePeasant_Alt=F9
SelectAllMilitary=Comma
AttackMove=A
Stop=S
HoldPosition=D
Patrol=F
OpenBuildMenu=Q
BuildGridRow1Col1=Q
BuildGridRow1Col2=W
BuildGridRow1Col3=E
BuildGridRow1Col4=R
CameraBookmarkRecall1=F1
CameraBookmarkSave1=Ctrl+F1
```

Partial overrides are supported: specifying `Preset=ModernGrid` plus only the keys you want to customize loads the full Modern Grid baseline and overrides just those keys. Setting an action to `None` unbinds it cleanly.

---

### 2.2 Modern RTS Control-Group Manager (`TControlGroupManager`)

Implements StarCraft II / Age of Empires IV control-group ergonomics across groups `0..9`:

| Keystroke | `TControlGroupOp` | Method | Semantics |
|---|---|---|---|
| `N` | `cgoSelect` | `Select(N, NowMs)` | Selects group `N`. If tapped twice within `DoubleTapWindowMs` on a non-empty group, sets `IsDoubleTap = True` and `ShouldCenterCamera = True`. |
| `Ctrl+N` | `cgoAssign` | `Assign(N, Units)` | Replaces group `N` with deduplicated `Units` (other groups untouched). |
| `Shift+N` | `cgoAdd` | `Add(N, Units)` | Appends unique `Units` to group `N` (other groups untouched). |
| `Alt+N` | `cgoStealAssign` | `StealAssign(N, Units)` | **Removes `Units` from all other groups `M <> N`**, then replaces group `N` with `Units`. |
| `Alt+Shift+N` | `cgoStealAdd` | `StealAdd(N, Units)` | **Removes `Units` from all other groups `M <> N`**, then appends `Units` into group `N` while preserving existing members of `N`. |

**Keystroke decoding & unified dispatch:**
```pascal
if DecodeControlGroupKey(VirtualKey, GetCurrentWin32Modifiers, GroupIdx, Op) then
begin
  Res := ControlGroups.ApplyOperation(GroupIdx, Op, CurrentSelectionIds, GetTickCount);
  if Op = cgoSelect then
  begin
    ApplySelectionToEngine(Res.Units);
    if Res.ShouldCenterCamera then
      CenterCameraOnUnits(Res.Units);
  end;
end;
```

**Lifecycle & HUD helpers:**
- `RemoveUnitFromAllGroups(UnitId)` / `RemoveUnitsFromAllGroups(UnitIds)` — call when units die or are captured.
- `PruneMissingUnits(AliveUnitIds)` — bulk cleanup returning the count of pruned entries.
- `GetUnitGroupMask(UnitId)` — returns a 10-bit `Word` bitmask (`bit G = 1` if unit belongs to group `G`) for HUD group badges.
- Double-tap timing uses caller-supplied millisecond timestamps (`Int64`, e.g., `GetTickCount64` or monotonic QPC milliseconds) for deterministic unit testing and wrap-free timing; once a double-tap fires, the tap state resets so a third rapid tap starts a fresh pair.

---

### 2.3 Smart Selection Filter Helpers & `TIdleWorkerCycler`

Selection helpers operate on a lightweight, engine-agnostic `TSelectableUnitInfo` record (`UnitId`, `TypeId`, `Role`, `Flags`, `PosX`, `PosZ`, `Priority`), avoiding hard coupling to `TXGameObject` internals:

- **`PartitionMilitaryAndEconomic(Units, Mil, Eco)`** — splits alive military (`urMilitary`, `urNaval`) and economic (`urEconomic`) units in a single pass.
- **`FilterMilitaryUnits` / `FilterEconomicUnits` / `FilterIdleWorkers` / `FilterIdleMilitary` / `FilterOnScreenMilitary`** — direct filtered subsets.
- **`FilterUnitsByTypeId` / `FilterUnitsByTypeIds`** — filters units matching one or more unit type IDs (e.g., double-click unit type selection or `Ctrl+Click` portrait).
- **`SmartPrioritizeCombatSelection(Units)`** — modern RTS drag-box rule: if a selection box contains both military and workers/buildings, selects only military; if no military but workers are present, selects only workers; otherwise falls back to buildings/support units.
- **`SmartFilterSelection(Units, Mode, TypeId)`** — unified enum-driven dispatcher (`TSelectionFilterMode`).
- **`TIdleWorkerCycler.NextIdleWorker(Units, PickedUnit)`** — cycles round-robin through alive idle workers ordered by `UnitId`. Because it tracks `LastUnitId` rather than a raw array index, adding/removing peasants or assigning a peasant to work mid-cycle never skips or stalls the cycle.
- **`CycleSubgroupTypeId(Units, CurrentTypeId, Forward)`** — powers `Tab` / `Shift+Tab` subgroup cycling across distinct alive `TypeId` values in a mixed army selection.

---

### 2.4 Camera Bookmarks (`TCameraBookmarkManager`)

Provides 8 camera bookmark slots (`1..8`) matching `haCameraBookmarkSave1..8` and `haCameraBookmarkRecall1..8`:
- `SaveBookmark(SlotIndex, TargetX, TargetY, TargetZ, Height, YawDeg)`
- `RecallBookmark(SlotIndex, out Bookmark)`
- `IsCameraBookmarkSaveAction(Action, out SlotIndex)` / `IsCameraBookmarkRecallAction(Action, out SlotIndex)`

---

## 3. Engine Integration Guide (Cossacks 3)

1. **Startup (`WinMain.pas` / `XGameEngine.pas`):**
   Create `THotkeyMap`, `TControlGroupManager`, `TIdleWorkerCycler`, and `TCameraBookmarkManager`. Load `[Hotkeys]` from `cossacks.ini` via `HotkeyMap.LoadFromFile('cossacks.ini')` and synchronize `ControlGroups.DoubleTapWindowMs := HotkeyMap.DoubleTapWindowMs`.
2. **KeyDown Handler (`WinMain.pas` / `OSWKeyboard.pas`):**
   - First check `DecodeControlGroupKey(Key, Mods, GroupIdx, Op)` and route through `ControlGroups.ApplyOperation(...)`.
   - Next determine `ActiveContext` (`hcBuildMenu` when build panel is open, `hcUnitCommand` when units are selected, otherwise `hcGlobal`) and call `HotkeyMap.MatchKey(Key, Mods, ActiveContext)`.
   - Dispatch `haIdlePeasant` to `IdleWorkerCycler.NextIdleWorker(...)`, `haSelectAllMilitary` to `FilterMilitaryUnits(...)`, `haCycleSubgroupNext`/`Prev` to `CycleSubgroupTypeId(...)`, and bookmark actions directly into `XCameraModern.TModernCameraController`.
3. **Unit Death / Capture Hook:**
   Call `ControlGroups.RemoveUnitFromAllGroups(DeadUnitId)` so dead units never linger in control groups.

---

## 4. Verification

`RunModernInputSelfTest(Report)` verifies all subsystems deterministically:
- Chord parsing/formatting, aliases, and invalid-input rejection.
- Zero-conflict verification for both Classic and Modern QWER Grid presets plus context-aware resolution.
- Conflict detection (`FindConflictingAction`, `FindConflicts`, `HasConflicts`, `AllowConflict = False`) and `ResolveConflictsByUnbinding`.
- Full and partial `[Hotkeys]` INI round-trip via `TMemIniFile` (including primary/secondary chords, unbound slots, and `DoubleTapWindowMs`).
- `TControlGroupManager`: `DecodeControlGroupKey`, `Assign` deduplication, `Add`, `StealAssign`, `StealAdd`, `GetUnitGroupMask`, double-tap center-camera timing window, `ApplyOperation`, and dead-unit pruning.
- Smart selection filters, `SmartPrioritizeCombatSelection`, `CycleSubgroupTypeId`, `TIdleWorkerCycler` wrap-around and dynamic busy-unit handling, and `TCameraBookmarkManager`.

Verified with **0 errors and 0 warnings** under both:
- **FPC 3.2.2 (`x86_64-win64`, `-Mdelphi`)**: `python tools/build_win64.py src/engine_ext/XInputModern.pas --clean`
- **Borland Delphi 7.1 (`DCC32.EXE`, Win32, `-W -H`)**
