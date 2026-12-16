# Stretch / Brush Formation System

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/stretch.c` (25 functions) and `decompiled/player/stretch.c` (35 functions). Date: 2026-05-18.

## Summary

"Stretch" is the **visual formation preview** that Cossacks 3 shows when the player selects units and drags with the mouse. The player sees a ghostly unit grid on the ground and can drag, rotate, and resize it; releasing LMB sends the units into that formation.

In Cossacks 3 this UI interaction is called a **"stretch brush"** — a brush stroke across the map that turns into a formation. One player can work with multiple brushes simultaneously (when multiple groups are selected, each gets its own brush).

The same mechanism is used for **wall construction** (`WallMode` flag) when dragging out a wall line.

## API Layers

### `stretch` (25 funcs) — The Brush Object Itself

**Geometry and direction:**
- `GetStretchCoord(...)` — brush coordinates
- `GetStretchGameObject` — associated GameObject (visual preview)
- `GetStretchBrushDirection` — direction
- `GetStretchBrushAngleByDir(...)` — direction -> angle conversion
- `GetStretchBrushDirByAngle(...)` — inverse conversion

**Lock / restrictions:**
- `Get/SetStretchBrushLocked(bool)` — lock movement
- `SetStretchBrushLockedStart` (67 bytes, 2 callees)
- `SetStretchBrushLockedEnd`
- `SetStretchBrushLockedOffset`
- `SetStretchBrushLockedOffsetDir`

**Fade-in/out** — brush appear/disappear animation:
- `Get/SetStretchBrushFadeIn(bool)`
- `Get/SetStretchBrushFadeInTime(...)` — fade-in duration
- `Get/SetStretchBrushFadeTime(...)` — fade-out duration

**Collision and priority:**
- `Get/SetStretchBrushCollisionPriority`
- `Get/SetStretchBrushTestPriorityOption`
- `Get/SetStretchBrushUseGrid(bool)`

**Grid value** — links a brush to specific groups:
- `GetStretchGridValueByGroupHandle(grhnd, ...)` (217 bytes, 5 callees)
- `SetStretchGridValueByGroupHandle(grhnd, val, ...)` (207 bytes)

### `player/stretch` (35 funcs) — Player-Level Control

**Brush groups** (one brush = one group):
- `AddPlayerStretchBrushGroupHandle(grhnd)` — add group to brush
- `ClearPlayerStretchBrushGroups()` — clear all
- `Get/SetPlayerStretchBrushGroupHandle / ByIndex` — accessors
- `GetPlayerStretchBrushGroupsCount`
- `GetPlayerStretchBrushRowsCount`, `SetPlayerStretchBrushRowsCount`

**Target / converting brush -> command:**
- `SetPlayerStretchBrushGroupTargetAngle(angle)` (96 bytes)
- `SetPlayerStretchBrushGroupTargetPosition(x, y)` (76 bytes)
- `Get*GroupTargetAngle/PositionX/Y` — current target
- `ApplyPlayerStretchBrush()` (75 bytes) — **apply** the brush — issue move commands to groups toward the target position

**Cols / Rows** (per-group):
- `Get/SetPlayerStretchBrushGroupCols(grhnd, n)` — columns
- `Get/SetPlayerStretchBrushGroupRows(grhnd, n)` — rows

**Row priority** — row priority (front row takes priority):
- `SetPlayerStretchBrushRowPriority(grhnd, prio)`

**Restrictions** (brush bounds):
- `Get/SetPlayerStretchBrushRestrictMode`
- `Get/SetPlayerStretchBrushRestrictLTPoint` (left-top boundary)
- `Get/SetPlayerStretchBrushRestrictRBPoint` (right-bottom boundary)

**Misc:**
- `Get/SetPlayerStretchBrushAdditiveMode(bool)` — append to existing brushes vs replace
- `Get/SetPlayerStretchBrushCompleted(bool)` — whether completed
- `Get/SetPlayerStretchBrushWallMode(bool)` — wall-building mode
- `Get/SetPlayerStretchBrushUseOffset`

**Raytracing:**
- `PlayerStretchBrushRayTrace(...)` — raycast brush cursor (determine where the mouse points)

**Logic lines** — connecting lines within a brush:
- `Get/SetPlayerStretchLogicLinesGO`
- `ProcessPlayerStretchBrushLogicLines` (200 bytes, 6 callees) — line processing

## Architectural Conclusions

1. **Brush is intent UI**: the player expresses "this squad should form up like this" through a visual preview. No command is issued until `ApplyPlayerStretchBrush`.

2. **Per-brush group settings** (`cols`/`rows`/`priority`) — the player can drag, reshape, and then release, providing classic RTS "draw formation with mouse" UX.

3. **`WallMode`** unifies formations and building under one UI mechanism. The same drag gesture serves both squads and walls/palisades.

4. **Restrict mode** constrains the brush to a specific region (e.g., own territory). Useful for AI.

5. **`AdditiveMode`** enables **multi-brush commands**: holding Shift lets the player draw several brushes in sequence, each producing its own command.

6. **`LogicLines`** are apparently **connecting lines between brushes** (or between a brush and its target) displayed on screen as visual feedback for where units will end up.

## Open Questions

1. **`ProcessPlayerStretchBrushLogicLines`** (200 bytes) — substantial function; decompile to understand visual feedback.
2. **`TStretchBrush` layout** — not yet mapped; many offsets.
3. **`GetStretchGridValueByGroupHandle / Set`** — 217 / 207 bytes; what exactly is "grid value"? Likely the target position of a specific unit inside the brush grid.
4. **Link to `PathDataThread`** — applying a brush should spawn path tasks for each unit. Check inside `ApplyPlayerStretchBrush`.

## Cross-References

- `findings/systems/group_squad.md` — `Group` owns units; brush operates on a `Group` as a whole.
- `findings/systems/pathfinding.md` — apply brush -> submit pathfind tasks.
- `findings/systems/gui_event_dispatch.md` — `OnPressGUI / OnUnPressGUI` and selection events tie into brush start and completion.
- Public `docs/recon/world/combat/formations.md` — behavioral description of formations.
