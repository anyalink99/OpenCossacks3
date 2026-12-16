# Pathfinding Subsystem

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/path.c` (13 thread-pool management functions) and several `GameObjectMy*Path*` functions from `decompiled/game/object/my.c`. Date: 2026-05-18.

## Summary

Pathfinding in Cossacks 3 is **asynchronous, running on a separate thread pool**. All script-level `PathDataThread*` functions (13 total) **only control priorities and lifecycle** of the thread pool. The search algorithm itself and its data structures live deeper inside the engine and are not directly exposed to DWS.

Script pathfind operations (`GameObjectMyCreatePath`, `GameObjectMyAddPath`) **enqueue a request** and return control. The result is later read via the same GameObject on subsequent ticks.

This is a **classic producer-consumer asynchronous pattern** and a primary suspect for unexplained desyncs — if the main thread reads path data before the worker thread finishes computing it, behavior can diverge between clients depending on CPU speed and load.

## Architecture

```
DMScriptRoot
  └─ +0x4c  main sub-manager
       └─ +0x5c  ← hottest chain (358 usages, see struct_layouts)
            └─ +4  PathDataThread pool object
```

Thread-pool address: `*(*(*(GetDMScriptRoot() + 0x4c) + 0x5c) + 4)`.

`+0x5c` in the sub-manager is the **most frequently used field in the entire codebase** (358 two-level dereferences). Aside from pathfinding, other worker systems likely pass through it as well (needs verification).

## Thread-Pool Control API (13 Functions)

All follow the same pattern: `iVar = GetDMScriptRoot(); FUN(*chain_to_pool, val)`. Thin wrappers around pool methods.

### Lifecycle

| Function | Description |
|---|---|
| `PathDataThreadResume()` | Resume all worker threads |
| `PathDataThreadSuspend()` | Pause all worker threads |
| `PathDataThreadSuspended(): Boolean` | Check whether the pool is paused |
| `PathDataThreadTerminate()` | Fully terminate worker threads |
| `PathDataThreadSafeClean()` | Wait for current tasks to finish, clear queue |
| `PathDataThreadCount(): Integer` | Current number of active threads |

### Priorities

| Function | Parameter | Description |
|---|---|---|
| `PathDataThreadStaticPriority(val: Integer)` | int | Base thread priority |
| `PathDataThreadDynamicPriority(val: Boolean)` | bool | Enable/disable dynamic priority scaling based on load |
| `PathDataThreadDeltaPriority(val: Integer)` | int | Priority adjustment step in dynamic mode |
| `PathDataThreadMinPriority(val: Integer)` | int | Minimum priority (lower bound) |
| `PathDataThreadMaxPriority(val: Integer)` | int | Maximum priority |
| `PathDataThreadSleepLength(val: Integer)` | int | Thread sleep duration when queue is empty (ms) |
| `PathDataThreadSleepStep(val: Integer)` | int | Sleep duration increment step during prolonged idle |

Through these range knobs, scripts can balance pathfinding load against the rest of gameplay. By default, **dynamic priority** is apparently used — the pool automatically lowers priority during low request flow and raises it under flood load (typical for server applications).

## Script-Level Pathfind Operations

Via `GameObjectMy*Path*` (in `decompiled/game/object/my.c`):

- `GameObjectMyCreatePath(startx, starty, startz, endx, endy, endz)` — create a new path from point to point. **451 bytes body**, 9 callees — large function.
- `GameObjectMyAddPath(endx, endy, endz)` — append a waypoint to the current path. 451 bytes body, 12 callees.
- `GameObjectMySetupRotatingToDirection / ToTarget` — rotate toward a direction/target (386 bytes each).

All of these functions operate via the **current GameObject context** — they read/write fields of the "current" unit and do not take a handle. Context is obtained via:

- `FUN_00705d38(root)` — get pointer to the "current" GameObject (the context in which DMScript is currently executing)
- `FUN_00705d48(root)` — check that the context is valid (returns bool)

This explains the `My*` naming — these methods work **only** inside a specific unit's tick loop or event handler, where the context has already been set externally.

## Layout of Pathfind Structures in GameObject

From `GameObjectMyAddPath`, the following offsets (relative to the current GameObject pointer) are visible:

```c
iVar2 = FUN_00705d38();       // current GO ptr
*(int *)(iVar2 + 0xa8)        // some context for path operations
*(int *)(iVar2 + 0xd0)        // PathData wrapper struct
  *(int *)(... + 0xd0) + 0xc  // PathData internal struct
    + 4                       // first path-related pointer
