# Contributing to OpenCossacks3 (Act 2)

Contributions to the open-source *Cossacks 3* engine are welcome.

**Act 1 is complete (`100.000%` of DRM-free `cossacks.exe` recovered and archived in `decomp/` and `recovery/anchor.json`).**  
Act 2 uses a standard open-source GitHub workflow: fork or create a branch, work in `src/`, verify your builds locally, and open a pull request.

---

## Ground Rules

- **Never commit copyrighted game assets.** This repository contains engine source code, tooling, and verification metadata only. Keep your legally licensed *Cossacks 3* data files outside the repository and run live tests against an isolated sandbox.
- **Keep the tree clean.** Build outputs and local toolchains belong in `.local/` or `build/` (both gitignored). Do not commit `.dcu`, `.ppu`, `.o`, `.or`, `.exe`, `.dll`, `.map`, `.drc`, or `.log` build artifacts.
- **Do not edit Act 1 archive files** under `decomp/` or `recovery/` unless fixing a documented verifier issue. All active engine development lives in `src/`.

---

## Local Development Setup

### Prerequisites
- **Windows x64**
- **Python 3.10+** and **Git**
- **Win32 builds**: Pinned Delphi 7.1 (`DCC32.EXE`) located in `decomp/recovered/tools/Delphi71/`.
- **Win64 builds**: Local **Lazarus 3.8 + Free Pascal 3.2.2 (`x86_64-win64`)** installed into `.local/fpc64` (no global `PATH` changes required).

### Installing Local Lazarus 3.8 + FPC 3.2.2 Win64 (`.local/fpc64`)

