# runtime-patches — Legacy DLL Patch Prototypes for Cossacks 3

This directory archives an early runtime injection and DLL-patching prototype created before full engine source recovery. Active engine development now lives in `src/`.

It provided an extensible set of injected DLL patches for Cossacks 3 targeting engine bugs (freeze glitch, pathfinding issues, disconnects) and quality-of-life options (starting resources, unit limits, overlays).

## Navigation

| Audience | Reference |
|---|---|
| **End user** (historical package notes) | [`dist/README.md`](dist-readme.md) (staged by `build_all.bat`) |
| **Plugin developer** | [`MODDING_GUIDE.md`](MODDING_GUIDE.md) — entry point (quick-start, contract, schema, HostApi, gotchas, troubleshooting, tools, packaging). Supplements: [`DWS_NATIVES.md`](DWS_NATIVES.md), [`ARCHITECTURE.md`](ARCHITECTURE.md) |
| **Design notes** | [`ARCHITECTURE.md`](ARCHITECTURE.md) — architecture overview |

## Components

- **plugins/anticheat/**: Protection against malicious interference in active matches. Build, settings, tests, and limits: [`plugins/anticheat/README.md`](plugins/anticheat/README.md).
- **replay/**: Single-file `c3replay.exe` with embedded controller — external timeline for an open replay (play/pause, speed, stepping, bidirectional seek). Details: [`replay/README.md`](replay/README.md).
- **../ai-bridge/**: Archived external AI bridge (`c3agent.exe`, MCP server, deterministic executor, playbook, playtests, and benchmark). Entry point: [`../ai-bridge/README.md`](../ai-bridge/README.md).
- **loader/**: `c3patch.exe` — console injector that reads `c3patch.ini` and injects enabled plugins into a running `cossacks.exe`.
- **plugins/**: Individual plugin DLLs (`game_settings`, `balance_tweaks`, `cheats`, `hp_bars`, `unit_groups`, `resource_chunks`, `trade`, `range_circles`, `cadencer_cap`, `pause_on_alttab`, `water_edge`, `anticheat`).
- **shared/**: Header-only utilities for plugins (addresses, DWS eval, logger, INI helpers, JMP hook, version check).
- **dev/**: Python injectors and scaffolding scripts for development debugging.
- **archive/**: Earlier experimental prototypes with lessons learned.

## Building (Historical)

To build and package only selected plugins in PowerShell:

```powershell
.\build_ship.ps1 -Plugins anticheat
.\build_ship.ps1 -Plugins anticheat,hp_bars -OutputDirectory packages\my-patch
.\build_ship.ps1 -ListPlugins
```

The script builds the loader, host, GUI, and selected plugins, then produces a distribution folder and ZIP under `packages/`. Only the selected plugins are listed and enabled in the generated INI; their settings and comments come from the template. Parameters:

- `-Mode Build`: build only.
- `-Mode Ship`: package existing files without rebuilding.
- `-Plugins all`: select all plugins that have a build script.
- `-NoGui`: omit the GUI and use the console loader.
- `-NoZip`: create the output directory without a ZIP archive.

Paths are relative to the script directory. Existing directories and ZIP files are not overwritten: provide a new `-OutputDirectory` or use the auto-generated timestamped name. The script does not modify `dist/` or its configuration.

```bat
build_all.bat
```

Builds the loader and all plugins and stages them into `dist/`. Requirements: MSVC 2022 Community with the "Desktop development with C++" workload (32-bit `cl.exe` + `mt.exe` + `vcvars32`).

## Development Testing

```bash
# Launch Cossacks 3 via Steam, reach the menu, then:
python dev/attach.py --dll plugins/<plugin>/<plugin>.dll
```

Log file: `C:\Temp\cossacks_inject.log`. See [`dev/README.md`](dev/README.md) for dev workflow details.

## Config (`c3patch.ini`)

```ini
[loader]
plugins = plugins/give_resources.dll

[give_resources]
enabled = 1
amount = 50000
```

Template: [`c3patch.ini.example`](c3patch.ini.example).

## Related

- [`CHANGELOG.md`](CHANGELOG.md) — version history.
- [`ARCHITECTURE.md`](ARCHITECTURE.md) — design overview and historical roadmap.
