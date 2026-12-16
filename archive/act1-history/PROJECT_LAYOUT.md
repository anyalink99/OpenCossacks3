> **Historical Act 1 Archive:** This document is preserved for historical reference; current repository layout and documentation live in the root [README.md](../../README.md) and [docs/](../../docs/).

# `cossacks-deep` Project Layout (Act 2)

Primary reference for directory roles and build pipelines.
Starting point: [README.md](../../README.md) · building: [docs/BUILDING.md](../../docs/BUILDING.md) ·
architecture: [docs/ARCHITECTURE.md](../../docs/ARCHITECTURE.md) · workflow rules:
[CONTRIBUTING.md](../../CONTRIBUTING.md) and [AGENTS.md](../../AGENTS.md).

## Main Split: Act 2 (`src/`) vs. Act 1 Archive (`decomp/`, `recovery/`)

- **`src/` — active Act 2 codebase.** A clean, editable, standalone-compilable
  Pascal engine for *Cossacks 3* with no binary patches, no `opaque.bin`, and no
  dependency on the mixed build. Supports native **Win32** builds
  (Delphi 7.1 `DCC32.EXE`) and a native **Win64 (`x86_64-win64`)** port using
  Free Pascal 3.2.2 + Lazarus 3.8 LCL.
- **`decomp/` and `recovery/` — frozen Act 1 archive (`100.000%` DRM-free `cossacks.exe`,
  `5,621,248 / 5,621,248` bytes).** Contains the cryptographic proof base
  (1,607 layers + 12 `data-layers`), reference materials, and fast `< 1 s` verifiers.
  See [docs/ACT1_ARCHIVE.md](../../docs/ACT1_ARCHIVE.md) for details.
- **`decompiled/` — Ghidra C-like pseudocode reference database** (read-only,
  not buildable source code).

---

## Repository Structure

| Path from root | Role | Track |
| --- | --- | --- |
| `src/` | Standalone engine source code (`engine.dpr`, `cossacks64.lpi`, `engine.res`) | Act 2 (primary) |
| `src/framework/` | Engine core and OSW framework: renderer, geometry, audio, math, UI | Act 2 (primary) |
| `src/game/` | *Cossacks 3* game simulation, units, maps, AI, scripting engine, camera (`X*`) | Act 2 (primary) |
| `src/vendor/` | Third-party libraries (`DirectX9`, `GLScene`, `SynEdit`, `TntUnicode`, `OpenAL`, `OggVorbis`, `TRegExpr`, `lNet`, `FastMM4`, etc.) | Act 2 (primary) |
| `src/compat/` | 64-bit FPC 3.2.2 / Lazarus LCL compatibility shims (`ScktComp`, `IdUDP*`, `JPEG`, `AppEvnts`, `PsAPI`, `TlHelp32`, `Consts`) | Act 2 (Win64) |
| `src/engine_ext/` | Modular Act 2 engine extensions (`XCameraModern`, `XPathfindMT`, `XModBridgeAPI`, `XCrashGuard`, `XDisplayModern`) | Act 2 (enhancements) |
| `src/resources/` | Build resources (`SPIN.RES` and icons/version info) | Act 2 (primary) |
| `tools/build_standalone.py` | Standalone Win32 build (`DCC32.EXE`, ~7 s) and 11/11 PE integrity checks | Act 2 (build) |
| `tools/build_win64.py` | Native Win64 build (`x86_64-win64`, FPC 3.2.2 + Lazarus 3.8 LCL from `.local/fpc64`) | Act 2 (build) |
| `tools/test_engine_suite.py` | Automated Act 2 test suite (`--static`, `--win32`, `--win64`, `--ext`, `--all`) | Act 2 (tests) |
| `.github/workflows/ci-win64.yml` | GitHub Actions CI: `tools/*.py` syntax check, Lazarus 3.8 + FPC 3.2.2 setup/cache, and Win64 build | Act 2 (CI) |
| `docs/` | Current documentation: [BUILDING.md](../../docs/BUILDING.md), [ARCHITECTURE.md](../../docs/ARCHITECTURE.md), [ACT1_ARCHIVE.md](../../docs/ACT1_ARCHIVE.md), [RECOVERY_HISTORY.md](../../docs/RECOVERY_HISTORY.md) | Documentation |
| `docs/features/` | Specifications and design docs for Act 2 extensions ([MODERN_CAMERA.md](../../docs/features/MODERN_CAMERA.md), [MODERN_DISPLAY.md](../../docs/features/MODERN_DISPLAY.md), etc.) | Act 2 (docs) |
| `docs/recovery-progress-history/` | Historical metrics and Act 1 coverage SVG chart up to 100.000% | Act 1 Archive |
| `decomp/` | Frozen Act 1 base: 1,607 layers, 12 `data-layers`, pinned compiler `decomp/recovered/tools/Delphi71/`, reference sources `decomp/reference/delphi7/`, `< 1 s` verifiers ([decomp/README.md](../../decomp/README.md)) | Act 1 Archive / Win32 toolchain |
| `recovery/` | Cryptographic Act 1 anchor (`anchor.json`) and accepted functions registry (`accepted.json`, 27,784 bodies / 3,813,214 B) | Act 1 Archive |
| `c3ai/` | AI agent platform for *Cossacks 3*: MCP server, deterministic executor, playbooks, RL training ([c3ai/README.md](../../c3ai/README.md)) | AI / integration |
| `decompiled/` | Ghidra pseudocode exports (read-only research reference) | Research |
| `findings/`, `derived/`, `tooling/`, `engine_bugs/` | Subsystem notes ([findings/README.md](../../findings/README.md)), indexes, export tools ([tooling/README.md](../../tooling/README.md)), and bug analyses | Research |
| `native_mods/`, `mods/` | Historical native patches/injector and working mod examples | Modding |
| `.local/` | Local non-Git artifacts: `.local/build_win32/`, `.local/build_win64/`, `.local/fpc64/`, and temporary test reports | Local build (gitignored) |

