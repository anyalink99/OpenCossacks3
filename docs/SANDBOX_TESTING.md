# Win64 Isolated Game Sandbox & Live Smoke Testing

`tools/run_win64_sandbox.py` is a zero-dependency Python 3 (stdlib + Win32 `ctypes`) launcher and automated smoke-test harness for the 64-bit Windows build of *Cossacks 3* (`cossacks64.exe`).

It lets developers and players launch `cossacks64.exe` against a legally owned Steam or GOG *Cossacks 3* installation with **100% filesystem isolation**:

- **Zero bytes of game assets copied** — 10+ GB of `data/` (and `dlcs/`) are exposed instantaneously via Windows NTFS directory junctions (`mklink /J`).
- **Zero modifications to your Steam/GOG install** — read-only discovery, local writable `log/`, `profiles/`, and `mods/` inside `.local/sandbox_win64/`.
- **Zero modifications to `Documents\cossacks\`** — isolated `cossacks.ini` and `cossacks64.ini` keep `hardware.info`, `resource.lib`, `video.info`, and `profiles\` inside the sandbox.
- **Zero 32-bit DLL contamination** — auto-stages verified 64-bit (`AMD64 / 0x8664`) `OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, and `vorbisfile.dll` via `tools/fetch_win64_runtime_dlls.py` and blocks any 32-bit (`0x014C`) DLLs from entering the sandbox.
- **Junction-safe cleanup (`--clean`)** — unlinks reparse points using **only** `os.rmdir` / `cmd /c rmdir` (never calling `shutil.rmtree` across junctions), so the Steam `data/` directory is untouchable.

---

## 1. Prerequisites

1. **Windows 64-bit** with NTFS (for `mklink /J` directory junctions and Win32 telemetry).
2. **Python 3.10+ (64-bit)** — uses only the Python standard library (`ctypes`, `subprocess`, `struct`, `json`, `pathlib`, etc.; zero `pip` packages required).
3. **A legally owned *Cossacks 3* installation** (Steam or GOG). Auto-detected from:
   - `--game-dir <path>` (CLI override)
   - `COSSACKS3_GAME_DIR` environment variable
   - `C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3`
   - `D:\SteamLibrary\steamapps\common\Cossacks 3`
   - Additional Steam libraries parsed read-only from `steamapps\libraryfolders.vdf`, plus common `E:\`/`F:\` SteamLibrary and GOG paths.
4. **Compiled Win64 executable** at `.local/build_win64/exe/cossacks64.exe` (built via `python tools/build_win64.py`, or override with `--exe <path>`).

> **Runtime DLLs are automatic:** If `.local/runtime_win64/` is missing any of `OpenAL32.dll`, `ogg.dll`, `vorbis.dll`, or `vorbisfile.dll`, `run_win64_sandbox.py` automatically invokes `tools/fetch_win64_runtime_dlls.py --out-dir .local/runtime_win64` to download, SHA-256 verify, and stage them. See [`docs/WIN64_RUNTIME_DLLS.md`](WIN64_RUNTIME_DLLS.md) for details.

---

## 2. Quick Start & CLI Modes

### Stage the Sandbox Only (`--prepare`)

```powershell
python tools/run_win64_sandbox.py --prepare
```

Creates `.local/sandbox_win64/` with:

```text
.local/sandbox_win64/
  cossacks64.exe               # Copied & PE32+ (0x8664) verified from .local/build_win64/exe/
  OpenAL32.dll                 # Verified AMD64 audio DLLs from .local/runtime_win64/
  ogg.dll
  vorbis.dll
  vorbisfile.dll
  cossacks.ini                 # Isolated engine config (read by WinMain.pas)
  cossacks64.ini               # Identical config (read by OSWGetAppIniFileName())
  data/          -> <Steam>\Cossacks 3\data   (NTFS junction, 0 bytes copied)
  dlcs/          -> <Steam>\Cossacks 3\dlcs   (NTFS junction, if present)
  log/                         # Local writable log directory
  profiles/                    # Local writable profiles directory
  mods/                        # Local empty mods directory (unless --link-mods)
  .sandbox_win64_manifest.json # Staging metadata & safety marker for --clean
