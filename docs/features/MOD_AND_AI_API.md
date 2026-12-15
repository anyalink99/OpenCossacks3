# Native Modding & External AI (`c3ai`) Bridge API

`src/engine_ext/XModBridgeAPI.pas` provides an official, in-engine **Modding & External AI Bridge** for Cossacks 3 (Act 2 — both **Win64 FPC 3.2.2** and **Win32 Delphi 7.1**).

It replaces fragile process-injection / memory-patching hooks (such as legacy `agent_controller.dll` injection) with two clean, first-class interfaces backed by a deterministic, thread-safe simulation boundary:

1. **Windows Named Pipe JSON-Line RPC Server (`\\.\pipe\cossacks3_ai_bridge`)** — for out-of-process AI agents (`c3ai`, Python RL/LLM agents, telemetry dashboards, replay analyzers) operating at 60Hz+ with zero DLL injection.
2. **Fixed-Width, 8-Byte Aligned C-ABI Plugin Interface** — for high-throughput native DLL mods written in **Rust, C/C++, Pascal, or Python `ctypes`** with identical memory layouts on both **Win64** and **Win32**.

---

## 1. Architecture & Threading Model

```
┌─────────────────────────────────────────────────────────────────────────┐
│                       Cossacks 3 Simulation Thread                      │
│   End-of-tick:                                                          │
│     1. Bridge.PublishSnapshot(TickSnap)   ──► Back-buffer + FNV-1a swap │
│     2. Bridge.DispatchPluginTick()        ──► Native C-ABI DLL OnTick   │
│   Start-of-tick:                                                        │
│     3. while Bridge.PopCommand(Cmd) do    ◄── Validated Ring Buffer     │
│          ApplyDeterministicOrder(Cmd)         (1024 slots, replay-safe) │
└─────────────────────────┬───────────────────────────────▲───────────────┘
                          │ Double-Buffered Snapshot      │ Determinism &
                          │ (33,888 B, tear-free)         │ Validation Guard
┌─────────────────────────▼───────────────────────────────┴───────────────┐
│                 TC3PipeServerThread (Overlapped WinAPI I/O)             │
│               Named Pipe: \\.\pipe\cossacks3_ai_bridge                  │
│             Framing: UTF-8/ASCII JSON-Line (\n delimited)               │
└─────────────────────────┬───────────────────────────────▲───────────────┘
                          │                               │
                          ▼                               │
                External AI Agent (c3ai / Python / Rust / Go)
```

### Key Guarantees
- **Zero simulation stalls**: The named-pipe server runs on a dedicated background worker thread (`TC3PipeServerThread`) using WinAPI Overlapped I/O (`FILE_FLAG_OVERLAPPED`) + a dedicated `StopEvent` for instant, hang-free shutdown.
- **Tear-free snapshots**: `TC3ModBridgeServer` maintains two heap-allocated `TC3GameTickSnapshot` buffers protected by a minimal critical section swap, publishing a deterministic 32-bit FNV-1a `StateChecksum` and monotonic `SnapshotGen` on every tick.
- **Locale-independent JSON**: All floating-point values use invariant `.` decimal formatting regardless of host Windows regional settings.
- **Dual-compiler cleanliness**: Compiles with **0 errors and 0 warnings** under both **FPC 3.2.2 (`x86_64-win64`, `-Mdelphi`)** and **Delphi 7.1 (`DCC32.EXE`, Win32)** with zero external JSON library dependencies.

---

## 2. Named Pipe Wire Protocol (`\\.\pipe\cossacks3_ai_bridge`)

### Transport & Framing
- **Pipe path**: `\\.\pipe\cossacks3_ai_bridge` (byte-stream duplex pipe, `PIPE_TYPE_BYTE | PIPE_READMODE_BYTE | PIPE_WAIT`).
- **Framing**: One UTF-8/ASCII JSON object per line, terminated by `\n` (`\r\n` accepted on input). Maximum line size: `65,536` bytes.
- **Persistent sessions**: A client opens the pipe once and issues sequential requests at 60Hz+ over the same handle. On client disconnect, the server immediately recycles the pipe instance for the next connection.

### Envelope Format

**Request:**
```json
{"id": 1, "method": "<method_name>", "params": { ... }}
```

**Success Response:**
```json
{"id": 1, "ok": true, "result": { ... }}
```

