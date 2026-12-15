# Cossacks 3 Modding & External AI Guide (Act 2)

This guide covers all supported ways to build, package, load, and verify mods and external AI bots for the **Cossacks 3 Act 2** engine (`Win64` Free Pascal 3.2.2 and `Win32` Delphi 7.1):

1. **Legacy `.script` & Virtual Filesystem (VFS) Override Modding** (`OSWApplicationFileIO.pas`, `OSWMod.pas`, `OSWPak.pas`, `XDMScript.pas`)
2. **Modern `mod.ini` Manifests & Deterministic Load Order** (`src/engine_ext/XModManager.pas`)
3. **Native DLL C-ABI Plugins & Named-Pipe `c3ai` Bots** (`src/engine_ext/XModBridgeAPI.pas` + `c3ai/bridge_client.py`)
4. **Read-Only Mod Inspection & Conflict Matrix** (`tools/inspect_mods.py`)

For deeper wire-protocol and C11 struct layouts, see [`docs/features/MOD_AND_AI_API.md`](features/MOD_AND_AI_API.md). For engine architecture, see [`docs/ARCHITECTURE.md`](ARCHITECTURE.md).

---

## 1. Legacy `.script` & VFS Override Modding

Cossacks 3 loads nearly all game data, UI definitions, textures, models, localization strings, and DelphiScript (`.script` / `.inc`) source files through `TOSWApplicationFileIO` (`src/framework/OSWApplicationFileIO.pas`).

### 1.1 Virtual Filesystem Resolution Order

When the engine calls `CreateFileStream(Path, ...)` or `FileStreamExists(Path)`, lookup proceeds in strict precedence order:

```mermaid
flowchart LR
    Req["Engine requests e.g. data/scripts/lib/unit.script"]
    ModHook["1. Active Mod Library (mods/) — reverse order: last enabled mod wins"]
    DlcHook["2. DLC Library (dlcs/) — reverse order"]
    PakHook["3. Mounted .pak Archives (TOSWPakCollection: PACK / PACZ)"]
    Disk["4. Loose Game Directory on Disk"]

    Req --> ModHook -->|miss| DlcHook -->|miss| PakHook -->|miss| Disk
```

Key implementation details in `src/framework/OSWMod.pas`:
- `TOSWModLibrary.FileExists` normalizes path separators and leading `./`, then scans enabled mods **backwards** (`for I := FItems.Count - 1 downto 0`) using case-insensitive matching (`SameText`).
- Therefore, **the last-loaded enabled mod wins** whenever two mods provide the same relative path (e.g., `Data\Scripts\Lib\Unit.script` vs `data/scripts/lib/unit.script`).
- Paths inside a mod folder mirror the game's root directory layout:

```text
mods/MyBalanceMod/
├── mod.ini                          # Manifest (modern INI or legacy section.begin)
├── data/
│   ├── scripts/
│   │   ├── dmscript.global          # Optional additive global constants/classes/vars
│   │   ├── dmscript.source          # Optional framework script registration
│   │   └── lib/
│   │       ├── unit.script          # Overrides vanilla unit.script
│   │       └── my_mod_hooks.script  # New script unit registered via dmscript.source
│   ├── game/var/
│   │   └── objcustom.cfg            # Unit/building balance overrides
│   ├── actors/                      # Model/actor libraries (.lib, .osm, .oss)
│   ├── gui/                         # Menu/HUD layouts (.aix, .inc)
│   └── locale/                      # Localization tables (.lng)
├── scripts/                         # Editor/helper .inc overrides (optional)
└── my_assets.pak                    # Optional OSWPak archive (PACK / PACZ)
```

### 1.2 How `.script` & `dmscript.global` Merging Works

In `src/game/XDMScript.pas`, global definitions and framework script lists have special additive merge behavior across enabled mods:

