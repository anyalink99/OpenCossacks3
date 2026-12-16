# Cleanup Pass Log

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

This log records every bulk typing, renaming, and structuring pass applied to the Ghidra database. The goal is to ensure that if the project is ever rebuilt from scratch, the **exact same state of knowledge** can be reproduced—not just the baseline Pass-2 symbol set.

Each entry notes what was done, which scripts were used, and the before/after effect on concrete examples.

## 2026-05-18 (Late) — Infrastructure Capstone: Metrics, Cascade Typing, VTable Structs

A series of sessions focused on reducing noise in decompilations and establishing a clean foundation for topical deep dives without repeating workflow discovery.

### Main Event — Cascade `GetDMScriptRoot -> DMScriptRoot*`

A single accurate signature eliminated **38.1% of raw field accesses** across named decompilations (6132 -> 3795). Specifically, `+0x4c` (`DMScriptRoot.submanager`) dropped from 2201 to 102 occurrences. This validated the strategy: "type the root getters, and the rest propagates automatically."

Further typing (`TCollection_Internal` struct + 6 signatures) yielded another -1.8%. Easy cascades are now saturated; subsequent progress is per-topic.

### Added

**Tooling:**
- `apply_all.bat` — unified entry point: `NameKnown` -> `TypeStructs` -> `TypeRTLHelpers` -> 4 exports -> `ExportGlobalRefs` -> `BuildFunctionIndex` (9 steps, 2–3 min). Replaces the manual sequence of headless runs.
- `DetectFieldOffsets.py` + `derived/field_offsets.md` — frequency map of raw `*(type *)(... + 0xNN)` patterns.
- `DetectVtableCalls.py` + `derived/vtable_calls.md` — same frequency map for vtable calls.
- `ExportGlobalRefs.py` + `derived/data_globals.json` — top-500 `DAT` globals by refcount (7397 total).
- `ExportXrefs.py` + `derived/xrefs.json` — call graph.
- `BuildFunctionIndex.py` + `derived/functions.md` — browsable Markdown index grouped by bucket.

**New typed structs in `/Cossacks/`:**
- `TGameSubManager` (`cadencer`, `record_mgr`, `players`, `mapgen`, `MapRequest`).
- `TRecordManager` (`write_stream`/`read_stream`).
- `TCollection_Internal` (Cossacks-specific `TList`: `+8` items, `+0xc` count, `+0x10` cap, `+0x14` grow).
- `TGameObject_VTable` / `TBehaviour_VTable` / `TThread_VTable` — populated.
- `TStateMachine_VTable` / `TPlayer_VTable` / `TAIRegion_VTable` — skeleton.

**Signatures (`TypeRTLHelpers`):**
- `GetDMScriptRoot -> DMScriptRoot*` (the main cascade)
- `GetPlayersCollection(TGameSubManager*)`
- `_Collection_*` family — all take `TCollection_Internal*`

**Found + named ~40 anonymous functions** (RTL helpers, `Collection` family, vector ops, `_TGameObject` children helpers, `TThread` descendants, `Topology` phases). Coverage: 5732 -> 5769 (+37).

**Decompiled state:**
- 26 MB of decompilations in the repo (15,326 anonymous functions in `_anonymous/<addr>.c`, all 5769 named functions in buckets, `_scratch/` query archive).
- `DecompileAll` run twice to refresh outputs.

**Findings docs (new/updated):**
- `findings/meta/global_state.md` — navigation hub for `DMScriptRoot`, `DAT` globals, and VMT addresses; footnote on the `TdwsUnit` framework (based on DWScript source `dwsComp.pas`).
- `findings/meta/vtables.md` — documentation of populated and skeleton vtable structs.
- `findings/meta/data_globals_registry.md` — roadmap for naming globals.
- `findings/meta/decompilation_handbook.md` §11 — methodology for naming `FUN_xxx` (6 signals, anti-patterns, iteration policy).
- `findings/systems/threading_model.md`, `findings/systems/collision_and_cadencer.md`, `findings/systems/pathfinding.md` (extended) — three topical deep dives resolving questions about core utilization, quantum tunneling, and units entering water.

### What Did NOT Pan Out

- **Big-bang noise reduction after the first cascade** — the easy gains are exhausted. Subsequent passes yield -2% to -5% per typing batch.
- **Massive `DAT_xxx` naming** — this is strictly per-symbol work. Only the infrastructure and 7 identified globals are done; the top-30 candidates are tracked in `data_globals_registry.md` as a roadmap.
- **Exact typing of `TdwsUnit` fields (`+0x0..+0x4b`)** — without a version-matched DWS build, exact byte offsets cannot be reproduced; unnecessary for gameplay analysis.

### Readability Metrics

