# AI Region System

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/ai.c` (78 functions).
Date: 2026-05-18.

## Summary

`AIRegion` is a **named map area with an object registry** that the AI
monitors periodically. Each region:
- Has boundaries (`Extends` — rectangle or polygon)
- Holds a list of `GameObjects` and `Groups` inside it
- Has its own State Machine with handlers for enter/exit/notify/tick events
- Has a server-side update mode (`ScanMode`, `Interval`, filters)

This is the **primary spatial awareness mechanism** for the AI. Instead of
scanning the entire map every tick, the AI defines regions of interest, and
the engine automatically keeps them up to date.

## API by Group

### Lifecycle and Persistence

- `CreateAIRegion(name)` — create
- `DeleteAIRegionByHandle / ByIndex` — delete
- `AIRegionLoadFromTextFile(filename)` — load from text file
- `AIRegionSaveToTextFile(filename)` — save
- `AIRegionFromParserStruct(parser_handle)` / `ToParserStruct` —
  serialize to/from a parser tree (used by the editor's `.aix` format)

### Identification

- `GetAIRegionHandleByIndex(index)` / `ByName(name)` — region handle
- `GetAIRegionIndexByHandle / NameByHandle / NameByIndex / CustomNameByIndex`

### Geometry

- `GetAIRegionExtends() / ByHandle` — boundaries (likely `(x, y, w, h)`
  or a point array)
- `SetAIRegionExtendsByHandle(x, y, w, h, ...)` — set bounds (6 callees,
  large function)

### Contents

**GameObjects:**
- `GetAIRegionCountOfGameObjects() / ByHandle` — how many GOs are inside
- `GetAIRegionGOHandleByGOIndexByHandle(reghnd, ind)` — GO by index
- `GetAIRegionObjectExists / Exists2 / ObjectIndex` — GO lookup

**Groups:**
- `GetAIRegionCountOfGroups() / ByHandle`
- `GetAIRegionGRHandleByGroupIndex` (two versions)
- `GetAIRegionGroupExists / Exists2 / GroupIndex / GroupNameByGroupIndex / PlayerNameByGroupIndex`

`Exists2` is likely a variant with an additional parameter (such as
whether to apply filters like `Visible`). Exact behavior requires inspecting
the code.

### State Machine and Event Handlers

Each `AIRegion` has its **own SM** for reaction logic:

- `GetAIRegionStateMachineHandle / ByName` — SM handle
- `GetAIRegionNotifyStateName / ByHandle` / `SetAIRegionNotifyStateName*` — state name for notify

**Event-handler state names** (Set/Get pairs):

| Event | When Triggered |
|---|---|
| `OnInclude` | Object entered the region |
| `OnDeclude` | Object left the region |
| `OnNotify` | Arbitrary notify event (triggered manually from script) |
| `OnProgress` | Periodically every `Interval` |

These handlers are state names in the **region's SM** that execute when
the corresponding event occurs.

### Scan / AI Behavior

- `Set/GetAIRegionEnabled / ByHandle` — enable/disable region
- `Set/GetAIRegionIntervalByHandle` — scan frequency (in some time units)
- `Set/GetAIRegionScanModeByHandle` — mode (continuous / triggered / off)
- `Set/GetAIRegionScanObjectsByHandle` — whether to scan GOs
- `Set/GetAIRegionScanPlayerByHandle` — scan for a specific player

### Filters (What to Include in Scan)

| Flag | What It Filters |
|---|---|
| `UseCollision` | Only objects with a collision shape |
| `UseInitialized` | Only fully initialized (ready) objects |
| `UsePlayableObj` | Only playable objects (units/buildings, not visuals) |
| `UseScanPlayer` | Only objects owned by `ScanPlayer` |
| `UseVisible` | Only visible objects (ignore under FOW) |

### Execution

- `Set/GetAIRegionExecuteAsFuncByHandle(bool)` — run SM handler as a
  function (with return value) vs. as a procedure. Controls whether the
  script can receive a return value from the handler.

### Manager-Level

- `GetAIRegionManagerEnabled / SetAIRegionManager` — global switch
  for all AI regions

### Manual Operations

- `AIRegionDoScanObjects / DoScanObjectsExtByHandle` — forced scan
- `AIRegionDoClearObjects / DoClearObjectsByHandle` — clear contents
- `AIRegionDoUpdateObject(reghnd, gohnd, ...)` — force update of a single
  object (e.g. after teleportation)

## Architectural Conclusions

1. **`AIRegion` = spatial trigger zone**, like trigger volumes in an FPS.
   When an object crosses the boundary, a handler fires. This lets the AI
   react to situations (enemy entered region → decide what to do) **without
   scanning the entire map every tick**.

2. **Per-region SM** — each region carries independent logic. An AI player
   can have dozens of regions with different priorities and strategies
   (e.g. "base defense", "resource control", "flank position").

3. **`Interval` + `ScanMode`** — allows tuning scan frequency. A region
   checked once per second does not need a real-time scan; infrequent checks
   save CPU.

4. **`OnProgress` periodic handler** — serves as a **tick callback for AI**.
   AI scripts can use it as their own clock: every N seconds, make a decision.

5. **`AIRegion*FromParserStruct/ToParserStruct`** — regions serialize into
   the parser-text format used by the AI editor's `.aix` files. This appears
   to be the format previously mentioned in `internals/data/file_formats.md`
   as "binary, unanalyzed" — in fact it is **text-based** (parser syntax).

## Open Questions

1. **Decompile `FUN_00705de0`** — judging from the fact that all
   parameterless `AIRegionDo*Objects` call it, this is the **getter for the
   "current" AI manager** (same pattern as `GetDMScriptRoot` → submanager).
   Give it a proper name.
2. **`FUN_00767fdc / FUN_00768e04 / FUN_00768824 / FUN_00768dec / FUN_0076857c`**
   — internal `AIRegion` manager methods. Decompiling them will reveal the
   `AIRegion` struct layout.
3. **Exact semantics of `ScanMode`** — what values exist and what they mean
   (`continuous=0`, `on-demand=1`, ...).
4. **`.aix` format** — now known to be serializable via parser, hence text.
   Find the exact grammar.

## Cross-References

- `findings/systems/state_machine.md` — `AIRegion` uses SM for handlers
  (`OnInclude`/`Declude`/`Notify`/`Progress`).
- `findings/meta/engine_overview.md` §2.5 — `AIRegion` mentioned as one of
  three parallel systems (`GameObject` / `LibActor` / `AIRegion`).
- Public `internals/engine/rtti_class_map.md` — `TXAIRegion*` (5 classes) — RTTI map.
- Public `docs/recon/world/combat/ai_*.md` (if present) — behavioral AI analysis.
