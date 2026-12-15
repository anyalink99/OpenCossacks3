# `c3ai` Native Bridge Python SDK (`bridge_client.py`)

`c3ai/bridge_client.py` is a **zero-dependency Python 3 client SDK** for the in-engine Cossacks 3 Native Modding & External AI Bridge (`src/engine_ext/XModBridgeAPI.pas`) over the Windows Named Pipe `\\.\pipe\cossacks3_ai_bridge`.

It connects directly to both **64-bit `cossacks64.exe`** (FPC `x86_64-win64`) and **32-bit `cossacks.exe`** (Delphi 7 Win32) with:

- **Zero external packages** — pure Python stdlib + `ctypes` bindings to `kernel32.dll` (`CreateFileW`, `WaitNamedPipeW`, `ReadFile`, `WriteFile`, `CloseHandle`, overlapped I/O). No `pywin32` required.
- **Deterministic timeouts & clean cancellation** — connect and per-call I/O timeouts use Win32 `OVERLAPPED` events + `CancelIoEx`, preventing hangs if the game pauses or exits.
- **Automatic reconnect** — transparently recovers from broken pipes when `cossacks64.exe` / `cossacks.exe` restarts or recycles the pipe handle.
- **Strongly typed dataclasses** — `GameTickSnapshot`, `PlayerSnapshot`, `ResourceStock`, `EntitySnapshot`, `OrderResult`, `BridgeStats`, `PingResult`, and `PluginInfo`.

For the full wire protocol, C-ABI struct layouts, and validation guard specification, see [`docs/features/MOD_AND_AI_API.md`](../docs/features/MOD_AND_AI_API.md) and [`src/engine_ext/XModBridgeAPI.pas`](../src/engine_ext/XModBridgeAPI.pas).

---

## Quick Verification

### 1. Run the built-in end-to-end self-test (no game required)
Spins up a real Win32 `CreateNamedPipeW` mock server in a background thread and verifies all RPC methods, all 15 order types, determinism guard rejections, automatic reconnect, and overlapped I/O timeouts:

```powershell
python c3ai/bridge_client.py --self-test
```

### 2. Probe a running `cossacks64.exe` or `cossacks.exe`

```powershell
python c3ai/bridge_client.py --ping --state
```

Use `--pipe \\.\pipe\custom_name` if the engine bridge was started on a custom pipe path.

---

## Connecting a 60Hz `c3ai` Bot

```python
"""60Hz external c3ai bot connected to cossacks64.exe / cossacks.exe."""

from __future__ import annotations

import time
from c3ai.bridge_client import (
    C3BridgeClient,
    C3BridgeConnectionError,
    C3BridgeRPCError,
    C3BridgeTimeoutError,
    EntityFlags,
    ValidationCode,
)

MY_PLAYER_ID = 0
TICK_INTERVAL = 1.0 / 60.0  # 60Hz polling budget (~16.67 ms)

# Example prototype IDs (match your nation's unit/building tables)
PROTO_PEASANT = 101
PROTO_BARRACKS = 502


def run_bot() -> None:
    with C3BridgeClient(
        connect_timeout=10.0,
        io_timeout=1.0,
        auto_reconnect=True,
        reconnect_attempts=5,
        reconnect_delay=0.25,
    ) as bridge:
        hello = bridge.ping()
        print(
            f"Connected to Cossacks 3 ({hello.arch}) "
            f"proto=v{hello.protocol_version} abi=v{hello.abi_version} "
            f"tick={hello.tick}"
        )

        last_tick = -1
        while True:
            loop_start = time.monotonic()
            try:
                snap = bridge.get_state(
                    include_entities=True,
                    player_id=MY_PLAYER_ID,
                    offset=0,
                    limit=256,
                )
            except (C3BridgeConnectionError, C3BridgeTimeoutError) as exc:
                print(f"[warn] bridge unavailable ({exc}); waiting to reconnect...")
                time.sleep(0.5)
                continue

            # Skip duplicate ticks, paused frames, or read-only replays
            if snap.tick == last_tick or snap.paused or snap.is_replay:
                time.sleep(TICK_INTERVAL)
                continue
            last_tick = snap.tick

            me = snap.get_player(MY_PLAYER_ID)
            if me is None or not me.is_alive:
                time.sleep(TICK_INTERVAL)
                continue

            # 1. Keep idle Town Halls training peasants while food & pop allow
            idle_buildings = [
                e.handle
                for e in snap.entities
                if e.is_building and not e.is_under_construction and e.queue_length == 0
            ]
            if idle_buildings and me.food >= 100 and me.population < me.pop_limit:
                res = bridge.train(
                    MY_PLAYER_ID,
                    idle_buildings[0],
                    proto_id=PROTO_PEASANT,
                    count=1,
                    raise_on_reject=False,
                )
                if not res.accepted and res.validation_code != ValidationCode.RATE_LIMITED:
                    print(f"[order rejected] train: {res.reason} ({res.detail})")

            # 2. Construct a barracks when wood/stone are ready
            idle_peasants = [
                e.handle for e in snap.entities if e.is_peasant and e.is_idle
            ]
            if idle_peasants and me.wood >= 500 and me.stone >= 200 and snap.tick % 300 == 0:
                try:
                    bridge.build(
                        MY_PLAYER_ID,
                        idle_peasants[:4],
                        proto_id=PROTO_BARRACKS,
                        target_x=min(snap.map_width - 10.0, me.base_x + 48.0),
                        target_y=min(snap.map_height - 10.0, me.base_y + 48.0),
                    )
                except C3BridgeRPCError as exc:
                    print(f"[build rejected] {exc}")

            # 3. Rally military units toward the center of the map
            army = [e.handle for e in snap.entities if (e.flags & EntityFlags.MILITARY)]
            if len(army) >= 20 and snap.tick % 120 == 0:
                bridge.attack_move(
                    MY_PLAYER_ID,
                    army[:64],  # Max 64 unit handles per command
                    snap.map_width * 0.5,
                    snap.map_height * 0.5,
                    raise_on_reject=False,
                )

            elapsed = time.monotonic() - loop_start
            if elapsed < TICK_INTERVAL:
                time.sleep(TICK_INTERVAL - elapsed)


if __name__ == "__main__":
    run_bot()
```

