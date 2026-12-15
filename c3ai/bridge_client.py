"""Pure-stdlib Windows Named Pipe client SDK for Cossacks 3 Native AI Bridge.

Speaks the exact JSON-Line RPC wire protocol implemented by
``src/engine_ext/XModBridgeAPI.pas`` over ``\\.\pipe\cossacks3_ai_bridge``
(both 64-bit ``cossacks64.exe`` and 32-bit ``cossacks.exe``).

Zero external dependencies: uses only Python's standard library and ``ctypes``
bindings to Win32 ``kernel32.dll`` (``CreateFileW``, ``WaitNamedPipeW``,
``ReadFile``, ``WriteFile``, ``CloseHandle``, overlapped I/O + timeouts).

Run ``python c3ai/bridge_client.py --self-test`` to launch an in-process Win32
``CreateNamedPipeW`` mock server and execute a full end-to-end round-trip test.
"""

from __future__ import annotations

import argparse
import ctypes
from ctypes import wintypes
from dataclasses import dataclass, field
from enum import IntEnum, IntFlag
import json
import math
import os
import sys
import threading
import time
from typing import Any, Iterable, Mapping, Sequence, Union

__all__ = [
    "DEFAULT_PIPE_NAME",
    "BRIDGE_MAGIC",
    "BRIDGE_ABI_VERSION",
    "BRIDGE_PROTOCOL_VERSION",
    "MAX_PLAYERS",
    "MAX_RESOURCES",
    "MAX_UNIT_HANDLES_PER_CMD",
    "MAX_SNAPSHOT_UNITS",
    "CMD_QUEUE_CAPACITY",
    "MAX_JSON_LINE_BYTES",
    "PIPE_IO_BUFFER_SIZE",
    "MAX_SCHEDULE_AHEAD_TICKS",
    "GameMode",
    "ControlMode",
    "PlayerFlags",
    "EntityKind",
    "EntityFlags",
    "CommandType",
    "COMMAND_TYPE_TO_NAME",
    "COMMAND_NAME_TO_TYPE",
    "CommandFlags",
    "PluginCapabilities",
    "ValidationCode",
    "VALIDATION_CODE_TO_REASON",
    "C3BridgeError",
    "C3BridgeConnectionError",
    "C3BridgeTimeoutError",
    "C3BridgeProtocolError",
    "C3BridgeRPCError",
    "ResourceStock",
    "PlayerSnapshot",
    "EntitySnapshot",
    "GameTickSnapshot",
    "PingResult",
    "OrderResult",
    "BridgeStats",
    "PluginInfo",
    "C3BridgeClient",
    "run_self_test",
]

# ---------------------------------------------------------------------------
# Protocol & Engine Constants (matching src/engine_ext/XModBridgeAPI.pas)
# ---------------------------------------------------------------------------

DEFAULT_PIPE_NAME = r"\\.\pipe\cossacks3_ai_bridge"
BRIDGE_MAGIC = 0x47423343  # 'C3BG' little-endian
BRIDGE_ABI_VERSION = 1
BRIDGE_PROTOCOL_VERSION = 1

MAX_PLAYERS = 8
MAX_RESOURCES = 6
MAX_UNIT_HANDLES_PER_CMD = 64
MAX_SNAPSHOT_UNITS = 512
CMD_QUEUE_CAPACITY = 1024
MAX_JSON_LINE_BYTES = 65536
PIPE_IO_BUFFER_SIZE = 65536
MAX_SCHEDULE_AHEAD_TICKS = 600


class GameMode(IntEnum):
    MENU = 0
    SKIRMISH = 1
    CAMPAIGN = 2
    MULTIPLAYER = 3
    REPLAY = 4


class ControlMode(IntEnum):
    NONE = 0
    HUMAN = 1
    BUILTIN_AI = 2
    EXTERNAL_AI = 3


class PlayerFlags(IntFlag):
    NONE = 0x00000000
    ACTIVE = 0x00000001
    ALIVE = 0x00000002
    AI_CONTROLLED = 0x00000004
    FOG_REVEALED = 0x00000008


class EntityKind(IntEnum):
    UNKNOWN = 0
    UNIT = 1
    BUILDING = 2
    MINE = 3
    RESOURCE = 4


class EntityFlags(IntFlag):
    NONE = 0x00000000
    BUILDING = 0x00000001
    HOUSE = 0x00000002
    WALL = 0x00000004
    MINE = 0x00000008
    PEASANT = 0x00000010
    MILITARY = 0x00000020
    IDLE = 0x00000040
    UNDER_CONSTRUCTION = 0x00000080
    SELECTED = 0x00000100
    VISIBLE = 0x00000200


class CommandType(IntEnum):
    NONE = 0
    MOVE = 1
    ATTACK_MOVE = 2
    ATTACK_TARGET = 3
    STOP = 4
    HOLD_POSITION = 5
    PATROL = 6
    GATHER = 7
    BUILD = 8
    TRAIN = 9
    RESEARCH = 10
    CANCEL_QUEUE = 11
    SET_RALLY = 12
    FORMATION = 13
    MARKET_TRADE = 14
    GARRISON = 15


COMMAND_TYPE_TO_NAME: dict[int, str] = {
    CommandType.MOVE: "move",
    CommandType.ATTACK_MOVE: "attack_move",
    CommandType.ATTACK_TARGET: "attack_target",
    CommandType.STOP: "stop",
    CommandType.HOLD_POSITION: "hold_position",
    CommandType.PATROL: "patrol",
    CommandType.GATHER: "gather",
    CommandType.BUILD: "build",
    CommandType.TRAIN: "train",
    CommandType.RESEARCH: "research",
    CommandType.CANCEL_QUEUE: "cancel_queue",
    CommandType.SET_RALLY: "set_rally",
    CommandType.FORMATION: "formation",
    CommandType.MARKET_TRADE: "market_trade",
    CommandType.GARRISON: "garrison",
}

COMMAND_NAME_TO_TYPE: dict[str, CommandType] = {
    name: CommandType(code) for code, name in COMMAND_TYPE_TO_NAME.items()
}
COMMAND_NAME_TO_TYPE["attack"] = CommandType.ATTACK_TARGET
COMMAND_NAME_TO_TYPE["hold"] = CommandType.HOLD_POSITION


class CommandFlags(IntFlag):
    NONE = 0x00000000
    QUEUED = 0x00000001
    REPLAY_RECORDED = 0x00000002
    FORCE = 0x00000004


class PluginCapabilities(IntFlag):
    NONE = 0x00000000
    READ_STATE = 0x00000001
    ISSUE_ORDERS = 0x00000002
    TICK_HOOK = 0x00000004
    REPLAY_SAFE = 0x00000008


class ValidationCode(IntEnum):
    OK = 0
    BAD_HEADER = 100
    INVALID_CMD = 101
    INVALID_PLAYER = 102
    PLAYER_NOT_ALLOWED = 103
    PLAYER_DEAD = 104
    NO_UNITS = 105
    TOO_MANY_UNITS = 106
    INVALID_HANDLE = 107
    OWNERSHIP_VIOLATION = 108
    OUT_OF_BOUNDS = 109
    INVALID_PARAMS = 110
    REPLAY_LOCKED = 111
    NETWORK_BLOCKED = 112
    GAME_PAUSED = 113
    STALE_TICK = 114
    TICK_TOO_FAR = 115
    RATE_LIMITED = 116
    QUEUE_FULL = 117


VALIDATION_CODE_TO_REASON: dict[int, str] = {
    ValidationCode.OK: "ok",
    ValidationCode.BAD_HEADER: "bad_header",
    ValidationCode.INVALID_CMD: "invalid_command",
    ValidationCode.INVALID_PLAYER: "invalid_player",
    ValidationCode.PLAYER_NOT_ALLOWED: "player_not_allowed",
    ValidationCode.PLAYER_DEAD: "player_dead",
    ValidationCode.NO_UNITS: "no_units",
    ValidationCode.TOO_MANY_UNITS: "too_many_units",
    ValidationCode.INVALID_HANDLE: "invalid_handle",
    ValidationCode.OWNERSHIP_VIOLATION: "ownership_violation",
    ValidationCode.OUT_OF_BOUNDS: "out_of_bounds",
    ValidationCode.INVALID_PARAMS: "invalid_params",
    ValidationCode.REPLAY_LOCKED: "replay_playback_read_only",
    ValidationCode.NETWORK_BLOCKED: "multiplayer_determinism_guard",
    ValidationCode.GAME_PAUSED: "game_paused",
    ValidationCode.STALE_TICK: "execute_tick_in_past",
    ValidationCode.TICK_TOO_FAR: "execute_tick_too_far_ahead",
    ValidationCode.RATE_LIMITED: "rate_limited",
    ValidationCode.QUEUE_FULL: "queue_full",
}


# ---------------------------------------------------------------------------
# Exceptions
# ---------------------------------------------------------------------------


class C3BridgeError(Exception):
    """Base error for Cossacks 3 Native AI Bridge operations."""


class C3BridgeConnectionError(C3BridgeError, ConnectionError):
    """Raised when the Windows Named Pipe cannot be opened or disconnects."""

    def __init__(self, message: str, winerror: int | None = None) -> None:
        super().__init__(message)
        self.winerror = winerror


class C3BridgeTimeoutError(C3BridgeError, TimeoutError):
    """Raised when connecting to or reading/writing the pipe exceeds timeout."""


class C3BridgeProtocolError(C3BridgeError):
    """Raised when a wire response is malformed or violates framing."""


class C3BridgeRPCError(C3BridgeError):
    """Raised when the bridge server rejects an RPC with ``ok: false``."""

    def __init__(
        self,
        method: str,
        code: int,
        reason: str,
        detail: str = "",
        request_id: int | None = None,
    ) -> None:
        self.method = method
        self.code = code
        self.reason = reason
        self.detail = detail
        self.request_id = request_id
        suffix = f" ({detail})" if detail else ""
        super().__init__(f"RPC {method} rejected [{code}]: {reason}{suffix}")


