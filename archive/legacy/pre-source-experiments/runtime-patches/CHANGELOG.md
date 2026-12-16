# Changelog

Versions and notable changes in the legacy runtime-patch infrastructure.

## Unreleased (Internal Reorganization 2026-05-18)

- **Restructured into a multi-plugin layout:**
  - `lib/` -> `shared/` (header-only utilities)
  - `hello_inject/` -> `dev/` (Python debug injectors)
  - `give_resources/` -> `plugins/give_resources/` (later superseded by `game_settings` and moved to `archive/`)
  - `starting_resources/` -> `archive/starting_resources/` (failed POC)
  - Added: `loader/`, `dist/` (generated), `plugins/` (container)
- **`loader.cpp`**: rewritten for multi-plugin loading — reads `[loader] plugins=` from INI and injects each in sequence rather than one hardcoded DLL.
- **`build_all.bat`**: top-level orchestrator that rebuilds the loader and all plugins and stages outputs to `dist/`.
- **`shared/c3_config.h`**: INI helper (looks for `c3patch.ini` next to the EXE or next to the DLL).
- **`shared/c3_hook.h`**: extracted reusable 5-byte JMP hook from the earlier `archive/starting_resources/`.
- **`shared/c3_version.h`**: runtime function-signature checker; plugins call `c3::verify_game_version()` and refuse to activate on mismatch instead of crashing silently.

## v0.2 (2026-05-18, validated)

- **DWS Eval approach** via `EvaluateCodeThread` @ `0x006c4a34`. Random-map starting resources mod worked end-to-end.
- **`GetProjectModeInt`** @ `0x006aa420` used as match-active indicator.
- **`attach.py`**: `OpenProcess` + `WriteProcessMemory` + `CreateRemoteThread` (cross-bitness 64-bit Python -> 32-bit `cossacks.exe` via PE parsing of `SysWOW64\kernel32.dll`).
- **`c3patch.exe` loader** (32-bit, with embedded UAC manifest so Windows PCA does not flag it as an installer).

## v0.1 (2026-05-18, learning)

- **`hello_inject` POC**: DLL injection via `CreateProcess(SUSPENDED)` + `CreateRemoteThread(LoadLibraryA)` verified end-to-end.
- **Finding**: ASLR is disabled in `cossacks.exe` (Delphi default, `DllCharacteristics=0x0000`), so Ghidra addresses equal runtime addresses.
- **Finding**: Steam holds a mutex on `cossacks.exe` so `CreateProcess` while the game is already running spawns a stub process that exits immediately while focusing the existing window. Fix: attach to the running PID.
- **`starting_resources/`**: attempt to hook `ParserGetIntValueByKeyByHandle` for random-map resources did not work (random map uses bytecode literal `5000` in `_res_SetResToPlayerByIndex`, bypassing the native parser bridge). Archived with lessons learned in `archive/`.

## Historical Roadmap

- **`freeze_fix` plugin** — freeze-glitch mitigation.
- **`pathfind_quality` plugin** — pathfinding improvements.
- **Host DLL pattern** — implemented later in `host/`.
- **GUI loader** — implemented later in `gui/`.