### 60Hz Performance Tips
- **Reuse one persistent `C3BridgeClient` connection** — opening a new pipe handle every tick adds unnecessary kernel overhead.
- **Filter server-side** with `player_id=MY_PLAYER_ID` or fetch macro-only state with `include_entities=False` on intermediate ticks.
- **Paginate large armies** using `offset`/`limit` or `bridge.get_all_entities(player_id=MY_PLAYER_ID, page_size=256)`.
- **Respect unit batch & rate limits** — `XModBridgeAPI.pas` caps each `issue_order` at `64` handles (`MAX_UNIT_HANDLES_PER_CMD`) and enforces per-player rate limits (default `16` orders/tick and `120` orders/second).

---

## API Reference

### Client Constructor

```python
C3BridgeClient(
    pipe_name=r"\\.\pipe\cossacks3_ai_bridge",
    *,
    connect_timeout=5.0,
    io_timeout=2.0,
    auto_reconnect=True,
    reconnect_attempts=3,
    reconnect_delay=0.2,
)
```

### RPC Methods

| Method | Returns | Description |
|---|---|---|
| `ping()` | `PingResult` | Health check, protocol/ABI version, engine arch (`x86_64` / `x86`), current tick |
| `get_state(include_entities=True, player_id=-1, offset=0, limit=128)` | `GameTickSnapshot` | Tear-free tick snapshot with players, 6 resources, and paginated entities |
| `get_all_entities(player_id=-1, page_size=256)` | `GameTickSnapshot` | Automatically paginates `get_state` until all matched entities are loaded |
| `issue_order(command, player_id, units=None, ...)` | `OrderResult` | Generic order submission matching `XModBridgeAPI.pas` (`raise_on_reject=True/False`) |
| `get_stats()` | `BridgeStats` | Request/order counters, queue depth, rolling `cmd_stream_hash`, ABI check |
| `list_plugins()` | `list[PluginInfo]` | Metadata for loaded native C-ABI DLL mods |

### Convenience Order Helpers

All helpers forward directly to `issue_order(...)` and accept optional `execute_tick`, `flags` (`CommandFlags.QUEUED`, `CommandFlags.FORCE`), and `raise_on_reject`:

- **Movement & combat**: `move`, `attack_move`, `attack_target`, `stop`, `hold_position`, `patrol`, `formation`, `garrison`
- **Economy & production**: `gather`, `build`, `train`, `research`, `cancel_queue`, `set_rally`, `market_trade`

### Exceptions

- `C3BridgeError` — base exception
  - `C3BridgeConnectionError` — pipe missing, broken pipe, or server disconnect (includes `.winerror`)
  - `C3BridgeTimeoutError` — connect/read/write deadline exceeded
  - `C3BridgeProtocolError` — invalid JSON, oversized line (`> 65536` B), or mismatched request ID
  - `C3BridgeRPCError` — server rejected an RPC (`ok: false`), exposing `.code` (`ValidationCode`), `.reason`, and `.detail`
