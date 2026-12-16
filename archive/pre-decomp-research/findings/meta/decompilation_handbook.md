# Decompilation Handbook for `cossacks.exe`

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Scope of this document: the **Ghidra research workflow**, reading decompiler pseudocode, and documenting findings. This is not the primary path to building the game, nor a requirement to manually recover or name every function. For builds and bulk recovery, see [decomp/README.md](../../decomp/README.md); for directory roles, see [PROJECT_LAYOUT.md](../../PROJECT_LAYOUT.md).

A practical guide covering how we obtain decompilations, how to read Ghidra output, which recurring Delphi idioms appear in the code, what to look out for, and which pitfalls to avoid.

Designed to be read alongside `engine_overview.md`. While `overview` answers "what is inside the exe and how is it organized," this `handbook` answers "how we inspect it and how to draw reliable conclusions from what we see."

## 1. Pipeline from Query to Finding

The complete path from "I want to understand how X works" to a new entry in `findings/`:

```
┌─ 1. Pick a target ────────────────────────────────────────────┐
│ A subsystem or specific function. Sources:                    │
│  - open questions in notes (e.g., follow-ups from             │
│    rng_implementation.md §6)                                  │
│  - clusters from derived/named_functions.json                 │
│  - something unclear in the public repo worth verifying       │
└───────────────────────────────────────────────────────────────┘
                            │
                            v
┌─ 2. Build the request list ───────────────────────────────────┐
│ Write one function name per line in                           │
│ <re-workdir>/out/decompile_request.txt                        │
│ Starting batch: 10–30 functions — core topic + 1–2 neighbors  │
│ for context.                                                  │
└───────────────────────────────────────────────────────────────┘
                            │
                            v
┌─ 3. Run headless decompile ───────────────────────────────────┐
│ <repo>/tooling/run_decompile.bat                              │
│ Runs against the read-only mirror — Ghidra GUI can stay open. │
└───────────────────────────────────────────────────────────────┘
                            │
                            v
┌─ 4. Move output into the repo ────────────────────────────────┐
│ mv <re-workdir>/out/decomp/*.c                                │
│    <repo>/decompiled/<subsystem>/                             │
└───────────────────────────────────────────────────────────────┘
                            │
                            v
┌─ 5. Read, analyze, write the finding ─────────────────────────┐
│ One .md file in findings/, scoped to a single topic.          │
│ Structure: Summary -> Address Map -> Sections per mechanism   │
│ -> Conclusions -> Cross-references.                           │
└───────────────────────────────────────────────────────────────┘
                            │
                            v
┌─ 6. Commit ───────────────────────────────────────────────────┐
│ git add -A && git commit -m "topic: <short summary>"          │
│ Keep local if repo is local-only.                             │
└───────────────────────────────────────────────────────────────┘
```

### 1.5. **Check Existing Files in `decompiled/` FIRST** ⚠️

Several sessions wasted time re-running decompilations that already existed. Rule:

```bash
# 1. Anonymous FUN_xxx — ALL are already decompiled in _anonymous/<4-hex-prefix>.c
grep -l "FUN_004a585d" decompiled/_anonymous/*.c
# returns: decompiled/_anonymous/004a.c (contains all FUN_004a*)

# 2. Named DWS natives — selectively in decompiled/ root (Random.c, etc.) or in _scratch/
ls decompiled/Random.c decompiled/_scratch/Random.c 2>/dev/null

# 3. Only if absent from both — run DecompileByName
```

**What is currently decompiled in the repo:**

| Location | Contents |
|---|---|
| `decompiled/_anonymous/0040.c..00xx.c` | ALL `FUN_xxx` (any address). Coverage = 100% of unnamed functions. |
| `decompiled/<NamedFunc>.c` (root) | ~50 named functions selected in past sessions (`Random`, `GetGameObjectXxx`, etc.) |
| `decompiled/_scratch/` | Fresh decompilations from recent `DecompileByName.py` runs |

**When `DecompileByName.py` IS needed:**
- You want a new named DWS native that is neither in `decompiled/` root nor in `_scratch/`.
- You want refreshed output reflecting recent Ghidra annotations (after renaming/retyping in Ghidra UI).

