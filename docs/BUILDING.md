# Building & Testing Cossacks 3 (Windows Developer Guide)

This guide covers every build and verification workflow in this repository on Windows x64:

1. Building the **32-bit standalone** `cossacks.exe` from `src/` (Delphi 7.1 `DCC32.EXE`).
2. Building the **64-bit native** `cossacks64.exe` from `src/` (FPC 3.2.2 + Lazarus 4.8 LCL).
3. Running the automated test suite and **Act 1 byte-exact** reference verification.
4. Running the built executable safely in an **isolated runtime sandbox** without touching Steam installs.

> [!IMPORTANT]
> All commands below assume **Windows PowerShell 5.1+** from the repository root (`<repo-root>`). Keep temporary build artifacts (`.dcu`, `.ppu`, `.o`, `.exe`, `.map`, logs) inside `.local/` (gitignored).

---

## 1. Prerequisites

| Requirement | Details |
| --- | --- |
| **OS** | Windows 10 / 11 (64-bit) |
| **Python** | Python `>= 3.10` on `PATH` |
| **Git** | Git for Windows (needed for Act 1 Merkle verification) |
| **Win32 Compiler** | Pinned Delphi 7.1 toolchain already located at `decomp/recovered/tools/Delphi71/bin/DCC32.EXE` |
| **Win64 Compiler** | Local **Lazarus 4.8 (Win64)** bundling **FPC 3.2.2 (`ppcx64.exe`)** under `.local/fpc64/` (see Section 3) |
| **Game Assets** | Your own legal Cossacks 3 installation (`data/` and runtime DLLs) for live runtime testing |

---

## 2. Building 32-bit Standalone `cossacks.exe` (Delphi 7.1)

`tools/build_standalone.py` compiles `src/engine.dpr` cleanly from Pascal sources using the pinned Delphi 7.1 compiler and validates the resulting PE32 image against the DRM-free reference binary (`decomp/game-g/cossacks.exe`).

### Quick 1-Click Build + PE Verification

```powershell
python tools/build_standalone.py --verify-pe
```

A clean full rebuild (`-B`) completes in **~7.2 seconds** and writes:
- Executable: `.local/build_win32/cossacks.exe`
- Compiled units: `.local/build_win32/dcu/*.dcu`
- Optional detailed symbol map (`--map`): `.local/build_win32/cossacks.map`

### Useful Flags

```powershell
# Incremental rebuild (-M) after editing a few .pas units
python tools/build_standalone.py --incremental --verify-pe

# Generate detailed MAP file (-GD) and machine-readable JSON summary
python tools/build_standalone.py --map --verify-pe --json

# Quiet one-line PASS/FAIL summary (CI-friendly)
python tools/build_standalone.py --quiet --verify-pe

# Show full DCC32 hints and warnings
python tools/build_standalone.py --verbose --verify-pe
```

### What `--verify-pe` Validates (11 Checks)

1. `pe32_i386`: Machine `0x014C` (i386), PE32 optional header `0x010B`, executable image flag.
2. `subsystem_gui`: Windows GUI subsystem (`2`).
3. `image_base`: `0x00400000`.
4. `large_address_aware`: `IMAGE_FILE_LARGE_ADDRESS_AWARE` (`0x0020`) set.
5. `stack_sizes`: Stack reserve `0x1000000` (16 MB), commit `0xF00000` (15 MB).
6. `gpu_exports`: Required discrete-GPU symbols `AmdPowerXpressRequestHighPerformance` and `NvOptimusEnablement`.
7. `sections_present`: Core PE sections `CODE`, `DATA`, `BSS`, `.idata`, `.edata`, `.rsrc`.
8. `imports_present`: Non-empty DLL import descriptors and functions.
9. `ref_headers_match`: Core PE header parity with `decomp/game-g/cossacks.exe`.
10. `ref_exports_match`: Exact export name and ordinal parity with reference.
11. `ref_section_names_match`: Section layout comparison against reference (reported as warning if intentionally extended).

---

## 3. Building 64-bit `cossacks64.exe` (FPC 3.2.2 + Lazarus 4.8 LCL)

`tools/build_win64.py` is a self-contained wrapper around Free Pascal `ppcx64.exe` (`-Px86_64 -Twin64 -Mdelphi -dLCL -dLCLwin32`) with zero global `PATH` pollution.

### Step 1: Local Lazarus 4.8 / FPC 3.2.2 Setup (`.local/fpc64`)

Install or extract **Lazarus 4.8 Windows 64-bit** (which bundles **FPC 3.2.2** and precompiled `x86_64-win64` LCL units) into `.local/fpc64`:

1. Download `lazarus-4.8-fpc-3.2.2-win64.exe` from the official Lazarus / SourceForge releases
   (SHA-256 `ed25ee171d55e23cf14e0633159fdd2325efba56e186f8ab817ad3bf97d267d7`, the same installer CI uses).
2. Install into `<repo-root>\.local\fpc64` (check **Secondary installation** if you already have Lazarus installed elsewhere so your global environment stays untouched).
3. Verify the local layout:

