# C3Agent Protocol v25

This document specifies the internal contract between `c3agent.exe` and `agent_controller.dll`. Public clients use MCP JSON-RPC; the binary structures below are not a public network API.

## Lifecycle

1. The MCP client starts a single `c3agent.exe` over stdio.
2. The first tool that needs the game locates `cossacks.exe`.
3. The EXE extracts the embedded hash-named DLL into `%TEMP%\c3agent-runtime` and injects it if no compatible pipe exists yet.
4. The DLL verifies the supported build signature and creates `\\.\pipe\c3agent_v<version>_<pid>`.
5. The EXE maintains a single sequential `AgentClient`; command and response are each one atomic message-mode message.
6. Closing the pipe disables simulation control. A new version uses a new pipe name and registered window message so it can be hot-loaded alongside an older DLL; the old controller stays inactive until `cossacks.exe` exits.

The named pipe is local, single-instance, and not intended for multiple concurrent writers. The MCP server serializes native requests, including commands from the deterministic executor.

## Wire Envelope

Source of truth: [`c3agent_protocol.h`](c3agent_protocol.h). All structures are `#pragma pack(push, 1)`, little-endian, and fixed-size:

| Structure | v25 size | Purpose |
|---|---:|---|
| `Command` | 1152 | operation type, bounded handles, coordinates, SID, and parameters |
| `UnitState` | 188 | single observed object |
| `PlayerState` | 32 | player/team/outcome |
| `QueueState` | 84 | production or research slot |
| `EventState` | 204 | standard UI notification |
| `Response` | 46728 | header, snapshot/macro/simulation/threat/loss telemetry, and bounded payload arrays |

Every message carries magic `CAG3`, `version`, full `size`, and `request_id`. Any mismatch is a protocol mismatch; structures are never extended silently. Changing layout requires bumping `PROTOCOL_VERSION` and updating `static_assert`, server version, and the smoke test.

Limits: 256 handles per atomic command, 192 objects per observation page, 8 players, 96 queue entries, and 8 active events. Large armies are split by the EXE into multiple valid commands; object reading is paginated.

## Commands

Commands 1–24 cover status/observe/move/attack/gather, production, construction, market trading, rally points, research, queues, mines, events, peace border, construction assist, and production cancellation.

Environment control commands:

| ID | Enum | Semantics |
|---:|---|---|
| 25 | `CMD_GET_SIMULATION` | lightweight status without DWS object traversal |
| 26 | `CMD_SET_SIMULATION` | opt-in speed and background cadence, or disable |
| 27 | `CMD_START_SKIRMISH` | configure offline random map and native `DoNewGame` transition |
| 28 | `CMD_SET_PAUSE` | explicit pause/resume of single-player progressing clock |

`CMD_SET_SIMULATION` uses `Command.x` as multiplier 0.1–20.0 and flags `SIMULATION_BACKGROUND_PROGRESS` / `SIMULATION_DISABLE`. The controller re-validates range and network mode even though JSON was already validated in the EXE.

`CMD_START_SKIRMISH` is allowed only from `gc_gamemode_mainmenu`, re-checks the offline/network guard, and invokes the native GUI state machine. Its response means launch acceptance, not completion of map generation: the client polls `session_state` until `game_mode=1` and non-zero `own_units`.

## Snapshot Integrity and Structure Classes v25

Every `CMD_OBSERVE` with offset 0 atomically traverses the entire selected registry on the simulation thread, stores an immutable snapshot inside the DLL, and returns `snapshot_generation` equal to the atomic DWS page's game time in milliseconds. Public `observe_units` accepts `expected_snapshot_generation` for page 2 and beyond. The game may keep running: all pages still come from the same cached snapshot. `stale_snapshot` is returned if the client passes a token from another snapshot or the cache was replaced by a newer offset-0 request.

`UnitState.flags` classifies structures as functional building, House, wall, gate, or field. `macro_status` counts these categories separately so losing wall segments is not reported as destruction of the economic base.

## Threat Telemetry v25