```

### Automated Live Smoke Test (`--smoke <seconds>`)

```powershell
python tools/run_win64_sandbox.py --smoke 4
```

What `--smoke` does:
1. Prepares/refreshes the sandbox (and seeds `video.info` with `Run = 1` to skip intro videos).
2. Snapshots the Steam install root, Steam `data/`, and `Documents\cossacks\` (read-only) before launch.
3. Launches `cossacks64.exe` in windowed mode (`-logfileenabled 1 -logfileroot 1 -hidehello 1 -videorunned 1 -res DisplayMode dmWindow`) with `cwd=.local/sandbox_win64`.
4. Polls the live process via Win32 APIs + `tasklist` for `<seconds>`:
   - Measures **boot time** to first window, first visible window, and first OpenGL pixel-format window.
   - Enumerates all **Win32 top-level windows** (`EnumWindows`, title, class, visibility, bounds, and child text for any `#32770` modal dialogs).
   - Inspects **OpenGL state**: per-window `GetPixelFormat` / `DescribePixelFormat` (`PFD_SUPPORT_OPENGL`, color/depth/stencil bits, hardware acceleration) and loaded process modules via `EnumProcessModulesEx` (`opengl32.dll`, `GLU32.dll`, GPU 64-bit ICDs such as `nvoglv64.dll` / `atio6axx.dll` / `ig*icd64.dll`, and 64-bit audio DLLs).
   - Measures **RAM usage** via both Win32 `GetProcessMemoryInfo` (`WorkingSetSize`, `PeakWorkingSetSize`, `PrivateUsage`) and `tasklist /FI "PID eq <pid>" /FO CSV /NH`.
5. Cleanly shuts down the game (`WM_CLOSE` to all process windows with a 3-second grace period so logs flush, falling back to `terminate` / `kill` / `taskkill` only if unresponsive).
6. Summarizes newly generated `.local/sandbox_win64/log/*.log` files.
7. Verifies Steam root, Steam `data/`, and `Documents\cossacks\` remained 100% untouched.
8. Exits `0` if the process remained alive for the full smoke window (or add `--strict` to also require zero `#32770` error dialogs).

### Interactive Play Launch (`--launch`)

```powershell
python tools/run_win64_sandbox.py --launch
```

Prepares the isolated sandbox and launches `cossacks64.exe` interactively, waiting until you exit the game. Add `--windowed` to force windowed mode, `--link-mods` to junction your Steam `mods/` folder, or `--game-arg <arg>` (repeatable) to forward custom arguments to the engine.

### Safe Cleanup (`--clean`)

```powershell
python tools/run_win64_sandbox.py --clean
```

Safely unlinks all NTFS junctions via `os.rmdir` / `cmd /c rmdir`, verifies the Steam asset directories still exist, and removes the sandbox directory and all temporary files.

### Read-Only Status & Structured JSON (`--status`, `--json`)

Any mode accepts `--json` to emit a machine-readable JSON report for CI pipelines or automation scripts:

```powershell
python tools/run_win64_sandbox.py --status --json
python tools/run_win64_sandbox.py --smoke 4 --json
python tools/run_win64_sandbox.py --clean --json
```

---

## 3. CLI Reference