- **`TXDMScript.LoadGlobalFromMods`** iterates enabled mods in **forward** order (`0 .. Count - 1`), loading each mod's `dmscript.global` to register new global constants, classes, and variables (or update existing constants).
- **`TXDMScript.LoadFrameworkFromMods`** merges each enabled mod's `files`, `protected`, `private`, `serialized`, and `serialproc` lists from its framework manifest (`dmscript.source` / `dmscript.global` section 2) without duplicating already-registered entries.
- **Individual `.script` and `.inc` files are NOT text-merged**: when the DelphiScript compiler (`TDSManager`) opens a `.script` file via VFS, only the single winning mod's copy is read.

> [!TIP]
> **Minimize `.script` conflicts:** Place your new logic in a uniquely named script file (e.g., `data/scripts/lib/my_mod_core.script`) and register it via `dmscript.source` instead of copying and editing large vanilla files like `unit.script` or `country.script` whenever possible.

### 1.3 Legacy `mod.ini` & `mods.ini` Formats

Vanilla Cossacks 3 (`TOSWModDat` in `src/framework/OSWMod.pas`) stores Steam Workshop / legacy mod metadata in `TOSWParserEx` block syntax:

```text
section.begin
   publishedfileid = 0
   contentfolder = mods\MyLegacyMod
   title = My Legacy Mod
   description : struct.begin
      [*] = ;Short description of the mod
   struct.end
   tags = Balance,Nation
section.end
```

Enabled state and load order in vanilla installations are persisted in `mods/mods.ini`:

```text
section.begin
   mods : struct.begin
      [*] : struct.begin
         dir = mods\BasePatch
         dis = false
      struct.end
      [*] : struct.begin
         dir = mods\MyLegacyMod
         dis = false
      struct.end
   struct.end
section.end
```

### 1.4 `.pak` Archives (`OSWPak`)

Cossacks 3 packages assets in `OSWPak` archives (`src/framework/OSWPak.pas`):
- 24-byte header: 4-byte signature (`PACK` uncompressed or `PACZ` compressed), 32-bit `Encrypted` flag, 64-bit `TableOffset`, and 64-bit `EntryCount`.
- File table entries store `(Offset, Size, NameLength, Flags)` followed by the virtual relative filename; when `Encrypted > 0`, table bytes are obfuscated with a 16-byte rotating XOR key (`PakKey`).
- Loose mod files take precedence over `.pak` packages mounted by `TOSWApplicationFileIO`.

---

## 2. Modern `mod.ini` Manifests & Load Order (`XModManager.pas`)

Act 2 introduces `src/engine_ext/XModManager.pas` — a dual-compiler (`Win64` FPC 3.2.2 + `Win32` Delphi 7.1) dependency-aware mod manager that complements `OSWMod.pas` with semantic versioning, deterministic topological load ordering, and fast file-level override diagnostics.

### 2.1 Modern `mod.ini` Format

Create a `mod.ini` in the root of your mod folder using standard INI syntax (`[mod]`, `[manifest]`, `[metadata]`, or `[dependencies]` sections — or flat `Key = Value` lines):

```ini
[mod]
Id = prussia_rework
Name = Prussia Tactical Rework
Version = 1.2.0
Author = YourName
Description = Rebalances Prussian line infantry and cavalry formations.
MinEngineVersion = 2.0.0
Enabled = true

[dependencies]
Requires = community_core >= 1.0.0, extended_nations >= 0.4.0
LoadAfter = ui_scale_pack
Conflicts = legacy_prussia_overhaul
```

#### Supported Manifest Keys