```powershell
& .\.local\fpc64\fpc\3.2.2\bin\x86_64-win64\ppcx64.exe -iV -iTP -iTO
```

Expected output:

```text
3.2.2 x86_64 win64
```

`tools/build_win64.py` automatically detects `.local/fpc64` (or `.local/lazarus64`) and picks up these prebuilt LCL unit directories:
- `lcl/units/x86_64-win64`
- `lcl/units/x86_64-win64/win32`
- `components/lazutils/lib/x86_64-win64`
- `components/freetype/lib/x86_64-win64`
- `packager/units/x86_64-win64`
- `components/lazcontrols/lib/x86_64-win64`

You can also point to an alternate installation without moving files via `--fpc-root C:\path\to\lazarus64`.

### Step 2: Compile the Engine or Individual Units

```powershell
# Build full 64-bit engine (src/engine.dpr -> .local/build_win64/exe/cossacks64.exe)
python tools/build_win64.py --output .local/build_win64/exe/cossacks64.exe

# Clean rebuild (wipes .local/build_win64/units and passes -B)
python tools/build_win64.py --clean --output .local/build_win64/exe/cossacks64.exe

# Debug build with DWARF + lineinfo (-g -gl) and optimization level 1
python tools/build_win64.py --debug --opt 1 --output .local/build_win64/exe/cossacks64.exe

# Compile and check a single unit quickly
python tools/build_win64.py src/game/XCamera.pas
python tools/build_win64.py src/engine_ext/XDisplayModern.pas
```

### Search Path Priority & Useful Options

`tools/build_win64.py` automatically orders search paths so `src/resources`, `src/compat` (Win64 shims), and `src/vendor/*` resolve ahead of `src/framework` and `src/game`.

| Flag | Description |
| --- | --- |
| `--clean` | Deletes `.local/build_win64/units` and passes `-B` to rebuild all units |
| `--opt 0\|1\|2\|3` | FPC optimization level (default: `2`) |
| `--debug` | Emits DWARF debug info and line numbers (`-g -gl`) |
| `--max-errors N` | Stops after `N` errors per unit (`-Se<N>`, default: `50`) |
| `--show-errors N` | Prints up to `N` individual errors in the console summary (default: `15`) |
| `--prefer-lcl-synedit` | Uses Lazarus 64-bit SynEdit ahead of `src/vendor/synedit` |
| `-D SYMBOL` / `--define` | Adds `-dSYMBOL` (repeatable) |
| `--extra-flag FLAG` | Passes raw flags directly to `ppcx64.exe` (repeatable) |
| `--out-dir DIR` | Isolates build artifacts in a custom folder (handy for parallel builds) |
| `--json` | Emits structured diagnostics JSON to stdout |

Every run also writes:
- Full raw compiler output: `.local/build_win64/build.log`
- Structured JSON report (first failing unit, error counts, top error categories): `.local/build_win64/diagnostics.json`

---

### Publishing a Release (GitHub Actions)

Releases are built on GitHub by `.github/workflows/release.yml` (Lazarus 4.8 / FPC 3.2.2 installer pinned by SHA-256, audio DLLs fetched and verified by `tools/fetch_win64_runtime_dlls.py`, GUI installer built by `tools/build_installer.py`, ZIP packed by `tools/package_release.py`).

1. Bump `cOpenCossacks3Version` in `src/engine_ext/XDiagnostics.pas`, write the release text in `docs/RELEASE_vX.Y.Z.md` (for players, in plain words: what changed for them, not how; see the earlier `RELEASE_v*.md`) point the **Latest Release Notes** row of the Documentation Index in `README.md` to the new file, and commit them together (without the file the release text is the list of commits since the previous tag, see `tools/release_notes.py`). The **Release** badge at the top of `README.md` reads the latest published GitHub release by itself, so it needs no edit.
2. Run `RELEASE.bat` (or `python tools/release.py`; `--dry-run` only checks). It warns when not on `main`, offers to create the `vX.Y.Z` tag on the current commit, checks the tag against the source version and pushes it.
3. The tag push builds the distribution, creates the release and uploads `OpenCossacks3-Win64-vX.Y.Z.zip` and its `.sha256`.

A release published manually in the GitHub UI is built the same way; an existing tag can be rebuilt via *Actions -> Release -> Run workflow*, and the same manual run with `update_notes` (and `rebuild` off) replaces the release text with `docs/RELEASE_vX.Y.Z.md` from `main`. Only accounts with write access can trigger it, and the workflow re-checks the actor's permission.

---

## 4. Automated Test Suite & Act 1 Reference Verification

### Engine Test Suite

Run the unified Act 2 test and verification runner (`tools/test_engine_suite.py`, zero external dependencies):

```powershell
# Run all suites (static hygiene + Win32 PE + Win64 milestones/compat + engine_ext dual-compile)
python tools/test_engine_suite.py --all

# Run specific subsets
python tools/test_engine_suite.py --static --win32
python tools/test_engine_suite.py --win64 --json
python tools/test_engine_suite.py --ext
```