**Error Response:**
```json
{"id": 1, "ok": false, "error": {"code": 108, "reason": "ownership_violation", "detail": "Unit handle 2001 is owned by player 1, not player 0"}}
```

---

### RPC Methods

#### `ping`
Health check, protocol/ABI version negotiation, and architecture probe.

**Request:**
```json
{"id": 1, "method": "ping"}
```

**Response:**
```json
{
  "id": 1,
  "ok": true,
  "result": {
    "pong": true,
    "protocol_version": 1,
    "abi_version": 1,
    "arch": "x86_64",
    "pipe": "\\\\.\\pipe\\cossacks3_ai_bridge",
    "tick": 1200,
    "monotonic_ms": 22408288
  }
}
```

---

#### `get_state`
Returns the latest atomic double-buffered game tick snapshot, including all players' 6 Cossacks 3 resources (`wood`, `food`, `stone`, `gold`, `iron`, `coal`), population, macro counts, and paginated units/buildings.

**Request Parameters** (all optional):
| Field | Type | Default | Description |
|---|---|---:|---|
| `include_entities` | bool | `true` | Set `false` for ultra-fast macro-only queries (resources/pop/tick only) |
| `player_id` | int | `-1` | Filter entities to a specific owner (`0..7`), or `-1` for all |
| `offset` | int | `0` | Pagination start index over matched entities |
| `limit` | int | `128` | Max entities returned in this page (`0..512`) |

**Request:**
```json
{"id": 2, "method": "get_state", "params": {"include_entities": true, "player_id": -1, "offset": 0, "limit": 128}}
```

**Response:**
```json
{
  "id": 2,
  "ok": true,
  "result": {
    "tick": 1200,
    "snapshot_gen": 42,
    "monotonic_ms": 22408288,
    "game_time_sec": 20.0,
    "speed_multiplier": 1.0,
    "map_width": 1024.0,
    "map_height": 1024.0,
    "game_mode": 1,
    "paused": false,
    "is_network_game": false,
    "is_replay": false,
    "local_player_id": 0,
    "state_checksum": 3194028114,
    "players": [
      {
        "player_id": 0,
        "team_id": 1,
        "nation_id": 4,
        "control_mode": 3,
        "flags": 7,
        "name": "Prussia_c3ai",
        "population": 18,
        "pop_limit": 50,
        "unit_count": 2,
        "peasant_count": 1,
        "military_count": 1,
        "building_count": 1,
        "idle_peasants": 1,
        "score": 450,
        "base_x": 150.0,
        "base_y": 160.0,
        "resources": {"wood": 2500, "food": 1800, "stone": 1200, "gold": 900, "iron": 400, "coal": 300}
      }
    ],
    "entities_total": 4,
    "entities_matched": 4,
    "entities_offset": 0,
    "entities": [
      {
        "handle": 1001,
        "owner_id": 0,
        "type_id": 101,
        "kind": 1,
        "flags": 592,
        "order": 0,
        "x": 155.5,
        "y": 162.25,
        "z": 0.0,
        "hp": 60.0,
        "max_hp": 60.0,
        "build_progress": 1.0,
        "target_handle": 0,
        "queue_length": 0
      }
    ]
  }
}
```

---

#### `issue_order`
Submits a validated unit/building/economy command into the simulation thread's deterministic command queue.

**Request Parameters:**
| Field | Type | Required | Description |
|---|---|---|---|
| `command` | string | Yes* | Command name (see table below). Alternatively pass integer `command_type` (`1..15`). |
| `player_id` | int | Yes | Issuing player slot (`0..7`). |
| `units` | uint32[] | Yes** | Array of 1..64 owned unit/building handles (`**` optional only for `market_trade`). |
| `target_x` | float | Spatial | World X coordinate (checked against `[0, map_width]`). |
| `target_y` | float | Spatial | World Y coordinate (checked against `[0, map_height]`). |
| `target_z` | float | No | World Z / facing angle (default `0.0`). |
| `target_handle` | uint32 | Target | Target entity handle (required for `attack_target`, `gather`, `garrison`). |
| `proto_id` | int | Prod | Prototype ID of unit/building/upgrade (required for `build`, `train`, `research`). |
| `param0` | int | No | Command-specific arg 0 (e.g., train batch count, formation id, sell resource id). |
| `param1` | int | No | Command-specific arg 1 (e.g., queue slot index, buy resource id). |
| `execute_tick` | int64 | No | Target deterministic tick (`0` = automatically scheduled for `current_tick + 1`). |
| `flags` | uint32 | No | Bitmask: `1` = shift-queued, `2` = replay-recorded (set automatically on accept), `4` = force. |