```

Thus `TGameObject` has at least two path-related fields:
- `+0xa8` — input for path operations (helper?)
- `+0xd0` — the actual `PathData` structure storing the path

Exact semantics require decompiling `FUN_0078e2d4` (likely acquiring a worker thread from the pool) and `FUN_007d9374` (likely submitting a path task to the pool).

## Key Implications for Desync Investigation

1. **Race condition between main thread and path threads:** if the main thread (reading path results) outruns a path thread (writing results), operation ordering depends on the OS scheduler. On two machines with different CPUs this produces different timings -> different states -> desync.

2. **`PathDataThreadSafeClean()`** — sounds like "wait for completion and clear." If used as a barrier before reading results, there is no race condition. If scripts read results **without** a barrier, the race is real.

3. **Dynamic priority** adds non-determinism on top: thread priority depends on load, which depends on the number of active requests at that moment. If scripts set `PathDataThreadDynamicPriority(true)` in one mode and `(false)` in another, two clients can get different path results because thread priorities differ.

4. **`Random*` calls inside path threads** — a potential determinism killer. If pathfinding uses `Random()` to break ties between equal-cost routes (a typical pattern) while mutating `System.RandSeed` from an arbitrary thread, seeds immediately diverge across clients. Need to inspect the decompilation of `FUN_007d9374` and neighbors for `_System_Random` / `RandomExt` calls.

## Open Questions

1. **Decompile `FUN_007d9374`** (path submit) and its neighbors — look for `Random*` calls and the synchronization point with the main thread.
2. **Decompile `FUN_00705d38` / `FUN_00705d48`** (current-GO context getters) — understand how the context is established prior to SM tick execution.
3. **Locate `PathDataThread*Run` or `PathDataThread*Process`** — the function actually executed inside each worker thread. This is the heart of the pathfinding algorithm.

## Second Level — `TTopology` (Zone Graph)

**Discovery 2026-05-18:** pathfinding in C3 is **two-level**. `PathDataThread` is the execution pool for async A*, while the search **graph** is built by a separate `TTopology` system (~68 DWS functions in `decompiled/topology.c`).

### Architecture

```
DMScriptRoot
  └─ +0x4c
       └─ +0x5c
            └─ +4 (PathDataThread pool)
                 └─ +0x60 (TTopology)
                       ├─ +0x04  width  (in zones)
                       ├─ +0x08  height (in zones)
                       ├─ +0x0c  zone_size_tiles
                       ├─ +0x14  TWorldGrid* (holds cmp_mode/cmp_val)
                       ├─ +0x38  dynamic obstacles list
                       ├─ +0x4c  zones (TList of TZone)
                       └─ +0x50  bypass map (2D, low-level walkability)