| Flag | Description |
|---|---|
| `--prepare` | Stage the isolated sandbox without launching `cossacks64.exe`. |
| `--smoke SECONDS` | Prepare sandbox, run live smoke test for `SECONDS`, report telemetry & logs, exit `0` if alive. |
| `--launch` | Prepare sandbox and launch `cossacks64.exe` interactively. |
| `--clean` | Safely unlink NTFS junctions (`rmdir`) and remove the sandbox directory. |
| `--status` | Read-only inspection of current sandbox state, junctions, PE headers, and logs. |
| `--json` | Emit full structured JSON report to stdout (works with all modes). |
| `--game-dir PATH` | Explicit path to an owned *Cossacks 3* installation. |
| `--sandbox-dir PATH` | Custom sandbox directory (default: `.local/sandbox_win64`). |
| `--exe PATH` | Custom `cossacks64.exe` binary (default: `.local/build_win64/exe/cossacks64.exe`). |
| `--runtime-dir PATH` | Custom 64-bit audio DLL directory (default: `.local/runtime_win64`). |
| `--link-mods` | Create an NTFS junction to `<game-dir>\mods` (default: off; uses isolated empty `mods/`). |
| `--no-auto-fetch` | Fail instead of auto-running `fetch_win64_runtime_dlls.py` when audio DLLs are missing. |
| `--windowed` | In `--launch` mode, pass `-res DisplayMode dmWindow`. |
| `--fullscreen` | In `--smoke` mode, do not force `-res DisplayMode dmWindow`. |
| `--strict` | In `--smoke` mode, fail (exit `1`) if any visible `#32770` error dialog is detected. |
| `--game-arg ARG` | Forward extra argument(s) to `cossacks64.exe` (repeatable). |
| `--force` | Allow `--clean` on a custom `--sandbox-dir` without a `.sandbox_win64_manifest.json` marker. |

---

## 4. Safety & Isolation Guarantees

### 4.1 NTFS Junction Safety (Steam `data/` Is 100% Untouchable)

Deleting a directory tree naively with `shutil.rmtree()` on some Windows/Python configurations or tools can traverse into junctions if reparse points are not handled explicitly. `run_win64_sandbox.py` enforces **defense in depth**:

1. **Never calls `shutil.rmtree()` anywhere in `--clean`.**
2. **Guardrail path checks**: `--clean` refuses to operate on filesystem roots, any path under `steamapps`, any directory ending in `\Cossacks 3` or `\cossacks`, the user's `Documents` folder, or any custom directory lacking `.sandbox_win64_manifest.json` (unless `--force` is explicitly passed).
3. **Win32 `GetFileAttributesW` reparse-point detection**: Every directory entry is checked for `FILE_ATTRIBUTE_REPARSE_POINT (0x0400)` before any recursion.
4. **Three-pass removal**:
   - **Pass 1**: Non-following `os.scandir` finds every reparse point inside the sandbox and unlinks it exclusively via `os.rmdir(path)` (falling back to `cmd /c rmdir`), **never** descending into it.
   - **Pass 2**: Independent verification walk confirms **zero** reparse points remain inside the sandbox.
   - **Pass 3**: Remaining normal files and empty directories are removed bottom-up with `os.unlink` + `os.rmdir`.
5. **Post-clean target verification**: Every previously recorded junction target (`data/`, `dlcs/`, etc.) is checked to confirm it still exists on disk.

### 4.2 Config & `Documents\cossacks\` Isolation

The *Cossacks 3* engine reads configuration from two places at startup:

- `src/game/WinMain.pas` loads **`cossacks.ini`** via `TOSWParserEx` (`LogFileEnabled`, `LogFileRoot`, `LogFileName`, `HideHelloScreen`).
- `src/framework/OSWCrossPlatform.pas` (`OSWGetAppSaveDirectoryPath`) loads **`OSWGetAppIniFileName()`** — which derives **`cossacks64.ini`** from `cossacks64.exe` — to read `GameSaveDirectoryPath`.

Accordingly, the sandbox writes identical polyglot **`cossacks.ini`** and **`cossacks64.ini`** files that are valid for **both** `TOSWParserEx` and standard `TIniFile`:

```ini
section.begin
   GameSaveDirectoryPath = <computed-isolated-path>
   LogFileEnabled = true
   LogFileRoot = true
   LogFileName = cos
   HideHelloScreen = true
[FastBoot]
   SkipHelloScreen = true
section.end
```

