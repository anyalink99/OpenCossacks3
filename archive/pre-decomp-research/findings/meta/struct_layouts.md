# Key Struct Layouts in `cossacks.exe`

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on grepping `decompiled/`. Not a final map —
assembled incrementally as field semantics become clear.

> **Approach.** In Cossacks, most global state lives behind dereference
> chains rooted at the `GetDMScriptRoot()` singleton. Each offset in these
> chains is a struct field that we either understand (from the semantics of
> calling code) or do not yet know.

> **What we do NOT do here.** We do not type all 180+ fields of `DMScriptRoot`
> in Ghidra. That would only produce meaningless names like `field_0x10`,
> `field_0x14`. We type selectively—only once we understand the semantics,
> and only for fields that appear frequently and matter to our investigations.

## 1. `DMScriptRoot` (= `TdwsUnit` Singleton `'DMScript'`)

Returned by `GetDMScriptRoot()` (address `0x705944`). Lazy-initialized via
factory `FUN_005192f8(class_ref, 1, 'DMScript', 0)`. Stored in `DAT_00905134`.

Struct size is at least 800 bytes (offsets up to `+0x300+` are visible).
Most fields are pointers to other sub-managers.

### Top-10 Hot Direct Offsets (by usage count in `decompiled/`)

| Offset | Usages | Hypothesis on Purpose |
|---:|---:|---|
| `+0x4c` | **2446** | **Main sub-manager** (holds pointers to most subsystems — map, players, AI). Most frequently used pointer in the codebase |
| `+0x74` | 111 | Unknown, second hottest pointer |
| `+0x10` | 111 | Unknown |
| `+0xe8` | 70 | Second major sub-manager (separate branch) |
| `+0x50` | 68 | Unknown |
| `+0xc` | 63 | Unknown |
| `+0x54` | 48 | Unknown |
| `+0x118` | 48 | Unknown |
| `+0x20` | 31 | Unknown |
| `+0x1c` | 29 | Unknown |

Total: **180 distinct offsets** in use, with a long tail.

### Known 2-Level Chains via `+0x4c`

These are fields of the **main sub-manager** (`*(root + 0x4c)`):

| Chain | Usages | Meaning (if known) |
|---|---:|---|
| `+0x4c → +0x5c` | **358** | Hottest field of the sub-manager; unknown (likely central list/manager) |
| `+0x4c → +0x50` | 233 | Unknown |
| `+0x4c → +0x6c` | 144 | Unknown |
| `+0x4c → +0x68` | 106 | Unknown |
| `+0x4c → +0x60` | 13 | Players collection (via `GetPlayersCollection`) |
| `+0x4c → +0x1a8` | 5 | **`MapGenState`** (reads/writes map generator seed) |
| `+0x4c → +0x1b0` | 4 | **`GlobalMapGenState`** (reads/writes global map-gen seed) |

## 2. `MapGenState` (struct, typed)

Located at `*(*(GetDMScriptRoot() + 0x4c) + 0x1a8)`. Managed by
`SetMapGeneratorRandomKey` and `GetMapGeneratorRandomKey`.

### Fields

| Offset | Type | Name | Notes |
|---:|---|---|---|
| `+0x18` | `int` | `seed_lo` | Low half of 64-bit map generator seed |
| `+0x1c` | `int` | `seed_hi` | High half |

Struct size is at least 32 bytes; remaining fields have not been examined.

Typed in Ghidra as `MapGenState`. Applied to the chain parameter
`*(*(root + 0x4c) + 0x1a8)` → `MapGenState*`, so decompilation shows
`state->seed_lo` instead of `*(undefined4 *)(iVar2 + 0x18)`.

## 3. `GlobalMapGenState`

Located at `*(*(GetDMScriptRoot() + 0x4c) + 0x1b0)`. Managed by
`SetGlobalMapGeneratorRandomKey`.

### Fields

| Offset | Type | Name | Notes |
|---:|---|---|---|
| `+0x108` | `int` | `seed_lo` | Low half of 64-bit seed |
| `+0x10c` | `int` | `seed_hi` | High half |

Fields sit at `+0x108` (rather than `+0x18` as in `MapGenState`) — this is a
**different** structure, not an alias of the same one.

Not typed yet (low usage: 4 for the chain, two getter/setters). Can be typed
later once we determine what `GlobalMapGen` is actually used for.

## 4. `TStateMachine`

Per-entity FSM object. Resolved via `ValidateStateMachineHandle(root, handle)`.

