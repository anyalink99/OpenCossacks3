# Architecture of `cossacks.exe`

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

This is an exploratory map of the engine, not a build guide. Historical technical hypotheses below should be cross-checked against current verifications in [decomp/README.md](../../decomp/README.md). `decompiled/` is reference pseudocode, not buildable source code. For current directory roles, see [PROJECT_LAYOUT.md](../../PROJECT_LAYOUT.md).

Status: evolving — updated as new subsystems are decompiled.

Goal of this document: a single high-level "map" to orient yourself when reading any decompilation from `decompiled/`. It covers the technical properties of the binary, the engine's architecture, recurring code patterns, which subsystems are understood, and which remain untouched.

## 1. Binary Technical Profile

- **File**: `<Steam>/steamapps/common/Cossacks 3/cossacks.exe`
- **Format**: PE32, x86 (32-bit), GUI subsystem
- **ImageBase**: `0x00400000` (PE32 default) — **fixed**, ASLR disabled (see below)
- **Size**: ~5.5 MB
- **Entry Point**: `0x0056b310`
- **Sections**: `CODE`, `DATA`, `BSS`, `.idata`, `.edata`, `.tls`, `.rdata`, `.reloc`, `.rsrc`, `.bind`
- **DllCharacteristics**: `0x0000` — **ASLR, DEP, and HIGH_ENTROPY are all disabled** (Delphi default without `/DYNAMICBASE`). Confirmed via PE header parsing and runtime injection (`native_mods/hello_inject/`, logged `base=0x00400000` matching image base). **Practical consequence**: addresses in Ghidra/IDR (such as `0x00685948` for `RecordSynchEnd`) equal runtime addresses — mods/hooks can hardcode absolute addresses without `GetModuleHandleA(nullptr)+RVA` arithmetic.

The binary is compiled with **Borland Delphi (Delphi 7 family)**; up-to-date RTL matches and compiler evidence are documented in [decomp/README.md](../../decomp/README.md). IDR's earlier "Delphi 2007–XE" guess is not the current verification result. Key components:

- **Built-in Pascal compiler (`ds*`/`TDS*` with `x64_` backend)** generating x86 code. Identification with DelphiWebScript is unconfirmed; `DWS` labels in older native-function catalogs are retained as historical tags, not attribution. See [native evidence, source checks, and limitations](../../decomp/experiments/script-engine-20261025/README.md).
- **FastMM4** as the memory manager (standard for Delphi applications of this era).
- **Indy10** for the networking layer (TCP/UDP).

A historical summary was also published in `internals/engine/native_api.md` of the almanac repository; repeating the old DWS attribution there is not independent proof of the script engine's origin.

## 2. Top-Level Architecture

The engine is built around a **single `GameManager` singleton** and a **handle-based entity system**.

### 2.1. `GameManager` Singleton

Entry point: function at `0x00705944` (initially named `FUN_00705944` by Ghidra). Returns a pointer to the `GameManager` structure. Every native touching global state begins by calling it. Example from `decompiled/rng/SetMapGeneratorRandomKey.c`:

```c
iVar2 = FUN_00705944();                                  // GameManager
iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);        // sub-manager -> MapGen state
*(undefined4 *)(iVar2 + 0x18) = packed_seed_low;
```

Field `+0x4c` in `GameManager` appears to be the root sub-manager (potentially `ManagerOfManagers` in Delphi terms), holding pointers to other subsystems. The chain `+0x4c -> +0x1a8 -> +0x18` leads into `MapGenerator` state. A similar chain `+0x4c -> +0x1b0 -> +0x108` leads into `GlobalMapGenerator` state.

These double/triple dereferences are a hallmark of this Delphi codebase and recur across many decompilations. Whenever you see nested `*(int *)(...)`, read it as: **owner class -> sub-manager -> target field**.

### 2.2. Handle-Based Entity System

Units, buildings, players, and AI regions are all addressed via **integer handles** rather than raw pointers. In DWS signatures this shows up directly in parameter types:

```pascal
function GetGameObjectStateByHandle(gohandle: Integer): Integer
function GetPlayerResourceByHandle(plhandle: Integer; resind: Integer): Integer
```

`gohandle` and `plhandle` are compact integer IDs. Actual objects live in large arrays inside `GameManager` and are indexed accordingly. This explains why scripts remain strictly deterministic: handles are stable, serializable values, unlike raw pointers that would vary across runs.

Inside the engine, handles are resolved to pointers by functions such as `GameObjectByHandle` / `PlayerByHandle`. Notable helpers:

- `FUN_00705dbc`, `FUN_00706180` — judging by being called right after `FUN_00705944` and taking a handle, these are likely `GetPlayerByHandle` or `GetPlayerManager`. Exact names still need confirmation.

After a full pass over the Player subsystem, these names can be resolved easily via xrefs from any `Get*ByHandle(plhandle)` function.

### 2.3. Three Parallel Layers

The native API in `derived/dws_native_signatures.json` cleanly divides into three layers that are less visibly separated in DWS scripts:

| Layer | Native Functions | Example |
|---|---|---|
| **GameObject** | 193 | `GameObjectAbsoluteToLocalByHandle`, `GameObjectSetState*` |
| **LibActor** (rendering) | 12 | `LibActorDestroyImposterHandlesByHandle`, `LibActorDynamicUniformsAddByHandle` |
| **AIRegion** | 11 | `AIRegionDoScanObjects`, `AIRegionLoadFromTextFile` |

**GameObject** — base class for units and buildings. Holds logic, states, and orders.

**LibActor** — separate rendering layer. When a `GameObject` becomes visible on screen, its corresponding `LibActor` is activated — handling mesh, skinning, skeletal animation, and imposters (distant LOD stand-ins). `GameObject` and `LibActor` are linked by handle, yet they are **distinct objects with separate lifetimes**: `GameObject` always exists, while `LibActor` exists only while the entity is on screen (or nearby).

**AIRegion** — standalone AI entity: a map region maintaining a registry of objects inside it. AI players query what is in each region to make decisions instead of scanning the whole world every tick.

### 2.4. Server-Authoritative Networking

Cossacks 3 is server-authoritative, **not** lockstep. Detailed in the public repo under `internals/engine/server_sync_architecture.md` and `server_sync_packet_format.md`. Not repeated here; the key point is that any state divergence between clients is not a lockstep race, but a divergence in packet handling or local calculations that **should** produce identical output for identical input yet fail to do so.

## 3. DWS Native Registration Pattern

This is the central mechanism that allowed us to name 4856 functions (Pass-2 in `tooling/AnnotateCossacksNativeP2.py`). The exact same pattern repeats for **all** 4856 natives with zero exceptions.

In `.rdata`, there is a Delphi `AnsiString` holding the Pascal signature. For example, address `0x5fd844` holds `"procedure AddCameraInfo(const cameraname: String)"`. The engine passes this string to the DWS registration API:

```asm
MOV ECX, <code_addr>        ; arg2 = pointer to function body
MOV EDX, <signature_addr>   ; arg1 = pointer to signature in .rdata
MOV EAX, EBX                ; self = registrar object (TdwsUnit-like)
MOV ESI, [EAX]              ; vtable
CALL [ESI + 0x30]           ; virtual method Register(sig, code_ptr)
```

Under Delphi `register` calling convention: arg0 in `EAX` (`self`), arg1 in `EDX` (signature), arg2 in `ECX` (code pointer). Virtual slot `+0x30` is `RegisterFunction` (or equivalent) on the DWS unit registrar class.

For every signature string, Pass-2 follows code xrefs, locates that three-instruction sequence, extracts `code_addr` from `MOV ECX, imm32`, and renames the target function. Worked cleanly on **all** 4856 natives.

Payoff: natives **never called directly from the exe's main control flow** (3155 of 4856 — 65%!) were skipped by Ghidra auto-analysis. After Pass-2, every one of them is disassembled and decompilable.

## 4. Calling Conventions and Idioms

### 4.1. Calling Convention

Delphi class methods use the **`register`** convention:
- `EAX` = `self`
- `EDX` = 1st parameter
- `ECX` = 2nd parameter
- Stack = remaining parameters (pushed in reverse order)

Return values:
- Simple types (`Integer`, `Cardinal`, `Boolean`, `Pointer`) — in `EAX`
- `Int64` — in `EDX:EAX` (high half in `EDX`)
- `Float` (`Single`) — in FPU register `ST(0)`
- `Double` / `Extended` — in `ST(0)` or by reference, depending on size

**Important when reading decompilations:** Ghidra defaults to `__cdecl` or `__stdcall`. Thus the earliest parameters appear as `param_1, param_2, ...` (actually `EAX`/`EDX`/`ECX`, though unmarked). Stack parameters appear as `in_stack_00000004`, etc. (stack offset from `ESP+4`).

Ghidra frequently guesses more parameters than actually exist because the function touches registers carrying caller leftovers. Mentally ignore unused `param_N` arguments.

### 4.2. Idioms

**`extraout_EDX`** — Ghidra's marker meaning "the callee returned something in `EDX` in addition to `EAX`." Shows up for `Int64` returns (`EDX` = high half) or whenever a callee clobbers `EDX` as a side effect (legal under Delphi `register`).

**`undefined`, `undefined4`** — types Ghidra could not infer. `undefined4` means "4-byte value of unknown type" — in Delphi, typically `Integer`, `Cardinal`, or `Pointer`.

**`*(int *)(*(int *)(X + 0x4c) + 0x1a8)`** — dereference chain, the standard pattern for traversing several levels of ownership. Read inside-out: "take `X`, offset `+0x4c`, dereference (pointer), offset `+0x1a8` from that pointer."

**Unprefixed `FUN_xxxxx()`** — anonymous function not named by Pass-2 (hence not registered in DWS). Either a Delphi RTL helper (`System.*`) or an internal engine method not exposed to scripts.

**`DAT_xxxxx`** — global variable in `.data` or `.bss`. Auto-named; deduce purpose from usage.