**Supported Commands:**
| `command_type` | `command` name | Required Fields | Semantics |
|---:|---|---|---|
| `1` | `move` | `units`, `target_x`, `target_y` | Move units to coordinates |
| `2` | `attack_move` | `units`, `target_x`, `target_y` | Attack-move along path |
| `3` | `attack_target` | `units`, `target_handle` | Focus-fire target entity |
| `4` | `stop` | `units` | Cancel active order |
| `5` | `hold_position` | `units` | Hold ground |
| `6` | `patrol` | `units`, `target_x`, `target_y` | Patrol between current pos and target |
| `7` | `gather` | `units`, `target_handle` | Gather wood/stone/mine/food |
| `8` | `build` | `units`, `proto_id`, `target_x`, `target_y` | Construct building at placement point |
| `9` | `train` | `units` (building), `proto_id`, `param0` (count) | Enqueue unit production |
| `10` | `research` | `units` (building), `proto_id` | Start academy/blacksmith/building upgrade |
| `11` | `cancel_queue` | `units` (building), `param1` (slot) | Cancel queued production/research |
| `12` | `set_rally` | `units` (building), `target_x`, `target_y` | Set building rally point |
| `13` | `formation` | `units`, `param0` (formation id) | Form rank/column/square |
| `14` | `market_trade` | `param0` (sell res), `param1` (buy res) | Execute market exchange |
| `15` | `garrison` | `units`, `target_handle` | Garrison units inside mine/building |

**Request:**
```json
{
  "id": 3,
  "method": "issue_order",
  "params": {
    "command": "move",
    "player_id": 0,
    "units": [1001, 1002],
    "target_x": 412.5,
    "target_y": 518.25
  }
}
```

**Response:**
```json
{
  "id": 3,
  "ok": true,
  "result": {
    "accepted": true,
    "validation_code": 0,
    "command": "move",
    "queue_depth": 1,
    "cmd_stream_hash": 695907804
  }
}
```

---

#### `get_stats` & `list_plugins`
- `{"id": 4, "method": "get_stats"}` returns `requests_total`, `orders_accepted`, `orders_rejected`, `snapshots_published`, `queue_depth`, `queue_capacity`, `connected_clients`, `plugins_loaded`, `cmd_stream_hash`, `last_validation_code`, and `abi_layout_valid`.
- `{"id": 5, "method": "list_plugins"}` returns metadata (`plugin_id`, `name`, `author`, `version`, `capabilities`) for all loaded native C-ABI mods.

---

## 3. Command Validation & Determinism Guard

Every command submitted via **Named Pipe JSON-Line RPC** or **Native C-ABI `SubmitCommand`** passes through the exact same `ValidateCommandLocked` pipeline before entering the simulation queue:

| Code | Reason String | Guard Enforced |
|---:|---|---|
| `0` | `ok` | Command accepted, tagged `C3_CMD_FLAG_REPLAY_RECORDED`, folded into `cmd_stream_hash` |
| `100` | `bad_header` | `TC3BridgeHeader` magic (`0x47423343`), `AbiVersion`, or `StructSize` mismatch |
| `101` | `invalid_command` | `CommandType` outside `1..15` |
| `102` | `invalid_player` | `PlayerId` outside `0..7` or `>= PlayerCount` |
| `103` | `player_not_allowed` | Player bit not enabled in `TC3BridgeGuardConfig.ControlledPlayerMask` |
| `104` | `player_dead` | Player slot does not have `C3_PLAYER_FLAG_ALIVE` |
| `105` | `no_units` | Unit-targeting command submitted with 0 handles |
| `106` | `too_many_units` | `UnitCount > 64` (`C3_MAX_UNIT_HANDLES_PER_CMD`) |
| `107` | `invalid_handle` | Handle `0`, duplicate handle in same command, or malformed array |
| `108` | `ownership_violation` | Unit handle owned by another player or absent from active snapshot |
| `109` | `out_of_bounds` | `NaN`/`Inf` float coordinate or target outside `[0..MapWidth, 0..MapHeight]` |
| `110` | `invalid_params` | Missing `target_handle` (`attack_target`/`gather`/`garrison`) or `proto_id <= 0` (`build`/`train`/`research`) |
| `111` | `replay_playback_read_only` | `Snapshot.IsReplay <> 0` — replays are strictly read-only |
| `112` | `multiplayer_determinism_guard` | `Snapshot.IsNetworkGame <> 0` or `GameMode = MULTIPLAYER` (blocks external AI in MP by default) |
| `113` | `game_paused` | `Snapshot.Paused <> 0` (when `AllowPausedCommands = False`) |
| `114` | `execute_tick_in_past` | Explicit `execute_tick < current_tick` |
| `115` | `execute_tick_too_far_ahead` | Explicit `execute_tick > current_tick + 600` |
| `116` | `rate_limited` | Exceeded per-player `MaxCommandsPerSecond` (default `120`) or `MaxCommandsPerTick` (default `16`) |
| `117` | `queue_full` | Ring buffer reached `1024` pending commands |