| Key | Format | Required | Description |
|---|---|---:|---|
| `Id` | Normalized slug (`[a-z0-9._-]`) | Recommended | Unique mod identifier (`NormalizeModId` lowercases and converts spaces to `_`; falls back to folder name). |
| `Name` / `Title` | String | Recommended | Human-readable display name (`Title` accepted from legacy manifests). |
| `Version` | SemVer `Major.Minor.Patch` | Recommended | Mod semantic version (`1.2` is accepted as `1.2.0`). |
| `Author` | String | No | Author or team name (legacy `ownersteamid` maps to `Steam:<id>`). |
| `Description` | String | No | Short summary of mod changes. |
| `MinEngineVersion` | SemVer `Major.Minor.Patch` | No | Minimum required Act 2 engine version (default engine version is `2.0.0`). |
| `Requires` | Comma/semicolon list | No | Hard dependencies with optional SemVer constraints: `=`, `==`, `>=`, `>`, `<=`, `<` (e.g., `core_lib >= 1.1.0, core_lib < 2.0.0`). |
| `LoadAfter` | Comma/semicolon list | No | Soft ordering hints: if the listed mod is present and enabled, load this mod after it (does not fail if absent). |
| `Conflicts` | Comma/semicolon list | No | Explicit incompatibilities (checked symmetrically — if A declares conflict with B, both A and B are flagged). |
| `Enabled` | Boolean (`true`/`false`/`1`/`0`) | No | Default `true`. Disabled mods are skipped during load-order resolution. |

> [!NOTE]
> **Full Backward Compatibility:** `XModManager.pas` automatically detects and loads legacy `section.begin` `mod.ini` files (`Manifest.IsLegacy = True`) and manifest-less legacy mod folders without requiring any migration.

### 2.2 Deterministic Load Order & Diagnostics

`TModManager.ResolveLoadOrder` (or standalone `ResolveModLoadOrder`) resolves active mods using **Kahn's Topological Sort** with deterministic lexicographical tie-breaking:

1. **Validation pass** emits structured `TModDiagnostic` records (`mdsInfo`, `mdsWarning`, `mdsError`):
   - `mdkDuplicateId`: Two discovered mods share the same normalized `Id`.
   - `mdkEngineTooOld`: `MinEngineVersion` exceeds the running engine version.
   - `mdkMissingDependency` / `mdkDisabledDependency`: A `Requires` target is absent or disabled.
   - `mdkVersionMismatch`: An installed dependency fails a SemVer constraint (`>=`, `<`, `=`, etc.).
   - `mdkConflict`: Two enabled mods declare an explicit incompatibility.
2. **Dependency & ordering edges**:
   - Every `Requires` entry adds a directed edge `Dependency -> Dependent`.
   - Every `LoadAfter` entry targeting an enabled mod adds a directed edge `Target -> Mod`.
3. **Cycle detection (`mdkCycle`)**: If a cycle exists (`A -> B -> A`), resolution fails cleanly (`Success = False`) and extracts the exact participating `CycleModIds`.
4. **VFS Overlay Index (`BuildVirtualFileIndex`)**:
   - Builds a sorted `TVirtualFileIndex` with `O(log N)` lookup via `FindVirtualFile(Index, RelPath, Entry)`.
   - Tracks `WinningModId`, `WinningFullPath`, `OverriddenModIds`, and `HasOverrideConflict` for every canonical relative path.
   - Call `GetOverrideConflicts(Index)` or `FormatVirtualFileReport(Index)` to inspect runtime overrides.

### 2.3 Pascal Host Usage Example

```pascal
var
  Mgr: TModManager;
  LoadRes: TModLoadOrderResult;
  VfsIdx: TVirtualFileIndex;
  Entry: TVirtualFileEntry;
begin
  Mgr := TModManager.Create(DefaultEngineVersion);
  try
    Mgr.DiscoverModsInDirectory('mods');
    LoadRes := Mgr.ResolveLoadOrder;
    if not LoadRes.Success then
    begin
      WriteLn(FormatLoadOrderReport(LoadRes));
      Exit;
    end;

    VfsIdx := Mgr.BuildVirtualFileIndex(LoadRes);
    if FindVirtualFile(VfsIdx, 'data/scripts/lib/unit.script', Entry) then
      WriteLn('Resolved unit.script -> ', Entry.WinningFullPath);
  finally
    Mgr.Free;
  end;
end;
```

