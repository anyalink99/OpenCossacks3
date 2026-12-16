# Global State Map — `DMScriptRoot` Chain + `DAT` Globals Registry

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

A single navigation document for all global state in `cossacks.exe`.
Every future deep-dive should start on this page—it aggregates offsets from all findings documents and the `DAT` globals encountered so far.

> **Why this matters.** Previously, offsets like `+0x4c → +0x6c → +0x118`
> were scattered across 8 different findings files (`record_sync`, `pathfinding`,
> `collision_and_cadencer`, `rng`, ...). Now there is one table and one
> entry point.

## 1. `DMScriptRoot` — Root of All Chains

Singleton `TdwsUnit` (DWScript component) with the Pascal name `'DMScript'`.
Returned by `GetDMScriptRoot` (`0x705944`). Stored in `DAT_00905134`.

> **What lies before `+0x4c`.** The range `+0x0..+0x4b` consists of **framework fields
> of `TdwsUnit` and its ancestors** (`TComponent` → `TPersistent` → `TObject`). According
> to the DWScript master source (`Source/dwsComp.pas`, class `TdwsUnit =
> class(TdwsAbstractStaticUnit)`, ~line 1267): 18 private fields
> (`FArrays`, `FClasses`, `FConstants`, `FEnumerations`, `FSets`, `FForwards`,
> `FFunctions`, `FDelegates`, `FInstances`, `FRecords`, `FInterfaces`,
> `FSynonyms`, `FVariables`, `FOperators`, `FTable`, `FOnAfterInitUnitTable`,
> `FParseName`, `FDependencies`) + `TComponent` base. Exact byte offsets
> depend on the DWS version compiled into `cossacks.exe` and are not needed
> for gameplay analysis—GSC does not read those fields directly; **all
> custom code starts at `+0x4c`**.

| Offset | Type | Meaning | Where Analyzed |
|---:|---|---|---|
| `+0x4c` | `TGameSubManager*` | **Main submanager** (see §2). Used in **2446** places. | everywhere |
| `+0x50` | `void*` | Current `exec_context` (its `+0x10` = current target) | `IsCurrentExecutionTargetGameObject`, `GetCurrentExecutionTarget` |
| `+0xe8` | `void*` | **Secondary submanager** (see §3). 70+ usages | `GetVisualEffectManager`, etc. |
| `+0x10` | ? | ~111 usages, not analyzed | — |
| `+0x74` | ? | ~111 usages, not analyzed | — |
| `+0x54` | ? | ~48 usages | — |
| `+0x118` | ? | ~48 usages | — |
| `+0x20` | ? | ~31 usages | — |
| `+0x1c` | ? | ~29 usages | — |

Total in use: **180+ distinct offsets**, with a long tail. We type fields
selectively rather than trying to wrap the entire structure.

## 2. `TGameSubManager` — Main Submanager (`= *(root+0x4c)`)

The hottest object in the executable—almost all gameplay code is accessed
through it.

| Offset | Type | Meaning | Where Analyzed |
|---:|---|---|---|
| `+0x50` | ? | 233 usages, not analyzed | — |
| `+0x58` | `TUIRootSubmanager*` | Root of the UI chain. `+0x58.+0x34 = UIRootManager`, `+0x58.+0x34.+0xb0 = SoundManager`, `+0x58.+0x34.+0xcc = GUI root` | `GetUIRootManager`, `GetSoundManager`, `GetGUIRoot` |
| `+0x5c` | `void*` | **Hottest field**: 358 two-level usages. Container holding `PathDataThread` pool + `Topology` | `../systems/pathfinding.md` |
| `+0x5c → +4` | `TPathDataThreadPool*` | Pool of async path workers | `../systems/threading_model.md` §1 |
| `+0x5c → +4 → +0x60` | `TTopology*` | Zone graph + bypass map for pathfinding | `../systems/pathfinding.md` §"Second Level" |
| `+0x60` | `TPlayersCollection*` | List of `TPlayer` instances | `GetPlayersCollection` |
| `+0x68` | ? | 106 usages, not analyzed | — |
| `+0x6c` | `TRecordManager*` | Sync + replay write/read. **`+0x6c.+0x118` = write stream**, **`+0x6c.+0x128` = read stream** | `../systems/record_sync.md` |
| `+0x70` | `TCadencer*` | Per-frame tick controller. `+0xc0` = current dt | `../systems/collision_and_cadencer.md` |
| `+0x1a8` | `TMapGenState*` | Map generator seed (`+0x18/+0x1c` = lo/hi halves of 64-bit seed) | `../systems/rng_implementation.md` §4 |
| `+0x1b0` | `TGlobalMapGenState*` | Global map-gen (`+0x108/+0x10c` = seed) | `../systems/rng_implementation.md` §4 |

**`MapRequest` block** — inline fields of the submanager at `+0xea..+0x150` (29
fields: filenames, w/h, seed, season/water indices, GUI/script file
references). Populated by `SetMapNeeded`/`GenerateMapNeeded`/`LoadMapNeeded`,
and read by the `_DoGenerate` pipeline. Full layout in `struct_layouts.md` §12.