# ---------------------------------------------------------------------------
# Typed Dataclasses
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class ResourceStock:
    """Six Cossacks 3 resources for a player."""

    wood: int = 0
    food: int = 0
    stone: int = 0
    gold: int = 0
    iron: int = 0
    coal: int = 0

    def __getitem__(self, key: str) -> int:
        if key in ("wood", "food", "stone", "gold", "iron", "coal"):
            return int(getattr(self, key))
        raise KeyError(key)

    def to_dict(self) -> dict[str, int]:
        return {
            "wood": self.wood,
            "food": self.food,
            "stone": self.stone,
            "gold": self.gold,
            "iron": self.iron,
            "coal": self.coal,
        }

    @classmethod
    def from_dict(cls, data: Mapping[str, Any] | None) -> "ResourceStock":
        d = data or {}
        return cls(
            wood=int(d.get("wood", 0)),
            food=int(d.get("food", 0)),
            stone=int(d.get("stone", 0)),
            gold=int(d.get("gold", 0)),
            iron=int(d.get("iron", 0)),
            coal=int(d.get("coal", 0)),
        )


@dataclass(frozen=True)
class PlayerSnapshot:
    """Per-player economy, population, and macro summary from ``get_state``."""

    player_id: int
    team_id: int
    nation_id: int
    control_mode: int
    flags: int
    name: str
    population: int
    pop_limit: int
    unit_count: int
    peasant_count: int
    military_count: int
    building_count: int
    idle_peasants: int
    score: int
    base_x: float
    base_y: float
    resources: ResourceStock = field(default_factory=ResourceStock)

    @property
    def wood(self) -> int:
        return self.resources.wood

    @property
    def food(self) -> int:
        return self.resources.food

    @property
    def stone(self) -> int:
        return self.resources.stone

    @property
    def gold(self) -> int:
        return self.resources.gold

    @property
    def iron(self) -> int:
        return self.resources.iron

    @property
    def coal(self) -> int:
        return self.resources.coal

    @property
    def is_active(self) -> bool:
        return bool(self.flags & PlayerFlags.ACTIVE)

    @property
    def is_alive(self) -> bool:
        return bool(self.flags & PlayerFlags.ALIVE)

    @property
    def is_ai_controlled(self) -> bool:
        return bool(self.flags & PlayerFlags.AI_CONTROLLED)

    @property
    def is_fog_revealed(self) -> bool:
        return bool(self.flags & PlayerFlags.FOG_REVEALED)

    @classmethod
    def from_dict(cls, data: Mapping[str, Any]) -> "PlayerSnapshot":
        return cls(
            player_id=int(data.get("player_id", 0)),
            team_id=int(data.get("team_id", 0)),
            nation_id=int(data.get("nation_id", 0)),
            control_mode=int(data.get("control_mode", 0)),
            flags=int(data.get("flags", 0)),
            name=str(data.get("name", "")),
            population=int(data.get("population", 0)),
            pop_limit=int(data.get("pop_limit", 0)),
            unit_count=int(data.get("unit_count", 0)),
            peasant_count=int(data.get("peasant_count", 0)),
            military_count=int(data.get("military_count", 0)),
            building_count=int(data.get("building_count", 0)),
            idle_peasants=int(data.get("idle_peasants", 0)),
            score=int(data.get("score", 0)),
            base_x=float(data.get("base_x", 0.0)),
            base_y=float(data.get("base_y", 0.0)),
            resources=ResourceStock.from_dict(data.get("resources")),
        )


@dataclass(frozen=True)
class EntitySnapshot:
    """Single unit, building, mine, or resource entity from ``get_state``."""

    handle: int
    owner_id: int
    type_id: int
    kind: int
    flags: int
    order: int
    x: float
    y: float
    z: float
    hp: float
    max_hp: float
    build_progress: float
    target_handle: int
    queue_length: int

    @property
    def is_building(self) -> bool:
        return bool(self.flags & EntityFlags.BUILDING)

    @property
    def is_house(self) -> bool:
        return bool(self.flags & EntityFlags.HOUSE)

    @property
    def is_wall(self) -> bool:
        return bool(self.flags & EntityFlags.WALL)

    @property
    def is_mine(self) -> bool:
        return bool(self.flags & EntityFlags.MINE)

    @property
    def is_peasant(self) -> bool:
        return bool(self.flags & EntityFlags.PEASANT)

    @property
    def is_military(self) -> bool:
        return bool(self.flags & EntityFlags.MILITARY)

    @property
    def is_idle(self) -> bool:
        return bool(self.flags & EntityFlags.IDLE)

    @property
    def is_under_construction(self) -> bool:
        return bool(self.flags & EntityFlags.UNDER_CONSTRUCTION)

    @property
    def is_selected(self) -> bool:
        return bool(self.flags & EntityFlags.SELECTED)

    @property
    def is_visible(self) -> bool:
        return bool(self.flags & EntityFlags.VISIBLE)

    @property
    def hp_ratio(self) -> float:
        return (self.hp / self.max_hp) if self.max_hp > 0.0 else 0.0

    @classmethod
    def from_dict(cls, data: Mapping[str, Any]) -> "EntitySnapshot":
        return cls(
            handle=int(data.get("handle", 0)),
            owner_id=int(data.get("owner_id", -1)),
            type_id=int(data.get("type_id", 0)),
            kind=int(data.get("kind", 0)),
            flags=int(data.get("flags", 0)),
            order=int(data.get("order", 0)),
            x=float(data.get("x", 0.0)),
            y=float(data.get("y", 0.0)),
            z=float(data.get("z", 0.0)),
            hp=float(data.get("hp", 0.0)),
            max_hp=float(data.get("max_hp", 0.0)),
            build_progress=float(data.get("build_progress", 0.0)),
            target_handle=int(data.get("target_handle", 0)),
            queue_length=int(data.get("queue_length", 0)),
        )


@dataclass(frozen=True)
class GameTickSnapshot:
    """Atomic double-buffered tick snapshot returned by ``get_state``."""

    tick: int
    snapshot_gen: int
    monotonic_ms: int
    game_time_sec: float
    speed_multiplier: float
    map_width: float
    map_height: float
    game_mode: int
    paused: bool
    is_network_game: bool
    is_replay: bool
    local_player_id: int
    state_checksum: int
    players: list[PlayerSnapshot]
    entities_total: int
    entities_matched: int
    entities_offset: int
    entities: list[EntitySnapshot]

    def get_player(self, player_id: int) -> PlayerSnapshot | None:
        for player in self.players:
            if player.player_id == player_id:
                return player
        return None

    def entities_for_player(self, player_id: int) -> list[EntitySnapshot]:
        return [e for e in self.entities if e.owner_id == player_id]

    @classmethod
    def from_dict(cls, data: Mapping[str, Any]) -> "GameTickSnapshot":
        players_raw = data.get("players") or []
        entities_raw = data.get("entities") or []
        return cls(
            tick=int(data.get("tick", 0)),
            snapshot_gen=int(data.get("snapshot_gen", 0)),
            monotonic_ms=int(data.get("monotonic_ms", 0)),
            game_time_sec=float(data.get("game_time_sec", 0.0)),
            speed_multiplier=float(data.get("speed_multiplier", 1.0)),
            map_width=float(data.get("map_width", 0.0)),
            map_height=float(data.get("map_height", 0.0)),
            game_mode=int(data.get("game_mode", 0)),
            paused=bool(data.get("paused", False)),
            is_network_game=bool(data.get("is_network_game", False)),
            is_replay=bool(data.get("is_replay", False)),
            local_player_id=int(data.get("local_player_id", 0)),
            state_checksum=int(data.get("state_checksum", 0)),
            players=[PlayerSnapshot.from_dict(p) for p in players_raw],
            entities_total=int(data.get("entities_total", 0)),
            entities_matched=int(data.get("entities_matched", 0)),
            entities_offset=int(data.get("entities_offset", 0)),
            entities=[EntitySnapshot.from_dict(e) for e in entities_raw],
        )


@dataclass(frozen=True)
class PingResult:
    """Health & version negotiation payload returned by ``ping``."""

    pong: bool
    protocol_version: int
    abi_version: int
    arch: str
    pipe: str
    tick: int
    monotonic_ms: int

    @classmethod
    def from_dict(cls, data: Mapping[str, Any]) -> "PingResult":
        return cls(
            pong=bool(data.get("pong", False)),
            protocol_version=int(data.get("protocol_version", 0)),
            abi_version=int(data.get("abi_version", 0)),
            arch=str(data.get("arch", "")),
            pipe=str(data.get("pipe", "")),
            tick=int(data.get("tick", 0)),
            monotonic_ms=int(data.get("monotonic_ms", 0)),
        )


@dataclass(frozen=True)
class OrderResult:
    """Validation & queue-submission outcome returned by ``issue_order``."""

    accepted: bool
    validation_code: int
    command: str
    queue_depth: int = 0
    cmd_stream_hash: int = 0
    reason: str = "ok"
    detail: str = ""

    @classmethod
    def from_dict(cls, data: Mapping[str, Any]) -> "OrderResult":
        code = int(data.get("validation_code", 0))
        return cls(
            accepted=bool(data.get("accepted", False)),
            validation_code=code,
            command=str(data.get("command", "")),
            queue_depth=int(data.get("queue_depth", 0)),
            cmd_stream_hash=int(data.get("cmd_stream_hash", 0)),
            reason=str(data.get("reason", VALIDATION_CODE_TO_REASON.get(code, "ok"))),
            detail=str(data.get("detail", "")),
        )


@dataclass(frozen=True)
class BridgeStats:
    """Bridge server counters and determinism state returned by ``get_stats``."""

    requests_total: int
    orders_accepted: int
    orders_rejected: int
    snapshots_published: int
    queue_depth: int
    queue_capacity: int
    connected_clients: int
    plugins_loaded: int
    cmd_stream_hash: int
    last_validation_code: int
    abi_layout_valid: bool

    @classmethod
    def from_dict(cls, data: Mapping[str, Any]) -> "BridgeStats":
        return cls(
            requests_total=int(data.get("requests_total", 0)),
            orders_accepted=int(data.get("orders_accepted", 0)),
            orders_rejected=int(data.get("orders_rejected", 0)),
            snapshots_published=int(data.get("snapshots_published", 0)),
            queue_depth=int(data.get("queue_depth", 0)),
            queue_capacity=int(data.get("queue_capacity", CMD_QUEUE_CAPACITY)),
            connected_clients=int(data.get("connected_clients", 0)),
            plugins_loaded=int(data.get("plugins_loaded", 0)),
            cmd_stream_hash=int(data.get("cmd_stream_hash", 0)),
            last_validation_code=int(data.get("last_validation_code", 0)),
            abi_layout_valid=bool(data.get("abi_layout_valid", False)),
        )