```

Zones are constructed on a regular grid (`zone_size_tiles` per side), then expanded via flood-fill across all connected walkable tiles. Each zone receives neighbors, weights, and connections. On top sits the bypass map: a 2D array of cells storing `(zone_index, path_index)` for each tile.

### Topology Build (`_Topology_Build`, `FUN_007dcbc0`)

Full rebuild, 7 phases:

| Phase | Function | Purpose |
|---|---|---|
| 1 | `_Topology_ClassifyTilesIntoZones` | Place zones + flood-fill into free tiles |
| 2 | `_Topology_BuildZoneGraph` | Zone neighbors along boundary tiles |
| 3 | `_Topology_ComputeConnections` | Connection records (paths between neighboring zones) |
| 4 | `_Topology_ComputeZoneWeights` | Zone weight for A* |
| 5 | `_Topology_FinalizeZones(full=1)` | Validation |
| 6 | `_Topology_ComputeBypassMap` | Low-level bypass map |
| 7 | `_Topology_PostBuildFinalize` | Finalization |

Expensive operation. On a 256×256 tile map with 16×16 zones, this involves 256 zones plus flood-filling the entire field.

### Incremental Update (`_Topology_UpdateRect`, `FUN_007de2c0`)

`TopologyUpdate(minx, miny, maxx, maxy)` calls it. Algorithm:

1. Find all zones whose tiles intersect the bbox; mark them dirty (`zone.+0x31 = 1`).
2. For all cells in the bbox: if their zone is dirty, clear the entry (zone-idx -> -1, path-idx -> -1).
3. Re-run phases 1–3 (re-classify, re-graph, re-connections) **only for the dirty bbox** — expanded to neighbors of dirty zones.
4. Recompute weights (phase 4), incremental validation (`_Topology_FinalizeZones(full=0)`).
5. Recompute bypass map only within the bbox.

**Key bug source:** the update **does not extend beyond the bbox** supplied by the caller. If a script builds a palisade and calls `TopologyUpdate` for the building's own bbox, neighboring zones are not recomputed and **zone connections across that building remain**. The path engine believes the zones are still connected even though they are physically blocked.

## Walkability Predicate — `_World_IsCellWalkable` (`FUN_0084a7d8`)

Parametric; **parameters are not passed per-call**, but live on the query structure (`TWorldGrid`):

| Field | Description |
|---|---|
| `world.+0x14` | `cmp_val` (number compared against `tile_class`) |
| `world.+0x28` | `cmp_mode` (1 byte): `0/1` = always walkable; `2` = blocked if `tile_class <= cmp_val`; `3` = `<`; `4` = `!=`; `5` = `>`; `6` = `>=`; `7` = `=` |

For each tile:

1. If `cell.+0x1c == 1` (`tile_class == 1`) -> walkable (plain land without modifiers).
2. Otherwise compare `tile_class` against `cmp_val` according to `cmp_mode`. If "blocked", return 0.
3. Otherwise iterate over the occupier list (`cell.+0x8`, length `cell.+0xc`). For each occupier other than the querying object itself, check using the same mode — if an occupier is "above class" (or matches the mode condition), it blocks.
4. Otherwise -> walkable.

**Where "water" lives:** water is simply a `tile_class` != 1. Suppose `tile_class = 5` for shallow water, `6` for deep water.

| Unit | Desired Query | `cmp_mode` | `cmp_val` |
|---|---|---|---|
| Infantry | block everything >= 5 | 6 (`val <= cls` blocks) | 5 |
| Ship | block everything <= 4 | 3 (`cls < val` blocks) | 5 |
| Peasant (can enter shallows) | block only 6 | 4 (`cls != val` ... doesn't fit here) | ... |

Thus **walkability is a function of unit class expressed via `(mode, val)` on the world object**. If something sets "walkable for any" (`mode=0`) and fails to reset it before another query, the pathfinder happily walks EVERYWHERE, including water.

## Why Units Walk Into Water

Joint failure of three mechanisms:

### Cause A: Stale Topology Graph

Stale connection across a freshly built wall -> A* returns a path through the wall -> path executor collides -> falls back to `TopologyGetPathAroundCollision` -> 3×3 neighborhood -> if all dry neighbors are occupied (dense construction), the only "free" neighbor is a water tile.

This is **not a random glitch**, it is a **direct consequence of the architecture**: topology is updated via lazy bbox requests initiated by scripts. If a script passes too small a bbox or forgets to call it, the graph lies.

### Cause B: Parametric Walkability with Global State

`TWorldGrid.+0x28` (`cmp_mode`) and `+0x14` (`cmp_val`) are **shared** across the entire topological pathfind. Between queries for different units (infantry -> peasant -> ship), **something must reset them** before each query. If `cmp_mode` is not updated for a specific class or is updated too late, the predicate evaluates walkability with the previous unit's filter.

### Cause C: 3×3 Fallback in `_Topology_FindPathAroundCollision`

```c
for di in [-1, 0, 1]:
  for dj in [-1, 0, 1]:
    if (di, dj) != (0, 0):
      if (_World_IsCellWalkable(world, x+di, y+dj) == 0):  // walkable
        if (cell not occupied by another unit):
          good_neighbor = (x+di, y+dj)
```

It picks the **last** found "walkable + free" cell. With a loose filter and dense collisions, this can easily be a water neighbor because the predicate claims it is reachable and no units are standing there (who would park units in water).

### Combined Effect

In a normal game: A* -> straight path -> walkable -> fine. In a crowded game: a dozen peasants + 5 palisades + 3 towers in a chokepoint -> stale graph -> A* returns an invalid path -> fallback to `FindPathAroundCollision` -> 3×3 search + sloppy walkability -> water.

**This explains "70% of the time you just have to delete them":** a unit that ended up on a water tile is treated by subsequent pathfinding as **sitting on a "free starting" tile**. Every new command to "walk out" runs the 3×3 fallback again, and so on. Scripts have no built-in "escape from water" behavior — it becomes the player's problem.

## How to Fix (If Source Were Available)

1. **Pass `(cmp_mode, cmp_val)` explicitly** into `_World_IsCellWalkable` — remove global state.
2. **`_Topology_FindPathAroundCollision`** should distinguish "walkable for moving" from "walkable for stopping" — water might be allowed in the first, but not the second.
3. **`TopologyUpdate`** on construction should automatically expand the bbox to neighboring zones.
4. **"Escape from water"** as an explicit fallback state in unit FSM, analogous to the current "unstuck" behavior.

## Cross-References

- `findings/systems/rng_implementation.md` §8 — pathfinding noted as an open follow-up for desyncs.
- `findings/meta/struct_layouts.md` — `+0x4c -> +0x5c` is the #1 chain.
- `findings/systems/state_machine.md` — SM is invoked with the current-GO context from the tick loop; the same context is used by `GameObjectMy*Path*`.
- Public `internals/engine/server_sync_architecture.md` — server-authoritative model (potentially pathfinding on the host determines paths while clients receive results via sync).