- Named functions: 5732 -> **5769** (27.4% coverage).
- Typed structs: 9 -> **17** (including 6 vtable structs).
- Raw field accesses in named buckets: **6132 -> 3728 (-39.2%)**.
- `apply_all.bat` rebuilds everything atomically in 2–3 minutes.

### Readiness for Topical Deep Dives

The infrastructure is now in a state where **any topical session requires zero prep work**: pick a topic -> `run_decompile.bat` -> analyze -> edit `NameKnownAnonymous.py` / `TypeStructs.py` -> `apply_all.bat` -> commit. Per-session struct and vtable slot naming happens naturally as a byproduct of each investigation.


## 2026-05-18 — First Cleanup Pass + RNG Self-Correction

A major infrastructure session conducted in two parts. First, typing 4856 DWS natives; second, naming RTL helpers and the `DMScript` singleton. In parallel, two iterations of RNG interpretation occurred: the first turned out to be wrong, the second is final.

### What Was Done

1. **`tooling/CleanupDWSNatives.py`** — typed 4854 of 4856 DWS native functions:
   - calling convention `__stdcall` (DWS natives are callbacks invoked by the DWS engine, which pushes arguments onto the stack);
   - parameter types from Pascal signatures (`Integer -> int`, `Float -> float`, `Boolean -> bool`, `String -> char*`, `var X -> X*`, `out X -> X*`, etc.);
   - parameter names from signatures (`key`, `randkey0`, `randkey1`, `playerhandle` instead of `param_1`, `in_stack_00000004`);
   - return types (`function ... : Float` -> `float`, `function ... : Integer` -> `int`, `procedure ...` -> `void`).
2. **`tooling/NameKnownAnonymous.py`** — named 7 anonymous functions that appear across most natives:
   - `0x00705944` -> **`GetDMScriptRoot`** (`TdwsUnit` "DMScript" singleton)
   - `0x00705dbc` -> **`GetPlayersCollection`** (getter for the players collection field in the sub-manager)
   - `0x00406718` -> `_System_Mul64` (Delphi RTL 64-bit mul)
   - `0x004067b8` -> `_System_Add64` (Delphi RTL 64-bit add)
   - `0x008484ac` -> `_System_PackInt64` (Delphi RTL 2x32 -> Int64)
   - `0x008484d0` -> `_System_UnpackInt64` (Delphi RTL Int64 -> 2x32)
   - `0x00403a28` -> `_System_Random` (Delphi RTL `System._Random`)
3. **`tooling/TypeRTLHelpers.py`** — typed 5 RTL helpers with deliberate restraint: `__register` calling convention, return type `undefined4` (NOT `long long` — that provoked Ghidra into emitting bizarre `(longlong *)` casts), and `int` parameters. The high half of `Int64` shows up as `extraout_EDX` in callers, accurately reflecting `EDX:EAX` returns.
4. **`tooling/ExportAnonymousCandidates.py`** — gathers the top-500 still-unnamed functions (`FUN_xxxxxxxx`), sorted by a `callers + body_size` heuristic. Output: `derived/anonymous_candidates.json`. Used to choose the next candidates for manual naming.

### RNG Self-Correction

**First iteration** (morning of May 18) proposed a model where "`Random` and `RandomExt` share a common 64-bit seed `DAT_009048d4/d8`." That led to a series of "Corrected via RE" blocks in the public `internals/engine/rng_implementation.md` and a rewritten table in `native_api.md` §2.4.

**Where the error came from:** I observed that `SetRandomKey` writes to `DAT_009048d4` and `RandomExt` reads from it. I then speculatively assumed that `_System_Random` (which had only been named, not yet decompiled) also used the same cell without verifying it.

**What decompilation revealed (later the same evening):**

```c
void _System_Random(void) {
  DAT_008f2008 = DAT_008f2008 * 0x8088405 + 1;
  return;
}
```

`_System_Random` mutates a **different** global — `DAT_008f2008`. That is the standard Delphi `System.RandSeed`, unrelated to the extended seed `DAT_009048d4`. Therefore `Random()` and `RandomExt()` indeed operate on **separate seeds**, just as the original model stated.

**Rollback and final version:**
- Public `../systems/rng_implementation.md`: removed the "Corrected via RE" blocks in §3, §4, §7, §8. Restored the accurate "4 independent seed stores" model. Added a "Revision History" block documenting the mistake transparently.
- Public `native_api.md` §2.4: table restored to 4 stores (`System.RandSeed` / extended 64-bit / `MapGen` / `GlobalMapGen`).
- Public `determinism_audit.md` §1: warning block reworded to note that `Random` and `RandomExt` use **different** seeds.
- Private `findings/systems/rng_implementation.md`: completely rewritten with the final picture (addresses, chains, formula `seed * 0x8088405 + 1` for the Delphi LCG). Kept the "Revision History" section so future readers can trace how we arrived at the current state.

