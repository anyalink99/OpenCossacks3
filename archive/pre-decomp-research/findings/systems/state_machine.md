# State Machine System

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: first pass based on `decompiled/state/machine.c` (74 functions).
Date: 2026-05-18.

## Summary

The State Machine (SM) is the **per-entity script executor** in Cossacks 3. Every unit, player, group, map, and GUI has its own SM instance with its own set of states, variables, and arguments. An SM executes a DMScript program as an FSM: the "current state" is the code block the machine is currently in; `SwitchTo` transitions to a new state; `ExecuteState` executes a block without transitioning.

SM instances store data in **three independent fields**:
- `+0x08` — pointer to current state (requires an additional `+0x08` dereference to get the name)
- `+0x10` — `taghandle` (execution context — usually "who invoked me")
- `+0x18` — pointer to the variable collection

All SM objects are resolved from a global handle via `FUN_00706000(DMScriptRoot, handle)` (hereafter `_GetStateMachineByHandle`). No raw pointers — handle-based, just like Player and GameObject.

## SM Levels (Dedicated Getters)

`DMScriptRoot` provides reserved SM instances for different levels of game state:

| Function | Returns |
|---|---|
| `StateMachineGetMapSMHandle()` | SM for the current map |
| `StateMachineGetGUISMHandle()` | SM for the GUI |
| `StateMachineGetObjSMHandle(handle)` | SM for a GameObject (by unit handle) |
| `StateMachineGetObjSMHandleByRaceInd(raceind, handle)` | SM for a GameObject, selected by nation |
| `StateMachineGetPlrSMHandle(handle)` | SM for a Player |
| `StateMachineGetPlrSMHandleByRaceInd(raceind, handle)` | SM for a Player, selected by nation |
| `StateMachineGetGrpSMHandle(handle)` | SM for a Group |
| `StateMachineGetGrpSMHandleByRaceInd(raceind, handle)` | SM for a Group, selected by nation |

"By nation" (`ByRaceInd`) means the same entity type can have **different SMs depending on nation**. This explains how a peasant unit in England and Ukraine can behave differently under the same `sid`: each nation has its own `_unit.script` with its own SM.

## API by Group

### Lifecycle (Creation, Clearing, Loading)

- `StateMachineLoadFromFile(handle, filename)` — load a compiled SM from file
- `StateMachineClear(handle)` — full clear (states + variables)
- `StateMachineClearStates(handle)` — states only
- `StateMachineClearVariables(handle)` — variables only
- `StateMachineStateAdd(handle, name)` — add a new state
- `StateMachineStateAddCodeLine(handle, stateind, line)` — append a line of code to a state

### Control (Execution)

- `StateMachineSwitchTo(handle, state)` — transition to a state
- `StateMachineExecuteState(handle, state, taghandle)` — execute a state without switching, with a given `taghandle` (context)
- `StateMachineExecuteByInd(smhnd, stateind)` — same, by state index
- `StateMachineCurrentState(handle): String` — name of the current state

### Variables (`StateMachine[Get/Set/Delete]*Value*`)

Complete set: `Int`, `Float`, `Bool`, `String` (via `Value`) — both **ByName** and **ByIndex** variants. Also `DeleteVariableByIndex`, `GetIndexByName`, `GetNameByIndex`, `GetVarsCount`, `SetVarsCount`.

This is **per-SM-instance state**: each object holds its own variables, which are persisted in saves and network snapshots.

### Arguments (For Current State Execution)

- `StateMachineGetArgsCount(handle)` — number of arguments in the current state call
- `StateMachineGetArgKeyByInd(handle, ind)` — name of the Nth argument
- `StateMachineGetArgIndByKey(handle, key)` — index by name
- `StateMachineGetArgInfoByInd(handle, ind)` — type/info
- `StateMachineGetArgDataByInd(handle, ind)` — value
- `StateMachineSetArgDataByInd(handle, ind, value)` — set value

Arguments work like function call parameters: set by the caller, read-only for the callee state.

### State Enumeration