---

## Core Build & Verification Commands (Act 2)

From the repository root:

### 1. Standalone Win32 Build (Delphi 7.1 `DCC32.EXE`)

```powershell
python tools/build_standalone.py --verify-pe
```

- Output: `.local/build_win32/cossacks.exe` (intermediate `.dcu` files are isolated in `.local/build_win32/dcu/`).
- Runs 11/11 PE checks (GUI subsystem, `LARGE_ADDRESS_AWARE`, high-performance GPU exports, sections, imports, resources).
- Uses the pinned `DCC32.EXE` from `decomp/recovered/tools/Delphi71/` and does **not** require `opaque.bin`, Wine, Docker, or installed game files.

### 2. Native Win64 Build (`x86_64-win64`, FPC 3.2.2 + Lazarus 3.8 LCL)

```powershell
# Full project build
python tools/build_win64.py --clean

# Quick single-unit compilation
python tools/build_win64.py src/engine_ext/XCameraModern.pas
```

- Uses the local toolchain in `.local/fpc64` (without modifying global `PATH`).
- Output and diagnostics: `.local/build_win64/exe/`, `.local/build_win64/build.log`, `.local/build_win64/diagnostics.json`.

### 3. Automated Act 2 Test Suite

```powershell
python tools/test_engine_suite.py --all
```

Supports selective section runs: `--static` (64-bit inline `asm` hygiene and `.RES` integrity), `--win32`, `--win64`, `--ext` (dual-compiler verification of all modules in `src/engine_ext/`).

---

## Fast Act 1 Archive Verification (`< 1 s`)

The Act 1 reference base is preserved unchanged. When needed, it can be re-verified without a full rebuild (see [docs/ACT1_ARCHIVE.md](../../docs/ACT1_ARCHIVE.md) for details):

```powershell
# Physical accounting of all 5,621,248 / 5,621,248 DRM-free bytes (source-inventory-v13)
python decomp/experiments/source-inventory-v13-20261214/inventory.py `
  --anchor recovery/anchor.json `
  --head 345abe47733ee8dde7489d6d2354fff280fafefb

# Inductive poisoned-opaque whole-EXE verification (delta_exe_build)
python decomp/toolchain/c3/delta_exe_build.py `
  --anchor recovery/anchor.json `
  --head 345abe47733ee8dde7489d6d2354fff280fafefb
```

---

## Tree Hygiene & Preservation Conventions

- **Active development takes place in `src/` and `tools/`** (plus documentation in `docs/` and `PROGRESS.md`). Do not edit frozen materials in `decomp/reference/delphi7/`, `decomp/recovered/`, and `recovery/` without an explicit Act 1 archive maintenance task.
- **All temporary build artifacts** (`.dcu`, `.ppu`, `.o`, `.or`, `.exe`, `.map`, `.drc`, `.log`) must remain in `.local/` or `build/` (both directories are in `.gitignore`).
- **Reference directories (`decompiled/`, `findings/`, `derived/`)** do not participate in builds, but are preserved as a research knowledge base on engine internals and data formats.
- **Game assets are not stored in the repository.** For local runtime launches, use an isolated copy of data from your own licensed *Cossacks 3* installation and do not modify user mods/assets without an explicit request.