| Offset | Type | Name | Notes |
|---:|---|---|---|
| `+0x08` | `void*` | `current_state` | Pointer to state record. State name is `current_state.+0x08` (`PChar`) |
| `+0x10` | `int` | `taghandle` | Current execution context (caller handle) |
| `+0x18` | `void*` | `variables` | Pointer to variables collection (`TVarsCollection`) |
| `+0x20` | `PChar` | `owner_name` | Visible in `_StateMachine_GetStateByName` error log: `TXStateMachine.IndexOfState(%s)` — `%s` is `owner_name` |
| `+0x24` | `int` | `current_state_index` | Used for short-circuiting state-by-name lookup; reset to `-1` before linear search |

State record (pointed to by `current_state`):
- `+0x08` — name (`PChar`)
- `+0x10` — handler/code

**Behavior of `_StateMachine_GetStateByName`** (`FUN_00863c3c`):
1. Fetches state at the cached index (`sm.+0x24`).
2. Compares its name against the target — if it matches, returns immediately.
3. Otherwise clears the cache, linearly scans all states, and updates the cache on match.
4. If not found, logs an error: `error (owner_name): TXStateMachine.IndexOfState(state_name)`.

Struct size: at least `0x28`; typed as `0x40` in Ghidra `/Cossacks/TStateMachine`.

## 5. `TList` — Delphi Standard Container

Standard Delphi `TList` from `classes.pas`. ~250+ usages in the code (via `_TList_GetItem`).

| Offset | Type | Name |
|---:|---|---|
| `+0x00` | `void*` | vtable |
| `+0x04` | `void**` | `items` (pointer array) |
| `+0x08` | `int` | `count` |
| `+0x0c` | `int` | `capacity` |

Typed as `/Cossacks/TList` (`0x10` bytes).

## 6. `TGameObject` — Partial

Base unit/building object. Resolved via `ValidateGameObjectHandle(root, handle)`.

| Offset | Type | Name | Source |
|---:|---|---|---|
| `+0x44` | `TTransform*` | `transform` | All `GetGameObjectPosition*ByHandle` (read `transform.position_x/y/z`) |
| `+0x64` | byte | `visible_byte` | `GetGameObjectVisibleByHandle` |
| `+0xa8` | int | `player_handle` | `GetGameObjectPlayerHandleByHandle`, `GetGameObjectIndexByHandle` |
| `+0xac` | `void*` | `group_struct` | `GetGameObjectGrHandleByHandle` (via `_GroupStruct_GetHandle`) |
| `+0xc8` | `void*` | `sync_wrapper` | `_TGameObject_GetSyncContext` via chain `+0xc8.+0x28.+0x10` |
| `+0x150` | byte | `picked_byte` | `GetGameObjectPickedByHandle` |
| `+0x174` | int | `unique_id` | `GetGameObjectUniqueIdByHandle` |
| `+0x188` | int | `states_tag` | `GetGameObjectStatesTagByHandle` |

Size: at least `0x190`; typed as `0x200` in `/Cossacks/TGameObject`.

**Vtable methods (seen in `SetGameObjectPositionByHandle`):**
- `vtable[+0xa4]` — handler invoked after position change
- `vtable[+0xa8]` — similar (likely transform-chain update)

## 7. `TTransform` — Position/Orientation (Sub-Struct `TGameObject.+0x44`)

| Offset | Type | Name |
|---:|---|---|
| `+0x1c` | float | `position_x` |
| `+0x20` | float | `position_y` |
| `+0x24` | float | `position_z` |

The rest (rotation, scale) has not been analyzed.

## 8. `TStream` — `RecordManager` Write Buffer

Used by `RecordManager` for `RecordCustomWrite*` and `RecordCustomRead*`. Layout derived from `_Stream_WriteBit`, `_Stream_WriteBytes`.

| Offset | Type | Name | Notes |
|---:|---|---|---|
| `+0x08` | `void*` | `buffer` | Pointer to data |
| `+0x0c` | int | `position` | Current position / size written |
| `+0x14` | byte | `bit_accumulator` | For bit-packing |
| `+0x15` | byte | `bit_mask` | Bit mask; starts at `0x01`, shifts left, resets after 8 bits (flush) |

In `RecordManager`:
- `+0x118` — current **write** stream pointer
- `+0x128` — current **read** stream pointer

## 8a. `TPlayer` — Partial **with Correction**

Resolved via `ValidatePlayerHandle(root, plhandle)`.

| Offset | Type | Name | Source |
|---:|---|---|---|
| `+0x08` | `void*` | `race_info` | `(+0x10)` from it is the race name `PChar` (seen in `GetPlayerRaceNameByHandle`) |
| `+0x0c` | `PChar` | `name` | `GetCurrentPlayerName`, `GetPlayerNameByHandle` |
| `+0x1c` | byte | `control_mode` | `GetPlayerControlMode` (locale index) |
| `+0x24` | `TStateMachine*` | `state_machine` | See below |
| `+0x7c` | byte | `static_flag` | `GetPlayerStatic` (returns `*(player+0x7c)`) |