You can also run the built-in unit verification via `XModManager.RunModManagerSelfTest(Report)`.

---

## 3. Native DLL C-ABI Plugins & Named-Pipe `c3ai` Bots

Act 2 replaces fragile memory-patching / DLL-injection approaches with `src/engine_ext/XModBridgeAPI.pas`, providing two official, determinism-guarded integration channels backed by the same validation pipeline:

```mermaid
flowchart TB
    subgraph Engine["Cossacks 3 Simulation Thread"]
        Pop["Start of tick: PopCommand() — 1024-slot validated ring buffer"]
        Sim["Deterministic Game Simulation"]
        Pub["End of tick: PublishSnapshot() — double-buffered 33,888 B + FNV-1a checksum"]
        Tick["DispatchPluginTick() — calls native C-ABI DLL C3Mod_OnTick"]
        Pop --> Sim --> Pub --> Tick
    end

    subgraph Bridge["TC3ModBridgeServer (XModBridgeAPI.pas)"]
        Guard["Command Validation & Determinism Guard"]
        Pipe["TC3PipeServerThread — Overlapped Win32 Named Pipe"]
    end

    DLL["Native C-ABI Mod DLL (C / C++ / Rust / Pascal)"]
    Bot["External AI Bot (c3ai/bridge_client.py / Python / RL / LLM)"]

    Tick --> DLL
    DLL -->|"C3ModHostAPI.submit_command"| Guard
    Pub -.->|"Tear-free snapshot"| Pipe
    Pipe <-->|"\\.\pipe\cossacks3_ai_bridge (JSON-Line)"| Bot
    Pipe --> Guard
    Guard --> Pop
```

### 3.1 Writing a Native DLL C-ABI Plugin

Native DLL mods run in-process with zero serialization overhead and use **identical 8-byte aligned packed struct layouts** on both `Win64` (`cossacks64.exe`) and `Win32` (`cossacks.exe`), verified at runtime by `C3BridgeVerifyABILayout`.

#### Required & Optional DLL Exports (`__cdecl`)

| Export | Signature | Required | Purpose |
|---|---|---:|---|
| `C3Mod_QueryInfo` | `int32_t __cdecl (C3ModPluginInfo* out_info)` | Yes | Populates `plugin_id`, `name`, `author`, semver, and capability flags (`C3_CAP_*`). Return `0` on success. |
| `C3Mod_Init` | `int32_t __cdecl (const C3ModHostAPI* host)` | Yes | Receives host callbacks (`get_snapshot`, `submit_command`, `get_stats`, `log_message`). Return `0` on success. |
| `C3Mod_OnTick` | `void __cdecl (const C3GameTickSnapshot* snapshot)` | No | Called synchronously after `PublishSnapshot` on each simulation tick. |
| `C3Mod_Shutdown` | `void __cdecl (void)` | No | Called before `FreeLibrary` during clean engine shutdown. |

#### Exact C-ABI Struct Sizes

| Struct | Size (bytes) | Notes |
|---|---:|---|
| `C3BridgeHeader` | `32` | Magic `0x47423343` (`"C3BG"`), ABI v1, `struct_size`, `flags`, `tick_number`, `monotonic_ms` |
| `C3PlayerSnapshot` | `128` | 6 resources (`wood`, `food`, `stone`, `gold`, `iron`, `coal`), pop, counts, `base_center_x/y`, `name[32]` |
| `C3EntitySnapshot` | `64` | `handle`, `owner_id`, `type_id`, `entity_kind`, `flags`, `order_code`, XYZ, HP/MaxHP, build progress, queue |
| `C3GameTickSnapshot` | `33888` | Header + world metadata + `players[8]` + `entities[512]` + deterministic `state_checksum` |
| `C3UnitCommand` | `352` | Header + order fields + `unit_handles[64]` |
| `C3ModPluginInfo` | `320` | Header + version + capability bitmask + UTF-8/ASCII metadata strings |
| `C3BridgeStats` | `64` | Request/accept/reject/snapshot counters, queue depth, rolling `cmd_stream_hash` |

