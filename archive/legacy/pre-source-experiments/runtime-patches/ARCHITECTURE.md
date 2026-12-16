# Architecture of runtime-patches

This document describes the archived runtime injection and DLL-patching prototype created before full engine source recovery. End-user packaging notes are in [`dist-readme.md`](dist-readme.md) (staged to `dist/README.md` during build).

## Design Goals

1. **Extensibility.** Adding a new patch (bug fix or QoL feature) without modifying existing ones.
2. **Decomposition.** Each patch is an independent DLL so conflicts do not cascade.
3. **Configurability.** Users enable and tune plugins via a plain INI file without recompiling.
4. **Game version checking.** If `cossacks.exe` changes in an update, runtime signature checks refuse to load the mod rather than crashing silently.
5. **Simple installation.** Single executable launched with a double click, no Python dependency on the user's machine.

## Layout

```text
runtime-patches/
├── README.md             overview
├── ARCHITECTURE.md       this file (design overview)
├── CHANGELOG.md          release history
├── build_all.bat         rebuild everything and stage dist/
├── c3patch.ini.example   config template
│
├── shared/               header-only utilities included by plugins
│   ├── c3_addrs.h        canonical native function addresses in cossacks.exe
│   ├── c3_eval.h         DWS EvaluateCode wrapper + Delphi string builder
│   ├── c3_log.h          logger to C:\Temp\cossacks_inject.log
│   ├── c3_config.h       INI helpers (GetPrivateProfile*)
│   ├── c3_hook.h         5-byte JMP hook + trampoline (for prologues
│   │                     without relative instructions)
│   └── c3_version.h      runtime verification that cossacks.exe is a supported build
│
├── loader/               c3patch.exe — multi-plugin injector
│   ├── loader.cpp        reads [loader] plugins= from INI, injects each DLL
│   ├── c3patch.manifest  application manifest (asInvoker to avoid PCA dialog)
│   └── build.bat         vcvars32 + cl + mt embed manifest
│
├── plugins/              one directory/DLL per plugin
│   ├── README.md         plugin authoring notes
│   └── ...
│
├── dev/                  dev-only Python injectors for debugging
│   ├── inject.py         CreateProcess(SUSPENDED) + injection
│   ├── attach.py         attach to running PID
│   ├── hello.cpp         minimal POC DLL
│   └── README.md
│
├── archive/              historical attempts with lessons learned
│   └── starting_resources/ first hook attempt; did not apply to random maps
│                          (lessons documented in its README)
│
└── dist/                 staged outputs produced by build_all.bat
    ├── c3patch.exe       console loader
    ├── c3patch.ini       runtime config
    ├── README.md         end-user readme
    └── plugins/
        └── *.dll
```

## Injection Lifecycle

```text
[user]
    │
    ├─── 1. launches cossacks.exe via Steam
    │       cossacks.exe (pid=N) loads, scripts compile, GUI reaches main menu
    │
    └─── 2. runs c3patch.exe
            │
            ▼
        c3patch.exe (32-bit EXE with embedded manifest)
            ├─ Toolhelp32 -> finds cossacks.exe pid=N
            ├─ OpenProcess(N, ALL_ACCESS)
            ├─ reads c3patch.ini [loader] plugins= (CSV)
            └─ for each DLL in the list:
               ├─ VirtualAllocEx(target_proc, path)
               ├─ WriteProcessMemory(path string)
               ├─ CreateRemoteThread(LoadLibraryA, path)
               └─ WaitForSingleObject — DLL loaded in target
            ▼
        Inside cossacks.exe:
        for each plugin -> DllMain(DLL_PROCESS_ATTACH):
            ├─ c3::verify_game_version()
            │     compares known byte signatures against runtime code
            │     on mismatch: logs and returns without activating
            ├─ reads its [section] from c3patch.ini
            ├─ optionally installs JMP hooks on native functions
            └─ _beginthreadex worker thread:
               ├─ Sleep(a few seconds) while the game finishes loading
               └─ loop:
                  ├─ polls GetProjectModeInt() == 2 for match state
                  └─ calls EvaluateCodeThread(pascal-snippet) while match is active
```