**Correction on `+0x24`.** Earlier this slot was labeled `variables`
(`TVarsCollection`). In reality `+0x24` is a full `TStateMachine*`. Proof
comes from the `Player` branch of `RecordCustomBeginTagObject`:

```c
uVar4 = *(uint *)(player_ptr + 0x24);
uVar3 = _StateMachine_GetStateByName(uVar4, state_name);
_RecordManager_BeginTagWrite(record_mgr, uVar4, uVar3);
```

It is passed as the first parameter to `_StateMachine_GetStateByName` — a
function that accesses SM-specific fields (`+0x20` `owner_name`, `+0x24`
`current_state_index`).

What about `GetPlayerIntValueByHandle`, which also goes through
`(player+0x24)` into `FUN_0086409c` (previously interpreted as
`_VarsCollection_GetInt`)? It is the **same** SM, and `FUN_0086409c` is
`_StateMachine_GetVariableInt(sm, key)`: internally it accesses
`sm.+0x18.variables[key]`. The old name `_VarsCollection_GetInt` is
misleading because the parameter is not `TVarsCollection` but specifically
`TStateMachine`. Renaming is scheduled for the next pass (see `cleanup_log.md`).

Size: at least `0x80`; typed as `0x100` in `/Cossacks/TPlayer`.

## 9. `TGroup` (Squad) — Partial

Resolved via `ResolveTaggedHandle(root, grhandle)` — the tagged-handle
subsystem. All `Get*Group*ByHandle` go through this chain.

| Offset | Type | Name | Source |
|---:|---|---|---|
| `+0x0c` | `PChar` | `name` | `GetGroupNameByHandle` |
| `+0x18` | `TStateMachine*` | `state_machine` | `GetGroupCurrentStateByHandle` (passes into `_StateMachine_GetStateByName`) |
| `+0x64` | float | `position_x` | `GroupGetPositionXByHandle` |
| `+0x68` | float | `position_y` | `GroupGetPositionYByHandle` |
| `+0x6c` | float | `position_z` | `GroupGetPositionZByHandle` |
| `+0x9c` | float | `angle` | `GroupGetAngleByHandle` |
| `+0x164` | int | `flagman_handle` | `GetGroupFlagmanHandleByHandle` (handle of squad leader) |

Size: at least `0x168`. **`+0x18` is a `TStateMachine*`**, not a "variables
collection" like `TGameObject.+0xc8.+0x28`. That is, a squad stores its SM
directly as a field without a `sync_wrapper`. This agrees with
`RecordCustomBeginTagObject` (`Tagged` branch → takes `iVar2 + 0x18`,
passes to `_StateMachine_GetStateByName`).

`GroupGetRadiusByHandle` calls `FUN_007bfc9c` (a computed property —
presumably `sqrt((maxX-minX)^2 + (maxY-minY)^2) / 2` or similar; not a
field read, hence omitted from the table).

## 10. `TBehaviour` — Partial

Resolved via `FUN_006d87ec` (candidate name: `_ResolveBehaviourHandle`).
All `Get/SetBehaviour*` go through it.

| Offset | Type | Name | Source |
|---:|---|---|---|
| `+0x00` | `void*` | `class_ref` | `(**(vtable + 0x54))(self, name)` in `GetBehaviourIntProperty`; first field is vtable |
| `+0x08` | `PChar` | `key` | `GetBehaviourKey` |

**Vtable methods (seen in `Get*Property`):**
- `vtable[+0x54]` — `GetIntProperty(self, name: PChar): Integer`
- `vtable[+0x58]` — `GetFloatProperty(self, name: PChar): Float`

`GetBehaviourClassName` goes through the chain
`(behaviour_ptr).*0(class_ptr) → FUN_004044c4(class_ptr, buf256) →
buf256` — i.e. the class name is obtained via a virtual getter on the
class-ref rather than a direct field. This means behaviour classes are
polymorphic (as expected for a component system).

`GetBehaviourIndex` (`FUN_004c45e8`) and `GetBehaviourBaseObject`
(`FUN_004cc5c8`) access fields of the behaviour object; exact offsets have
not been extracted yet and require separate decompilation.

## 11. `TAIRegion` — Partial

Resolved via `ValidateAIRegionHandle(root, reghnd)` — the same type-check
pattern used for `GameObject`/`StateMachine`/`Player`.

| Offset | Type | Name | Source |
|---:|---|---|---|
| `+0x0c` | `PChar` | `name` | `GetAIRegionNameByHandle` |
| `+0x10` | byte | `enabled` | `GetAIRegionEnabledByHandle` |
| `+0x14` | float | `extends_minx` | `GetAIRegionExtendsByHandle` |
| `+0x18` | float | `extends_miny` | `GetAIRegionExtendsByHandle` |
| `+0x1c` | float | `extends_maxx` | `GetAIRegionExtendsByHandle` |
| `+0x20` | float | `extends_maxy` | `GetAIRegionExtendsByHandle` |
| `+0x48` | int | `interval` | `GetAIRegionIntervalByHandle` (g-frames between scans) |
| `+0x6d` | byte | `scanmode` | `GetAIRegionScanModeByHandle` |