**Takeaway going forward:** before "syncing public docs with RE validation," always decompile the specific functions in question rather than guessing from neighboring names. Even a suggestive name like `_System_Random` can mislead if its actual body has not been inspected.

### Safety

- Pre-pass snapshot: `<re-workdir>/snapshots/2026-05-18_01-21/` (201 MB).
- All three scripts (`Cleanup`, `NameKnown`, `TypeRTL`) are idempotent: re-running them does not break existing annotations (they simply overwrite with the same values).
- 2 out of 4856 functions were not found (known Pass-2 duplicates; <0.05%).
- `ResetRTLHelpers.py` (special script) proved useful mid-session to roll back poor typing (`long long` caused strange casts); it is not needed in the final workflow and is kept for documentation only.

### Effect — "Before and After" Examples

#### `SetRandomKey`

Before:

```c
void SetRandomKey(void)

{
  int in_stack_00000004;

  DAT_009048d4 = in_stack_00000004;
  DAT_009048d8 = in_stack_00000004 >> 0x1f;
  return;
}
```

After:

```c
void __stdcall SetRandomKey(int key)

{
  DAT_009048d4 = key;
  DAT_009048d8 = key >> 0x1f;
  return;
}
```

#### `Random`

Before:

```c
void Random(void)

{
  FUN_00403a28();
  return;
}
```

After:

```c
float __stdcall Random(void)

{
  float fVar1;

  fVar1 = (float)_System_Random();
  return fVar1;
}
```

#### `SetMapGeneratorRandomKey`

Before:

```c
void SetMapGeneratorRandomKey(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;

  uVar1 = FUN_008484ac(in_stack_00000004,in_stack_00000008);
  iVar2 = FUN_00705944();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
  return;
}
```

After:

```c
void __stdcall SetMapGeneratorRandomKey(int randkey0,int randkey1)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;

  uVar1 = _System_PackInt64(randkey0,randkey1);
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
  return;
}
```

Immediately visible improvements:
- Parameters are `randkey0`, `randkey1` instead of `in_stack_*`.
- `GetDMScriptRoot` instead of `FUN_00705944` — exact name of the `TdwsUnit` "DMScript" singleton.
- `_System_PackInt64` instead of `FUN_008484ac` — makes it obvious that two halves are packed into an `Int64`.

#### `RandomExt`

Before:

```c
void RandomExt(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int extraout_EDX;
  undefined4 extraout_EDX_00;

  uVar1 = FUN_00406718(0xfc0d,0,param_3,DAT_009048d4,DAT_009048d8);
  DAT_009048d4 = FUN_004067b8(uVar1 + 0x3c6ef35f,
                              extraout_EDX + (uint)(0xc3910ca0 < uVar1));
  DAT_009048d8 = extraout_EDX_00;
  return;
}
```

After:

```c
float __stdcall RandomExt(void)

{
  uint uVar1;
  int in_ECX;
  int extraout_EDX;
  undefined4 extraout_EDX_00;

  uVar1 = _System_Mul64(0xfc0d,0,in_ECX,(int)DAT_009048d4,DAT_009048d8);
  DAT_009048d4 = (float)_System_Add64(uVar1 + 0x3c6ef35f,
                                       extraout_EDX + (uint)(0xc3910ca0 < uVar1));
  DAT_009048d8 = extraout_EDX_00;
  return DAT_009048d4;
}
```

- Return type is `float` (was `void`).
- `_System_Mul64` / `_System_Add64` are named.
- Zero-parameter signature `RandomExt(void)` is accurate (per the Pascal signature).
- LCG constants are clear: multiplier `0xfc0d`, increment `0xC3910CA0_3C6EF35F`.
- `extraout_EDX` accurately reflects the high half of `Int64` returns.

### Remaining Noise (and Why)

- `undefined4 uVar1`, `undefined4 extraout_EDX_00` — stems from 64-bit return values (`_System_PackInt64`, `_System_Add64`). Exact `long long` typing produced awkward casts in callers (`(longlong *)0xfc0d`), which is worse. The current `undefined4 + extraout_EDX` pattern is the **proper** Ghidra representation for `EDX:EAX` returns, just verbose.
- `int in_ECX` in `RandomExt` — Ghidra sees a read of `ECX` inside a zero-argument function. Likely an artifact of compiler optimization; harmless.
- `*(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8)` — struct dereference chain. Getting named fields requires defining the corresponding struct **types** (`DMScriptRoot`, its sub-manager, `MapGen` state). Significant effort, worthwhile when deeply investigating a subsystem.

### Second Pass 2026-05-18 — Hierarchy and Bulk Decompile

**Context:** previously `decompiled/rng/` was a one-off ad-hoc folder relying on on-demand decompilations. Afterward, a systematic overview was needed.