How `GameSaveDirectoryPath` keeps `Documents\cossacks\` untouched across Windows locales:

- **ASCII `Documents` on the same drive as the sandbox**: computes `os.path.relpath(sandbox_dir, documents_dir)` (queried via Win32 `SHGetSpecialFolderPathA(..., CSIDL_PERSONAL)`), so `OSWGetAppSaveDirectoryPath` resolves directly to `<sandbox_dir>\`.
- **Non-ASCII / localized `Documents` (e.g., localized Cyrillic OneDrive `Documents` folders)**: FPC/Lazarus LCL's `OSWDirectoryExists` expects UTF-8 while `SHGetSpecialFolderPathA` returns local ANSI/MBCS bytes, causing `OSWGetAppSaveDirectoryPath` to fall back to `ExtractFilePath(Application.ExeName)` (the sandbox directory itself). The launcher detects this automatically and sets `GameSaveDirectoryPath = .`, keeping all files strictly inside `.local/sandbox_win64/`.
- **Cross-drive (e.g. `Documents` on `C:\`, repository on `D:\`)**: sets `GameSaveDirectoryPath = cossacks_win64_sandbox` so your real `Documents\cossacks\` folder is still never touched.

---

## 5. Live Baseline Smoke Test Results

Verified against `.local/build_win64/exe/cossacks64.exe` (`PE32+ / 0x8664`, `10,848,768` bytes) with Steam install `C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3`:

- **Runtime DLL auto-staging**: First run automatically invoked `fetch_win64_runtime_dlls.py` and staged verified `0x8664` `OpenAL32.dll` (3,834,368 B), `ogg.dll` (108,544 B), `vorbis.dll` (1,045,504 B), and `vorbisfile.dll` (512,000 B).
- **NTFS junctions**: `data` and `dlcs` created instantaneously with 0 bytes copied; cleanly unlinked on `--clean` via `os.rmdir`.
- **Startup & Memory (`--smoke 4`)**:
  - Process remained alive for the full 4.0s window (`total_runtime_s = 4.219s`, exit `0`).
  - `boot_to_first_window = 0.998s`, `boot_to_visible_window = 1.685s`.
  - Working set: `63.07 MB` (`peak = 63.59 MB`, `private = 53.21 MB`; `tasklist = 64,580 K`).
  - Loaded 86 modules including `opengl32.dll`, `GLU32.dll`, and NVIDIA's 64-bit OpenGL ICD (`nvoglv64.dll`), plus `NVOpenGLPbuffer` / `__wglDummyWindowFodder` hardware-probe windows.
  - Generated isolated `hardware.info`, `resource.lib`, `video.info`, `profiles\Cossack\profile.{cfg,dat}`, and `log\cos_*.log` inside `.local/sandbox_win64/`.
  - Captured live engine diagnostic from the Win32 `#32770` Error dialog: `Runtime error 211 at $0000000100080202` (FPC abstract method call in current Win64 build, giving exact 64-bit stack frames for engine debugging).
- **Isolation verification**: `steam_root_untouched = True`, `steam_data_untouched = True`, `documents_cossacks_untouched = True`.

---

## 6. Troubleshooting

| Symptom | Cause | Solution |
|---|---|---|
| `Could not auto-detect an owned Cossacks 3 installation` | Game installed in a non-standard directory. | Pass `--game-dir "X:\Path\To\Cossacks 3"` or set `COSSACKS3_GAME_DIR`. |
| `Compiled Win64 executable not found` | `.local/build_win64/exe/cossacks64.exe` has not been built yet. | Run `python tools/build_win64.py` first, or pass `--exe <path>`. |
| `Incompatible 32-bit DLL(s) detected in sandbox directory` | A retail 32-bit DLL (`steamwrap.dll`, `openal32.dll`, etc.) was manually copied into the sandbox. | Run `python tools/run_win64_sandbox.py --clean` and re-run `--prepare`. |
| `mklink /J failed` | Target filesystem is not NTFS (e.g. FAT32/exFAT) or destination already exists as a non-junction folder. | Place `--sandbox-dir` on an NTFS volume and run `--clean` first. |
| `--smoke` shows a `#32770` Error dialog | The Win64 engine hit an FPC runtime error or missing asset during startup. | Inspect `dialog_text` in the `--smoke` output and the generated `.local/sandbox_win64/log/cos_*.log` file; use `--strict` in CI to fail on error dialogs. |
