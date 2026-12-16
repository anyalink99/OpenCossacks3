# RNG Implementation in `cossacks.exe`

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Status: **final version after two interpretation iterations**. Date: 2026-05-18.

> **Revision history (important context).** The first version of this document (morning of May 18) hypothesized that `Random` and `RandomExt` shared a common 64-bit seed, because `SetRandomKey` writes to `DAT_009048d4`/`d8` and `RandomExt` reads from there. That led to a series of "Corrected per RE" notes in the public repo. An evening decompilation of `_System_Random` (which had not yet been decompiled and existed only as a named wrapper) showed that it mutates a **different** global — `DAT_008f2008`, i.e., the standard Delphi `System.RandSeed`. This restored the accurate model: `Random` and `RandomExt` operate on **separate** seed cells. Below is the final summary.

## Summary

`cossacks.exe` maintains **four independent seed stores** for runtime randomness, plus two isolated ones for map generation:

| Seed | Storage | Used By | Controlled Via |
|---|---|---|---|
| **Delphi `System.RandSeed`** | `DAT_008f2008` (32-bit) | `Random()` (via `_System_Random`) | `Randomize` or direct write (not exposed to DWS; not used for C3 sync) |
| **Extended 64-bit seed** | `DAT_009048d4` (low) + `DAT_009048d8` (high) | `RandomExt()` (mutates), `GetRandomKey()` (reads low), `GetRandomExtKey64()` (reads both) | `SetRandomKey(key)` — sign-extends 32->64; `SetRandomExtKey64(k0, k1)` — full 64 bits |
| **Map generator seed** | `*(*(DMScriptRoot + 0x4c) + 0x1a8) + 0x18` (64-bit) | `_DoGenerate` pipeline | `SetMapGeneratorRandomKey(randkey0, randkey1)` |
| **Global map generator seed** | `*(*(DMScriptRoot + 0x4c) + 0x1b0) + 0x108` (64-bit) | Parallel store (worldmap? lobby preview?) | `SetGlobalMapGeneratorRandomKey(randkey0, randkey1)` |

**Naming subtlety.** `SetRandomKey` is named as if it seeds `Random()`. In reality, it controls the **extended** seed (the one read by `RandomExt`). `Random()` uses the separate `System.RandSeed` and cannot be seeded by this function. In `lib/unit.script`, the pattern `SetRandomKey(N); arg.frnd := random;` appears — it is either a bug (the author meant to synchronize `random` but synchronized `RandomExt`), or intended for a subsequent `RandomExt` not immediately visible. Without inspecting the exact script flow, it cannot be stated for certain.

## Address Map

| Function | Address | Body Size | Notes |
|---|---|---|---|
| `Random` | `0x60e47c` | 15 bytes | Wrapper over `_System_Random` |
| `_System_Random` | `0x403a28` | 39 bytes | Delphi RTL `System._Random`; formula `RandSeed := RandSeed * 0x8088405 + 1`, mutates `DAT_008f2008` |
| `GetRandomKey` | `0x60f69c` | 6 bytes | `return DAT_009048d4` (low half of extended seed) |
| `SetRandomKey` | `0x60f6a4` | 23 bytes | Writes low half `DAT_009048d4` + sign-extends into `DAT_009048d8` |
| `RandomExt` | `0x60f64c` | 75 bytes | 64-bit LCG over `DAT_009048d4/d8` |
| `GetRandomExtKey64` | `0x60f6bc` | 30 bytes | Reads `DAT_009048d4/d8` via `_System_UnpackInt64` |
| `SetRandomExtKey64` | `0x60f6dc` | 30 bytes | Writes `DAT_009048d4/d8` via `_System_PackInt64` |
| `SetMapGeneratorRandomKey` | `0x6ac28c` | 40 bytes | Writes to chain `DMScriptRoot+0x4c+0x1a8+0x18` |
| `GetMapGeneratorRandomKey` | `0x6ac264` | 38 bytes | Reads from the same chain |
| `SetGlobalMapGeneratorRandomKey` | `0x6ac2e0` | 46 bytes | Writes to chain `DMScriptRoot+0x4c+0x1b0+0x108` |
| `GetGlobalMapGeneratorRandomKey` | `0x6ac2b4` | 44 bytes | Reads from the same chain |
| `GetPlayerCubeRandomValue` | `0x696258` | 57 bytes | Mutates no seed; returns a per-player nonce |
| `RandomHeightTerrain` | `0x6b3120` | 53 bytes | Editor helper |
| `MakeRandomClouds` | `0x60398c` | 22 bytes | Cosmetic |
| `GetDMScriptRoot` | `0x705944` | — | Singleton getter for `TdwsUnit` "DMScript" — root of all global state chains |
| `_System_Mul64` | `0x406718` | 35 bytes | Int64 mul, `EDX:EAX` |
| `_System_Add64` | `0x4067b8` | — | Int64 add with carry |
| `_System_PackInt64` | `0x8484ac` | — | Two 32-bit -> Int64 |
| `_System_UnpackInt64` | `0x8484d0` | — | Int64 -> two 32-bit (via out-pointers) |