### Deterministic Replay & Cross-Arch Verification
- Every accepted command is folded into a rolling 32-bit FNV-1a `CmdStreamHash` (`C3BridgeComputeCommandHash`) that produces **identical hashes on Win32 and Win64**.
- Every published snapshot carries a deterministic FNV-1a `StateChecksum` (`C3BridgeComputeSnapshotChecksum`) for automated desync detection and replay validation.

---

## 4. Python Client Example (`c3ai`)

No third-party packages are required on Windows — Python's built-in `open()` speaks directly to Windows Named Pipes:

```python
"""Minimal 60Hz c3ai client for \\.\pipe\cossacks3_ai_bridge (Windows stdlib only)."""

from __future__ import annotations

import json
import time
from typing import Any

PIPE_PATH = r"\\.\pipe\cossacks3_ai_bridge"

# Entity flag bits matching XModBridgeAPI.pas
C3_ENT_FLAG_BUILDING = 0x0001
C3_ENT_FLAG_PEASANT = 0x0010
C3_ENT_FLAG_MILITARY = 0x0020
C3_ENT_FLAG_IDLE = 0x0040


class Cossacks3BridgeClient:
    def __init__(self, pipe_path: str = PIPE_PATH) -> None:
        self.pipe_path = pipe_path
        self._fp = open(pipe_path, "r+b", buffering=0)
        self._next_id = 1

    def close(self) -> None:
        if self._fp is not None:
            self._fp.close()
            self._fp = None

    def __enter__(self) -> "Cossacks3BridgeClient":
        return self

    def __exit__(self, *_: object) -> None:
        self.close()

    def call(self, method: str, params: dict[str, Any] | None = None) -> dict[str, Any]:
        req_id = self._next_id
        self._next_id += 1
        payload: dict[str, Any] = {"id": req_id, "method": method}
        if params is not None:
            payload["params"] = params

        line = (json.dumps(payload, separators=(",", ":")) + "\n").encode("utf-8")
        self._fp.write(line)

        raw = self._fp.readline()
        if not raw:
            raise ConnectionError("Cossacks 3 AI bridge pipe closed")
        resp = json.loads(raw.decode("utf-8"))
        if not resp.get("ok"):
            err = resp.get("error", {})
            raise RuntimeError(f"RPC {method} rejected [{err.get('code')}]: {err.get('reason')} ({err.get('detail', '')})")
        return resp["result"]

    def ping(self) -> dict[str, Any]:
        return self.call("ping")

    def get_state(self, include_entities: bool = True, player_id: int = -1,
                  offset: int = 0, limit: int = 256) -> dict[str, Any]:
        return self.call("get_state", {
            "include_entities": include_entities,
            "player_id": player_id,
            "offset": offset,
            "limit": limit,
        })

    def move(self, player_id: int, units: list[int], x: float, y: float) -> dict[str, Any]:
        return self.call("issue_order", {
            "command": "move",
            "player_id": player_id,
            "units": units[:64],
            "target_x": x,
            "target_y": y,
        })

    def attack_move(self, player_id: int, units: list[int], x: float, y: float) -> dict[str, Any]:
        return self.call("issue_order", {
            "command": "attack_move",
            "player_id": player_id,
            "units": units[:64],
            "target_x": x,
            "target_y": y,
        })

    def train(self, player_id: int, building_handle: int, proto_id: int, count: int = 1) -> dict[str, Any]:
        return self.call("issue_order", {
            "command": "train",
            "player_id": player_id,
            "units": [building_handle],
            "proto_id": proto_id,
            "param0": count,
        })

    def build(self, player_id: int, peasants: list[int], proto_id: int, x: float, y: float) -> dict[str, Any]:
        return self.call("issue_order", {
            "command": "build",
            "player_id": player_id,
            "units": peasants[:64],
            "proto_id": proto_id,
            "target_x": x,
            "target_y": y,
        })


def run_agent_loop(my_player_id: int = 0) -> None:
    with Cossacks3BridgeClient() as bridge:
        hello = bridge.ping()
        print(f"Connected to Cossacks 3 ({hello['arch']}) at tick {hello['tick']}")

        last_tick = -1
        while True:
            state = bridge.get_state(include_entities=True, player_id=my_player_id)
            tick = state["tick"]
            if tick == last_tick:
                time.sleep(1.0 / 60.0)
                continue
            last_tick = tick

            me = state["players"][my_player_id]
            res = me["resources"]
            entities = state["entities"]

            # Example 1: Keep Town Hall training peasants when food allows
            town_halls = [e["handle"] for e in entities if (e["flags"] & C3_ENT_FLAG_BUILDING) and e["queue_length"] == 0]
            if town_halls and res["food"] >= 100 and me["population"] < me["pop_limit"]:
                bridge.train(my_player_id, town_halls[0], proto_id=101, count=1)

            # Example 2: Rally military units forward
            army = [e["handle"] for e in entities if (e["flags"] & C3_ENT_FLAG_MILITARY)]
            if len(army) >= 20 and tick % 120 == 0:
                bridge.attack_move(my_player_id, army, state["map_width"] * 0.5, state["map_height"] * 0.5)

            time.sleep(1.0 / 60.0)


if __name__ == "__main__":
    run_agent_loop()
```

