---
name: cossacks-recovery
description: Develop, modernize, build, and verify the standalone Win32/Win64 Cossacks 3 Pascal engine (Act 2) and consult or verify the frozen 100.000% Act 1 decompilation archive.
---

# Cossacks 3 Engine Workflow (Act 2)

Use this skill for engineering work in `cossacks-deep`. Read root `AGENTS.md`, `CONTRIBUTING.md`, and `PROJECT_LAYOUT.md` first. User instructions always take precedence; this skill grants no authority outside the user's explicit scope.

## Current Project State

- **Act 1 is 100.000% complete and frozen** (`5,621,248 / 5,621,248 B` of the official DRM-free `cossacks.exe`, 1,607 code layers + 12 `data-layers`, anchored in `recovery/anchor.json` and documented in `docs/ACT1_ARCHIVE.md`).
- **Act 2 is the active engineering phase:** evolving the standalone Pascal codebase in `src/` into a clean, self-contained, modern 64-bit Windows (`x86_64-win64`) engine without legacy 2 GB RAM limits, `opaque.bin`, or Delphi 7 lock-in, while shipping modular upgrades in `src/engine_ext/` (camera, multithreaded deterministic pathfinding, modding/`c3ai` bridge, crash/memory guard, modern high-DPI/borderless display).
- **No legacy Act 1 coordination bureaucracy:** `recovery-coordination`, `claims.json`, and `main-publication-window` are retired. Commit and push directly to `main` (or via a normal local feature branch) without claim locks. Never force-push and never revert or discard other uncommitted changes without explicit user instruction.

## Standard Act 2 Workflow

1. **Keep active edits in `src/` (and supporting `tools/` / `docs/`):**
   - `src/framework/`, `src/game/`, `src/vendor/`: core engine, simulation, rendering, audio, and third-party units.
   - `src/compat/`: 64-bit FPC 3.2.2 + Lazarus 3.8 LCL compatibility shims (`ScktComp`, `IdUDP*`, `JPEG`, `AppEvnts`, `PsAPI`, `TlHelp32`, `Consts`).
   - `src/engine_ext/`: modular Act 2 engine features (`XCameraModern.pas`, `XPathfindMT.pas`, `XModBridgeAPI.pas`, `XCrashGuard.pas`, `XDisplayModern.pas`). Keep hooks in `src/game/` and `src/framework/` minimal and clearly scoped.
   - Treat `decomp/reference/delphi7/`, `decomp/recovered/`, `recovery/`, and `decompiled/` as read-only reference/archive unless explicitly asked to maintain an Act 1 tool or doc.

2. **Follow dual Delphi 7 Win32 + FPC 64-bit (`x86_64-win64`) hygiene:**
   - Start dual-compatible units with `{$IFDEF FPC}{$MODE DELPHI}{$ENDIF}` and `{$H+}`.
   - Never cast pointers to `Integer`, `LongInt`, or `Cardinal`; use `PtrInt` / `PtrUInt` (with `{$IFNDEF FPC}` typedef fallback for Delphi 7).
   - Use 64-bit-safe WinAPI calls (`GetWindowLongPtr` / `SetWindowLongPtr`, `LPARAM(PtrInt(...))`) under `{$IFDEF CPUX86_64}`.
   - Write all new logic in portable pure Pascal — never introduce new unguarded 32-bit inline `asm`.
   - Keep serialized file, savegame, replay, and network structures fixed-width (`Byte`, `Word`, `SmallInt`, `LongInt`, `Cardinal`, `Int64`, `Single`, `Double`).
   - Guard strictly Win32-only shims (`FastMM4`, `FastMove`, `Fastcode`, `dsDep`, `XRegDep`) under `{$IFNDEF CPUX86_64}`.
   - Preserve strict simulation determinism (ordering, tie-breaking, floating-point reductions) in gameplay, AI, and multithreaded pathfinding.

3. **Build and verify before committing or pushing:**
   - **Win32 standalone build (`DCC32.EXE`, ~7 s) + 11/11 PE checks:**
     ```powershell
     python tools/build_standalone.py --verify-pe
     ```
   - **Win64 native build (`x86_64-win64`, FPC 3.2.2 + Lazarus 3.8 LCL from `.local/fpc64`):**
     ```powershell
     python tools/build_win64.py --clean
     # Or fast single-unit check:
     python tools/build_win64.py src/engine_ext/<Unit>.pas
     ```
   - **Automated Act 2 test suite (`--static`, `--win32`, `--win64`, `--ext`, or `--all`):**
     ```powershell
     python tools/test_engine_suite.py --all
     ```
   - Check CI parity with `.github/workflows/ci-win64.yml` (including Python syntax validity for `tools/*.py`).

4. **Keep the working tree clean and runtime tests isolated:**
   - Keep all build intermediates and outputs (`.dcu`, `.drc`, `.o`, `.ppu`, `.exe`, `.map`, logs, local toolchains) inside `.local/` or `build/` (gitignored). Do not commit stray artifacts like `ppas.bat` or `.ppu`/`.o` files into `src/` or the repo root.
   - Never modify the user's installed game assets or mods without explicit permission. For runtime tests, launch against an isolated, owned copy of game data and mutable config.

5. **Consult and verify Act 1 archive only when needed:**
   - Subsystem notes and historical contracts live in `decomp/recovered/CAMERA.md`, `decomp/recovered/pascal-xgroup-20261116/XGROUP.md`, `findings/`, `decompiled/`, and `docs/ACT1_ARCHIVE.md`.
   - Fast `< 1 s` verification of the frozen Act 1 baseline (using the pinned Act 1 completion commit):
     ```powershell
     python decomp/experiments/source-inventory-v13-20261214/inventory.py --anchor recovery/anchor.json --head 345abe47733ee8dde7489d6d2354fff280fafefb
     python decomp/toolchain/c3/delta_exe_build.py --anchor recovery/anchor.json --head 345abe47733ee8dde7489d6d2354fff280fafefb
     ```
   - Update `PROGRESS.md` and `docs/features/` when shipping user-facing Act 2 milestones or engine extensions.