Suite stages:
- `--static`: Verifies Win64 static hygiene (no unprotected bare `asm` blocks under `CPUX86_64`) and `.res` resource integrity.
- `--win32`: Invokes `tools/build_standalone.py --verify-pe` and validates all 11 PE checks.
- `--win64`: Compiles core Win64 milestones, all `src/compat/*.pas` shims, and probes `src/engine.dpr` via `tools/build_win64.py`.
- `--ext`: Dual-compiler verification (`ppcx64` Win64 + `DCC32.EXE` Win32) across all `src/engine_ext/*.pas` units.

### Act 1 Byte-Exact Verification (`< 1 s`, Zero Disk Caches)

Act 1 proved `100.000%` (`5,621,248 / 5,621,248` bytes) of the DRM-free `cossacks.exe` and anchored the cryptographic state in `recovery/anchor.json`. You can re-verify the Act 1 reference in under one second at any time:

```powershell
# 1. Inductive physical byte-ownership inventory (~0.5s, <50 MB RAM)
python decomp/experiments/source-inventory-v13-20261214/inventory.py `
    --anchor recovery/anchor.json `
    --head HEAD `
    --output .local/inv-v13

# 2. Inductive whole-EXE delta build with poisoned-opaque (b ^ 0xFF) replay (~0.4s)
python decomp/toolchain/c3/delta_exe_build.py `
    --anchor recovery/anchor.json `
    --head HEAD `
    --output .local/delta-cossacks.exe
```

If you need a full cold historical Act 1 build regenerating stock Delphi DATA chunks:

```powershell
& .\.local\recovery-venv\Scripts\python.exe tools/build_cossacks.py
```

---

## 5. Safe Isolated Runtime Testing (Without Modifying Steam Installs)

Never overwrite your installed Steam `cossacks.exe` or modify user mods/saves in place. Instead, stage a disposable sandbox under `.local/runtime_sandbox/`:

### Step 1: Create the Sandbox Directory

```powershell
$SteamGameDir = "C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3"
$Sandbox = Join-Path (Get-Location) ".local\runtime_sandbox"

New-Item -ItemType Directory -Force -Path $Sandbox | Out-Null

# Copy freshly built standalone executable
Copy-Item -Force ".\.local\build_win32\cossacks.exe" "$Sandbox\cossacks.exe"

# Copy required runtime DLLs (adjust list if your install has additional DLLs)
foreach ($dll in @("OpenAL32.dll", "wrap_oal.dll", "steam_api.dll", "steamapp.dll")) {
    $srcDll = Join-Path $SteamGameDir $dll
    if (Test-Path $srcDll) {
        Copy-Item -Force $srcDll (Join-Path $Sandbox $dll)
    }
}

# Link read-only game data directory via NTFS junction (zero disk duplication)
$DataLink = Join-Path $Sandbox "data"
if (-not (Test-Path $DataLink)) {
    New-Item -ItemType Junction -Path $DataLink -Target (Join-Path $SteamGameDir "data") | Out-Null
}
```

### Step 2: Launch & Observe Safely

```powershell
# Launch isolated process from the sandbox working directory
$proc = Start-Process -FilePath "$Sandbox\cossacks.exe" -WorkingDirectory $Sandbox -PassThru
Write-Host "Started PID=$($proc.Id)"
```

Notes for runtime testing:
- **Single-instance lock**: `engine.dpr` creates the mutex `UnicornStartup`. Close any existing Cossacks 3 instance first, or pass `-restart` when testing restart flows.
- **Win32 DEP notice**: On 32-bit builds, if Windows DEP is set to `AlwaysOn`, `engine.dpr` warns before starting because of legacy Win32 JIT buffers; 64-bit builds remove this limitation.
- **Safe cleanup warning**: Before deleting `$Sandbox`, **always** unlink NTFS junctions first so Windows PowerShell 5.1 never traverses into your real Steam `data/` directory:

```powershell
# ALWAYS remove the junction first using cmd rmdir (never Remove-Item -Recurse on a junction!)
cmd /c rmdir "$Sandbox\data"
Remove-Item -Recurse -Force $Sandbox
```

---

## 6. Troubleshooting & Clean Workspace Tips

- **Stale `.dcu` or `.ppu` files**: Run `tools/build_standalone.py` without `--incremental` (full `-B`) or `tools/build_win64.py --clean` whenever interface sections or search paths change.
- **Git status cleanliness**: Keep all build outputs, logs, and sandboxes inside `.local/` (already ignored by `.gitignore`). Never commit `.dcu`, `.ppu`, `.o`, `.exe`, or `.map` files.
- **Parallel Win64 builds**: Pass distinct `--out-dir .local/build_win64_<tag>` directories so parallel compiler invocations do not collide on `.ppu`/`.o` files.
- **Missing `ppcx64.exe`**: Verify `.local/fpc64/fpc/3.2.2/bin/x86_64-win64/ppcx64.exe` exists, or pass `--fpc-root <your-lazarus-dir>` to `tools/build_win64.py`.