---

## 5. C-ABI Struct & Native DLL Mod Reference

All C-ABI structs in `XModBridgeAPI.pas` use explicit `packed` layout with natural **8-byte alignment** for every 64-bit field (`int64_t`, `double`) and total sizes divisible by 8 bytes. Sizes and offsets are **byte-for-byte identical on Win32 and Win64**, verified at runtime by `C3BridgeVerifyABILayout`.

### Struct Size & Layout Summary

| Pascal Record | C / Rust Name | Exact Size (bytes) | Notes |
|---|---|---:|---|
| `TC3BridgeHeader` | `C3BridgeHeader` | `32` | Magic `0x47423343` (`"C3BG"`), ABI v1, `TickNumber` @ +16, `MonotonicMs` @ +24 |
| `TC3PlayerSnapshot` | `C3PlayerSnapshot` | `128` | 6 resources, pop, macro counts, base center @ +80, UTF-8 `Name[32]` @ +88 |
| `TC3EntitySnapshot` | `C3EntitySnapshot` | `64` | Handle, owner, proto, kind, flags, XYZ, HP/MaxHP, build progress, target, queue |
| `TC3GameTickSnapshot` | `C3GameTickSnapshot` | `33888` | Header (32) + world meta (64) + 8 players (1024) + 512 entities (32768) |
| `TC3UnitCommand` | `C3UnitCommand` | `352` | Header (32) + order params (64) + `UnitHandles[64]` (256) |
| `TC3ModPluginInfo` | `C3ModPluginInfo` | `320` | Header (32) + semver/caps (16) + ID/Name/Author/Description strings |
| `TC3BridgeStats` | `C3BridgeStats` | `64` | Atomic request/accept/reject/snapshot counters + `CmdStreamHash` |

### C11 Header Reference (`c3_mod_bridge.h`)