**`LAB_xxxxx`** — address label (neither function nor data — simply a referenced address).

## 5. Known Subsystems and Entry Points

### 5.1. `GameManager` (185 natives in Player, 9 in GameManager)

Singleton returned by `FUN_00705944`. Key branches:
- `+0x4c` -> `ManagerOfManagers` (holds pointers to child subsystems)
- `+0x4c + 0x1a8` -> `MapGenerator` state (with its own RNG seed)
- `+0x4c + 0x1b0` -> `GlobalMapGenerator` state (with its own RNG seed)

More fields will be uncovered as decompilation progresses.

### 5.2. RNG (13 natives, **fully analyzed**)

See `findings/systems/rng_implementation.md`. Summary:
- Global 64-bit seed at `DAT_009048d4/d8` (note: later corrected — `System.RandSeed` is actually separate at `DAT_008f2008`; see `cleanup_log.md` and `rng_implementation.md`).
- Two map seeds inside `GameManager`.
- `Random` and `RandomExt` (originally hypothesized to share one seed; later proven to use separate seeds).

### 5.3. `PathDataThread` (3+ natives, **not yet inspected**)

Prime suspect for asynchronous execution and race conditions:
- `PathDataThreadCount: Integer`
- `PathDataThreadDeltaPriority(val: Integer)`
- `GetGameObjectTagPathDataThread(gohandle: Integer): Integer`

Every `GameObject` carries a **`PathDataThread` tag** — a handle/reference to an async thread computing its route. Confirms that pathfinding does not run inside the main `bProcess` loop.

### 5.4. `AIRegion` (11 natives, **not yet inspected**)

Map regions with an object registry. Supports save/load to text files — format worth inspecting.

### 5.5. `LanPublicServer` (several natives, **not yet inspected**)

Networking/lobby layer. Has the highest caller count (`callers=10` for `LanPublicServerGetClientIndexByClientID`) — the only native with a two-digit caller count, standing out among others with 0–3 callers.

### 5.6. `EconomyPackage` / `RecordCustom` (several natives, **not yet inspected**)

Serialization of sync packets:
- `RecordCustomGetReadPackageSize` (`0x686420`)
- `RecordCustomGetWritePackageSize` (`0x686450`)

These are the binary sync packets known externally as `EconomyPackage`.

### 5.7. Formation AI (5 natives matching `ProcessPlayerSLogicFrm*`)

AI combat strategies for formations: `Classic`, `Deep`, `LeftFlank`, `RightFlank`, `AntiCover`. Each is a standalone procedure with signature `(plhandle: Integer; posx: Float; posy: Float)`. Body size > 500 bytes — full algorithms, not wrappers.

## 6. What We Do Not Yet Know

- **Full `GameManager` struct layout**: we know `+0x4c` (`ManagerOfManagers`) and a few map-seed fields indirectly. Remainder is TODO.
- **`TPlayer` layout**: 185 natives operate via `plhandle`, but internal player structure has not been mapped yet.
- **`TGameObject` layout**: 193 natives, same status.
- **Names of `FUN_xxxxx`** not registered in DWS: roughly 15,446 functions (`21059 - 5613`). Some are RTL and WinAPI (named by auto-analysis), but most are anonymous. These can be named incrementally via xrefs: if `FUN_00705944` is called by 50+ DWS functions and always returns the same singleton, it is `GetGameManager`. Same for other key getters.
- **RTTI / class map**: Delphi embeds RTTI tables with class names in the binary. IDR should have extracted them into a MAP file (`derived/cossacks.map`). Parsing it would supply names for hundreds of currently anonymous Delphi class methods.

## 7. Putting It All Together When Reading

When reading a specific decompilation in `decompiled/<subsystem>/`, keep in mind:

1. **Header metadata comments** (address, name, Pascal signature, body size, callers/callees). This is your context. The signature is the source of truth for the function's purpose; the name is ours (from Pass-2) and trustworthy.
2. **`*(int *)(...)` chains** are paths through structs. If multiple functions traverse the exact same chain, they reference the **same object** in memory even if Ghidra does not link them. Combine insights across functions.
3. **`param_N` and `in_stack_*`** correspond to Pascal arguments — count them against the header signature.
4. **`extraout_*`** indicates side-channel register returns, typically tied to `Int64` or 64-bit arithmetic.
5. **`FUN_xxxxx`** are anonymous engine methods. If several decompilations call the same `FUN_`, that is a strong signal it is important and deserves a name.

## 8. Further Reading in This Repo

- `findings/meta/decompilation_handbook.md` — hands-on guide to the decompilation workflow: formulating requests, interpreting output, and recognizing Delphi/Ghidra idioms.
- `findings/systems/rng_implementation.md` — model example of a "closed" topic: how a small, tightly scoped batch of decompilations yields a complete subsystem model.

And in notes:
- `[[reference-ghidra-setup]]` — setup mechanics (Ghidra, Pass-2 pipeline).
- `[[reference-deep-repo]]` — repository container layout and workflow.
