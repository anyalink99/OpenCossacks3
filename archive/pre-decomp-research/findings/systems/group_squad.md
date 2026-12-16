# Group / Squad System

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/group/*.c`
(338 functions across 8 sub-buckets). Date: 2026-05-18.

## Summary

`Group` is a **squad of units** in Cossacks. It is the central structure
through which both the player and the AI operate on a collection of units
as a single entity: formations, movement, combat, reactions. A group has a
position, direction, size, roster, state, commander (flagman), formation
grid, and shared behavior.

At 338 functions in 8 sub-buckets, it is one of the largest subsystems
(second only to `game/object` and WinAPI). Naturally so: everything the
player sees as a "squad" flows through this API.

## Sub-Buckets

| Bucket | Count | Meaning |
|---|---:|---|
| `group/_misc` | 186 | Core API: positions/state/values/enemy/friend detection |
| `group/get` | 58 | Geometric getters: bounding-box coordinates, directions, distances, angles |
| `group/game` | 38 | `GameObjects` inside a group: grid layout, defragmentation, batch set values / execute states |
| `group/set` | 12 | Setters for primary group fields |
| `group/friend` | 9 | Allied groups: counts/handles in quarter/area |
| `group/action` | 9 | Group actions (per-action variables: Int/Float/Bool/Value) |
| `group/nearest` | 6 | Nearest-group queries |
| `group/ext` | 6 | Extended get operations |

## Group Architecture

### Composition

- **Flagman** (`FlagmanHandle`) — squad leader. Commands are issued to the
  flagman and the rest follow.
- **`GameObjects` list** (`CountGameObjects`, `GOHandleByGOIndex`) —
  units in the group.
- **Grid layout**: units are arranged in a **`cols × rows` grid** for
  formations. Accessors:
  - `GameObjectsGridGetColumns / GetRows` — current grid dimensions
  - `GameObjectsGridGetGameObjectHandlePosition(grhnd, gohnd)` — where a
    specific unit sits in the grid
  - `GameObjectHandleByGridColRow(col, row)` — unit at cell
  - `GridFormat` — grid shape (line / column / square / ...)

### Defragmentation

The grid can become **sparse** (units die or leave). Defragmentation
re-packs remaining units:

- `GameObjectsGridGetCountNullCellsHandle` — count of empty cells
- `GameObjectsGridGetIsDefragmentationNeededByHandle` — whether needed
- `GameObjectsGridDefragmantationByHandle` — run (vertically)
- `GameObjectsGridDefragmantationHByHandle` — horizontally
- `DefragBalanceModes`, `DefragHoleModes`, `MaxHoleHorizontal/Vertical`,
  `MaxUnbalanceHorizontal/Vertical` — defrag logic parameters

### Geometry

Bounding box (4 corners × 3 coordinates):
- `GroupGetTopLeftCoord X/Y/Z`, `TopRightCoord X/Y/Z`,
  `BottomLeftCoord X/Y/Z`, `BottomRightCoord X/Y/Z`

Center and extents:
- `GroupGetPositionX/Y/Z`, `CentralPositionX/Y/Z`
- `GetCenterFirstRowX/Z`, `CenterLastRowX/Z`,
  `GetCenterFirstCol / LastCol` — centers of front/back ranks
- `GroupGetAbsoluteWidth/Height`, `GetRadius`
- `GroupGetMinX/Y`, `GetOffsetX/Y`

Direction:
- `GroupGetDirectionX/Y/Z`, `GetAngle`
- `GetCenterDirection`, `CCDirToPos` (direction toward a point)
- `AngleToGroup`, `AngleViaCentralDirection`, `InvertAngleViaCentralDirection`

### State and Behavior

- `GetGroupCurrentState` — current SM state name
- `GetGroupEnabled / SetGroupEnabled` — whether active
- `GroupGetIsTrackMode` — track mode (moving along a path?)
- `GetGroupBaseReflected / FinalReflected` — completed pathfind flags
- `GetGroupControlModeInt` — control mode (manual / AI?)
- `GetGroupAdditingMode` — unit-addition mode (in-formation / individual?)

### Per-Group Key-Value Bag

Each group has named/indexed values:

- `GroupGetInt/Float/Bool/Value ByHandle` + `IndByHandle` variants
- `GroupGetKeyNameInd` — key list

Same concept as on `Behaviour`, but at the group level.

### Friend/Enemy Detection (`group/_misc` + `group/friend`)

Cossacks exposes a rich API for AI:

- `CountOfEnemy/FriendGroup` — counts
- `MinDistTo Enemy/Friend Group` + `MinDistHandle/Index` — closest group
- `ExistEnemy/Friend InDist/InQuarter` — boolean checks
- `Enemy/FriendGRHandleInArea` — all enemies/friends in an area (211 / 222 bytes)
- `EnemyGroupData (Dist/Handle/HisRQ/MyRQ)` — structured read

`MyRQ` / `HisRQ` are likely **request/readiness strength values** ("how
ready I am for them / they are for me"), used by AI to evaluate combat odds.

### Group Actions (`group/action`)

A group action is a **named execution state** of a group. Each action holds
per-name typed values:

- `GetGroupActionIntValueByName / FloatValueByName / BoolValueByName`
- `GetGroupActionValueByName` — generic
- `SetGroupAction*ValueByName`
- `GetGroupActionsCount`
- `GroupActionRemoveByIndex` — delete action

This is a **per-action runtime context**. For instance, an `Attack` action
can store `target_handle: Integer`; a `Move` action can store
`destination_x/y/z`. Script handlers inside the SM read these parameters
via `GetGroupActionIntValueByName(action_handle, "target_handle")`.

### Batch Operations (`group/game`)

Very powerful — modify something across all units in a group in one call:

- `SetGroupGameObjectsBoolValue/IntValue/FloatValue/Value ByHandle` (+ `Ind`)
- `SetGroupGameObjectsExecuteStateByHandle` (202 bytes, 10 callees)
- `SetGroupGameObjectsExecuteStateByCollideTagByHandle` (216 bytes)
- `SetGroupGameObjectsDelayExecuteStateByHandle` (759 bytes — largest in
  the bucket, 13 callees)
- `SetGroupGameObjectsSwitchToStateByHandle` (111 bytes)
- `SetGroupGameObjectsCurrentPointByHandle` — move all units to a point
- `SetGroupGameObjectsTrackPointClearByHandle` — clear waypoints

### Visibility / Line of Sight

- `GetGroupDirectVisibleGroupByHandle`
- `GetGroupCheckLineToGroup`
- `GetGroupInFrontOfGroup` — frontal check
- `GetGroupBVRayCastIntersected` — bounding-volume raycast

### Other Notable Functions

- `GroupGetRandomOffset/SetRandomOffset` — random offset for unit
  dispersion in formation (this is **gameplay RNG**, a potential sync point)
- `GroupGet/SetStaticGrid` — static vs. dynamic grid
- `GetGroupCircular`, `CircularBuilded` — circular formation (for wall/building rings)
- `GetGroupAlignmentToFlagman` — alignment relative to flagman
- `GetGroupCollisionPriority` — priority during collision resolution
- `GroupGetTrackAngle/TrackCols/TrackPosition ByIndex` — each track
  waypoint carries its own configuration (angle, width, position)
- `GetGroupEndPointsCount` (125 bytes, 6 callees) — analyzes movement
  endpoints

## Architectural Conclusions

1. **`Group` is the primary commandable actor**, not the individual unit.
   The player selects a "squad", issues a command to the group, and the
   group propagates it via the flagman and batch operations to individual
   units.

2. **Grid-based formation** — formations are stored as a `cols × rows`
   matrix of units. Defragmentation consolidates the grid after casualties —
   **cheaper** than full reformation and more flexible.

3. **Enemy/friend detection is heavily exposed to DWS** — AI scripts can
   run complex tactical queries ("is there an enemy in my frontal quadrant?")
   without native code access.

4. **`MyRQ` / `HisRQ`** — request-quotient values. Without full context
   the exact semantics remain uncertain, but clearly **AI threat assessment**.

5. **`GroupRandomOffset`** — potential multiplayer sync-bug point. If used
   without synchronization guards, different clients could end up with
   different unit offsets inside a formation.

## Open Questions

1. **`GridFormat`** — what values exist and what do they represent
   (line / square / circle / wedge / ...)?
2. **`ControlModeInt`** — integer control mode code. Not analyzed.
3. **`MyRQ` / `HisRQ`** — exact semantics of request-quotient.
4. **`SetGroupGameObjectsDelayExecuteStateByHandle`** (759 bytes) —
   largest function in the bucket. Decompile to understand the delayed
   execution mechanic.
5. **`TGroup` struct layout** — many offsets are used, not yet fully typed.

## Cross-References

- `findings/systems/state_machine.md` — a group owns an SM
  (`GroupSMHandle / GroupSMHandleByRaceInd`), used for group action handlers.
- `findings/systems/ai_region.md` — `AIRegion` tracks Groups
  (`GetAIRegionCountOfGroups`) and reacts to their movement.
- `findings/systems/behaviour_components.md` — structurally similar to a
  large Behaviour, though a separate architecture with its own API.
- Public `internals/engine/rtti_class_map.md` — `TGroup*` classes.
- Public `docs/recon/world/combat/formations.md` — behavioral analysis of
  formations (now confirmable against the implementation).