Size: at least `0x70`.

Class tag `DAT_006af004` (seen in `ValidateAIRegionHandle`). ~30 callers
from `AIRegion*ByHandle`.

## 12. `MapRequest` — Sub-Struct at `DMScriptRoot.+0x4c+0xea..+0x150`

This is not a separate object, but a **range of inline fields inside the
main sub-manager** (`*(DMScriptRoot + 0x4c)`). Used as an inbox describing
the next map to generate or load. Populated by `SetMapNeeded` /
`GenerateMapNeeded` / `LoadMapNeeded`, read by `GetMapNeeded`. The primary
consumer is the hidden function `_DoGenerate` (not yet decompiled), which
the engine main loop calls upon seeing `+0xf1 == 1`.

| Offset | Type | Name | Notes |
|---:|---|---|---|
| `+0xea` | byte | `load_needed` | Set to `1` by `LoadMapNeeded` |
| `+0xec` | `PChar` | `load_filename` | What to load |
| `+0xf1` | byte | `generate_needed` | Set to `1` by `GenerateMapNeeded`; "engine, pick up this job" flag |
| `+0xf4` | `PChar` | `filename` | Output (save) or input map filename |
| `+0xf8` | `PChar` | `zonename` | Zone preset (e.g. `'eu'`) |
| `+0xfc` | `PChar` | `presetname` | Map preset (`'land'`, `'highlands'`) |
| `+0x100` | int | `width` | Tiles |
| `+0x104` | int | `height` | Tiles |
| `+0x108` | int | `c` | Likely player count or center count |
| `+0x110` | int | `seed_lo` | 64-bit seed (low) — packed from `k0, k1` |
| `+0x114` | int | `seed_hi` | High half |
| `+0x118` | int | `setind` | Set index (`Ext` / `SetMapNeeded` variants) |
| `+0x11c` | int | `seasind` | Season |
| `+0x120` | int | `watind` | Water |
| `+0x124` | `PChar` | `mapinffile` | |
| `+0x128` | `PChar` | `trigfile` | Trigger script |
| `+0x12c` | `PChar` | `sndvolfile` | Sound volumes |
| `+0x130` | `PChar` | `ambsndfile` | Ambient sound |
| `+0x134` | `PChar` | `inimachfile` | Initial machine script |
| `+0x138` | `PChar` | `inimachstate` | Initial state |
| `+0x13c` | `PChar` | `guifile` | |
| `+0x140` | `PChar` | `guistate` | |
| `+0x144` | `PChar` | `lightname` | Lighting preset |
| `+0x148` | `PChar` | `casttype` | Castin (mode) — written only by the `Ext` variant; normal variant clears it |
| `+0x14c` | byte | `border` | Border flag |
| `+0x150` | `PChar` | `poststate` | State to switch to after load |

**Important for desyncs:** all 19+ string fields and 7 numeric fields
**completely determine** the contents of the generated map. If host and
client see identical values here, the maps are identical (provided
`_DoGenerate` itself does not invoke unsynced RNGs; see
[rng_implementation.md §7](rng_implementation.md)).

## 13. Plan for Working with Structs

Structs are typed **on demand**: when investigating a specific subsystem
whose decompilations contain many `*(int *)(... + 0xXX)` expressions, we
define a struct for that chain, add it to `tooling/TypeStructs.py`, and
re-run.

Fully uncovering `DMScriptRoot` is a long-term task. Each new subsystem
adds one or two fields. After 20–30 passes we will cover ~70% of fields;
the remaining 30% may remain undocumented (as part of private engine state).

### Candidates for Next Passes

1. **Players collection** — via `GetPlayersCollection` (`+0x4c → +0x60`)
   and further `+0x60 → ?` (needs inspection). If `TPlayer` has a
   handle-based index, type it along with the `GetPlayerByHandle` call.
2. **Hottest 2-level chains** (`+0x4c → +0x5c/50/6c/68`) — ~100–400 usages
   each. Determining what they mean will eliminate a huge amount of noise
   from decompilations.
3. **`+0xe8` branch** (70 direct usages + chain `+0xe8 → +0xa4/0xb4/0xf8`)
   — a separate major manager.

## 5. Cross-References

- `findings/systems/rng_implementation.md` §4 — describes `MapGenState` and
  `GlobalMapGenState` in the context of RNG.
- `findings/meta/engine_overview.md` §2.1 — overview of the singleton.
- `decompiled/map.c`, `decompiled/_misc/_misc.c` — most frequent callers
  of these chains.