## 1. `Random` — Delphi `System.RandSeed`

```c
float __stdcall Random(void) {
  float fVar1;
  fVar1 = (float)_System_Random();
  return fVar1;
}

void _System_Random(void) {
  DAT_008f2008 = DAT_008f2008 * 0x8088405 + 1;
  return;
}
```

`_System_Random` is standard Delphi `System._Random`: a 32-bit LCG with the classic Borland constants (`multiplier = 0x08088405 = 134775813`, `increment = 1`, implicit `mod 2^32` via `Cardinal` integer overflow). It mutates **`DAT_008f2008`**, which is `System.RandSeed`.

`Random()` wraps the call, casts the return (the new seed value) to float, and returns it. The decompiler displays a direct cast, though in real Delphi code there should be scaling `seed / $FFFFFFFF` to yield `[0, 1)`. Ghidra renders the exact scaling step sparsely; conceptually it does not change the classic formula.

`DAT_008f2008` **does not overlap** with `DAT_009048d4/d8`. They are separate addresses, lifecycles, and algorithms.

## 2. Extended Seed — `DAT_009048d4/d8`

```c
void __stdcall SetRandomKey(int key) {
  DAT_009048d4 = key;
  DAT_009048d8 = key >> 0x1f;   // sign-extend
}

undefined4 __stdcall GetRandomKey(void) {
  return DAT_009048d4;
}

void __stdcall SetRandomExtKey64(int key0, int key1) {
  undefined4 extraout_EDX;
  DAT_009048d4 = _System_PackInt64(key0, key1);
  DAT_009048d8 = extraout_EDX;
}
```

Two consecutive 32-bit cells `DAT_009048d4` + `DAT_009048d8` form a **64-bit integer seed**. `SetRandomKey(key)` takes a 32-bit `Integer`, sign-extends (`>> 31` for signed = `0` or `-1`), and writes both halves. `SetRandomExtKey64(k0, k1)` writes both halves directly.

`GetRandomKey` returns only the low half — a compatible getter symmetric with `SetRandomKey`. `GetRandomExtKey64` reads both.

## 3. `RandomExt` — 64-Bit LCG Over the Extended Seed

```c
float __stdcall RandomExt(void) {
  uint uVar1;
  int in_ECX;
  int extraout_EDX;
  undefined4 extraout_EDX_00;

  uVar1 = _System_Mul64(0xfc0d, 0, in_ECX, (int)DAT_009048d4, DAT_009048d8);
  DAT_009048d4 = (float)_System_Add64(uVar1 + 0x3c6ef35f,
                                       extraout_EDX + (uint)(0xc3910ca0 < uVar1));
  DAT_009048d8 = extraout_EDX_00;
  return DAT_009048d4;
}
```

This is a 64-bit LCG: `seed64 := seed64 * 0xfc0d + 0xC3910CA0_3C6EF35F`, performed using 64-bit arithmetic on a 32-bit ISA:
- `_System_Mul64(0xfc0d, 0, _, seed_low, seed_high)` -> 64-bit product in `EDX:EAX` (low = `uVar1`, high = `extraout_EDX`).
- `_System_Add64(uVar1 + low_inc, extraout_EDX + carry)` -> 64-bit sum in `EDX:EAX`. Carry `(0xc3910ca0 < uVar1)` propagates overflow from the low halves.

Multiplier `0xfc0d` (= 64525) and increment `0xC3910CA0_3C6EF35F` are characteristic constants of a 64-bit LCG (not classic Park-Miller, SubMul, or Knuth MMIX; likely custom or borrowed from a lesser-known source).