```c
#pragma once
#include <stdint.h>

#define C3_BRIDGE_MAGIC              0x47423343u /* 'C3BG' */
#define C3_BRIDGE_ABI_VERSION        1u
#define C3_MAX_PLAYERS               8
#define C3_MAX_UNIT_HANDLES_PER_CMD  64
#define C3_MAX_SNAPSHOT_UNITS        512

#pragma pack(push, 1)

typedef struct C3BridgeHeader {
    uint32_t magic;         /* +0   */
    uint32_t abi_version;   /* +4   */
    uint32_t struct_size;   /* +8   */
    uint32_t flags;         /* +12  */
    int64_t  tick_number;   /* +16  */
    int64_t  monotonic_ms;  /* +24  */
} C3BridgeHeader;           /* 32 B */

typedef struct C3PlayerSnapshot {
    int32_t  player_id;          /* +0   */
    int32_t  team_id;            /* +4   */
    int32_t  nation_id;          /* +8   */
    int32_t  control_mode;       /* +12  */
    uint32_t flags;              /* +16  */
    int32_t  population;         /* +20  */
    int32_t  pop_limit;          /* +24  */
    int32_t  unit_count;         /* +28  */
    int32_t  peasant_count;      /* +32  */
    int32_t  military_count;     /* +36  */
    int32_t  building_count;     /* +40  */
    int32_t  idle_peasant_count; /* +44  */
    int32_t  wood;               /* +48  */
    int32_t  food;               /* +52  */
    int32_t  stone;              /* +56  */
    int32_t  gold;               /* +60  */
    int32_t  iron;               /* +64  */
    int32_t  coal;               /* +68  */
    int32_t  score;              /* +72  */
    int32_t  reserved0;          /* +76  */
    float    base_center_x;      /* +80  */
    float    base_center_y;      /* +84  */
    char     name[32];           /* +88  */
    uint8_t  reserved1[8];       /* +120 */
} C3PlayerSnapshot;              /* 128 B */

typedef struct C3EntitySnapshot {
    uint32_t handle;         /* +0  */
    int32_t  owner_id;       /* +4  */
    int32_t  type_id;        /* +8  */
    int32_t  entity_kind;    /* +12 */
    uint32_t flags;          /* +16 */
    int32_t  order_code;     /* +20 */
    float    pos_x;          /* +24 */
    float    pos_y;          /* +28 */
    float    pos_z;          /* +32 */
    float    health;         /* +36 */
    float    max_health;     /* +40 */
    float    build_progress; /* +44 */
    uint32_t target_handle;  /* +48 */
    int32_t  queue_length;   /* +52 */
    int64_t  reserved0;      /* +56 */
} C3EntitySnapshot;          /* 64 B */

typedef struct C3GameTickSnapshot {
    C3BridgeHeader   header;                                /* +0    (32 B)    */
    int64_t          snapshot_gen;                          /* +32             */
    double           game_time_sec;                         /* +40             */
    float            speed_multiplier;                      /* +48             */
    float            map_width;                             /* +52             */
    float            map_height;                            /* +56             */
    int32_t          game_mode;                             /* +60             */
    int32_t          paused;                                /* +64             */
    int32_t          is_network_game;                       /* +68             */
    int32_t          is_replay;                             /* +72             */
    int32_t          local_player_id;                       /* +76             */
    int32_t          player_count;                          /* +80             */
    int32_t          entity_count;                          /* +84             */
    int32_t          total_entity_count;                    /* +88             */
    uint32_t         state_checksum;                        /* +92             */
    C3PlayerSnapshot players[C3_MAX_PLAYERS];               /* +96   (1024 B)  */
    C3EntitySnapshot entities[C3_MAX_SNAPSHOT_UNITS];       /* +1120 (32768 B) */
} C3GameTickSnapshot;                                       /* 33888 B */

typedef struct C3UnitCommand {
    C3BridgeHeader header;                                  /* +0   (32 B)  */
    uint32_t       request_id;                              /* +32          */
    int32_t        command_type;                            /* +36          */
    int32_t        player_id;                               /* +40          */
    int32_t        unit_count;                              /* +44          */
    uint32_t       target_handle;                           /* +48          */
    int32_t        proto_type_id;                           /* +52          */
    int32_t        param0;                                  /* +56          */
    int32_t        param1;                                  /* +60          */
    float          target_x;                                /* +64          */
    float          target_y;                                /* +68          */
    float          target_z;                                /* +72          */
    uint32_t       flags;                                   /* +76          */
    int64_t        execute_tick;                            /* +80          */
    int64_t        reserved0;                               /* +88          */
    uint32_t       unit_handles[C3_MAX_UNIT_HANDLES_PER_CMD]; /* +96 (256 B) */
} C3UnitCommand;                                            /* 352 B */

typedef struct C3ModPluginInfo {
    C3BridgeHeader header;            /* +0   (32 B) */
    uint32_t       version_major;     /* +32         */
    uint32_t       version_minor;     /* +36         */
    uint32_t       version_patch;     /* +40         */
    uint32_t       capabilities;      /* +44         */
    char           plugin_id[64];     /* +48         */
    char           name[64];          /* +112        */
    char           author[64];        /* +176        */
    char           description[72];   /* +240        */
    int64_t        reserved0;         /* +312        */
} C3ModPluginInfo;                    /* 320 B */

typedef struct C3BridgeStats {
    int64_t  requests_total;      /* +0  */
    int64_t  orders_accepted;     /* +8  */
    int64_t  orders_rejected;     /* +16 */
    int64_t  snapshots_published; /* +24 */
    int32_t  queue_depth;         /* +32 */
    int32_t  queue_capacity;      /* +36 */
    int32_t  connected_clients;   /* +40 */
    int32_t  plugins_loaded;      /* +44 */
    uint32_t cmd_stream_hash;     /* +48 */
    int32_t  last_validation_code;/* +52 */
    int64_t  reserved0;           /* +56 */
} C3BridgeStats;                  /* 64 B */

typedef struct C3ModHostAPI {
    uint32_t abi_version;
    uint32_t struct_size;
    void*    host_context;
    int32_t (__cdecl *get_snapshot)(void* host_ctx, C3GameTickSnapshot* out_snapshot);
    int32_t (__cdecl *submit_command)(void* host_ctx, const C3UnitCommand* cmd);
    int32_t (__cdecl *get_stats)(void* host_ctx, C3BridgeStats* out_stats);
    void    (__cdecl *log_message)(void* host_ctx, int32_t level, const char* msg);
} C3ModHostAPI;

#pragma pack(pop)

/* Native DLL exports discovered by TC3ModBridgeServer.LoadPluginDLL */
__declspec(dllexport) int32_t __cdecl C3Mod_QueryInfo(C3ModPluginInfo* out_info);
__declspec(dllexport) int32_t __cdecl C3Mod_Init(const C3ModHostAPI* host);
__declspec(dllexport) void    __cdecl C3Mod_OnTick(const C3GameTickSnapshot* snapshot); /* optional */
__declspec(dllexport) void    __cdecl C3Mod_Shutdown(void);                             /* optional */
```

