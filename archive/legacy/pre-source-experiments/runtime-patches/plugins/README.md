# plugins/ — Cossacks 3 community patches

Each plugin is a standalone DLL injected into `cossacks.exe` via the
`c3patch.exe` loader (or loaded by the `c3patch.dll` host). Plugins are
independent and can be combined freely.

## Existing plugins

| Plugin | What it does | Config |
|---|---|---|
| [`anticheat`](anticheat/README.md) | Protects against intruders joining an in-progress match | `[anticheat] enabled=0/1`; logging: `log_kills`, `log_roster`, `log_allow`, `log_system` |
| [`give_resources`](../archive/give_resources/) | Grants a custom amount of resources to all players at match start | `[give_resources] amount=N enabled=0/1` |

## Writing a new plugin

1. **Copy a template.** The simplest working example is `give_resources/`
   (uses DWS Eval, no hooks). Copy the folder under a new name:
   ```
   cp -r plugins/give_resources plugins/my_plugin
   cd plugins/my_plugin
   ren give_resources.cpp my_plugin.cpp
   ```
2. **Edit `my_plugin.cpp`** — update the `c3::log_attach_banner` name, the
   INI section `[my_plugin]`, and the worker logic.
3. **Edit `build.bat`** — change `give_resources.cpp/dll` to `my_plugin.cpp/dll`.
4. **Build.** Run `build.bat`.
5. **Register in `c3patch.ini.example`** — add `plugins/my_plugin.dll` to
   `[loader] plugins=` and add its config section.
6. **Test.** Launch Cossacks via Steam -> main menu -> run
   `python dev/attach.py --dll plugins/my_plugin/my_plugin.dll`.

## Available shared utilities

All live in [`../shared/`](../shared/) (header-only; include as
`#include "../../shared/c3_eval.h"`):

| Header | Provides |
|---|---|
| `c3_addrs.h` | Canonical addresses of native functions in `cossacks.exe` |
| `c3_eval.h` | `c3::eval_pascal("...")` — execute an arbitrary Pascal snippet |
| `c3_log.h` | `c3::log_line(fmt, ...)` -> `c3patch.log` / `C:\Temp\cossacks_inject.log` |
| `c3_config.h` | `c3::config_int/bool/str` for INI files |
| `c3_hook.h` | `c3::install_jmp_hook(target, hook, &tramp)` for 5-byte JMP hooks |
| `c3_version.h` | `c3::verify_game_version()` — verify the `cossacks.exe` build |

## Patterns (examples)

### A. Eval-only plugin
Simplest case. A worker thread polls `GetProjectModeInt()`, and when a match
is active calls `c3::eval_pascal(...)` with a script snippet.

Example: [`give_resources/give_resources.cpp`](../archive/give_resources/give_resources.cpp).

### B. Hook + Eval combo
Hook a native function that fires at match start, and evaluate the desired
script from the callback. Tighter timing than polling.

### C. Pure hook
5-byte JMP hook on a specific native function + C wrapper/replacement logic.
Used when parameters or return values must be intercepted. See
`archive/starting_resources/start_resources.cpp` for an example (the POC
itself did not work for random maps for other reasons, but the hooking
technique is valid).

## Guidelines

- **`DisableThreadLibraryCalls` in `DLL_PROCESS_ATTACH`** — avoids unneeded
  thread notifications and CPU overhead.
- **Create workers via `_beginthreadex`, NOT `CreateThread`** — otherwise CRT
  functions (`fopen_s`, etc.) break in `/MT` statically linked DLLs.
- **Call `c3::verify_game_version()` in `DllMain`** — refuse to initialize on
  unsupported `cossacks.exe` builds to avoid corrupting the process.
- **Locate config via `c3::config_path_near_exe/dll`** — never hardcode INI paths.
- **Never pass raw C strings to Delphi APIs** — use `c3::make_delphi_string`.