During `poll_events`, the external EXE combines `CMD_GET_EVENTS` with one immutable full-scope `CMD_OBSERVE` containing own objects and visible enemies from a single frame. It picks an owned completed Town Center as the base center, excludes enemy buildings and peasants, and checks `move`, `patrol`, `attackpoint`, `continueattackpoint`, and `attackobj` orders. An order is treated as heading toward the base if its target is at least 5 world tiles closer to the Town Center; a direct attack on an owned object counts as a threat without that threshold. The DLL only returns fog-safe atomic snapshots and retains no history or strategy.

`Response` carries the count of such visible combat units, nearest position, distance to base, direct-attack flag, and scan completeness. MCP publishes `enemy_army_approaching` when a group of at least 3 units is visible and either at least one has a direct attack order or the nearest unit is within 35 tiles. This is an early warning rather than the native damage-already-dealt alarm.

Alarm IDs 1/2 are published as `combat_contact` / `capture_contact`, while IDs 3/4 are `own_asset_under_attack` / `own_asset_captured`. Fighting next to an enemy palisade is thus not mislabeled as an attack on our own base, yet is still surfaced as an actionable event.

## Simulation Telemetry v25

The base section of every `Response` includes:

- `monotonic_time_ms` — `GetTickCount64`, not the game clock;
- `engine_speed_multiplier` — actually written factor, normalized so normal speed equals 1.0;
- `requested_speed_multiplier` — active control target;
- `achieved_speed_multiplier` — EWMA of game-time delta over wall-time delta;
- `simulation_control_active`, `background_progress_enabled`;
- `background_progress_stalled`, `background_stall_duration_ms`: true game-clock advancement check; `cadencer_active` alone is not treated as proof of background progress;
- `asset_loss_or_capture_active` and recent peasant/building/mine deltas: independent emergency alert when a UI alarm was missed. Cause remains `capture_or_destruction` until verified by handle observation;
- `window_foreground`;
- `progressing_paused` — separate engine pause, distinct from cadencer/focus state;
- `cadencer_active`, `cadencer_progress_depth` — focus gate and re-entrancy guard of the game tick for diagnosing stalled simulation;
- `window_minimized` — separate `IsIconic` state. Background control temporarily restores a minimized window without focus and restores minimization on disable.

Experimental background control can keep the active byte set and post `WM_NULL`, but testing on 2026-08-15 observed `cadencer_active=true` with a stationary `game_time`. Unfocused progression is therefore considered unsupported; the worker is not permitted to call the game tick directly.

MCP adds derived `efficiency = achieved / requested`. This is telemetry rather than a guarantee: CPU, rendering, or pathfinding may prevent achieving a requested 20x.

On first enable, the original native factor is saved. Disable, match end, network mode detection, disconnect, and shutdown restore that factor and recompute cadencer active state from actual window foreground state. Normal MCP commands never enable acceleration on their own.

## Threading Contract

The pipe is serviced by a dedicated DLL worker thread without blocking the game window. Commands requiring DWS/native world state go through the synchronous eval bridge and execute on the window/simulation thread between frame messages. The worker must never traverse mutable world collections directly.

The v9 exception is restricted to researched simple runtime speed fields and the one-byte cadencer flag. They are guarded, checked regularly, and restored automatically. Any future extension must first establish which thread can safely read and write each target structure.

## Mapping to MCP

`server/main.cpp` performs three separate tasks:

1. strict JSON schema parsing and `Command` construction;
2. translating `Response` into bounded JSON without leaking hidden fog state;
3. maintaining the external exact plan and worker mechanics.

The DLL knows nothing about `queue_plan`, dependencies, the playbook, or strategy. These concepts must not enter the wire protocol unless an atomic in-game operation is strictly justified.

## Verifying Changes

```bat
cd <repo>\archive\legacy\pre-source-experiments\ai-bridge\c3agent
build.bat
server\c3agent.exe --self-test
powershell -ExecutionPolicy Bypass -File tests\mcp_smoke.ps1
```

`--self-test` verifies the embedded DLL and wire sizes. The smoke test verifies MCP version, the full tool list, schema validation, and that no strategy leaked back into the injected controller.