**When it is NOT needed:**
- Any `FUN_xxx` — 100% are already in `_anonymous/<prefix>.c`.
- Any previously requested named function — already present in one of the two locations.

## 2. Building the Request File

`<re-workdir>/out/decompile_request.txt` — plain text file, one function name per line. Blank lines and lines starting with `#` are ignored (comments).

Example of a good request:

```
# RNG subsystem — first pass
SetRandomKey
GetRandomKey
Random
RandomExt
SetRandomExtKey64
GetRandomExtKey64
SetMapGeneratorRandomKey
GetMapGeneratorRandomKey
SetGlobalMapGeneratorRandomKey
GetGlobalMapGeneratorRandomKey
GetPlayerCubeRandomValue
RandomHeightTerrain
MakeRandomClouds
```

Names must match exactly how Ghidra currently names functions after Pass-2. When unsure, check `derived/named_functions.json` (generated locally by the headless export at `<re-workdir>/out/named_functions.json`).

**Batch size:** 10–30 names at a time is optimal. Larger batches work, but reading everything at once is harder; thematic waves are better.

## 3. Output Format

Every file `decompiled/<area>/<name>.c` shares the same header structure:

```c
// addr:     0060f6a4
// name:     SetRandomKey
// signature: DWS-native: procedure SetRandomKey(key: Integer)
// body_size: 23
// callers:   (none)
// callees:   (none)
// ----------------------------------------------------------------------

/* DWS-native: procedure SetRandomKey(key: Integer) */

void __stdcall SetRandomKey(int key) {
    DAT_009048d4 = key;
    DAT_009048d8 = key >> 0x1f;
    return;
}
```

> This reflects output **after** the 2026-05-18 cleanup pass (see `cleanup_log.md`). Before that pass, decompilations were noticeably noisier: `in_stack_00000004` instead of `int key`, with no calling convention, return type, or parameter types. If a function still looks like the "before" state, the cleanup pass did not apply to it — investigate why.

Header metadata (always present):
- **addr** — virtual memory start address of the function.
- **name** — current name in the Ghidra database.
- **signature** — Pascal signature from DWS registration (stored as a Ghidra PLATE comment). This is the authoritative source of truth for the function's purpose.
- **body_size** — function body length in bytes; rough indicator of complexity.
- **callers / callees** — who calls this function and what it calls. Useful for gauging how hot a function is and where to dig next.

This is followed by the C-like decompiled body.

## 4. Reading Decompiler Output

### 4.1. Core Interpretation Rules

**First: trust the signature, not the body.** The Pascal signature in the header is **guaranteed accurate** for name and parameters (extracted directly from DWS registration). The decompiler reconstructs the body and can misguess parameter counts and types. When they conflict, defer to the signature.

**Second: ignore "phantom" `param_N` arguments.** If the signature reads `function GetRandomKey: Integer` (zero parameters) while decompilation shows `void GetRandomKey(void)` or even `void GetRandomKey(undefined4 param_1)`, that is normal. Ghidra infers parameters from register uses; for zero-argument DWS callbacks, `EAX`/`EDX`/`ECX` hold caller garbage that the decompiler misinterprets as inputs.

**Third: dereference chains are object field paths.** Long expressions like `*(int *)(*(int *)(X + 0x4c) + 0x1a8)` should be read as "walking object fields," not treated as opaque pointer soup. See §5.

**Fourth: inspect callers/callees.** If a function is a tiny wrapper (`callees: FUN_00403a28`), it merely proxies into the RTL or engine internals. If `callers = 0`, it is only called from DWS scripts (typical for all 4856 natives).

### 4.2. Calling Convention and Registers

Cossacks methods use the Delphi `register` calling convention:

| Register | Purpose |
|---|---|
| `EAX` | `self` for methods, otherwise 1st parameter |
| `EDX` | next parameter |
| `ECX` | next parameter |
| Stack | remaining parameters (pushed in reverse order) |
| `EAX` (return) | return value for simple types |
| `EDX:EAX` (return) | return value for `Int64` (`EDX` = high half) |
| `ST(0)` (FPU) | return value for `Float` / `Double` |

Ghidra defaults to `__cdecl` / `__stdcall`. For spotless exports, one could switch the calling convention to `__fastcall` (closest equivalent to Delphi `register`), though for day-to-day reading we usually skip that overhead.