## 3. `TVisualEffectSubmanager` — Secondary Submanager (`= *(root+0xe8)`)

| Offset | Type | Meaning | Where Analyzed |
|---:|---|---|---|
| `+0xb4` | `TVisualEffectManager*` | Clouds, particles, visual effects | `GetVisualEffectManager`, `MakeRandomClouds` |
| `+0xa4` | ? | observed in chains | — |
| `+0xf8` | ? | observed in chains | — |

Less analyzed than the main submanager. Further investigation pending.

## 4. `DAT_xxxxxxxx` — Named Globals

| Address | Meaning | Type | Source |
|---|---|---|---|
| `DAT_00905134` | `DMScriptRoot` singleton (lazy-init via `_TObject_Construct`) | `DMScriptRoot*` | `GetDMScriptRoot` body |
| `DAT_008f2008` | Delphi `System.RandSeed` (32-bit) | `int32` | Mutated by `_System_Random` |
| `DAT_009048d4` | `RandomKey64` low half (controlled by `SetRandomKey`) | `int32` | `RandomExt`, `GetRandomKey` |
| `DAT_009048d8` | `RandomKey64` high half | `int32` | `SetRandomExtKey64` |
| `DAT_008fd04d` | Delphi `IsMultiThread` (`=1` after first `BeginThread`) | `bool` | `_System_BeginThread` |
| `DAT_00902e70` | Global behaviour-class registry | `?` | `BehaviourClassByName` |
| `DAT_00902ef8` | Cadencer-related (some callback list?) | `?` | `_TCadencer_Progress` body |

**Unanalyzed:** ~95% of all `DAT_xxx` symbols are mostly RTL state +
DirectX/audio descriptors + Delphi RTTI tables. The top 50 by reference count
will be selectively named in subsequent passes.

## 5. VMT Addresses of Identified Classes

| Class | VMT Address | Where Found |
|---|---|---|
| `TGameObject` | `PTR_FUN_007c31ac` | `ValidateGameObjectHandle` |
| `TStateMachine` | `DAT_008624a8` | `ValidateStateMachineHandle` |
| `TPlayer` | `DAT_007899cc` | `ValidatePlayerHandle` |
| `TAIRegion` | `DAT_006af004` | `ValidateAIRegionHandle` |
| `TBehaviour` | `PTR_FUN_004c66f8` | `_ResolveBehaviourHandle` |

VMT slots are documented separately in `vtables.md`.

## 6. Consolidated Chain Cheatsheet

Most frequent dereference chains seen in decompilations:

```text
GetDMScriptRoot()
  ├─ +0x4c (submanager — hottest of all)
  │    ├─ +0x5c → +4 (PathPool) → +0x60 (Topology)
  │    ├─ +0x60 (Players)
  │    ├─ +0x6c (RecordMgr)
  │    │    ├─ +0x118 (write stream)
  │    │    └─ +0x128 (read stream)
  │    ├─ +0x70 (Cadencer → +0xc0 dt)
  │    ├─ +0x58 → +0x34 (UIRoot)
  │    │    ├─ +0xb0 (Sound)
  │    │    └─ +0xcc (GUI)
  │    ├─ +0x1a8 (MapGenState → +0x18/+0x1c seed)
  │    ├─ +0x1b0 (GlobalMapGenState → +0x108/+0x10c seed)
  │    └─ +0xea..+0x150 (inline: MapRequest 29 fields)
  ├─ +0x50 (exec_context → +0x10 current target)
  └─ +0xe8 (submanager2 → +0xb4 visual effects)
```

## 7. Open Follow-ups

1. **`submanager.+0x50`** (233 usages) — what is it? Most common
   unknown field in the submanager.
2. **`submanager.+0x68`** (106 usages) — similarly unknown.
3. **`root.+0x10` and `root.+0x74`** (111 usages each) — next
   major `DMScriptRoot` fields.
4. **Top 50 `DAT` globals by reference count** — needs a new
   `tooling/ExportGlobalRefs.py`, followed by targeted naming.
5. **`submanager2` (`root.+0xe8`) chain** — less than 10% analyzed.

## 8. Cross-References

- `findings/meta/struct_layouts.md` — detailed layouts of concrete structures (`TGameObject`, `TPlayer`, `TStateMachine`, `TGroup`, …)
- `findings/meta/vtables.md` — VMT slots for the same classes
- `findings/systems/rng_implementation.md` §4 — `MapGenState` + `GlobalMapGenState`
- `findings/systems/pathfinding.md` — Topology subsystem
- `findings/systems/collision_and_cadencer.md` — `TCadencer`
- `findings/systems/record_sync.md` — `RecordManager` + streams
- `findings/systems/threading_model.md` — `TThread` descendants
- `findings/meta/engine_overview.md` — overall subsystem map