1. Download the official Windows 64-bit installer `lazarus-3.8-fpc-3.2.2-win64.exe` from [Lazarus SourceForge](https://sourceforge.net/projects/lazarus/files/Lazarus%20Windows%2064%20bits/Lazarus%203.8/).
2. Install it into `<repo>\.local\fpc64` (interactively or silently from PowerShell):

```powershell
$target = Join-Path (Get-Location).Path ".local\fpc64"
Start-Process -FilePath ".\lazarus-3.8-fpc-3.2.2-win64.exe" `
  -ArgumentList "/VERYSILENT","/SUPPRESSMSGBOXES","/NORESTART","/SP-","/NOICONS","/DIR=$target" `
  -Wait
```

3. Verify the compiler (and regenerate `fpc.cfg` if you moved the folder):

```powershell
$fpcBase = Join-Path (Get-Location).Path ".local\fpc64\fpc\3.2.2"
& "$fpcBase\bin\x86_64-win64\fpcmkcfg.exe" -s -d "basepath=$fpcBase" -o "$fpcBase\bin\x86_64-win64\fpc.cfg"
& "$fpcBase\bin\x86_64-win64\ppcx64.exe" -iV -iTP -iTO
# Expected: 3.2.2 x86_64 win64
```

---

## Building & Testing Locally

### 1. Win32 Standalone Build (Delphi 7.1 `DCC32.EXE`, ~7 s)

```powershell
python tools/build_standalone.py --verify-pe
```

- Outputs `.local/build_win32/cossacks.exe` and `.local/build_win32/dcu/*.dcu`.
- Runs all **11 PE integrity checks** (machine type, GUI subsystem, Large Address Aware flag, GPU high-performance exports, sections, imports).
- Useful flags:
  - `--incremental` : faster rebuilds using `-M` instead of `-B`
  - `--map` : emit detailed linker `.map` (`-GD`)
  - `--json` : machine-readable build and PE verification output

### 2. Win64 Native Build (FPC 3.2.2 + Lazarus 3.8 LCL)

```powershell
# Full engine build
python tools/build_win64.py --clean

# Fast compile of an individual unit
python tools/build_win64.py src/compat/ScktComp.pas
python tools/build_win64.py src/engine_ext/YourFeature.pas
```

- Outputs binaries to `.local/build_win64/exe/`, unit caches to `.local/build_win64/units/`, and diagnostics to `.local/build_win64/build.log` and `.local/build_win64/diagnostics.json`.
- Useful flags:
  - `--opt 0|1|2|3` : FPC optimization level (default `3` for release builds; `2` or `1` for fast dev builds)
  - `--debug` : DWARF + lineinfo symbols (`-g -gl`)
  - `--verbose` : print full compiler stdout/stderr
  - `--json` : emit structured JSON diagnostics
  - `--fpc-root <path>` : override `.local/fpc64`

### 3. Isolated Sandbox Launchers (`scripts/`)

Test builds against a local *Cossacks 3* install without modifying Steam files or `Documents\cossacks`:

```powershell
.\scripts\PLAY_COSSACKS64.bat          # Launch Win64 build in isolated sandbox
.\scripts\CONFIG_COSSACKS64.bat        # Open Win64 pre-launch configuration dialog
.\scripts\PLAY_COSSACKS32.bat          # Launch Win32 standalone build in isolated sandbox
.\scripts\INSTALL_TO_STEAM.bat         # Side-by-side Steam install (with backup)
.\scripts\RESTORE_STEAM_ORIGINAL.bat   # Restore original Steam executable
```

### 4. Tests & Python Tooling Checks

```powershell
# Dual-target engine and engine_ext verification suite
python tools/test_engine_suite.py --all --strict-win64-engine

# Verify Python syntax of all scripts under tools/
python -c "import glob, pathlib; [compile(pathlib.Path(f).read_text(encoding='utf-8-sig'), f, 'exec') for f in glob.glob('tools/*.py')]; print('OK')"
```

---

## Dual Delphi 7 / FPC 64-bit Coding Style

Every new or edited unit under `src/` should compile cleanly on **both** 32-bit Delphi 7.1 (`DCC32.EXE`) and 64-bit Free Pascal (`ppcx64 -Mdelphi`), unless explicitly scoped to `src/compat/` (FPC-only shims).

### Unit Header Directives

Start dual-compatible units with:

```pascal
{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}
{$H+}
unit MyUnit;
```

### `{$IFDEF CPUX86_64}` & Pointer-Width (`PtrInt` / `PtrUInt`) Rules

1. **Never cast pointers to `Integer`, `LongInt`, or `Cardinal`.**  
   On `x86_64-win64`, `Pointer` is 8 bytes while `Integer`/`Cardinal` are 4 bytes; casting truncates addresses and causes crashes.
   - Always use `PtrInt` / `PtrUInt` for pointer arithmetic, pointer tagging, or pointer-sized integer fields.
   - Because Delphi 7 predates `PtrInt`/`PtrUInt`, define them cleanly when compiling without FPC (or import them from a shared header):
     ```pascal
     {$IFNDEF FPC}
     type
       PtrInt  = Integer;
       PtrUInt = Cardinal;
     {$ENDIF}
     ```
2. **Use 64-bit-safe Win32 APIs for handles and window user data.**  
   `HWND`, `THandle`, `WPARAM`, `LPARAM`, `LRESULT`, and `TSocket` are 64-bit on Win64.
   - Prefer `GetWindowLongPtr` / `SetWindowLongPtr` with `GWLP_USERDATA` / `GWLP_WNDPROC` under `{$IFDEF CPUX86_64}` (falling back to `GetWindowLong` / `SetWindowLong` on Delphi 7 Win32).
   - Never pack a `TObject` or `Pointer` into a 32-bit `Integer` field or `SendMessage` cast without `LPARAM(PtrInt(Obj))`.
3. **No new 32-bit inline `asm`.**  
   All 230+ legacy x86 inline `asm` blocks have been ported to portable pure Pascal. Write new routines in clean Pascal. If an existing x86 `asm` path must be kept temporarily for Win32, guard the pure-Pascal implementation under `{$IFDEF CPUX86_64}` (or prefer pure Pascal for both targets).
4. **Keep binary, file, and network layouts fixed-width.**  
   Never use `Pointer`, `PtrInt`, or `NativeInt` inside packed structs written to disk, savegames, replays, or network packets. Use explicit fixed-width types (`Byte`, `Word`, `SmallInt`, `Cardinal`/`LongWord`, `LongInt`, `Int64`, `Single`, `Double`).
5. **Guard Win32-only legacy units.**  
   Memory/DEP shims that are strictly 32-bit (`FastMM4`, `FastMove`, `Fastcode`, `dsDep`, `XRegDep`) must stay inside `{$IFNDEF CPUX86_64}` blocks, matching `src/engine.dpr`.
6. **Preserve simulation determinism.**  
   For gameplay, unit AI, and pathfinding code, keep iteration orders, tie-breaking, and floating-point reductions deterministic across runs and CPU core counts so multiplayer and replays never desync.
7. **Watch common FPC vs Delphi 7 differences.**
   - Initialize `Result` explicitly before early exits or loops.
   - Avoid relying on side effects in `with` blocks or non-standard Delphi 7 RTL internals when standard `SysUtils`/`Classes`/`SyncObjs` calls work identically on both compilers.
   - Keep `src/compat/` shims strictly compatible with FPC 3.2.2 + Lazarus 3.8 LCL (`-dLCL -dLCLwin32`).

---

## Adding New Features under `src/engine_ext/`

Act 2 engine upgrades live in `src/engine_ext/` so enhancements stay modular, testable, and easy to review without tangling into recovered legacy units.

### Recommended Pattern

1. **Create a self-contained unit** under `src/engine_ext/` with a clear, descriptive name (for example, `XCameraModern.pas`, `XPathfindMT.pas`, `XCrashGuard.pas`, `XDisplayModern.pas`).
2. **Keep diffs in `src/game/` and `src/framework/` minimal.** Add small, clearly commented hook calls into your `src/engine_ext/` unit rather than rewriting large legacy procedures inline.
3. **Document design & configuration** for significant features in `docs/features/` (architecture, settings, determinism guarantees, and toggle/fallback behavior).
4. **Make features safe by default:**
   - Guard optional capabilities cleanly so vanilla *Cossacks 3* gameplay works out of the box.
   - Validate all external inputs (config files, mod scripts, named pipes, network data).
5. **Verify on both targets:**
   - Compile your unit and full `src/engine.dpr` with `python tools/build_win64.py`.
   - Verify Win32 standalone compilation and PE checks with `python tools/build_standalone.py --verify-pe`.
   - Add or update automated checks in `tools/test_engine_suite.py` when applicable.

---

## Pull Request Checklist

Before opening a pull request, please confirm:

- [ ] **Win32 build passes**: `python tools/build_standalone.py --verify-pe` succeeds (11/11 PE checks).
- [ ] **Win64 build passes**: `python tools/build_win64.py` compiles modified/added units and `src/engine.dpr` cleanly.
- [ ] **64-bit hygiene**: No `Integer(Ptr)` / `Cardinal(Ptr)` pointer truncations, no unguarded 32-bit `asm`, proper `{$IFDEF CPUX86_64}` / `PtrInt` handling.
- [ ] **Determinism intact**: Simulation, pathfinding, and multiplayer-visible logic remains deterministic.
- [ ] **Tests & scripts pass**: `python tools/test_engine_suite.py --all --strict-win64-engine` and Python syntax checks for `tools/*.py` pass.
- [ ] **Clean diff**: No `.dcu`, `.ppu`, `.o`, `.exe`, `.dll`, `.local/`, `build/`, or copyrighted game assets staged.
- [ ] **Docs updated**: Relevant notes added to `docs/MODIFICATIONS.md`, `docs/features/`, or inline comments when introducing user-facing changes.

---

## Helpful References

- [README.md](README.md) : Project overview, downloads, and quick start
- [docs/MODIFICATIONS.md](docs/MODIFICATIONS.md) : Complete Act 2 engine modification catalog
- [docs/BUILDING.md](docs/BUILDING.md) : Detailed Win32 and Win64 build and launch guide
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) : Engine and 64-bit architecture overview
- [docs/SANDBOX_TESTING.md](docs/SANDBOX_TESTING.md) : Isolated sandbox runner and smoke testing
- [docs/ACT1_ARCHIVE.md](docs/ACT1_ARCHIVE.md) : Historical Act 1 100.000% decompilation proof archive
- [SECURITY.md](SECURITY.md) : Vulnerability disclosure and security guidelines
- [LICENSE](LICENSE) : Licensing terms and scope notice