### 4.3. Glossary of Decompiler-Generated Names

| Name | Meaning |
|---|---|
| `DAT_xxxxx` | Global variable at address `xxxxx`. Auto-named; infer meaning from usage. |
| `FUN_xxxxx` | Anonymous function. Not registered in DWS and not yet named by us. After cleanup passes, several key ones are named — see `tooling/NameKnownAnonymous.py` and `cleanup_log.md`. |
| `LAB_xxxxx` | Plain address label, often an intra-function jump target. |
| `param_N` | Parameter inferred from register use; may be phantom. Rarely remains on DWS natives after cleanup since types are imported from Pascal signatures. |
| `in_stack_NNNN` | Actual stack parameter at offset `NNNN` from the frame top. **Should not appear on DWS natives after cleanup** — replaced with real parameter names. If present, cleanup missed that function. |
| `iVar1`, `uVar2`, `dVar3` | Locals: `i` = signed int, `u` = unsigned, `d` = double, `f` = float, `p` = pointer. Trailing digit is a sequence index. |
| `extraout_EDX` | Side-channel register return via `EDX`, most often the high half of an `Int64`. |
| `undefined`, `undefined1`, `undefined2`, `undefined4`, `undefined8` | Types Ghidra could not infer; digit is byte width. `undefined4` is usually `Integer`/`Cardinal`/`Pointer`. |
| `_Vector3f`, `_Single`, etc. | Occasionally Ghidra applies the `windows_vs12_32` archive and substitutes MSVC types. **Not** the true Delphi type, though byte size matches. |

## 5. Dereference Chains

This is the single most common idiom in Cossacks decompilations. Mastering it is half the battle.

### 5.1. Simple Example

```c
iVar1 = *(int *)(X + 0x10);
```

Read as: "take `X` (base pointer), add `0x10`, read 4 bytes at that address as `int`, store in `iVar1`." In Pascal:

```pascal
iVar1 := PInteger(X + $10)^;
// or simply:
iVar1 := X.fieldAtOffset10;
```

### 5.2. Double Dereference

```c
iVar1 = *(int *)(*(int *)(X + 0x10) + 0x20);
```

Read inside-out in two steps:
1. `*(int *)(X + 0x10)` -> pointer stored at offset `0x10` in `X`. Call it `Y`.
2. `*(int *)(Y + 0x20)` -> value at offset `0x20` in `Y`.

In Pascal:

```pascal
Y := X.subobject;            // pointer to child object
iVar1 := Y.someField;        // field inside child
```

### 5.3. Triple Dereference (Real Example)

From `decompiled/rng/SetMapGeneratorRandomKey.c`:

```c
iVar2 = FUN_00705944();                                  // GameManager
iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
```

Steps:
1. `FUN_00705944()` -> returns pointer to the `GameManager` singleton.
2. `(GameManager + 0x4c)` -> address of the sub-manager field inside `GameManager`.
3. `*(int *)(GameManager + 0x4c)` -> value of that field (pointer to the sub-manager).
4. `+ 0x1a8` -> address of the `MapGenerator` state field inside the sub-manager.
5. `*(int *)(...)` -> value (pointer to the `MapGenerator` struct).

Path: **`GameManager` -> sub-manager -> `MapGenerator`**. Long chains are the standard "global -> branch -> leaf" pattern.

### 5.4. Seeing the Same Chain Across Decompilations

When both `SetMapGeneratorRandomKey` and `GetMapGeneratorRandomKey` traverse `*(int *)(*(int *)(FUN_00705944() + 0x4c) + 0x1a8)`, they access the **exact same** `MapGenerator` structure. You can combine findings: *"MapGenerator lives at this path, has a seed field at `+0x18`, and probably has other fields we haven't seen yet."*

This is the first step toward recovering **struct layouts**. Eventually we can define types in Ghidra (`struct MapGeneratorState { ... }`) so the decompiler renders field names instead of raw offsets. We skip doing this for one-off lookups when overhead outweighs benefit.

## 6. Common Delphi Patterns in Decompilation

### 6.1. Sign Extension via Arithmetic Shift

```c
DAT_009048d8 = key >> 0x1f;
```