@dataclass(frozen=True)
class PluginInfo:
    """Metadata for a loaded native C-ABI DLL mod returned by ``list_plugins``."""

    plugin_id: str
    name: str
    author: str
    version: str
    capabilities: int

    @classmethod
    def from_dict(cls, data: Mapping[str, Any]) -> "PluginInfo":
        return cls(
            plugin_id=str(data.get("plugin_id", "")),
            name=str(data.get("name", "")),
            author=str(data.get("author", "")),
            version=str(data.get("version", "")),
            capabilities=int(data.get("capabilities", 0)),
        )


# ---------------------------------------------------------------------------
# Pure-Stdlib Win32 Kernel32 Named Pipe Bindings (zero pywin32 dependency)
# ---------------------------------------------------------------------------

if sys.platform != "win32":  # pragma: no cover - Windows-only transport
    raise OSError("c3ai.bridge_client requires Windows (Win32 Named Pipes).")

_kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)

INVALID_HANDLE_VALUE = ctypes.c_void_p(-1).value

# Access / creation / overlapped flags
GENERIC_READ = 0x80000000
GENERIC_WRITE = 0x40000000
OPEN_EXISTING = 3
FILE_FLAG_OVERLAPPED = 0x40000000

# Named pipe server flags
PIPE_ACCESS_DUPLEX = 0x00000003
PIPE_TYPE_BYTE = 0x00000000
PIPE_READMODE_BYTE = 0x00000000
PIPE_WAIT = 0x00000000
PIPE_UNLIMITED_INSTANCES = 255

# Wait results
WAIT_OBJECT_0 = 0x00000000
WAIT_TIMEOUT = 0x00000102
WAIT_FAILED = 0xFFFFFFFF
INFINITE = 0xFFFFFFFF

# Common Win32 error codes
ERROR_FILE_NOT_FOUND = 2
ERROR_ACCESS_DENIED = 5
ERROR_INVALID_HANDLE = 6
ERROR_BROKEN_PIPE = 109
ERROR_SEM_TIMEOUT = 121
ERROR_PIPE_BUSY = 231
ERROR_NO_DATA = 232
ERROR_PIPE_NOT_CONNECTED = 233
ERROR_MORE_DATA = 234
ERROR_PIPE_CONNECTED = 535
ERROR_OPERATION_ABORTED = 995
ERROR_IO_PENDING = 997

_DISCONNECT_WINERRORS = frozenset(
    {
        ERROR_INVALID_HANDLE,
        ERROR_BROKEN_PIPE,
        ERROR_NO_DATA,
        ERROR_PIPE_NOT_CONNECTED,
        ERROR_OPERATION_ABORTED,
    }
)


class _OVERLAPPED(ctypes.Structure):
    """Exact Win32 OVERLAPPED layout (20 bytes on x86, 32 bytes on x64)."""

    _fields_ = [
        ("Internal", ctypes.c_size_t),
        ("InternalHigh", ctypes.c_size_t),
        ("Offset", wintypes.DWORD),
        ("OffsetHigh", wintypes.DWORD),
        ("hEvent", wintypes.HANDLE),
    ]


_kernel32.CreateFileW.argtypes = [
    wintypes.LPCWSTR,
    wintypes.DWORD,
    wintypes.DWORD,
    wintypes.LPVOID,
    wintypes.DWORD,
    wintypes.DWORD,
    wintypes.HANDLE,
]
_kernel32.CreateFileW.restype = wintypes.HANDLE

_kernel32.WaitNamedPipeW.argtypes = [wintypes.LPCWSTR, wintypes.DWORD]
_kernel32.WaitNamedPipeW.restype = wintypes.BOOL

_kernel32.ReadFile.argtypes = [
    wintypes.HANDLE,
    wintypes.LPVOID,
    wintypes.DWORD,
    ctypes.POINTER(wintypes.DWORD),
    ctypes.POINTER(_OVERLAPPED),
]
_kernel32.ReadFile.restype = wintypes.BOOL

_kernel32.WriteFile.argtypes = [
    wintypes.HANDLE,
    wintypes.LPCVOID,
    wintypes.DWORD,
    ctypes.POINTER(wintypes.DWORD),
    ctypes.POINTER(_OVERLAPPED),
]
_kernel32.WriteFile.restype = wintypes.BOOL

_kernel32.CloseHandle.argtypes = [wintypes.HANDLE]
_kernel32.CloseHandle.restype = wintypes.BOOL

_kernel32.CreateEventW.argtypes = [
    wintypes.LPVOID,
    wintypes.BOOL,
    wintypes.BOOL,
    wintypes.LPCWSTR,
]
_kernel32.CreateEventW.restype = wintypes.HANDLE

_kernel32.ResetEvent.argtypes = [wintypes.HANDLE]
_kernel32.ResetEvent.restype = wintypes.BOOL

_kernel32.SetEvent.argtypes = [wintypes.HANDLE]
_kernel32.SetEvent.restype = wintypes.BOOL

_kernel32.WaitForSingleObject.argtypes = [wintypes.HANDLE, wintypes.DWORD]
_kernel32.WaitForSingleObject.restype = wintypes.DWORD

_kernel32.WaitForMultipleObjects.argtypes = [
    wintypes.DWORD,
    ctypes.POINTER(wintypes.HANDLE),
    wintypes.BOOL,
    wintypes.DWORD,
]
_kernel32.WaitForMultipleObjects.restype = wintypes.DWORD

_kernel32.GetOverlappedResult.argtypes = [
    wintypes.HANDLE,
    ctypes.POINTER(_OVERLAPPED),
    ctypes.POINTER(wintypes.DWORD),
    wintypes.BOOL,
]
_kernel32.GetOverlappedResult.restype = wintypes.BOOL

_kernel32.CancelIo.argtypes = [wintypes.HANDLE]
_kernel32.CancelIo.restype = wintypes.BOOL

try:
    _kernel32.CancelIoEx.argtypes = [wintypes.HANDLE, ctypes.POINTER(_OVERLAPPED)]
    _kernel32.CancelIoEx.restype = wintypes.BOOL
    _HAS_CANCEL_IO_EX = True
except AttributeError:  # pragma: no cover - XP fallback
    _HAS_CANCEL_IO_EX = False

_kernel32.FlushFileBuffers.argtypes = [wintypes.HANDLE]
_kernel32.FlushFileBuffers.restype = wintypes.BOOL

_kernel32.CreateNamedPipeW.argtypes = [
    wintypes.LPCWSTR,
    wintypes.DWORD,
    wintypes.DWORD,
    wintypes.DWORD,
    wintypes.DWORD,
    wintypes.DWORD,
    wintypes.DWORD,
    wintypes.LPVOID,
]
_kernel32.CreateNamedPipeW.restype = wintypes.HANDLE

_kernel32.ConnectNamedPipe.argtypes = [
    wintypes.HANDLE,
    ctypes.POINTER(_OVERLAPPED),
]
_kernel32.ConnectNamedPipe.restype = wintypes.BOOL

_kernel32.DisconnectNamedPipe.argtypes = [wintypes.HANDLE]
_kernel32.DisconnectNamedPipe.restype = wintypes.BOOL


def _cancel_overlapped(handle: int, ov: _OVERLAPPED) -> None:
    """Cancel an in-flight overlapped operation and drain kernel completion."""
    if _HAS_CANCEL_IO_EX:
        _kernel32.CancelIoEx(handle, ctypes.byref(ov))
    else:
        _kernel32.CancelIo(handle)
    transferred = wintypes.DWORD(0)
    # Must wait for kernel completion before freeing buffers / OVERLAPPED.
    _kernel32.GetOverlappedResult(handle, ctypes.byref(ov), ctypes.byref(transferred), True)


def _format_winerror(err: int) -> str:
    return f"WinError {err}: {ctypes.FormatError(err).strip()}"


def _normalize_units(units: Union[int, Iterable[int], None]) -> list[int]:
    if units is None:
        return []
    if isinstance(units, int):
        return [int(units)]
    return [int(u) for u in units]


# ---------------------------------------------------------------------------
# C3BridgeClient
# ---------------------------------------------------------------------------