- `StateMachineGetStateHndByInd(smhnd, ind): Integer` — state handle by index
- `StateMachineGetStateHndByName(smhnd, name): Integer` — state handle by name
- `StateMachineGetStateIndByName(smhnd, name): Integer` — index by name
- `StateMachineGetStateNameByInd(smhnd, ind): String` — name by index

### Library (Script Compilation and Cache)

SM scripts are compiled into a Library living at `*(*(DMScriptRoot + 0x4c) + 0x4c)`.

- `StateMachineLibraryGet(filename): Integer` — fetch already-compiled script
- `StateMachineLibraryGetOrAdd(filename): Integer` — fetch or add new
- `StateMachineLibraryGetOrAddExt(filename, compile, compilestate)` — same, optionally compiling a specific state immediately
- `StateMachineLibraryCompile()` — recompile the entire library
- `StateMachineLibraryFlush()` — discard compiled code
- `StateMachineLibraryReloadGUI/Global/Script/Library` — hot reload
- `StateMachineLibraryCodeSize / InstrSize / CodeMD5Checksum / InstrMD5Checksum` — library diagnostics

An MD5 checksum over compiled code serves as a **deterministic integrity check** for scripts across clients. If two clients have different script versions (e.g., one modified `unit.script`), the checksum diverges and multiplayer refuses to start.

### Global Variables (Library-Wide, Not Per-SM)

- `StateMachineGlobalCodeSize / GlobalInstrSize` — sizes of the global table
- `StateMachineGlobalVariables*` — load/save in parser format or onto the stack

"Global" refers to shared script-library variables accessible from any SM. Used for constants, shared counters, and resource references.

## StateMachine Object Layout

| Offset | Type | Description |
|---:|---|---|
| `+0x08` | `void*` | Pointer to current state object. Name: `*(int *)(sm + 0x08) + 0x08` |
| `+0x10` | `int` | `taghandle` — execution context set by caller (via `ExecuteState`) |
| `+0x18` | `void*` | Pointer to variable collection |

Struct size is at least 32 bytes; remaining fields have not been investigated.

From patterns like `*(int *)(*(int *)(iVar5 + 0x50) + 8)` (in `LibraryCompile`), `DMScriptRoot` has a `+0x50` field pointing to a "default" or "current" SM (presumably the main map SM or GUI SM, used as a fallback during compilation).

## Architectural Conclusions

1. **SM is serializable state.** All variables, current state, and arguments live in structs persisted by save/load and synced over the network. SM is therefore the central container for script-side gameplay state.

2. **Per-race specialization** via `ByRaceInd` getters — nations genuinely have distinct unit code, not just different stats (HP/damage). This matches what is seen in `data/scripts/eng/` vs `data/scripts/ukr/`.

3. **Hot reload via `Reload*`** — the Library can be reloaded without restarting the game. Important for mod development and live patching.

4. **Script MD5 checksum** = anti-cheat / sync guard for multiplayer. If a client's behavior does not match the shared library version, multiplayer halts on checksum mismatch.

## Open Questions

1. **How exactly does SM invoke native APIs?** Scripts call `RandomExt`, `SetPlayerResource`, etc. This means the SM interpreter knows how to dispatch DWS natives. Chain: SM state -> bytecode op -> call DWS native (via the registration pattern documented in `../meta/engine_overview.md` §3). That belongs to the DWS engine rather than SM itself.

2. **Where do per-unit SM states live in memory?** Hypothesis: inside `TGameObject` (via `GetGameObjectMyStateMachineHandle` or an equivalent getter). Needs confirmation and field typing in `TGameObject`.

3. **How does `+0x10` `taghandle` work?** It is the context passed to `ExecuteState`. When invoked from the tick loop, `taghandle` = the unit's own handle. When invoked externally (e.g., by a player event), `taghandle` = the initiator's handle. Verify via call-site analysis.

## Cross-References

- `findings/meta/engine_overview.md` §2.1 — global `GameManager` singleton (now `DMScriptRoot`)
- `findings/meta/struct_layouts.md` — `DMScriptRoot` layout
- `decompiled/state/machine.c` — all 74 functions
- Public `internals/scripts/structure.md` — general DMScript structure from open sources
