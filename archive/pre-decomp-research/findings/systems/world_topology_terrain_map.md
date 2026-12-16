# World / Topology / Terrain / Map

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/topology.c` (62 functions), `decompiled/terrain.c` (17), and `decompiled/map/*.c` (~100 across sub-buckets).
Date: 2026-05-18.

## Summary

Three independent map subsystems:

1. **Topology** (62 funcs) — **zone navigation graph** for AI and long-distance pathfinding. Macro level: the map is divided into zones linked by weighted paths. AI and long-distance pathfinding operate on this graph rather than individual tiles.
2. **Terrain** (17 funcs) — **visual layer**: visibility, borders, color overlays, raycast precision. UI/render only.
3. **Map** (~100 funcs in sub-buckets) — **map data and state**: heights, tiles, collision tags, value bag, and the map state machine for init/load/save.

Each subsystem lives independently. Topology can be enabled for one map and absent on another (optional — not strictly required for basic gameplay, but critical for AI quality).

## Topology — Zone Navigation Graph

### Why It Exists

If pathfinding always ran tile-by-tile (A* on the tile grid), searching across a large map would be very expensive. Topology solves this:

1. The map is split into N zones (macro-blocks).
2. Adjacent zones are linked with weighted connections (costs).
3. Long-distance pathfinding searches this graph: `start zone -> ... -> end zone` (fast).
4. Tile-by-tile A* runs only inside a zone (few tiles, fast).

This is **hierarchical pathfinding**, a standard pattern for RTS games with large maps.

### Lifecycle

- `TopologyCreate` — create
- `TopologyBuild` — build (zones + connections) from map
- `TopologyUpdate` (224 bytes) — recompute after changes
- `TopologyRecalcAllQuadTrees` — rebuild spatial indexes
- `TopologyLoadFromFile / SaveToFile` — cache (precomputed per map)
- `IsTopologyExist` — whether the current map has topology

### Configuration

- `Get/SetMaxZoneSize` — maximum zone size (split if zone > N tiles)
- `Get/SetZoneSize` — current size
- `Get/SetConnectionRadius` — max distance for connections between zones
- `Get/SetPosSearchRadius` — position search radius within a zone
- `Get/SetBufferSize` — path buffer size

### Priorities and Quad-Trees

- `Get/SetPathPriority`
- `Get/SetTopologyPriority`
- `Get/SetPathQuadTree(bool)` — use quadtree for paths
- `Get/SetTopologyQuadTree(bool)` — for topology

### Graph Pathfinding

- `TopologyGetPath(...)` — find path
- `TopologyGetPathExt(...)` (144 bytes, 6 callees) — extended variant
- `TopologyGetPathDistance` — distance only, without full path
- `TopologyGetPathAroundCollision` (127 bytes) — path bypassing an obstacle
- `TopologyGetPathToZone(...)` — path to a specific zone
- `TopologyGetWeightPathFromZone` — weighted path
- `TopologyGetZonesGraphDist` — shortest distance in the zone graph
- `TopologyGetZonesPath / GetZonesWeightPath` — path as a list of zones

### Path Tasks for Objects and Groups

Topology can accept tasks from GameObjects and Groups:

- `TopologyAddPathGameObjectByHandle(gohnd, ...)` — enqueue GO for pathfinding
- `TopologyAddPathGroupByHandle(grhnd, ...)` — same for a group
- `TopologyClearPathGameObjects / ClearPathGroups` — clear queues

### Per-Zone Data

Each zone stores:

- `TopologyGetZoneCenter(index)` (175 bytes) — zone center
- `TopologyGetZoneExtents` (190 bytes) — bounds
- `TopologyGetZoneBuffer` (129 bytes) — buffer zone
- `TopologyGetZoneRegion / Set` — region tag
- `TopologyGetZoneWeight / Set` — traversal cost
- `TopologyGetZoneNeedPath / Set` — flag "needs path rebuild"
- `TopologyGetZoneChecked / Set` — "checked" flag

### Connections and Neighbors

- `TopologyGetZoneConnection(index, conn_index)` (210 bytes, 3 callees) — Nth zone connection
- `TopologyGetZoneConnectionDist` (211 bytes) — its length
- `TopologyGetZoneConnectionsCount` — number of connections
- `TopologyGetZoneNeighbour / GetZoneNeighboursCount` — neighbors

### Track Points in a Zone

Each zone holds **trace points** (waypoints):
- `TopologyGetZoneTrackPointsCount(index)` (135 bytes)
- `TopologyGetZoneTrackPointCoords(index, pt_index)` (236 bytes — largest in the bucket)

These form the **detailed zone geometry** — points through which paths travel inside a zone.

### Lookup

- `TopologyGetZonesCount`
- `TopologyGetZoneIndex(x, y)` (144 bytes) — zone at coordinate
- `TopologyGetZoneIndexByArrayIndices(i, j)` — zone by array indices
- `TopologyGetPositionInRegion` — position inside a region
- `TopologyGetDistValue(...)` (146 bytes) — distance

## Terrain — Visual Layer

- `Get/SetTerrainVisible(bool)` — whether to render terrain
- `Get/SetTerrainBordersVisible / Enabled / Step` — zone borders
- `TerrainBordersNormalize / TerrainBordersSmooth` — border operations
- `Get/SetTerrainColorMode / ColorData` (339 / 327 bytes) — terrain tinting (for overlays such as FOW)
- `Get/SetTerrainRayCastPrecison` — raycast precision

Purely **rendering and debug overlay**. Does not affect gameplay.

## Map — Data and Map State

### Map State (Init/Load/Save)

Each map has 4 built-in states in its init machine:

- `MapGetInitState()` — initialization state
- `MapGetLoadState()` — load state
- `MapGetLoadFullState()` — full-load state
- `MapGetSaveState()` — save state

And separate getters:
- `GetMapInitMachineHandle` — SM handle of map initializer
- `MapGetInitMachineFileName` — init script filename
- `MapGetStateMachineStore / Reset` — stack store/reset state machine

### Info Struct and Stack

- `MapGetInfoStructStore` — save map info struct
- `MapGetInfoStructReset` — reset
- `MapGetStackStore` — save stack

This is the interface between the **loaded map and the host engine**: map data, version, and metadata.

### Heights — Runtime Queries

Large functions (all computed at runtime, not precomputed):

- `GetMapHeight(x, z)` (32 bytes) — height at a point
- `GetMapAverageHeight` (610 bytes), `GetMapAverageHeightInRect` (423 bytes)
- `GetMapMinHeight`, `MaxHeight` (620 bytes each), `MinMaxHeight` (712 bytes)
- Corresponding `*InRect` variants
- `GetMapAverageAngle` (**1085 bytes — largest in `map/_misc`**) — average surface slope angle
- `GetMapMinMaxAngle*` — slope angles

These functions scan the heightmap, explaining their large body sizes. Used for AI placement checks ("can a building go here?", "how steep is the slope?").

### Tiles

- `GetMapMostFrequentTile` (868 bytes, 13 callees) — dominant tile type in a region (used by scripts to decide "is this a forest map or steppe?")
- `MapGetTileBlockByTileIndex` (94 bytes)
- `MapGetTileIndexByTileBlock` (111 bytes)
- `MapGetAngleByAxisX / Z` — tile slope angle

### Collision

- `GetMapCollisionTag(x, z)` (306 bytes) — collision tag at point
- `GetMapCollisionTagInRadius` (426 bytes) — within a radius

"Collision tag" is apparently the **passability class** of a cell: trees, rocks, water, etc.

### Value Bag

- `GetMap[Int/Float/Bool]Value / ValueInd` — typed key/value storage

### Map RNG (Already Analyzed)

- `GetMapGeneratorRandomKey` — see `findings/systems/rng_implementation.md`

### Versioning

- `GetMapCoreVersion: Integer` — map engine version

## Architectural Conclusions

1. **Hierarchical pathfinding via Topology** is a standard pattern, **very richly exposed to DWS**. AI scripts can query zone-level paths without descending to tiles. This is the **main reason** Cossacks AI can manage hundreds of units without CPU collapse.

2. **Topology is optional and precomputable.** `LoadFromFile/SaveToFile` means topology can be **precompiled** and cached per map, explaining why launching a new map for the first time is slower: topology is built on the first run.

3. **Map heights and angles are computed at runtime.** They are **not** cached (or cached only in Topology zones). Scripts calling `GetMapAverageHeight` frequently are expensive.

4. **`GetMapMostFrequentTile`** is a great example of an AI decision-making query: AI can detect "forest" / "steppe" / "mountain" terrain and adapt its strategy.

5. **Terrain is purely visual.** Gameplay logic does not depend on what the player renders; `SetTerrainVisible(false)` does not affect simulation.

6. **Map InitStateMachine** — every map carries its own init script executed on load, letting map makers customize behavior per map (triggers, missions, special rules).

## Open Questions

1. **Decompile `TopologyBuild / TopologyUpdate`** — zone construction algorithm. Useful for mods tweaking macro map settings.
2. **Full list of `CollisionTag` values** — inspect where they are referenced in code.
3. **Link between Topology and `PathDataThread`** — Topology queues tasks via `TopologyAddPathGameObject/Group`, and `PathDataThread` executes them. The exact handoff chain is not yet fully traced.
4. **Topology file format** (`*.top`?) — what format do `SaveToFile`/`LoadFromFile` use?

## Cross-References

- `findings/systems/pathfinding.md` — `PathDataThread` pool executes per-task work; Topology feeds it zone-level tasks.
- `findings/systems/ai_region.md` — `AIRegion` operates on the same map, but represents spatial trigger zones rather than a navigation graph. Distinct systems.
- `findings/systems/rng_implementation.md` §3–§4 — MapGenerator seed drives map generation, after which Topology can be built.
- Public `docs/recon/world/map/map_generation_pipeline.md` — map generation pipeline.
- Public `internals/engine/native_api.md` §2.4 — map RNG streams.