`>> 31` on a signed int yields `0` for non-negative values and `-1` (`0xFFFFFFFF`) for negative values. Used for **sign extension** when widening a 32-bit `Integer` to 64-bit `Int64`.

### 6.2. 64-Bit Arithmetic on a 32-Bit ISA

```c
uVar1 = FUN_00406718(0xfc0d, 0, ..., DAT_009048d4, DAT_009048d8);
DAT_009048d4 = FUN_004067b8(uVar1 + 0x3c6ef35f,
                             extraout_EDX + (uint)(0xc3910ca0 < uVar1));
```

`FUN_00406718` and `FUN_004067b8` are RTL helpers for `Int64` mul/add. The term `(uint)(0xc3910ca0 < uVar1)` is the **carry** from adding the low halves: if `uVar1 + 0x3c6ef35f` wraps around, add 1 to the high half. The `<` comparison evaluates to `0` or `1`, which is added to `extraout_EDX` (high half).

This idiom appears everywhere 64-bit integers are manipulated without native 64-bit registers.

### 6.3. Fetching a Singleton via `FUN_xxxxx()`

```c
iVar1 = FUN_00705944();   // always returns the same pointer
```

If a zero-argument function always returns the same pointer, it is a **singleton getter**. The most important ones:
- `FUN_00705944` -> `GameManager` (called by most natives touching global state)
- `FUN_00705dbc` -> appears to be `PlayerManager` (called before `GetPlayerByHandle`-like functions)
- `FUN_00705e08` -> appears to be a visual-layer manager (called from `MakeRandomClouds`)

These are hypotheses until confirmed by full subsystem analysis; rename them once verified.

### 6.4. Virtual Method Dispatch

```c
iVar1 = *(int *)(EBX);
(*(code **)(iVar1 + 0x30))(EBX, arg1, arg2);
```

This is a **virtual method call** through a vtable:
1. `*(int *)(EBX)` -> first field of the object, usually the vtable pointer.
2. `+ 0x30` -> slot 12 (`0x30 / 4`) in the vtable.
3. `(*(code **)(...))(...)` -> invokes that slot with `self = EBX`.

Equivalent to Pascal `EBX.SomeVirtualMethod(arg1, arg2)`.

If the same vtable offset (e.g. `+0x30`) appears across different decompilations with different `self` types, those **classes share a base class or interface**, and `+0x30` is their common virtual method.

### 6.5. `AnsiString` Header

In `.rdata`, Delphi strings are stored as `[refcount:4][length:4][bytes][NUL]`, with `refcount = 0xFFFFFFFF` for static string literals. We exploited this in Pass-1 to locate DWS signatures (see `parser/engine_recon/extract_dws_signatures.py` in the public repo).

In decompiled code, string pointers point to the start of the character bytes (not the header), while length is read 4 bytes prior.

## 7. Pitfalls and Things to Watch Out For

- **Parameter in decompilation missing from the signature** — almost always a phantom parameter. Double-check against the header signature.
- **`return` with no value in a function whose signature returns a value** — Ghidra failed to track the return register. Usually the value remains in `EAX`/`ST(0)` from the final inner call; check `callees` to see which call ran last.
- **Unused `undefined4` parameter** — usually stack-alignment padding inserted by Ghidra. Safe to ignore.
- **Decompiler shows a constant where memory should be read** — Ghidra sometimes inlines const-loads. Cross-check the disassembly (Ghidra Listing view) whenever in doubt.
- **`code *` type** — function pointer. `(*(code **)(...))()` is an indirect call, typically vtable dispatch.

## 8. When a Decompilation Makes No Sense

If a block looks nonsensical, try in order:

1. **Inspect the address in Ghidra's Listing view** (if GUI is available). The decompiler occasionally omits details visible in raw assembly. In headless mode, you can also script a disassembly dump at the target address.
2. **Search call sites in DWS scripts.** Since we have the exact name, `grep -r 'SetMapGeneratorRandomKey' data/scripts/` shows how scripts call it in practice.
3. **Compare with a sibling function.** `SetX` and `GetX` are usually near-mirror images; `XByHandle` and `XByIndex` share a common resolution path up to the branch point.
4. **Decompile address neighbors.** Adjacent functions often belong to the same cluster (same Delphi class), and understanding one clarifies the others. Sort `named_functions.json` by `addr` and inspect ±5 neighbors.