**Mutates `DAT_009048d4/d8`** — reading and writing the same cell controlled by `SetRandomKey` / `SetRandomExtKey64`. **Does not touch `DAT_008f2008`** (`System.RandSeed`).

The `(float)` cast in `DAT_009048d4 = (float)_System_Add64(...)` is a decompiler artifact. At the assembly level it is simply `mov [DAT_], eax`; `EAX` holds the low half of the new seed, and the function returns `(float)DAT_009048d4` with the same value because both the store and the return read from `EAX`.

## 4. Map Generator and Global Map Generator Seeds

```c
void __stdcall SetMapGeneratorRandomKey(int randkey0, int randkey1) {
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  uVar1 = _System_PackInt64(randkey0, randkey1);
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
}
```

`SetMapGeneratorRandomKey` touches neither `DAT_008f2008` nor `DAT_009048d4`. It traverses `DMScriptRoot -> +0x4c (sub-manager) -> +0x1a8 (map generator state) -> +0x18 (seed field)` and writes both halves of the 64-bit seed there.

`SetGlobalMapGeneratorRandomKey` follows a similar but distinct chain: `DMScriptRoot -> +0x4c -> +0x1b0 (different field) -> +0x108`. This is a **separate** structure with its own 64-bit seed.

Why two? Hypothesis: "MapGenerator" is for the current match map, while "GlobalMapGenerator" is for the worldmap (historical battles UI) or lobby map previews. The fact that `+0x1a8` and `+0x1b0` point to different structures (not two fields in the same struct) strongly suggests completely separate subsystems.

## 5. `GetPlayerCubeRandomValue` — Per-Player Nonce

Mutates no RNG seed (neither `DAT_008f2008` nor `DAT_009048d4`). Follows `GetDMScriptRoot() -> GetPlayersCollection(root) -> resolve player by handle -> return a float field on the player`. This is a **precomputed value**, initialized upfront (probably when the player connects to the match) and stable for the entire match.

This represents a **drift-free deterministic randomness** pattern: generate a seed once, store it as part of player state, and derive subsequent values from it without touching shared global state.

## 6. Miscellaneous

- **`RandomHeightTerrain`** — map-editor helper modifying a single heightmap cell. Not on the hot match path.
- **`MakeRandomClouds`** — visual effect poking the cloud layer manager. Cosmetic; does not affect match state.

## 7. Implications for Desyncs

Seed separation is **good news** for determinism:

1. If `Random()` is called only from visual / UI / non-networked code, drift between clients **will not affect** gameplay.
2. If a gameplay-critical path is wrapped in `SetRandomKey(stable_source); RandomExt(); ...`, it will remain deterministic regardless of `Random` calls in other subsystems.
3. Map generation with its own seed is completely isolated.

The **bad news** is potential script bugs:

1. If a script author expects `SetRandomKey` to seed `Random` (as the name implies) when it actually controls `RandomExt`, synchronization will not work as intended.
2. If `_DoGenerate` falls back to regular `Random()` anywhere (not yet checked), it will **silently shift `System.RandSeed`** during map generation. If generation runs while other subsystems rely on `RandSeed`, drift will occur.

## 8. Follow-Ups

1. **Decompile `_DoGenerate`** and check whether it calls `Random()` (mutating `System.RandSeed`).
2. **Decompile `PathDataThread*`** — check for any `Random*` calls (race condition with main `bProcess`).
3. **Find where `System.RandSeed` is initialized** at match start — is it sent over the network, or does each client initialize from local time?
4. **Confirm `GetPlayerCubeRandomValue` is initialized at `TPlayer` creation** (not lazily later).
5. **Cross-check patterns in `lib/unit.script`** against actual semantics — determine whether calling `random` after `SetRandomKey` is genuinely a bug or works for a non-obvious reason.

## 9. Cross-References

- Public `internals/engine/rng_implementation.md` — behavioral companion without addresses or decompilations, now aligned with this final picture.
- Public `internals/engine/native_api.md` §2.4 — RNG storage table.
- Public `internals/engine/determinism_audit.md` §1 — brief note that `Random` and `RandomExt` have separate seeds.
- `../meta/cleanup_log.md` — log of cleanup passes with self-correction history.
- `decompiled/rng/` — raw `.c` files for the addresses referenced here.