Completed:
1. **`tooling/CategoriseNamedFunctions.py`** — two-level (and where needed, three-level) clustering of names by topic token after stripping verb prefixes (`Get`/`Set`/`Is`/...). Folding small buckets into `_misc`, with a dedicated route for WinAPI thunks (`_imports/winapi`). Result: **5619 functions in 145 buckets, 70 top-level folders**.
2. **`tooling/DecompileAll.py`** — bulk decompilation in an **aggregated** format: one `.c` per bucket instead of one per function, with a TOC at the top and metadata before each body. Size: **6 MB / 145 files** instead of a potential 22 MB / 5618 files.
3. **`tooling/TypeStructs.py`** — defined the first two partial structs in Ghidra `/Cossacks/`: `MapGenState` (`seed_lo` @ `+0x18`, `seed_hi` @ `+0x1c`) and `GlobalMapGenState` (`seed_lo` @ `+0x108`, `seed_hi` @ `+0x10c`). **Not auto-applied** to variables — remains a manual Ghidra step or a separate pass.
4. **`findings/meta/struct_layouts.md`** (new) — top-level map of `DMScriptRoot`: 180 fields, hottest offsets, 2-level chains. Does not claim completeness — grows as specific investigations progress.

**Design decision on struct typing:** typing all 180 fields of `DMScriptRoot` upfront makes no sense — most fields are not semantically understood, and naming `field_0x10` is meaningless renaming. We type selectively: when investigating a subsystem where named fields pay off, we define the struct from what we actually know.

**Noise remaining after Pass 2:**

- Decompilations still show chains like `*(int *)(*(int *)(... + 0x4c) + 0x5c)` for most fields. This will remain until names are defined for specific subsystems.
- `_imports/winapi.c` — 753 WinAPI thunks, 6 bytes each. A noisy bucket, but semantically homogeneous ("all WinAPI imports live here").

### Plan for Subsequent Passes

1. **Next naming candidates (via `derived/anonymous_candidates.json`):**
   - `FUN_00405400` (1708 callers, body 35) — most-used RTL helper. Looks `AnsiString`-related (callers include `GetCurrentStateName`, `GetGameObjectPlayerNameByHandle`).
   - `FUN_00706090` (687 callers, body 58) — adjacent to `GetDMScriptRoot` (`0x705944`); likely a getter for one of its fields.
   - `FUN_00705d38` / `FUN_00705d48` — also adjacent to `DMScriptRoot`, look like getter/setter (`GetGameObjectMy*` callers).
   - `FUN_00710248` — GUI-related (`GUIEvaluateDelayStates`, `SetGUIEventStateOnMouseWheel` callers).
   Add any verified ones to `NameKnownAnonymous.py` after decompiling.
2. **Struct typing:**
   - `DMScriptRoot` with field list (`+0x4c` = sub-manager, etc.).
   - Map generator state (`+0x18` = `seed_low`, `+0x1c` = `seed_high`, ...).
   - `TPlayer` (handle-based, with an array of fields).
   Substantial work; worth doing when investigating a subsystem where it provides a clear readability win.
3. **Decompiling the next subsystem** (see follow-ups in `findings/systems/rng_implementation.md` §8):
   - `_DoGenerate` (map generator; check whether it falls back to `Random()`).
   - `PathDataThread*` (async pathfinding; check for race conditions).
   - Network handlers for seed sync.

Each pass follows the same workflow:
- Script in `tooling/` (new or extending an existing one).
- Run via `analyzeHeadless.bat` (close the Ghidra GUI first).
- Re-sync the `_ro` mirror.
- Re-export affected decompilations and verify the effect.
- Document the pass here in `cleanup_log.md`.

## Rebuilding from Scratch After Losing the Ghidra Project

In the current state, a full rebuild looks like this:

1. Create an empty Ghidra project, import `cossacks.exe`, run auto-analyze (~3 min).
2. Run in headless mode in order:
   ```
   tooling/AnnotateCossacksNativeP2.py    (~1 min — 4856 native names)
   tooling/CleanupDWSNatives.py           (~1 min — types + stdcall)
   tooling/NameKnownAnonymous.py          (instant — 7 names)
   tooling/TypeRTLHelpers.py              (instant — 5 RTL signatures)
   tooling/TypeStructs.py                 (instant — MapGenState + GlobalMapGenState)
   tooling/ExportDWSFunctions.py          (~1 min — update named_functions.json)
   tooling/CategoriseNamedFunctions.py    (~1 min — function_categories.json)
   tooling/ExportAnonymousCandidates.py   (~1 min — anonymous_candidates.json)
   tooling/DecompileAll.py                (~5-10 min — all 5618 functions into decompiled/)
   ```
3. Optional: re-sync the `_ro` mirror.

Total: ~10–15 minutes to restore the **complete** baseline state of the project with all names, types, annotations, categorization, and aggregated decompiled corpus.