## Plugin Patterns

Three ways to modify game behavior:

### A. Pure DWS Eval (`give_resources` example)
Simplest approach. A plugin's worker thread polls game state and calls `c3::eval_pascal("...")` with a Pascal snippet that writes to `gPlayer[i].setres[]` or calls script procedures. Requires no hooks and no disassembler.

Suitable for anything expressible as a Pascal operation over script globals (resources, stats, AI flags, etc.).

### B. JMP Hook + Custom C Logic
Used when intercepting a native function to modify parameters or return values via `c3::install_jmp_hook(target, &our_hook, &trampoline)`.

Suitable for client-side bug fixes (e.g., freeze glitch sync-wait timeout logic) or per-call filtering/logging.

Limitation: the target prologue must not contain relative instructions in its first 5 bytes. See comments in `c3_hook.h`.

### C. Hook + Eval Combo
Install a hook on a native called at match start (e.g., `AddPlayerEnemyPlayerByHandle`), and invoke `EvaluateCodeThread` from the callback — combining exact hook trigger timing with eval flexibility.

## Minimal Plugin Template

```cpp
#include <windows.h>
#include <process.h>
#include "../../shared/c3_addrs.h"
#include "../../shared/c3_eval.h"
#include "../../shared/c3_log.h"
#include "../../shared/c3_config.h"
#include "../../shared/c3_version.h"

static unsigned __stdcall worker(void*) {
    // sleep + poll GetProjectModeInt() + eval_pascal when active
    return 0;
}

BOOL APIENTRY DllMain(HMODULE h, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(h);
        c3::log_attach_banner("my_plugin.dll");
        if (!c3::verify_game_version()) return TRUE;
        // read config from [my_plugin] section
        _beginthreadex(NULL, 0, worker, NULL, 0, NULL);
    }
    return TRUE;
}
```

Build via `build.bat` (see `archive/give_resources/build.bat` as an example), then add the plugin entry to `c3patch.ini.example` under `[loader] plugins=` along with its `[my_plugin]` section.

## `cossacks.exe` Versioning

Addresses in `shared/c3_addrs.h` correspond to a specific build of the game. If an official patch shifts addresses, `c3_version.h` checks several function-prologue byte signatures at runtime and declines to load on mismatch.

Updating for a new build:
1. Regenerate `derived/named_functions.json` from the new executable.
2. Update addresses in `shared/c3_addrs.h`.
3. Update byte signatures in `shared/c3_version.h`.
4. (Optional) Add multi-version address dispatch if multiple builds must be supported simultaneously.

## Boundary Between Research Workspace and Public Release (Historical Note)

During the early reverse-engineering phase, the research workspace kept decompiled output separate from custom patch code:
- `shared/`, `loader/`, `plugins/`, `dev/`, `archive/` — custom C++/Python patch code;
- addresses in `shared/c3_addrs.h` — reverse-engineered address facts;
- build scripts, README, and architecture docs.

## Historical Roadmap Notes

- **Host DLL pattern** — later implemented in `host/host.cpp` (`c3patch.dll`) with `c3plugin_init(&host_api)`.
- **GUI loader** — later implemented in `gui/` (`c3patch_gui.exe`).
- **Multi-version game support** — runtime address dispatch by `cossacks.exe` version.
- **Plugin auto-update** — checking releases for newer plugin versions.
- **Integration tests** — headless launch, injection, match start, and verification.

## Cross-References

- `archive/pre-decomp-research/findings/systems/freeze_glitch.md` — freeze-glitch analysis
- `archive/pre-decomp-research/findings/systems/pathfinding.md` — pathfinding analysis
- `archive/pre-decomp-research/findings/meta/engine_overview.md` — why ASLR is off (addresses are stable across runs)