## 9. Writing Entries in `findings/<topic>.md`

Standard structure:

```markdown
# <Topic Title>

Status: ...
Date: ...

## Summary
(2–4 paragraphs with the main conclusions)

## Address Map
| Function | Address | Size | Notes |
| ... |

## 1. <Primary Mechanism>
(subsection breakdown with short decompilation excerpts translated
into Pascal / plain prose)

## N. <Next Mechanism>
...

## Implications / Open Questions
(what is confirmed, what remains to verify, which functions still
need decompilation)

## Cross-References
- ...
```

Style guidelines:
- Clear, direct technical prose; keep standard technical terms (`vtable`, `RTTI`, `LCG`, `xref`) intact.
- Quote short decompilation snippets with plain-language explanations — do not dump entire files; readers need interpretation, not raw C soup.
- Every claim about an address or field offset must be backed by a concrete decompilation. Separate **hypotheses** from **facts** explicitly.
- When something is unknown, state "not verified" directly instead of bluffing confidence.

## 10. Useful Commands

```powershell
# List named functions (after headless export):
cat <re-workdir>\out\named_functions.json | jq '.functions[] | select(.name | test("Random"))'

# Search for a candidate name before adding it to a request:
grep -ri "SetMapGenerator" <game-scripts-repo>\data\scripts\
```

```bash
# Re-sync the _ro mirror after edits in the live project:
rm -rf <re-workdir>/projects_ro/* && cp -r <re-workdir>/projects/* <re-workdir>/projects_ro/
rm -f <re-workdir>/projects_ro/*.lock <re-workdir>/projects_ro/*.lock~

# Run headless decompile (via .bat):
"<repo>/tooling/run_decompile.bat"

# Move results into the repo:
mkdir -p <repo>/decompiled/<area>/
mv <re-workdir>/out/decomp/*.c <repo>/decompiled/<area>/
```

## 11. How to Choose a Name for `FUN_xxxxxxxx`

In descending order of signal reliability:

1. **Body-shape pattern matching.** RTL functions follow recognizable idioms (`memcpy`, refcount-assign, `TList.Add`, etc.). If the body matches an idiom, name it accordingly. See `_System_*` entries in `tooling/NameKnownAnonymous.py` for examples.

2. **Lateral evidence from already-named neighbors.** Strongest practical signal. If `FUN_xxx` calls `_Collection_GetItem(*(int*)(obj+4), idx)`, the function almost certainly operates on a collection too, and offset `+4` hints at a sibling class with a different layout.

3. **Address-range clustering.** Functions inside one `0x0089xxxx` range almost always belong to the same module or class. Once one is identified, neighbors likely belong to the same hierarchy.

4. **Caller diversity:**
   - 100+ callers with varied prefixes (`Parser*`, `Sound*`, `GUI*`) = generic utility (RTL/collection/math).
   - 5 callers all prefixed `Topology*` = domain helper.
   - 1 caller = inlining boundary, usually a trivial wrapper.

5. **Caller pattern matching.** Repeated boilerplate at call sites (`if (FUN_X(s1, s2) == 0) ...`) reveals return semantics (here, `strcmp`-style: `0 = equal`).

6. **Body-size sanity check.** Trivial (< 30 bytes) is usually an accessor or wrapper; large (> 200 bytes) is domain logic.

### When NOT to Name

- You have a hunch, but no concrete signal confirms it -> **skip**. A wrong name is worse than `FUN_xxxxx`: it misleads every future investigation.
- Body contains `UNRECOVERED_JUMPTABLE` or `WARNING: Treating indirect jump as call` — Ghidra failed to analyze control flow; do not guess without manual assembly review.
- Complex recursive function with an unclear base case — defer to a dedicated session.
- Vague names like `_Maybe_DoSomething` or `_Helper1` — better left as `FUN_`.

### Iteration

If a first-attempt name turns out to be inaccurate (e.g., it looks wrong in a caller's decompilation), rename it immediately in `NameKnownAnonymous.py` and re-apply. Names must grow **more accurate** with each pass rather than accumulating debt.
