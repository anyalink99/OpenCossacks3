# Research & Reverse-Engineering Tooling Reference

[Home](../README.md) · [Project Layout](../archive/act1-history/PROJECT_LAYOUT.md) · [Contributing](../CONTRIBUTING.md)

Detailed descriptions of directories, historical reverse-engineering artifacts,
and research commands live here. Local absolute paths in legacy commands reflect
the original analysis environment; on a new machine, use the setup/doctor
workflow from [CONTRIBUTING.md](../CONTRIBUTING.md). All commands below are
run from the repository root (`<repo-root>`).

Recovery toolchain roadmap: [RECOVERY_TOOLCHAIN_ROADMAP.md](RECOVERY_TOOLCHAIN_ROADMAP.md).
Rationale, Space Rangers comparison, and measurements:
[RECOVERY_TOOLCHAIN_RESEARCH.md](RECOVERY_TOOLCHAIN_RESEARCH.md).
Additional references: [LEGIE research](LEGIE_TOOLCHAIN_RESEARCH.md) and
[IDR, objdiff, and external recovery tools](EXTERNAL_RECOVERY_TOOLS_RESEARCH.md).
Priorities, dependencies, bounded pilots, and acceptance criteria:
[RECOVERY_TOOLCHAIN_IMPLEMENTATION_PLAN.md](RECOVERY_TOOLCHAIN_IMPLEMENTATION_PLAN.md).

## Start Here: Build Roots and Directory Roles

The standalone modernized engine source lives in **`src/`** (see
[BUILDING.md](BUILDING.md) and [ARCHITECTURE.md](ARCHITECTURE.md)). The frozen
Act 1 exact-recovery project lives in **`decomp/`**, with its verified mixed
snapshot in **`decomp/recovered/`**. **`archive/pre-decomp-research/decompiled/`
holds exploratory C-like Ghidra pseudocode, not buildable game source.** It is
archived as reference material and is not required for building the engine.

To rebuild the historical Act 1 mixed snapshot from the repository root:

```powershell
python -m pip install -r decomp/requirements.txt
python decomp/decomp.py mixed build --project recovered
```

Output: `decomp/recovered/build/cossacks.exe`. Note that `decomp.py build` is a
partial matching workbench rather than the standalone `src/` build.

Directory map and preservation rules:
**[PROJECT_LAYOUT.md](../archive/act1-history/PROJECT_LAYOUT.md)**.
Act 1 build/recovery details: [decomp/README.md](../decomp/README.md).
Archived pseudocode notes:
[decompiled/README.md](../archive/pre-decomp-research/decompiled/README.md).

## Distribution & Legal Notice

The archived pre-decomp research tree contains Ghidra decompilations of
`cossacks.exe` and derived analysis notes. *Cossacks 3* is a commercial product
of GSC Game World; do not redistribute proprietary game binaries, assets, or
third-party Delphi compiler files publicly. Nothing in this repository replaces
a legally owned copy of *Cossacks 3* or a valid compiler license.

Any public companion repository (`<public-companion-repo>`) contains only
observable gameplay behavior, formulas, and analysis of open `.script` files
from `data/scripts/`.

## Archived Pre-Decomp Research Layout

Historical reverse-engineering artifacts were consolidated under `archive/`:

```text
archive/
├── act1-history/                 Act 1 progress logs, workflow & layout docs
├── legacy/
│   └── pre-source-experiments/   Archived pre-source runtime experiments
└── pre-decomp-research/
    ├── decompiled/               Exploratory Ghidra pseudocode; not build inputs
    ├── derived/                  Canonical machine-generated RE artifacts
    ├── engine_bugs/              Documented vanilla engine bug analyses
    ├── findings/                 Handwritten notes on specific engine mechanisms
    └── tooling/                  Ghidra scripts, headless launchers, templates
```

### `archive/pre-decomp-research/decompiled/`

**Exploratory reference material only — not buildable source code.** The
standalone Act 2 engine lives in `src/`, and the frozen Act 1 recovery project
lives in `decomp/recovered/`. See
[decompiled/README.md](../archive/pre-decomp-research/decompiled/README.md).