#### Minimal C Plugin Skeleton

Include the C11 header definitions from [`docs/features/MOD_AND_AI_API.md`](features/MOD_AND_AI_API.md#c11-header-reference-c3_mod_bridgeh):

```c
#include <string.h>
#include "c3_mod_bridge.h"

static C3ModHostAPI g_host;

__declspec(dllexport) int32_t __cdecl C3Mod_QueryInfo(C3ModPluginInfo* out_info) {
    if (!out_info) return -1;
    memset(out_info, 0, sizeof(*out_info));
    out_info->header.magic = C3_BRIDGE_MAGIC;
    out_info->header.abi_version = C3_BRIDGE_ABI_VERSION;
    out_info->header.struct_size = sizeof(C3ModPluginInfo);
    out_info->version_major = 1;
    out_info->capabilities = C3_CAP_READ_STATE | C3_CAP_TICK_HOOK | C3_CAP_REPLAY_SAFE;
    strncpy(out_info->plugin_id, "sample_telemetry", sizeof(out_info->plugin_id) - 1);
    strncpy(out_info->name, "Sample Telemetry Plugin", sizeof(out_info->name) - 1);
    strncpy(out_info->author, "Modder", sizeof(out_info->author) - 1);
    return 0;
}

__declspec(dllexport) int32_t __cdecl C3Mod_Init(const C3ModHostAPI* host) {
    if (!host || host->abi_version != C3_BRIDGE_ABI_VERSION) return -1;
    g_host = *host;
    g_host.log_message(g_host.host_context, 0, "sample_telemetry initialized");
    return 0;
}

__declspec(dllexport) void __cdecl C3Mod_OnTick(const C3GameTickSnapshot* snap) {
    if (!snap || (snap->header.tick_number % 600) != 0) return;
    g_host.log_message(g_host.host_context, 0, "10-second tick heartbeat");
}

__declspec(dllexport) void __cdecl C3Mod_Shutdown(void) {
    memset(&g_host, 0, sizeof(g_host));
}
```

> [!IMPORTANT]
> **Architecture Matching:** Build an `x86_64` DLL for `cossacks64.exe` and a 32-bit `x86` DLL for `cossacks.exe`. Keep `C3Mod_OnTick` non-blocking (microseconds per tick) because it executes on the simulation thread.

### 3.2 Building Out-of-Process `c3ai` Bots with `c3ai/bridge_client.py`

For Python bots, LLM/RL agents, or telemetry dashboards, use `c3ai/bridge_client.py` — a pure-stdlib Windows Named Pipe client SDK (`ctypes` bindings to `kernel32.dll` with overlapped I/O timeouts and automatic reconnect) speaking JSON-Line RPC over `\\.\pipe\cossacks3_ai_bridge`.

#### Verify the Client SDK Offline

Run the built-in self-test (spawns an in-process Win32 `CreateNamedPipeW` mock server and exercises every RPC, timeout, reconnect, and validation guard):

```powershell
python c3ai/bridge_client.py --self-test
```

#### Writing a Bot Using `C3BridgeClient`

```python
"""Minimal Act 2 external AI bot using c3ai/bridge_client.py."""

import time
from c3ai.bridge_client import (
    C3BridgeClient,
    C3BridgeRPCError,
    DEFAULT_PIPE_NAME,
    ValidationCode,
)


def run_bot(player_id: int = 0) -> None:
    with C3BridgeClient(
        pipe_name=DEFAULT_PIPE_NAME,
        connect_timeout=5.0,
        io_timeout=2.0,
        auto_reconnect=True,
    ) as bridge:
        hello = bridge.ping()
        print(f"Connected to Cossacks 3 ({hello.arch}) protocol v{hello.protocol_version} @ tick {hello.tick}")

        last_tick = -1
        while True:
            # Paginate all units/buildings owned by our player
            snap = bridge.get_all_entities(player_id=player_id)
            if snap.tick == last_tick or snap.paused or snap.is_replay:
                time.sleep(1.0 / 30.0)
                continue
            last_tick = snap.tick

            me = snap.get_player(player_id)
            if me is None or not me.is_alive:
                break

            # 1. Keep idle production buildings training peasants (example proto_id=101)
            idle_buildings = [
                e.handle for e in snap.entities
                if e.is_building and not e.is_under_construction and e.queue_length == 0
            ]
            if idle_buildings and me.food >= 100 and me.population < me.pop_limit:
                res = bridge.train(
                    player_id,
                    idle_buildings[0],
                    proto_id=101,
                    count=1,
                    raise_on_reject=False,
                )
                if not res.accepted and res.validation_code != ValidationCode.RATE_LIMITED:
                    print(f"Train rejected [{res.validation_code}]: {res.reason} ({res.detail})")

            # 2. Send military army toward map center when >= 20 strong
            army = [e.handle for e in snap.entities if e.is_military]
            if len(army) >= 20 and snap.tick % 120 == 0:
                try:
                    bridge.attack_move(
                        player_id,
                        army[:64],
                        snap.map_width * 0.5,
                        snap.map_height * 0.5,
                    )
                except C3BridgeRPCError as exc:
                    print(f"Order rejected: {exc}")

            time.sleep(1.0 / 30.0)


if __name__ == "__main__":
    run_bot(player_id=0)
```

#### Available `C3BridgeClient` Methods

- **Session & Health**: `connect()`, `close()`, `reconnect()`, `ping() -> PingResult`, `get_stats() -> BridgeStats`, `list_plugins() -> list[PluginInfo]`
- **State Observation**: `get_state(include_entities=True, player_id=-1, offset=0, limit=128) -> GameTickSnapshot`, `get_all_entities(player_id=-1, page_size=256) -> GameTickSnapshot`
- **Validated Commands** (all return `OrderResult`, up to 64 unit handles per order):
  - Movement & combat: `move`, `attack_move`, `attack_target`, `stop`, `hold_position`, `patrol`, `formation`
  - Economy & production: `gather`, `build`, `train`, `research`, `cancel_queue`, `set_rally`, `market_trade`, `garrison`
  - Generic escape hatch: `issue_order(command, player_id, units, ...)`

### 3.3 Determinism & Safety Guards

Every command from either a native DLL or the Named Pipe must pass `ValidateCommandLocked` before entering the simulation queue:

| Guard | Default Policy | Rejection Code |
|---|---|---:|
| Ownership check | Every handle in `units` must exist in the active snapshot and belong to `player_id` | `108` (`ownership_violation`) |
| Map bounds & finite floats | `NaN`/`Inf` or targets outside `[0..MapWidth, 0..MapHeight]` rejected | `109` (`out_of_bounds`) |
| Replay read-only lock | Replays (`is_replay = true`) reject all mutations | `111` (`replay_playback_read_only`) |
| Multiplayer guard | Network matches (`is_network_game = true`) reject external AI orders by default | `112` (`multiplayer_determinism_guard`) |
| Pause guard | Commands blocked while paused (`AllowPausedCommands = False`) | `113` (`game_paused`) |
| Rate limiting | Max `120` commands/sec and `16` commands/tick per player | `116` (`rate_limited`) |
| Deterministic hash | Accepted orders are tagged `REPLAY_RECORDED` and folded into a rolling FNV-1a `cmd_stream_hash` (identical on Win32 and Win64) | `0` (`ok`) |

---

## 4. Checking Mod Conflicts Safely with `tools/inspect_mods.py`

Before launching a modded game or publishing a mod pack, run `tools/inspect_mods.py` to audit installed mods and detect cross-mod file overrides.

### 4.1 Strict Read-Only Guarantee

`tools/inspect_mods.py` is **100% read-only** whenever inspecting `--mods-dir`: it never creates, modifies, or deletes any files inside your `mods/` folder or Steam Workshop directory. It uses only the Python standard library and can inspect:
- Modern Act 2 `mod.ini` manifests (`[mod]` / `[dependencies]`)
- Legacy Cossacks 3 `mod.ini` files (`section.begin` / `struct.begin`)
- Manifest-less legacy mod folders (`data/`, `scripts/`, `.script`, `.pak`, `.dll`)
- Steam Workshop directories (e.g., `SteamLibrary\steamapps\workshop\content\333420`)
- `OSWPak` `.pak` archives (`PACK` and `PACZ`, both unencrypted and XOR-encrypted entry tables)
- Effective load order from `mods.ini` / `load_order.ini` or manifest priority

### 4.2 Common Commands

```powershell
# Inspect the local mods directory (human-readable summary + conflict matrix)
python tools/inspect_mods.py --mods-dir mods

# Inspect nested mod build folders (e.g., mods/<project>/build/<ModName>)
python tools/inspect_mods.py --mods-dir mods --recursive

# Inspect a Steam Workshop content folder strictly read-only
python tools/inspect_mods.py --mods-dir "C:\Program Files (x86)\Steam\steamapps\workshop\content\333420"

# Machine-readable JSON report (for launchers, tooling, or CI artifacts)
python tools/inspect_mods.py --mods-dir mods --json

# Fail with exit code 2 if any active cross-mod file conflicts exist (CI / pre-flight check)
python tools/inspect_mods.py --mods-dir mods --check-conflicts

# Show every conflicting file without truncation
python tools/inspect_mods.py --mods-dir mods --max-details 0

# Run isolated self-test in .local/tmp_a38 (verifies detection & cleans up automatically)
python tools/inspect_mods.py --self-test
```

### 4.3 Understanding the Report & Exit Codes

- **Exit Codes**:
  - `0`: Inspection succeeded (and no active conflicts when `--check-conflicts` is set).
  - `1`: Usage error or invalid `--mods-dir`.
  - `2`: `--check-conflicts` was passed and at least one active cross-mod file conflict was found.
- **Conflict Severity**:
  - **`HIGH`**: Overlapping `.script`, `.inc`, `dmscript.global`, `dmscript.source`, `.cfg`, `.lib`, `.aix`, or `.dll` files — high risk of broken gameplay logic, missing prototypes, or script compile failures.
  - **`MEDIUM`**: Overlapping `data/` assets (textures, models, audio, localization) or `.pak` overrides — visual/audio replacement where the later-loaded mod silently replaces the earlier one.
  - **`LOW`**: Overlapping non-`data/` loose files.
- **Winner Resolution**: Each conflict row prints `-> winner: <mod_id>`, matching `TOSWModLibrary`'s reverse-index rule (highest load-order enabled mod wins). Conflicts where only one competing mod is enabled are marked `INACTIVE` and do not trigger exit code `2`.

### 4.4 Recommended Mod Authoring Checklist

1. **Include a modern `mod.ini`** with a stable lowercase `Id`, SemVer `Version`, `MinEngineVersion`, and explicit `Requires` / `LoadAfter` / `Conflicts`.
2. **Avoid full-file vanilla `.script` replacements** whenever additive `dmscript.global` / `dmscript.source` registration can hook your changes cleanly.
3. **Use lowercase forward-slash-safe paths** inside `data/` and `.pak` files to avoid subtle case mismatches across tools and platforms.
4. **Never rely on memory patching or DLL injection** — use `XModBridgeAPI` C-ABI plugins or `c3ai/bridge_client.py` over the Named Pipe for deterministic, replay-safe, Win64-ready extensions.
5. **Run `python tools/inspect_mods.py --mods-dir <test_pack> --check-conflicts`** against popular community mods before releasing an update.
