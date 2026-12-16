# Working in This Repository (Act 2)

Follow the user's current instructions and authorized scope. This file does not
grant permission on its own to act outside the assigned task, send external
messages, or modify an installed copy of the game.

## Project Context
- **Act 1 Complete (`100.000%` DRM-free `cossacks.exe`, `5,621,248 / 5,621,248` bytes):**
  The frozen proof base (`1,607` recovery layers and `12` `data-layers`) is archived
  in `decomp/` and `recovery/anchor.json`. Fast verification of the reference binary
  remains available via `source-inventory-v13` and `delta_exe_build.py` (< 1 s).
- **Act 2 (Active Goal):** Maintain and modernize the clean, editable, standalone
  Windows Object Pascal engine (`src/`), targeting modern 64-bit Free Pascal
  (`x86_64-win64`, Free Pascal 3.2.2 + Lazarus LCL — eliminating the 2 GB RAM limit
  and 2002 Delphi 7 lock-in) alongside the standalone Win32 (`i386-win32`) build,
  and deliver real engine improvements (GPU instancing & VBOs, x86-64 script JIT/VM,
  60x deterministic map generation, multithreaded pathfinding, RAM replay scrubbing,
  high-refresh-rate display & camera upgrades, and Steamworks/Workshop parity).

## Working Rules
- **Git & Publishing:**
  - Legacy `recovery-coordination`, `main-publication-window`, and `claims.json`
    locks are no longer required; standard commits and branches apply.
  - Never force-push or discard someone else's uncommitted changes without an
    explicit request from the user.
- **Build & Verification:**
  - Before pushing changes in `src/`, verify compilation with Win64 FPC
    (`python tools/build_win64.py`) and/or Win32 Delphi 7
    (`python tools/build_standalone.py --verify-pe`), plus automated tests
    (`python tools/test_engine_suite.py`) and sandbox launch where applicable.
  - Keep the working tree clean: store temporary build outputs (`.dcu`, `.drc`,
    `.o`, `.ppu`, `.rsj`, `.a`, temporary logs) outside Git in `.local/` or
    `build/` (both gitignored).
  - Never modify a user's installed game assets or mods without explicit permission;
    for runtime tests, use the isolated sandbox launchers (`tools/run_win64_sandbox.py`
    or `tools/run_win32_sandbox.py`) against an owned copy.
- **On-Disk References:**
  - Active engine codebase: `src/` (`engine.dpr`, `framework/`, `game/`, `engine_ext/`,
    `compat/`, `vendor/`, `resources/`).
  - Documentation & Act 2 changelog: `docs/MODIFICATIONS.md`, `docs/BUILDING.md`,
    `docs/ARCHITECTURE.md`, `docs/ACT1_ARCHIVE.md`.
  - Extracted Delphi 7 reference sources: `decomp/reference/delphi7/` (read-only; do not edit).
  - Subsystem notes & historical logs: `decomp/recovered/CAMERA.md`,
    `decomp/recovered/pascal-xgroup-20261116/XGROUP.md`,
    `archive/act1-history/PROGRESS.md`, `archive/act1-history/PROJECT_LAYOUT.md`.
  - Pre-decompilation Ghidra pseudocode reference: `archive/pre-decomp-research/decompiled/`.
