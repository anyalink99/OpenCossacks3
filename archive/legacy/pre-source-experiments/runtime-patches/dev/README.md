# dev/ — developer-only tools

Utilities for mod authors: scaffolding a new plugin, dev injectors, and a
minimal test DLL. End users use `c3patch_gui.exe`; these scripts are for the
dev workflow only.

## `gen_plugin.bat <name>` — scaffold a new plugin

```bat
cd dev
gen_plugin.bat my_plugin
```

Creates `plugins/my_plugin/{build.bat, my_plugin.cpp}` with a skeleton
containing:
- `c3plugin_manifest/init/tick/shutdown/get_schema` exports
- `Cfg` struct + `read_cfg()` + tick body with state-machine guard
- Static `FIELDS[]` + `SCHEMA` (for GUI auto-discovery)
- `build_apply()` skeleton with a TODO for the DWS Pascal script

After creation: see `MODDING_GUIDE.md` section 1 "Quick start" for next steps.

## Scripts

### `attach.py` — inject into a running cossacks instance
```bash
python attach.py --dll plugins/give_resources/give_resources.dll
```
Locates `cossacks.exe` via Toolhelp32 and injects via
`OpenProcess + WriteProcessMemory + CreateRemoteThread(LoadLibraryA)`.
Cross-bitness (64-bit Python -> 32-bit cossacks) is handled by parsing
`SysWOW64\kernel32.dll` for the `LoadLibraryA` RVA plus Toolhelp32 for the
32-bit `kernel32` base in the target process.

Use when `cossacks.exe` is already running through Steam and you want to test
a new plugin build (after `Stop-Process cossacks` + relaunch via Steam).

### `inject.py` — launch a fresh cossacks instance and inject
```bash
python inject.py --dll plugins/give_resources/give_resources.dll
```
`CreateProcess(SUSPENDED)` + brief `NtResumeProcess` for WOW64 init +
`SuspendThread(main)` + injection + `ResumeThread`.

WARNING: **Does NOT work if cossacks is already running through Steam.**
The Steam mutex terminates the spawned stub immediately and focus returns to
the existing window — the DLL loads into the dying stub and the user sees
"nothing happen". Use `attach.py` in that case.

### `hello.cpp` / `hello.dll`
Minimal POC DLL — writes a `DLL_PROCESS_ATTACH` entry to
`C:\Temp\cossacks_inject.log`. Used to verify that injection works without any
mod logic.

```bash
python attach.py --dll dev/hello.dll
# or
python inject.py --dll dev/hello.dll C:\Windows\SysWOW64\ping.exe -n 30 127.0.0.1
```

## Building hello.dll

```bash
cd dev
build.bat   # vcvars32 + cl /LD /MT hello.cpp /Fe:hello.dll
```

## Workflow for adding a new plugin

1. Copy a template from `plugins/give_resources/`.
2. Implement the plugin logic.
3. Run `build.bat` in the plugin folder.
4. Launch Cossacks through Steam and reach the main menu.
5. Run `python ../dev/attach.py --dll my_plugin/my_plugin.dll`.
6. Test in a match and inspect `C:\Temp\cossacks_inject.log`.
7. Iterate: `Stop-Process cossacks` -> relaunch via Steam -> re-attach.

After full debugging, add the plugin to `c3patch.ini.example` and run
`build_all.bat` for final staging in `dist/`.