Ghidra decompilations aggregated under several schemes — all machine-generated
by `DecompileAll.py`. Every function starts with a banner showing its address,
size, callers, and callees.

| Subdirectory / File | Contents | Source |
| --- | --- | --- |
| `<bucket>.c` (e.g., `topology.c`, `path.c`) | **Named** functions in that bucket (grouped via `derived/function_categories.json`). ~145 files. | `DecompileAll.py` phase 1 |
| `_anonymous/<addr_prefix>.c` (`0040.c`, `0050.c`, …) | **Anonymous** `FUN_xxxxxxxx` functions bucketed by the upper 16 bits of their address (~10 files, ~15K functions) for easy grepping. | `DecompileAll.py` phase 2 |
| `_scratch/<name>.c` | Archive of ad-hoc requests run via `DecompileByName.py`. Preserves original anonymous snapshots when functions are renamed. | `DecompileByName.py` (mirrored from `<re-root>\out\decomp\`) |

The source of truth for these exploratory dumps is the corresponding Ghidra
database rather than the game build bytes. After significant renames, re-export
with `DecompileAll.py` (`apply_all.bat` does **not** run bulk decompilation
automatically because it is slow).

### `archive/pre-decomp-research/findings/`

Split into **two distinct categories** to keep abstraction levels separate (see
[findings/README.md](../archive/pre-decomp-research/findings/README.md)):

```text
archive/pre-decomp-research/findings/
  meta/      — cross-cutting reference: handbooks, methodology, indexes
  systems/   — per-subsystem deep-dives on specific game subsystems
```

#### `findings/meta/` — Reference Handbooks & Methodology

For reverse-engineering research, read after
[PROJECT_LAYOUT.md](../archive/act1-history/PROJECT_LAYOUT.md). For Act 1
recovery builds, start with `decomp/README.md`. Cross-subsystem material serving
as the navigation foundation for deep-dives:

| Document | Purpose |
| --- | --- |
| `engine_overview.md` | High-level map of the engine |
| `global_state.md` | `DMScriptRoot` chain + `DAT_` globals + VMT addresses — navigation hub |
| `struct_layouts.md` | Layouts of typed structs (`TGameObject`, `TPlayer`, `TStateMachine`, `TCadencer`, `TTopology`, `MapGenState`, …) |
| `vtables.md` | VMT slots by class (`vmt[+0x30] = Progress`, etc.) + list of registered vtable structs |
| `data_globals_registry.md` | `DAT_xxx` inventory + naming roadmap |
| `decompilation_handbook.md` | How to read decompilations, Delphi/Ghidra idioms, **§11 — `FUN_xxx` naming methodology** |
| `cleanup_log.md` | Cleanup pass log with before/after metrics |

Each document follows the pattern: overview → tables → cross-references.

#### `findings/systems/` — Subsystem Deep-Dives

One `.md` per subsystem, structured as: TL;DR → address map → per-function /
mechanism sections → conclusions → cross-references.

| Subsystem | Topics Covered |
| --- | --- |
| `rng_implementation.md` | Four independent seed stores, `Random` vs `RandomExt` |
| `threading_model.md` | All 7 `TThread` descendants + CPU load |
| `collision_and_cadencer.md` | `TCadencer` per-tick loop, "quantum tunneling" |
| `pathfinding.md` | Two-level pathfinding, walkability predicate, units walking into water |
| `record_sync.md` | `RecordManager` + `PackedFloat` + sync-packet format |
| `state_machine.md` | `TStateMachine`, how state handlers execute |
| `group_squad.md` | `TGroup`, squad/formation logic |
| `behaviour_components.md` | Class registry + per-class virtual methods |
| `ai_region.md` | `TAIRegion` |
| `world_topology_terrain_map.md` | Terrain grid, world coordinates |
| `camera_system.md` | `TCamera` + tracks |
| `gui_event_dispatch.md` | GUI event pipeline |
| `stretch_formation.md` | Boid-style formation logic |

### `archive/pre-decomp-research/tooling/`

Ghidra research pipeline — not a game builder. Entry point:
[tooling/README.md](../archive/pre-decomp-research/tooling/README.md).
This directory is the canonical source for Ghidra scripts; local copies under
`~/ghidra_scripts/` or `<re-root>/ghidra/Ghidra/Features/Base/ghidra_scripts/`
are mirrors and must be synced after editing scripts here.

| File | Purpose |
| --- | --- |
| **Bootstrapping (run once on a fresh project):** | |
| `AnnotateCossacksNative.py` | Pass 1: places labels on signature strings in `.rdata` |
| `AnnotateCossacksNativeP2.py` | Pass 2: follows xrefs to rename the actual code of 4,856 DWS natives |
| `CleanupDWSNatives.py` | Cleanup: sets `__stdcall`, parameter types/names, and return types on 4,856 DWS natives |
| **Mutating (re-applied after edits):** | |
| `NameKnownAnonymous.py` | Assigns meaningful names to anonymous `FUN_xxxxxxxx` routines (~120 entries) |
| `TypeStructs.py` | Defines partial structs in Ghidra `/Cossacks/` (`TGameObject`, `TPlayer`, `TStateMachine`, `TGroup`, `TBehaviour`, `TAIRegion`, `TTopology`, `TCadencer`, …) |
| `TypeRTLHelpers.py` | Sets signatures on RTL + `ValidateXxxHandle` helpers so callers automatically propagate typed `TXxx*` fields |
| **Exporting (generates `derived/`):** | |
| `ExportDWSFunctions.py` | `derived/named_functions.json` — all ~5,732 named functions with `n_callers`/`n_callees`/plate |
| `ExportAnonymousCandidates.py` | `derived/anonymous_candidates.json` — top 500 remaining anonymous `FUN_xxxxxxxx` with heuristics |
| `CategoriseNamedFunctions.py` | `derived/function_categories.json` — bucket classification by name prefix |
| `ExportXrefs.py` | `derived/xrefs.json` — call graph for all 20,992 functions (caller/callee names) |
| `BuildFunctionIndex.py` | `derived/functions.md` — browsable Markdown index by bucket (CPython, no Ghidra required) |
| `DetectVtableCalls.py` | `derived/vtable_calls.md` — frequency map of `(**(code **)(*X + 0xNN))()` calls in decompilations to surface vtable slots missing from `findings/meta/vtables.md` (CPython) |
| **Decompilation:** | |
| `DecompileAll.py` | Bulk decompilation of all named functions into `decompiled/<bucket>.c` (with TOC) |
| `DecompileByName.py` | Batch decompilation by function-name list from `<re-root>\out\decompile_request.txt` → `<re-root>\out\decomp\` |
| **Utilities + Orchestration:** | |
| `apply_all.bat` | **Ghidra annotation entrypoint** (not a game build). Runs `NameKnown` → `TypeStructs` → `TypeRTLHelpers` → all `Export*` → `BuildFunctionIndex`. Writes into `derived/`. Passing `sync` first robocopies live → `_ro`. |
| `run_decompile.bat` | Headless launcher for `DecompileByName.py` against the `_ro` mirror |
| `snapshot_ghidra.bat` | Snapshots the live Ghidra project to `<re-root>/snapshots/` (outside the repo) |
| `ResetRTLHelpers.py` | Rolls back RTL typing — for debugging `TypeRTLHelpers` |
| `ListCallingConventions.py` | Probe utility listing available calling conventions |
| `sample_request.txt` | Example request file format for `DecompileByName.py` |

### `archive/pre-decomp-research/derived/`

Canonical machine-generated RE artifacts tracked in the repository because they
are expensive to regenerate and persist across sessions:

| File | Size | Source | Purpose |
| --- | --- | --- | --- |
| `named_functions.json` | ~1.4 MB | `ExportDWSFunctions.py` | Index of all ~5,700 named functions (name, address, size, plate, `n_callers`, `n_callees`). Machine-readable foundation for other `derived/` files. |
| `function_categories.json` | ~1.2 MB | `CategoriseNamedFunctions.py` | Bucket classification (`top`/`sub`) by name prefix (~150 buckets). |
| `xrefs.json` | ~5.4 MB | `ExportXrefs.py` | Call graph listing caller and callee names for every function, avoiding repeated decompilations just to find callers. |
| `functions.md` | ~880 KB | `BuildFunctionIndex.py` (CPython) | Browsable Markdown index grouped by bucket; searchable with grep or any Markdown viewer. |
| `anonymous_candidates.json` | ~165 KB | `ExportAnonymousCandidates.py` | Top 500 remaining anonymous `FUN_xxxxxxxx` sorted by `callers + body_size`; feeds candidates into `NameKnownAnonymous.py`. |
| `cossacks_idr.map` | ~1.3 MB | IDR against `cossacks.exe` | Borland MAP with RTL and WinAPI import names. |

**External companion artifact (not stored here):**
- `derived/dws_native_signatures.json` (2.8 MB) — Pascal signatures of the 4,856
  native functions exposed to open `.script` files in `data/scripts/`. Generated
  by `parser/engine_recon/extract_dws_signatures.py` in the public companion
  repository.

## External Resources (Outside the Repository)

Required only for **Ghidra research commands**, not for building `src/` or
rebuilding `decomp/recovered/`:

```text
<re-root>\ghidra\                 <- Ghidra 12.1 PUBLIC (~1.5 GB)
<re-root>\idr\                    <- IDR (~5 MB)
<re-root>\projects\               <- Live Ghidra project (~200 MB)
<re-root>\projects_ro\            <- Read-only mirror of live project (~200 MB)
<re-root>\snapshots\              <- Dated snapshots (outside Git)
<re-root>\out\                    <- Scratch: decompile_request.txt, decomp/
```

Ghidra projects are excluded from Git (200 MB binary blobs that mutate on every
open). A lost live project can be regenerated in ~5–10 minutes (see
[Rebuilding the Ghidra Database from Scratch](#rebuilding-the-ghidra-database-from-scratch)).
Snapshots protect manual GUI edits (struct renames, custom comments) that
automated passes do not recreate.

## Ghidra Research Workflow

The steps below describe **Ghidra reverse-engineering research**, not building
the game executable. For Act 1 batch automation, see
[decomp/docs/batch-automation.md](../decomp/docs/batch-automation.md).

### Standard Loop: "Understand Subsystem X"

1. **Locate functions** — open `archive/pre-decomp-research/derived/functions.md`
   and search by topic or bucket (`topology`, `path`, `state/machine`, …), or
   grep `derived/named_functions.json`.
2. **Inspect dependencies** — check `derived/xrefs.json` to see callers/callees
   before spending time on decompilation.
3. **Write a request** — add one function name per line to
   `<re-root>\out\decompile_request.txt`.
4. **Run headless decompilation** — execute `tooling/run_decompile.bat` against
   `<re-root>\projects_ro\` so it never conflicts with the GUI.
5. **Read `<re-root>\out\decomp\*.c`**.
6. **Name newly identified symbols** — add entries to `NameKnownAnonymous.py`,
   struct fields to `TypeStructs.py`, and signatures to `TypeRTLHelpers.py`.
7. **Apply and re-export** — run `tooling/apply_all.bat` to refresh `derived/`
   (including `functions.md` and `xrefs.json`).
8. **Write a finding** — add `findings/systems/<topic>.md` following the
   template in `findings/meta/decompilation_handbook.md` §9, cross-referencing
   `findings/meta/vtables.md` and `findings/meta/struct_layouts.md` for newly
   discovered vtable slots or fields.
9. **Commit** — `git commit -m "topic: ..."`.

### Standard Rebuild After Editing `tooling/`

**Single step:**

```bash
"<repo-root>/archive/pre-decomp-research/tooling/apply_all.bat"
```

Runs all 8 steps (`NameKnown` → `TypeStructs` → `TypeRTLHelpers` → all
`Export*` scripts + `BuildFunctionIndex`) in ~2–3 minutes against the `_ro`
mirror without touching the live project.

> **Important note:** `apply_all` updates the **Ghidra project state and
> `derived/` indexes**, but **does not regenerate `decompiled/*.c`**. Those `.c`
> dumps are heavy artifacts produced by running `DecompileAll.py` explicitly
> (15–25 minutes across 21K functions):
>
> ```bash
> "<re-root>/ghidra/support/analyzeHeadless.bat" "<re-root>/projects_ro" cossacks \
>   -process cossacks.exe -noanalysis \
>   -scriptPath "<repo-root>/archive/pre-decomp-research/tooling" \
>   -postScript DecompileAll.py
> ```
>
> Without re-running `DecompileAll.py`, `derived/field_offsets.md` and
> `derived/vtable_calls.md` measure a stale snapshot rather than current types.

If you need to sync live → `_ro` first (for example after manual GUI edits):

```bash
"<repo-root>/archive/pre-decomp-research/tooling/apply_all.bat" sync
```

This robocopies `<re-root>\projects\` → `<re-root>\projects_ro\` before running
the regular pass. Close the Ghidra GUI first (the lock is checked automatically).

### Snapshotting the Live Ghidra Project

Close the Ghidra GUI and run `tooling/snapshot_ghidra.bat`. It writes a copy of
`projects/` into `<re-root>\snapshots\<datestamp>\` outside the repository.

## Rebuilding the Ghidra Database from Scratch

This reconstructs the exploratory Ghidra database — **not** the game binary. To
build the standalone engine, see [BUILDING.md](BUILDING.md); for the Act 1
mixed snapshot, see `decomp/recovered/` and
[PROJECT_LAYOUT.md](../archive/act1-history/PROJECT_LAYOUT.md).

If `<re-root>\projects\` is lost with no snapshot, close the Ghidra GUI and run:

1. Create an empty project in `<re-root>\projects\`, import `cossacks.exe`, and
   run auto-analysis (~3 minutes via GUI or `analyzeHeadless ... -import`).
2. `tooling/AnnotateCossacksNative.py` (Pass 1) — label signature strings in
   `.rdata`.
3. `tooling/AnnotateCossacksNativeP2.py` (Pass 2) — rename 4,854 / 4,856 DWS
   native functions via the `MOV ECX/EDX` xref pattern.
4. `tooling/CleanupDWSNatives.py` — apply `__stdcall`, parameter types, and
   return types to DWS natives.
5. **`tooling/apply_all.bat`** — single-pass execution of
   `NameKnownAnonymous → TypeStructs → TypeRTLHelpers → all Export* → BuildFunctionIndex`
   to restore all custom names, structs, and indexes.

Total time: ~10 minutes. Details and pass history live in
`archive/pre-decomp-research/findings/meta/cleanup_log.md`.

## Quick Reference: "Where Does X Live?"

| Need | Location |
| --- | --- |
| Build standalone Win32/Win64 engine | `src/`; see [BUILDING.md](BUILDING.md) |
| Rebuild frozen Act 1 mixed EXE | `decomp/recovered/`; `python decomp/decomp.py mixed build --project recovered` |
| Understand directory roles | [PROJECT_LAYOUT.md](../archive/act1-history/PROJECT_LAYOUT.md) |
| Act 1 batch recovery workflow | [decomp/docs/batch-automation.md](../decomp/docs/batch-automation.md) |
| Function name by address | `archive/pre-decomp-research/derived/named_functions.json` (jq/grep) |
| All functions in a bucket | `archive/pre-decomp-research/derived/functions.md` (browsable) |
| Who calls X / what X calls | `archive/pre-decomp-research/derived/xrefs.json` (by name → callers/callees) |
| Next `FUN_xxx` candidates to name | `archive/pre-decomp-research/derived/anonymous_candidates.json` |
| Layout of struct `TXxx` | `archive/pre-decomp-research/findings/meta/struct_layouts.md` |
| Meaning of `vmt[+0xNN]` | `archive/pre-decomp-research/findings/meta/vtables.md` |
| Decompilation of a function | `archive/pre-decomp-research/decompiled/<bucket>.c` (one-shot: `tooling/run_decompile.bat`) |
| Full subsystem analysis | `archive/pre-decomp-research/findings/systems/<topic>.md` |

## Conventions

Active repository documentation is maintained in **English**. Standard technical
terms (`RTTI`, `vtable`, `RVA`, `LCG`, `xref`), function names, and hexadecimal
addresses are preserved verbatim. Historical reverse-engineering notes under
`archive/pre-decomp-research/findings/` remain preserved as originally written;
see `findings/meta/decompilation_handbook.md` for their style conventions.