class C3BridgeClient:
    """Zero-dependency Windows Named Pipe client for Cossacks 3 Native AI Bridge.

    Uses Win32 ``CreateFileW`` / ``WaitNamedPipeW`` / ``ReadFile`` / ``WriteFile``
    / ``CloseHandle`` with overlapped I/O so connect, read, and write timeouts
    are strictly enforced without hanging.

    Example::

        with C3BridgeClient() as bridge:
            hello = bridge.ping()
            state = bridge.get_state(player_id=0)
            bridge.move(0, [1001, 1002], 412.5, 518.25)
    """

    def __init__(
        self,
        pipe_name: str = DEFAULT_PIPE_NAME,
        *,
        connect_timeout: float = 5.0,
        io_timeout: float = 2.0,
        auto_reconnect: bool = True,
        reconnect_attempts: int = 3,
        reconnect_delay: float = 0.2,
    ) -> None:
        if connect_timeout <= 0:
            raise ValueError("connect_timeout must be > 0")
        if io_timeout <= 0:
            raise ValueError("io_timeout must be > 0")
        if reconnect_attempts < 0:
            raise ValueError("reconnect_attempts must be >= 0")

        self.pipe_name = pipe_name
        self.connect_timeout = float(connect_timeout)
        self.io_timeout = float(io_timeout)
        self.auto_reconnect = bool(auto_reconnect)
        self.reconnect_attempts = int(reconnect_attempts)
        self.reconnect_delay = float(reconnect_delay)

        self._handle: int | None = None
        self._io_event: int | None = None
        self._rx_buf = bytearray()
        self._next_id = 1
        self._lock = threading.RLock()
        self._reconnect_count = 0

    @property
    def is_connected(self) -> bool:
        return self._handle is not None

    @property
    def reconnect_count(self) -> int:
        """Number of automatic reconnects performed by this client instance."""
        return self._reconnect_count

    def __enter__(self) -> "C3BridgeClient":
        self.connect()
        return self

    def __exit__(self, *_: object) -> None:
        self.close()

    def __del__(self) -> None:
        try:
            self.close()
        except Exception:
            pass

    # -- Connection lifecycle -----------------------------------------------

    def connect(self, timeout: float | None = None) -> None:
        """Open the Windows Named Pipe, waiting up to ``timeout`` seconds."""
        with self._lock:
            if self._handle is not None:
                return

            wait_limit = self.connect_timeout if timeout is None else float(timeout)
            deadline = time.monotonic() + max(0.001, wait_limit)
            last_err = 0

            while True:
                handle = _kernel32.CreateFileW(
                    self.pipe_name,
                    GENERIC_READ | GENERIC_WRITE,
                    0,
                    None,
                    OPEN_EXISTING,
                    FILE_FLAG_OVERLAPPED,
                    None,
                )
                if handle != INVALID_HANDLE_VALUE:
                    io_event = _kernel32.CreateEventW(None, True, False, None)
                    if not io_event:
                        err = ctypes.get_last_error()
                        _kernel32.CloseHandle(handle)
                        raise C3BridgeConnectionError(
                            f"CreateEventW failed ({_format_winerror(err)})",
                            winerror=err,
                        )
                    self._handle = handle
                    self._io_event = io_event
                    self._rx_buf.clear()
                    return

                last_err = ctypes.get_last_error()
                remaining = deadline - time.monotonic()
                if remaining <= 0:
                    if last_err in (ERROR_FILE_NOT_FOUND, ERROR_PIPE_BUSY, ERROR_SEM_TIMEOUT):
                        raise C3BridgeTimeoutError(
                            f"Timed out after {wait_limit:.2f}s waiting for pipe "
                            f"{self.pipe_name} ({_format_winerror(last_err)})"
                        )
                    raise C3BridgeConnectionError(
                        f"Failed to open pipe {self.pipe_name} ({_format_winerror(last_err)})",
                        winerror=last_err,
                    )

                if last_err == ERROR_PIPE_BUSY:
                    wait_ms = max(1, min(100, int(remaining * 1000)))
                    _kernel32.WaitNamedPipeW(self.pipe_name, wait_ms)
                elif last_err == ERROR_FILE_NOT_FOUND:
                    time.sleep(min(0.025, remaining))
                else:
                    raise C3BridgeConnectionError(
                        f"Failed to open pipe {self.pipe_name} ({_format_winerror(last_err)})",
                        winerror=last_err,
                    )

    def close(self) -> None:
        """Close the Win32 pipe and overlapped event handles."""
        with self._lock:
            handle = self._handle
            io_event = self._io_event
            self._handle = None
            self._io_event = None
            self._rx_buf.clear()

            if handle is not None:
                _kernel32.CloseHandle(handle)
            if io_event is not None:
                _kernel32.CloseHandle(io_event)

    def reconnect(self, timeout: float | None = None) -> None:
        """Force-close the current pipe handle and open a fresh connection."""
        with self._lock:
            self.close()
            self.connect(timeout=timeout)
            self._reconnect_count += 1

    # -- Low-level overlapped Win32 pipe I/O --------------------------------

    def _write_all(self, data: bytes, deadline: float) -> None:
        if self._handle is None or self._io_event is None:
            raise C3BridgeConnectionError("Named pipe is not connected")

        total = len(data)
        offset = 0
        view = memoryview(data)

        while offset < total:
            remaining = deadline - time.monotonic()
            if remaining <= 0:
                raise C3BridgeTimeoutError(f"Write timed out on {self.pipe_name}")

            chunk = bytes(view[offset:])
            buf = (ctypes.c_char * len(chunk)).from_buffer_copy(chunk)
            written = wintypes.DWORD(0)

            _kernel32.ResetEvent(self._io_event)
            ov = _OVERLAPPED()
            ov.hEvent = self._io_event

            ok = _kernel32.WriteFile(
                self._handle,
                buf,
                len(chunk),
                ctypes.byref(written),
                ctypes.byref(ov),
            )
            if ok:
                n = written.value
            else:
                err = ctypes.get_last_error()
                if err != ERROR_IO_PENDING:
                    raise C3BridgeConnectionError(
                        f"WriteFile failed on {self.pipe_name} ({_format_winerror(err)})",
                        winerror=err,
                    )
                wait_ms = max(1, int(remaining * 1000))
                wait_res = _kernel32.WaitForSingleObject(self._io_event, wait_ms)
                if wait_res == WAIT_TIMEOUT:
                    _cancel_overlapped(self._handle, ov)
                    raise C3BridgeTimeoutError(f"WriteFile timed out on {self.pipe_name}")
                if wait_res != WAIT_OBJECT_0:
                    _cancel_overlapped(self._handle, ov)
                    werr = ctypes.get_last_error()
                    raise C3BridgeConnectionError(
                        f"WaitForSingleObject failed during write ({_format_winerror(werr)})",
                        winerror=werr,
                    )
                if not _kernel32.GetOverlappedResult(
                    self._handle, ctypes.byref(ov), ctypes.byref(written), False
                ):
                    gerr = ctypes.get_last_error()
                    raise C3BridgeConnectionError(
                        f"GetOverlappedResult failed during write ({_format_winerror(gerr)})",
                        winerror=gerr,
                    )
                n = written.value

            if n == 0:
                raise C3BridgeConnectionError(f"Pipe {self.pipe_name} wrote 0 bytes")
            offset += n

    def _read_chunk(self, max_bytes: int, deadline: float) -> bytes:
        if self._handle is None or self._io_event is None:
            raise C3BridgeConnectionError("Named pipe is not connected")

        remaining = deadline - time.monotonic()
        if remaining <= 0:
            raise C3BridgeTimeoutError(f"Read timed out on {self.pipe_name}")

        buf = ctypes.create_string_buffer(max_bytes)
        read_bytes = wintypes.DWORD(0)

        _kernel32.ResetEvent(self._io_event)
        ov = _OVERLAPPED()
        ov.hEvent = self._io_event

        ok = _kernel32.ReadFile(
            self._handle,
            buf,
            max_bytes,
            ctypes.byref(read_bytes),
            ctypes.byref(ov),
        )
        if ok:
            n = read_bytes.value
        else:
            err = ctypes.get_last_error()
            if err == ERROR_MORE_DATA:
                n = read_bytes.value
            elif err == ERROR_IO_PENDING:
                wait_ms = max(1, int(remaining * 1000))
                wait_res = _kernel32.WaitForSingleObject(self._io_event, wait_ms)
                if wait_res == WAIT_TIMEOUT:
                    _cancel_overlapped(self._handle, ov)
                    raise C3BridgeTimeoutError(f"ReadFile timed out on {self.pipe_name}")
                if wait_res != WAIT_OBJECT_0:
                    _cancel_overlapped(self._handle, ov)
                    werr = ctypes.get_last_error()
                    raise C3BridgeConnectionError(
                        f"WaitForSingleObject failed during read ({_format_winerror(werr)})",
                        winerror=werr,
                    )
                if not _kernel32.GetOverlappedResult(
                    self._handle, ctypes.byref(ov), ctypes.byref(read_bytes), False
                ):
                    gerr = ctypes.get_last_error()
                    if gerr != ERROR_MORE_DATA:
                        raise C3BridgeConnectionError(
                            f"GetOverlappedResult failed during read ({_format_winerror(gerr)})",
                            winerror=gerr,
                        )
                n = read_bytes.value
            else:
                raise C3BridgeConnectionError(
                    f"ReadFile failed on {self.pipe_name} ({_format_winerror(err)})",
                    winerror=err,
                )

        if n == 0:
            raise C3BridgeConnectionError(f"Pipe {self.pipe_name} closed by server")
        return buf.raw[:n]

    def _read_line(self, deadline: float) -> bytes:
        while True:
            nl_idx = self._rx_buf.find(b"\n")
            if nl_idx != -1:
                raw_line = bytes(self._rx_buf[:nl_idx])
                del self._rx_buf[: nl_idx + 1]
                if raw_line.endswith(b"\r"):
                    raw_line = raw_line[:-1]
                return raw_line

            if len(self._rx_buf) > MAX_JSON_LINE_BYTES:
                self._rx_buf.clear()
                raise C3BridgeProtocolError(
                    f"Incoming JSON line exceeded {MAX_JSON_LINE_BYTES} bytes"
                )

            chunk = self._read_chunk(4096, deadline)
            self._rx_buf.extend(chunk)

    # -- Core JSON-Line RPC transport ---------------------------------------

    def call_raw(
        self,
        method: str,
        params: Mapping[str, Any] | None = None,
        *,
        timeout: float | None = None,
        idempotent: bool = True,
    ) -> dict[str, Any]:
        """Send one JSON-Line RPC request and return the decoded envelope dict.

        Automatically connects on demand and, when ``auto_reconnect=True``,
        recovers from broken-pipe disconnects (retrying idempotent calls or
        write-phase disconnects).
        """
        with self._lock:
            io_budget = self.io_timeout if timeout is None else float(timeout)
            max_tries = (1 + self.reconnect_attempts) if self.auto_reconnect else 1

            last_exc: Exception | None = None
            reconnecting = False
            for attempt in range(max_tries):
                if self._handle is None:
                    try:
                        self.connect()
                        if reconnecting:
                            self._reconnect_count += 1
                            reconnecting = False
                    except (C3BridgeConnectionError, C3BridgeTimeoutError) as exc:
                        last_exc = exc
                        if attempt + 1 >= max_tries:
                            raise
                        time.sleep(self.reconnect_delay * (attempt + 1))
                        continue

                req_id = self._next_id
                self._next_id += 1
                payload: dict[str, Any] = {"id": req_id, "method": method}
                if params is not None:
                    payload["params"] = dict(params)

                encoded = (
                    json.dumps(payload, separators=(",", ":"), ensure_ascii=True) + "\n"
                ).encode("utf-8")
                if len(encoded) > MAX_JSON_LINE_BYTES:
                    raise C3BridgeProtocolError(
                        f"Outgoing JSON line ({len(encoded)} B) exceeds {MAX_JSON_LINE_BYTES} B limit"
                    )

                deadline = time.monotonic() + max(0.001, io_budget)
                write_completed = False
                try:
                    self._write_all(encoded, deadline)
                    write_completed = True
                    raw_resp = self._read_line(deadline)
                except C3BridgeConnectionError as exc:
                    last_exc = exc
                    self.close()
                    can_retry = self.auto_reconnect and (attempt + 1 < max_tries) and (
                        idempotent or not write_completed
                    )
                    if not can_retry:
                        raise
                    reconnecting = True
                    if attempt > 0:
                        time.sleep(self.reconnect_delay)
                    continue
                except C3BridgeTimeoutError:
                    # Drop the desynced pipe stream so subsequent calls start clean.
                    self.close()
                    raise

                try:
                    envelope = json.loads(raw_resp.decode("utf-8"))
                except (UnicodeDecodeError, json.JSONDecodeError) as exc:
                    raise C3BridgeProtocolError(
                        f"Malformed JSON response from bridge: {exc}"
                    ) from exc

                if not isinstance(envelope, dict):
                    raise C3BridgeProtocolError(
                        f"Expected JSON object envelope, got {type(envelope).__name__}"
                    )

                resp_id = envelope.get("id")
                if resp_id is not None and resp_id != req_id:
                    raise C3BridgeProtocolError(
                        f"RPC response id mismatch: expected {req_id}, got {resp_id}"
                    )
                return envelope

            assert last_exc is not None
            raise last_exc

    def call(
        self,
        method: str,
        params: Mapping[str, Any] | None = None,
        *,
        timeout: float | None = None,
        idempotent: bool = True,
    ) -> dict[str, Any]:
        """Send one RPC and return its ``result`` dict, raising ``C3BridgeRPCError`` on error."""
        envelope = self.call_raw(method, params, timeout=timeout, idempotent=idempotent)
        if not envelope.get("ok"):
            err = envelope.get("error") or {}
            raise C3BridgeRPCError(
                method=method,
                code=int(err.get("code", -1)),
                reason=str(err.get("reason", "unknown_error")),
                detail=str(err.get("detail", "")),
                request_id=envelope.get("id"),
            )
        result = envelope.get("result")
        if not isinstance(result, dict):
            raise C3BridgeProtocolError(
                f"Expected 'result' object for {method}, got {type(result).__name__}"
            )
        return result

    # -- High-level RPC API matching XModBridgeAPI.pas ----------------------

    def ping(self, *, timeout: float | None = None) -> PingResult:
        """Health check, protocol/ABI version negotiation, and architecture probe."""
        return PingResult.from_dict(self.call("ping", timeout=timeout, idempotent=True))

    def get_state(
        self,
        *,
        include_entities: bool = True,
        player_id: int = -1,
        offset: int = 0,
        limit: int = 128,
        timeout: float | None = None,
    ) -> GameTickSnapshot:
        """Fetch the latest atomic double-buffered tick snapshot."""
        params = {
            "include_entities": bool(include_entities),
            "player_id": int(player_id),
            "offset": max(0, int(offset)),
            "limit": max(0, min(MAX_SNAPSHOT_UNITS, int(limit))),
        }
        return GameTickSnapshot.from_dict(
            self.call("get_state", params, timeout=timeout, idempotent=True)
        )

    def get_all_entities(
        self,
        *,
        player_id: int = -1,
        page_size: int = 256,
        timeout: float | None = None,
    ) -> GameTickSnapshot:
        """Fetch a snapshot and paginate through all matched entities."""
        page_size = max(1, min(MAX_SNAPSHOT_UNITS, int(page_size)))
        first = self.get_state(
            include_entities=True,
            player_id=player_id,
            offset=0,
            limit=page_size,
            timeout=timeout,
        )
        if len(first.entities) >= first.entities_matched:
            return first

        all_entities = list(first.entities)
        offset = len(all_entities)
        while offset < first.entities_matched:
            page = self.get_state(
                include_entities=True,
                player_id=player_id,
                offset=offset,
                limit=page_size,
                timeout=timeout,
            )
            if not page.entities:
                break
            all_entities.extend(page.entities)
            offset += len(page.entities)

        return GameTickSnapshot(
            tick=first.tick,
            snapshot_gen=first.snapshot_gen,
            monotonic_ms=first.monotonic_ms,
            game_time_sec=first.game_time_sec,
            speed_multiplier=first.speed_multiplier,
            map_width=first.map_width,
            map_height=first.map_height,
            game_mode=first.game_mode,
            paused=first.paused,
            is_network_game=first.is_network_game,
            is_replay=first.is_replay,
            local_player_id=first.local_player_id,
            state_checksum=first.state_checksum,
            players=first.players,
            entities_total=first.entities_total,
            entities_matched=first.entities_matched,
            entities_offset=0,
            entities=all_entities,
        )

    def issue_order(
        self,
        command: Union[str, CommandType, int],
        player_id: int,
        units: Union[int, Iterable[int], None] = None,
        *,
        target_x: float | None = None,
        target_y: float | None = None,
        target_z: float | None = None,
        target_handle: int | None = None,
        proto_id: int | None = None,
        param0: int | None = None,
        param1: int | None = None,
        execute_tick: int | None = None,
        flags: int | None = None,
        raise_on_reject: bool = True,
        timeout: float | None = None,
    ) -> OrderResult:
        """Submit a validated unit/building/economy command to the simulation queue.

        Accepts either a command name (e.g. ``"move"``, ``"attack_move"``,
        ``"attack_target"``, ``"train"``, ``"build"``, ``"gather"``,
        ``"research"``, ``"formation"``, ``"market_trade"``) or a
        :class:`CommandType` / integer ``1..15``.

        When ``raise_on_reject=True`` (default), server validation failures raise
        :class:`C3BridgeRPCError`. Set ``raise_on_reject=False`` to receive an
        :class:`OrderResult` with ``accepted=False``, ``validation_code``,
        ``reason``, and ``detail``.
        """
        params: dict[str, Any] = {"player_id": int(player_id)}
        if isinstance(command, CommandType):
            cmd_label = COMMAND_TYPE_TO_NAME.get(int(command), "")
            if cmd_label:
                params["command"] = cmd_label
            else:
                params["command_type"] = int(command)
        elif isinstance(command, int):
            cmd_label = COMMAND_TYPE_TO_NAME.get(command, "")
            if cmd_label:
                params["command"] = cmd_label
            else:
                params["command_type"] = command
        else:
            cmd_label = str(command).strip().lower()
            params["command"] = cmd_label

        unit_list = _normalize_units(units)
        if units is not None:
            params["units"] = unit_list

        if target_x is not None:
            params["target_x"] = float(target_x)
        if target_y is not None:
            params["target_y"] = float(target_y)
        if target_z is not None:
            params["target_z"] = float(target_z)
        if target_handle is not None:
            params["target_handle"] = int(target_handle)
        if proto_id is not None:
            params["proto_id"] = int(proto_id)
        if param0 is not None:
            params["param0"] = int(param0)
        if param1 is not None:
            params["param1"] = int(param1)
        if execute_tick is not None:
            params["execute_tick"] = int(execute_tick)
        if flags is not None:
            params["flags"] = int(flags)

        envelope = self.call_raw(
            "issue_order", params, timeout=timeout, idempotent=False
        )
        if envelope.get("ok"):
            result = envelope.get("result")
            if not isinstance(result, dict):
                raise C3BridgeProtocolError("Expected 'result' object for issue_order")
            return OrderResult.from_dict(result)

        err = envelope.get("error") or {}
        code = int(err.get("code", -1))
        reason = str(err.get("reason", "unknown_error"))
        detail = str(err.get("detail", ""))
        if raise_on_reject:
            raise C3BridgeRPCError(
                method="issue_order",
                code=code,
                reason=reason,
                detail=detail,
                request_id=envelope.get("id"),
            )
        return OrderResult(
            accepted=False,
            validation_code=code,
            command=cmd_label or str(command),
            queue_depth=0,
            cmd_stream_hash=0,
            reason=reason,
            detail=detail,
        )

    # -- Convenience order wrappers -----------------------------------------

    def move(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        target_x: float,
        target_y: float,
        *,
        target_z: float = 0.0,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "move",
            player_id,
            units,
            target_x=target_x,
            target_y=target_y,
            target_z=target_z,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def attack_move(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        target_x: float,
        target_y: float,
        *,
        target_z: float = 0.0,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "attack_move",
            player_id,
            units,
            target_x=target_x,
            target_y=target_y,
            target_z=target_z,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def attack_target(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        target_handle: int,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "attack_target",
            player_id,
            units,
            target_handle=target_handle,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def stop(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "stop",
            player_id,
            units,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def hold_position(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "hold_position",
            player_id,
            units,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def patrol(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        target_x: float,
        target_y: float,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "patrol",
            player_id,
            units,
            target_x=target_x,
            target_y=target_y,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def gather(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        target_handle: int,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "gather",
            player_id,
            units,
            target_handle=target_handle,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def build(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        proto_id: int,
        target_x: float,
        target_y: float,
        *,
        target_z: float = 0.0,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "build",
            player_id,
            units,
            proto_id=proto_id,
            target_x=target_x,
            target_y=target_y,
            target_z=target_z,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def train(
        self,
        player_id: int,
        building_handles: Union[int, Sequence[int]],
        proto_id: int,
        count: int = 1,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "train",
            player_id,
            building_handles,
            proto_id=proto_id,
            param0=int(count),
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def research(
        self,
        player_id: int,
        building_handles: Union[int, Sequence[int]],
        proto_id: int,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "research",
            player_id,
            building_handles,
            proto_id=proto_id,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def cancel_queue(
        self,
        player_id: int,
        building_handles: Union[int, Sequence[int]],
        slot: int = 0,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "cancel_queue",
            player_id,
            building_handles,
            param1=int(slot),
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def set_rally(
        self,
        player_id: int,
        building_handles: Union[int, Sequence[int]],
        target_x: float,
        target_y: float,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "set_rally",
            player_id,
            building_handles,
            target_x=target_x,
            target_y=target_y,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def formation(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        formation_id: int,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "formation",
            player_id,
            units,
            param0=int(formation_id),
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def market_trade(
        self,
        player_id: int,
        sell_resource: int,
        buy_resource: int,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "market_trade",
            player_id,
            None,
            param0=int(sell_resource),
            param1=int(buy_resource),
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def garrison(
        self,
        player_id: int,
        units: Union[int, Sequence[int]],
        target_handle: int,
        *,
        execute_tick: int = 0,
        flags: int = 0,
        raise_on_reject: bool = True,
    ) -> OrderResult:
        return self.issue_order(
            "garrison",
            player_id,
            units,
            target_handle=target_handle,
            execute_tick=execute_tick,
            flags=flags,
            raise_on_reject=raise_on_reject,
        )

    def get_stats(self, *, timeout: float | None = None) -> BridgeStats:
        """Fetch server RPC counters, queue depth, and ABI layout validity."""
        return BridgeStats.from_dict(
            self.call("get_stats", timeout=timeout, idempotent=True)
        )

    def list_plugins(self, *, timeout: float | None = None) -> list[PluginInfo]:
        """List all loaded native C-ABI DLL mods."""
        result = self.call("list_plugins", timeout=timeout, idempotent=True)
        plugins_raw = result.get("plugins") or []
        return [PluginInfo.from_dict(item) for item in plugins_raw]


# ---------------------------------------------------------------------------
# In-Process Win32 CreateNamedPipeW Mock Server (for --self-test & CI)
# ---------------------------------------------------------------------------


def _fnv1a_u32(data: bytes, seed: int = 0x811C9DC5) -> int:
    h = (seed if seed != 0 else 0x811C9DC5) & 0xFFFFFFFF
    for b in data:
        h ^= b
        h = (h * 0x01000193) & 0xFFFFFFFF
    return h


class _MockC3BridgePipeServer:
    """Faithful Win32 ``CreateNamedPipeW`` server mirroring ``XModBridgeAPI.pas``."""

    def __init__(self, pipe_name: str) -> None:
        self.pipe_name = pipe_name
        self._stop_event = _kernel32.CreateEventW(None, True, False, None)
        if not self._stop_event:
            raise OSError("CreateEventW failed for mock server stop event")
        self._ready_event = threading.Event()
        self._thread: threading.Thread | None = None
        self._state_lock = threading.Lock()

        # Simulation state matching XModBridgeAPI.pas self-test fixtures
        self.tick = 1200
        self.snapshot_gen = 42
        self.map_width = 1024.0
        self.map_height = 1024.0
        self.paused = False
        self.is_network_game = False
        self.is_replay = False
        self.controlled_player_mask = 0x00000001  # Player 0 only

        self.players: list[dict[str, Any]] = [
            {
                "player_id": 0,
                "team_id": 1,
                "nation_id": 4,
                "control_mode": int(ControlMode.EXTERNAL_AI),
                "flags": int(
                    PlayerFlags.ACTIVE | PlayerFlags.ALIVE | PlayerFlags.AI_CONTROLLED
                ),
                "name": "Prussia_c3ai",
                "population": 18,
                "pop_limit": 50,
                "unit_count": 3,
                "peasant_count": 1,
                "military_count": 1,
                "building_count": 1,
                "idle_peasants": 1,
                "score": 450,
                "base_x": 150.0,
                "base_y": 160.0,
                "resources": {
                    "wood": 2500,
                    "food": 1800,
                    "stone": 1200,
                    "gold": 900,
                    "iron": 400,
                    "coal": 300,
                },
            },
            {
                "player_id": 1,
                "team_id": 2,
                "nation_id": 7,
                "control_mode": int(ControlMode.BUILTIN_AI),
                "flags": int(PlayerFlags.ACTIVE | PlayerFlags.ALIVE),
                "name": "Russia_AI",
                "population": 20,
                "pop_limit": 50,
                "unit_count": 1,
                "peasant_count": 0,
                "military_count": 1,
                "building_count": 0,
                "idle_peasants": 0,
                "score": 410,
                "base_x": 850.0,
                "base_y": 860.0,
                "resources": {
                    "wood": 2000,
                    "food": 2000,
                    "stone": 1000,
                    "gold": 800,
                    "iron": 350,
                    "coal": 250,
                },
            },
        ]

        self.entities: list[dict[str, Any]] = [
            {
                "handle": 1001,
                "owner_id": 0,
                "type_id": 101,
                "kind": int(EntityKind.UNIT),
                "flags": int(
                    EntityFlags.PEASANT | EntityFlags.IDLE | EntityFlags.VISIBLE
                ),
                "order": 0,
                "x": 155.5,
                "y": 162.25,
                "z": 0.0,
                "hp": 60.0,
                "max_hp": 60.0,
                "build_progress": 1.0,
                "target_handle": 0,
                "queue_length": 0,
            },
            {
                "handle": 1002,
                "owner_id": 0,
                "type_id": 205,
                "kind": int(EntityKind.UNIT),
                "flags": int(EntityFlags.MILITARY | EntityFlags.VISIBLE),
                "order": 0,
                "x": 170.0,
                "y": 180.0,
                "z": 0.0,
                "hp": 110.0,
                "max_hp": 110.0,
                "build_progress": 1.0,
                "target_handle": 0,
                "queue_length": 0,
            },
            {
                "handle": 1003,
                "owner_id": 0,
                "type_id": 501,
                "kind": int(EntityKind.BUILDING),
                "flags": int(EntityFlags.BUILDING | EntityFlags.VISIBLE),
                "order": 0,
                "x": 150.0,
                "y": 160.0,
                "z": 0.0,
                "hp": 2500.0,
                "max_hp": 2500.0,
                "build_progress": 1.0,
                "target_handle": 0,
                "queue_length": 0,
            },
            {
                "handle": 2001,
                "owner_id": 1,
                "type_id": 205,
                "kind": int(EntityKind.UNIT),
                "flags": int(EntityFlags.MILITARY | EntityFlags.VISIBLE),
                "order": 0,
                "x": 840.0,
                "y": 850.0,
                "z": 0.0,
                "hp": 110.0,
                "max_hp": 110.0,
                "build_progress": 1.0,
                "target_handle": 0,
                "queue_length": 0,
            },
            {
                "handle": 3001,
                "owner_id": -1,
                "type_id": 901,
                "kind": int(EntityKind.RESOURCE),
                "flags": int(EntityFlags.VISIBLE),
                "order": 0,
                "x": 210.0,
                "y": 205.0,
                "z": 0.0,
                "hp": 1000.0,
                "max_hp": 1000.0,
                "build_progress": 1.0,
                "target_handle": 0,
                "queue_length": 0,
            },
        ]

        self.plugins: list[dict[str, Any]] = [
            {
                "plugin_id": "c3ai.selftest.plugin",
                "name": "C3AI SelfTest Mod",
                "author": "Cossacks-Deep",
                "version": "1.0.0",
                "capabilities": int(
                    PluginCapabilities.READ_STATE
                    | PluginCapabilities.ISSUE_ORDERS
                    | PluginCapabilities.REPLAY_SAFE
                ),
            }
        ]

        # Telemetry & fault-injection hooks for self-test
        self.requests_total = 0
        self.orders_accepted = 0
        self.orders_rejected = 0
        self.snapshots_published = 1
        self.connected_clients = 0
        self.cmd_stream_hash = 0x811C9DC5
        self.last_validation_code = int(ValidationCode.OK)
        self.accepted_orders: list[dict[str, Any]] = []

        self.drop_next_connection_after_one_req = False
        self.inject_delay_once_sec = 0.0

    def start(self) -> None:
        self._thread = threading.Thread(
            target=self._run_loop, name="MockC3BridgePipeServer", daemon=True
        )
        self._thread.start()
        if not self._ready_event.wait(timeout=3.0):
            raise RuntimeError("Mock named pipe server failed to start in time")

    def stop(self) -> None:
        _kernel32.SetEvent(self._stop_event)
        if self._thread is not None:
            self._thread.join(timeout=3.0)
            self._thread = None
        if self._stop_event:
            _kernel32.CloseHandle(self._stop_event)
            self._stop_event = None

    def _wait_io_or_stop(self, pipe: int, ov: _OVERLAPPED) -> tuple[bool, int]:
        handles = (wintypes.HANDLE * 2)(self._stop_event, ov.hEvent)
        res = _kernel32.WaitForMultipleObjects(2, handles, False, INFINITE)
        if res == WAIT_OBJECT_0 + 1:
            transferred = wintypes.DWORD(0)
            if _kernel32.GetOverlappedResult(
                pipe, ctypes.byref(ov), ctypes.byref(transferred), False
            ):
                return True, transferred.value
            return False, 0
        _cancel_overlapped(pipe, ov)
        return False, 0

    def _read_chunk(self, pipe: int) -> bytes | None:
        io_event = _kernel32.CreateEventW(None, True, False, None)
        if not io_event:
            return None
        try:
            buf = ctypes.create_string_buffer(4096)
            read_bytes = wintypes.DWORD(0)
            ov = _OVERLAPPED()
            ov.hEvent = io_event
            if _kernel32.ReadFile(
                pipe, buf, 4096, ctypes.byref(read_bytes), ctypes.byref(ov)
            ):
                n = read_bytes.value
                return buf.raw[:n] if n > 0 else None
            err = ctypes.get_last_error()
            if err == ERROR_IO_PENDING:
                ok, n = self._wait_io_or_stop(pipe, ov)
                return buf.raw[:n] if (ok and n > 0) else None
            return None
        finally:
            _kernel32.CloseHandle(io_event)

    def _write_all(self, pipe: int, data: bytes) -> bool:
        io_event = _kernel32.CreateEventW(None, True, False, None)
        if not io_event:
            return False
        try:
            offset = 0
            total = len(data)
            while offset < total:
                chunk = data[offset:]
                buf = (ctypes.c_char * len(chunk)).from_buffer_copy(chunk)
                written = wintypes.DWORD(0)
                _kernel32.ResetEvent(io_event)
                ov = _OVERLAPPED()
                ov.hEvent = io_event
                if _kernel32.WriteFile(
                    pipe, buf, len(chunk), ctypes.byref(written), ctypes.byref(ov)
                ):
                    offset += written.value
                else:
                    err = ctypes.get_last_error()
                    if err == ERROR_IO_PENDING:
                        ok, n = self._wait_io_or_stop(pipe, ov)
                        if not ok:
                            return False
                        offset += n
                    else:
                        return False
            return True
        finally:
            _kernel32.CloseHandle(io_event)

    def _run_loop(self) -> None:
        while _kernel32.WaitForSingleObject(self._stop_event, 0) != WAIT_OBJECT_0:
            pipe = _kernel32.CreateNamedPipeW(
                self.pipe_name,
                PIPE_ACCESS_DUPLEX | FILE_FLAG_OVERLAPPED,
                PIPE_TYPE_BYTE | PIPE_READMODE_BYTE | PIPE_WAIT,
                PIPE_UNLIMITED_INSTANCES,
                PIPE_IO_BUFFER_SIZE,
                PIPE_IO_BUFFER_SIZE,
                50,
                None,
            )
            if pipe == INVALID_HANDLE_VALUE:
                if _kernel32.WaitForSingleObject(self._stop_event, 50) == WAIT_OBJECT_0:
                    break
                continue

            self._ready_event.set()
            conn_event = _kernel32.CreateEventW(None, True, False, None)
            if not conn_event:
                _kernel32.CloseHandle(pipe)
                break

            try:
                ov = _OVERLAPPED()
                ov.hEvent = conn_event
                connected = False
                if _kernel32.ConnectNamedPipe(pipe, ctypes.byref(ov)):
                    connected = True
                else:
                    err = ctypes.get_last_error()
                    if err == ERROR_PIPE_CONNECTED:
                        connected = True
                    elif err == ERROR_IO_PENDING:
                        connected, _ = self._wait_io_or_stop(pipe, ov)

                if (
                    connected
                    and _kernel32.WaitForSingleObject(self._stop_event, 0) != WAIT_OBJECT_0
                ):
                    with self._state_lock:
                        self.connected_clients += 1
                    try:
                        self._serve_client(pipe)
                        _kernel32.FlushFileBuffers(pipe)
                    finally:
                        _kernel32.DisconnectNamedPipe(pipe)
                        with self._state_lock:
                            self.connected_clients -= 1
            finally:
                _kernel32.CloseHandle(conn_event)
                _kernel32.CloseHandle(pipe)

    def _serve_client(self, pipe: int) -> None:
        accum = bytearray()
        served_on_conn = 0
        while _kernel32.WaitForSingleObject(self._stop_event, 0) != WAIT_OBJECT_0:
            chunk = self._read_chunk(pipe)
            if chunk is None:
                break
            accum.extend(chunk)
            while True:
                idx = accum.find(b"\n")
                if idx == -1:
                    break
                raw_line = bytes(accum[:idx]).rstrip(b"\r").strip()
                del accum[: idx + 1]
                if not raw_line:
                    continue

                with self._state_lock:
                    delay = self.inject_delay_once_sec
                    if delay > 0.0:
                        self.inject_delay_once_sec = 0.0
                if delay > 0.0:
                    time.sleep(delay)

                resp = self._process_json_line(raw_line.decode("utf-8"))
                wire = (json.dumps(resp, separators=(",", ":")) + "\n").encode("utf-8")
                if not self._write_all(pipe, wire):
                    return

                served_on_conn += 1
                with self._state_lock:
                    should_drop = (
                        self.drop_next_connection_after_one_req and served_on_conn >= 1
                    )
                    if should_drop:
                        self.drop_next_connection_after_one_req = False
                if should_drop:
                    # Simulate server-side pipe recycle / disconnect
                    return

    def _error_resp(
        self, req_id: Any, code: int, reason: str, detail: str = ""
    ) -> dict[str, Any]:
        return {
            "id": req_id,
            "ok": False,
            "error": {"code": code, "reason": reason, "detail": detail},
        }

    def _process_json_line(self, line: str) -> dict[str, Any]:
        req = json.loads(line)
        req_id = req.get("id")
        method = str(req.get("method", "")).lower()
        params = req.get("params") or {}

        with self._state_lock:
            self.requests_total += 1
            now_ms = int(time.monotonic() * 1000)

            if method == "ping":
                arch = "x86_64" if ctypes.sizeof(ctypes.c_void_p) == 8 else "x86"
                return {
                    "id": req_id,
                    "ok": True,
                    "result": {
                        "pong": True,
                        "protocol_version": BRIDGE_PROTOCOL_VERSION,
                        "abi_version": BRIDGE_ABI_VERSION,
                        "arch": arch,
                        "pipe": self.pipe_name,
                        "tick": self.tick,
                        "monotonic_ms": now_ms,
                    },
                }

            if method == "get_state":
                include_entities = bool(params.get("include_entities", True))
                filter_player = int(params.get("player_id", -1))
                offset = max(0, int(params.get("offset", 0)))
                limit = max(0, min(MAX_SNAPSHOT_UNITS, int(params.get("limit", 128))))

                matched_entities: list[dict[str, Any]] = []
                if include_entities:
                    for ent in self.entities:
                        if filter_player >= 0 and ent["owner_id"] != filter_player:
                            continue
                        matched_entities.append(ent)
                page = matched_entities[offset : offset + limit]
                return {
                    "id": req_id,
                    "ok": True,
                    "result": {
                        "tick": self.tick,
                        "snapshot_gen": self.snapshot_gen,
                        "monotonic_ms": now_ms,
                        "game_time_sec": round(self.tick / 60.0, 3),
                        "speed_multiplier": 1.0,
                        "map_width": self.map_width,
                        "map_height": self.map_height,
                        "game_mode": int(GameMode.SKIRMISH),
                        "paused": self.paused,
                        "is_network_game": self.is_network_game,
                        "is_replay": self.is_replay,
                        "local_player_id": 0,
                        "state_checksum": 0xBE621F92,
                        "players": self.players,
                        "entities_total": len(self.entities),
                        "entities_matched": len(matched_entities),
                        "entities_offset": offset,
                        "entities": page,
                    },
                }

            if method == "issue_order":
                return self._handle_issue_order(req_id, params)

            if method == "get_stats":
                return {
                    "id": req_id,
                    "ok": True,
                    "result": {
                        "requests_total": self.requests_total,
                        "orders_accepted": self.orders_accepted,
                        "orders_rejected": self.orders_rejected,
                        "snapshots_published": self.snapshots_published,
                        "queue_depth": len(self.accepted_orders),
                        "queue_capacity": CMD_QUEUE_CAPACITY,
                        "connected_clients": self.connected_clients,
                        "plugins_loaded": len(self.plugins),
                        "cmd_stream_hash": self.cmd_stream_hash,
                        "last_validation_code": self.last_validation_code,
                        "abi_layout_valid": True,
                    },
                }

            if method == "list_plugins":
                return {
                    "id": req_id,
                    "ok": True,
                    "result": {"plugins": self.plugins},
                }

            return self._error_resp(
                req_id, 404, "unknown_method", f"Unknown RPC method: {method}"
            )

    def _handle_issue_order(
        self, req_id: Any, params: Mapping[str, Any]
    ) -> dict[str, Any]:
        cmd_name = str(params.get("command", "")).strip().lower()
        if cmd_name:
            cmd_type = int(COMMAND_NAME_TO_TYPE.get(cmd_name, CommandType.NONE))
        else:
            cmd_type = int(params.get("command_type", CommandType.NONE))

        player_id = int(params.get("player_id", 0))
        units = list(params.get("units") or [])
        target_x = float(params.get("target_x", 0.0))
        target_y = float(params.get("target_y", 0.0))
        target_z = float(params.get("target_z", 0.0))
        target_handle = int(params.get("target_handle", 0))
        proto_id = int(params.get("proto_id", 0))

        def reject(code: ValidationCode, detail: str) -> dict[str, Any]:
            self.orders_rejected += 1
            self.last_validation_code = int(code)
            return self._error_resp(
                req_id, int(code), VALIDATION_CODE_TO_REASON[code], detail
            )

        if self.is_replay:
            return reject(
                ValidationCode.REPLAY_LOCKED,
                "Replay playback is read-only; external orders rejected",
            )
        if self.is_network_game:
            return reject(
                ValidationCode.NETWORK_BLOCKED,
                "Multiplayer determinism guard blocks external AI bridge commands",
            )
        if self.paused:
            return reject(ValidationCode.GAME_PAUSED, "Simulation is paused")
        if cmd_type < CommandType.MOVE or cmd_type > CommandType.GARRISON:
            return reject(
                ValidationCode.INVALID_CMD, f"Unsupported command_type {cmd_type}"
            )
        if player_id < 0 or player_id >= len(self.players):
            return reject(ValidationCode.INVALID_PLAYER, "player_id out of range")
        if (self.controlled_player_mask & (1 << player_id)) == 0:
            return reject(
                ValidationCode.PLAYER_NOT_ALLOWED,
                f"Player {player_id} is not enabled in ControlledPlayerMask",
            )

        if len(units) > MAX_UNIT_HANDLES_PER_CMD:
            return reject(
                ValidationCode.TOO_MANY_UNITS,
                "unit_count exceeds C3_MAX_UNIT_HANDLES_PER_CMD (64)",
            )
        if cmd_type != CommandType.MARKET_TRADE and len(units) == 0:
            return reject(
                ValidationCode.NO_UNITS,
                f'Command "{COMMAND_TYPE_TO_NAME[cmd_type]}" requires at least 1 unit handle',
            )

        seen: set[int] = set()
        ent_by_handle = {e["handle"]: e for e in self.entities}
        for h in units:
            if h == 0 or h in seen:
                return reject(
                    ValidationCode.INVALID_HANDLE, f"Invalid or duplicate handle {h}"
                )
            seen.add(h)
            ent = ent_by_handle.get(h)
            if ent is None:
                return reject(
                    ValidationCode.OWNERSHIP_VIOLATION,
                    f"Unit handle {h} does not exist in active tick snapshot",
                )
            if ent["owner_id"] != player_id:
                return reject(
                    ValidationCode.OWNERSHIP_VIOLATION,
                    f"Unit handle {h} is owned by player {ent['owner_id']}, not player {player_id}",
                )

        if not (
            math.isfinite(target_x) and math.isfinite(target_y) and math.isfinite(target_z)
        ):
            return reject(
                ValidationCode.OUT_OF_BOUNDS, "Non-finite (NaN/Inf) target coordinate"
            )
        if cmd_type in (
            CommandType.MOVE,
            CommandType.ATTACK_MOVE,
            CommandType.PATROL,
            CommandType.BUILD,
            CommandType.SET_RALLY,
        ):
            if target_x < 0.0 or target_x > self.map_width:
                return reject(
                    ValidationCode.OUT_OF_BOUNDS,
                    f"target_x out of map bounds [0, {self.map_width:.1f}]",
                )
            if target_y < 0.0 or target_y > self.map_height:
                return reject(
                    ValidationCode.OUT_OF_BOUNDS,
                    f"target_y out of map bounds [0, {self.map_height:.1f}]",
                )

        if cmd_type in (
            CommandType.ATTACK_TARGET,
            CommandType.GATHER,
            CommandType.GARRISON,
        ) and target_handle == 0:
            return reject(
                ValidationCode.INVALID_PARAMS, "Command requires non-zero target_handle"
            )
        if cmd_type in (
            CommandType.BUILD,
            CommandType.TRAIN,
            CommandType.RESEARCH,
        ) and proto_id <= 0:
            return reject(ValidationCode.INVALID_PARAMS, "Command requires proto_id > 0")

        canonical_name = COMMAND_TYPE_TO_NAME[cmd_type]
        self.orders_accepted += 1
        self.last_validation_code = int(ValidationCode.OK)
        self.accepted_orders.append({"command": canonical_name, **dict(params)})
        hash_material = f"{cmd_type}:{player_id}:{units}:{target_handle}:{proto_id}".encode(
            "ascii"
        )
        self.cmd_stream_hash = _fnv1a_u32(hash_material, self.cmd_stream_hash)

        return {
            "id": req_id,
            "ok": True,
            "result": {
                "accepted": True,
                "validation_code": 0,
                "command": canonical_name,
                "queue_depth": len(self.accepted_orders),
                "cmd_stream_hash": self.cmd_stream_hash,
            },
        }


# ---------------------------------------------------------------------------
# End-to-End Self-Test Suite
# ---------------------------------------------------------------------------


def run_self_test() -> bool:
    """Spin up a real Win32 CreateNamedPipeW mock server and test C3BridgeClient."""
    pipe_name = f"{DEFAULT_PIPE_NAME}_py_selftest_{os.getpid()}_{int(time.time() * 1000) & 0xFFFF}"
    server = _MockC3BridgePipeServer(pipe_name)
    checks: list[str] = []

    def ok(msg: str) -> None:
        checks.append(msg)
        print(f"[PASS] {msg}")

    server.start()
    try:
        with C3BridgeClient(
            pipe_name,
            connect_timeout=3.0,
            io_timeout=1.5,
            auto_reconnect=True,
            reconnect_attempts=3,
            reconnect_delay=0.05,
        ) as client:
            # 1. ping
            pong = client.ping()
            assert isinstance(pong, PingResult)
            assert pong.pong is True
            assert pong.protocol_version == BRIDGE_PROTOCOL_VERSION
            assert pong.abi_version == BRIDGE_ABI_VERSION
            assert pong.tick == 1200
            assert pong.pipe == pipe_name
            ok(f"ping() -> arch={pong.arch}, proto=v{pong.protocol_version}, tick={pong.tick}")

            # 2. get_state (full, player filter, pagination, macro-only)
            snap = client.get_state(include_entities=True, player_id=-1, offset=0, limit=128)
            assert isinstance(snap, GameTickSnapshot)
            assert snap.tick == 1200 and snap.snapshot_gen == 42
            assert len(snap.players) == 2
            p0 = snap.get_player(0)
            assert p0 is not None and isinstance(p0, PlayerSnapshot)
            assert p0.name == "Prussia_c3ai"
            assert p0.wood == 2500 and p0.resources["gold"] == 900 and p0.resources.coal == 300
            assert len(snap.entities) == 5
            assert isinstance(snap.entities[0], EntitySnapshot)
            assert snap.entities[0].is_peasant and snap.entities[0].is_idle
            ok("get_state() full snapshot & typed dataclasses verified")

            p0_page = client.get_state(player_id=0, offset=1, limit=2)
            assert p0_page.entities_matched == 3
            assert p0_page.entities_offset == 1
            assert [e.handle for e in p0_page.entities] == [1002, 1003]

            all_p0 = client.get_all_entities(player_id=0, page_size=2)
            assert [e.handle for e in all_p0.entities] == [1001, 1002, 1003]

            macro_only = client.get_state(include_entities=False)
            assert len(macro_only.entities) == 0 and len(macro_only.players) == 2
            ok("get_state() player filtering, pagination, get_all_entities(), and macro-only mode verified")

            # 3. issue_order: all required command types + extra wrappers
            res = client.move(0, [1001, 1002], 412.5, 518.25)
            assert isinstance(res, OrderResult) and res.accepted and res.command == "move"

            res = client.attack_move(0, [1002], 600.0, 620.0)
            assert res.accepted and res.command == "attack_move"

            res = client.attack_target(0, [1002], target_handle=2001)
            assert res.accepted and res.command == "attack_target"

            res = client.train(0, 1003, proto_id=101, count=5)
            assert res.accepted and res.command == "train"

            res = client.build(0, [1001], proto_id=502, target_x=220.0, target_y=240.0)
            assert res.accepted and res.command == "build"

            res = client.gather(0, [1001], target_handle=3001)
            assert res.accepted and res.command == "gather"

            res = client.research(0, 1003, proto_id=701)
            assert res.accepted and res.command == "research"

            res = client.formation(0, [1002], formation_id=2)
            assert res.accepted and res.command == "formation"

            res = client.market_trade(0, sell_resource=0, buy_resource=3)
            assert res.accepted and res.command == "market_trade"

            res = client.stop(0, [1002])
            assert res.accepted and res.command == "stop"

            res = client.hold_position(0, [1002])
            assert res.accepted and res.command == "hold_position"

            res = client.patrol(0, [1002], 300.0, 310.0)
            assert res.accepted and res.command == "patrol"

            res = client.cancel_queue(0, 1003, slot=0)
            assert res.accepted and res.command == "cancel_queue"

            res = client.set_rally(0, 1003, 180.0, 190.0)
            assert res.accepted and res.command == "set_rally"

            res = client.garrison(0, [1001], target_handle=1003)
            assert res.accepted and res.command == "garrison"

            assert res.queue_depth == 15
            ok(
                "issue_order() verified all 15 commands (move, attack_move, attack_target, "
                "train, build, gather, research, formation, market_trade, +6 more)"
            )

            # 4. Validation error handling (both raising and non-raising)
            try:
                client.move(0, [2001], 300.0, 300.0)
                raise AssertionError("Expected C3BridgeRPCError for ownership_violation")
            except C3BridgeRPCError as exc:
                assert exc.code == ValidationCode.OWNERSHIP_VIOLATION
                assert exc.reason == "ownership_violation"

            rej = client.move(0, [1001], 9999.0, 100.0, raise_on_reject=False)
            assert not rej.accepted
            assert rej.validation_code == ValidationCode.OUT_OF_BOUNDS
            assert rej.reason == "out_of_bounds"

            rej_params = client.train(0, 1003, proto_id=0, raise_on_reject=False)
            assert not rej_params.accepted
            assert rej_params.validation_code == ValidationCode.INVALID_PARAMS
            ok("validation guard rejections (ownership_violation, out_of_bounds, invalid_params) verified")

            # 5. get_stats & list_plugins
            stats = client.get_stats()
            assert isinstance(stats, BridgeStats)
            assert stats.orders_accepted == 15
            assert stats.orders_rejected == 3
            assert stats.queue_depth == 15
            assert stats.plugins_loaded == 1
            assert stats.abi_layout_valid is True
            ok(
                f"get_stats() -> requests={stats.requests_total}, "
                f"accepted={stats.orders_accepted}, rejected={stats.orders_rejected}, "
                f"hash=0x{stats.cmd_stream_hash:08X}"
            )

            plugins = client.list_plugins()
            assert len(plugins) == 1 and isinstance(plugins[0], PluginInfo)
            assert plugins[0].plugin_id == "c3ai.selftest.plugin"
            assert plugins[0].version == "1.0.0"
            ok(f"list_plugins() -> {plugins[0].plugin_id} v{plugins[0].version}")

            # 6. Automatic reconnect after server recycles the pipe handle
            server.drop_next_connection_after_one_req = True
            _ = client.ping()  # Server closes connection immediately after replying
            time.sleep(0.03)
            recovered = client.ping()
            assert recovered.pong is True
            assert client.reconnect_count >= 1
            ok(f"automatic reconnect after broken pipe verified (reconnects={client.reconnect_count})")

            # 7. Overlapped I/O timeout enforcement & recovery
            server.inject_delay_once_sec = 0.35
            try:
                client.ping(timeout=0.1)
                raise AssertionError("Expected C3BridgeTimeoutError")
            except C3BridgeTimeoutError:
                pass
            time.sleep(0.4)
            after_timeout = client.ping(timeout=1.5)
            assert after_timeout.pong is True
            ok("overlapped I/O timeout enforcement and post-timeout recovery verified")
    finally:
        server.stop()

    print(f"SELF-TEST PASSED ({len(checks)}/{len(checks)} checks)")
    return True


def _main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Cossacks 3 Native AI Bridge Python SDK (Win32 Named Pipe, stdlib only)"
    )
    parser.add_argument(
        "--pipe",
        default=DEFAULT_PIPE_NAME,
        help=f"Named pipe path (default: {DEFAULT_PIPE_NAME})",
    )
    parser.add_argument(
        "--self-test",
        action="store_true",
        help="Run end-to-end round-trip self-test against a Win32 CreateNamedPipeW mock server",
    )
    parser.add_argument(
        "--ping",
        action="store_true",
        help="Connect to a running Cossacks 3 bridge and print ping + stats",
    )
    parser.add_argument(
        "--state",
        action="store_true",
        help="Connect to a running Cossacks 3 bridge and print current tick state summary",
    )
    args = parser.parse_args(argv)

    if args.self_test:
        return 0 if run_self_test() else 1

    if args.ping or args.state:
        with C3BridgeClient(args.pipe) as client:
            if args.ping:
                print(client.ping())
                print(client.get_stats())
            if args.state:
                snap = client.get_state(limit=16)
                print(
                    f"tick={snap.tick} gen={snap.snapshot_gen} map={snap.map_width}x{snap.map_height} "
                    f"players={len(snap.players)} entities={len(snap.entities)}/{snap.entities_total}"
                )
                for p in snap.players:
                    print(
                        f"  P{p.player_id} {p.name!r}: pop={p.population}/{p.pop_limit} "
                        f"res={p.resources.to_dict()}"
                    )
        return 0

    parser.print_help()
    return 0


if __name__ == "__main__":
    sys.exit(_main())