> **Calling Convention Note**: All C-ABI function pointers and DLL exports use `__cdecl` (`extern "C"` in Rust, `ctypes.CDLL` in Python). On `x86_64-win64`, `__cdecl` maps directly to the standard Microsoft x64 ABI; on `Win32`, `__cdecl` avoids `@N` symbol decoration.

---

## 6. Engine Integration & Verification

### Wiring into the Engine Loop (Pascal)
```pascal
// On startup:
C3GetDefaultBridge.Start;
C3GetDefaultBridge.LoadPluginDLL('mods\my_ai_plugin.dll', ErrMsg);

// On each simulation tick:
while C3GetDefaultBridge.PopCommand(Cmd) do
  ExecuteValidatedOrder(Cmd);

BuildTickSnapshot(TickSnap);
C3GetDefaultBridge.PublishSnapshot(TickSnap);
C3GetDefaultBridge.DispatchPluginTick;

// On shutdown:
C3ReleaseDefaultBridge;
```

### Built-In Self-Test
Call `C3BridgeRunSelfTest(Report)` from any test harness to run a full live verification:
- Validates exact `SizeOf` and 8-byte alignment offsets of all 7 C-ABI records.
- Spawns `TC3ModBridgeServer` on a live Windows Named Pipe.
- Connects a WinAPI client handle (`CreateFileA` / `WaitNamedPipeA`) and runs end-to-end JSON-Line RPC round trips for `ping`, `get_state`, `issue_order` (`move`, `train`, `build`), `get_stats`, and `list_plugins`.
- Confirms every determinism & safety guard blocks invalid orders (`ownership_violation`, `out_of_bounds`, `replay_playback_read_only`, `multiplayer_determinism_guard`, `rate_limited`).
- Verifies clean, zero-hang overlapped I/O server shutdown.
