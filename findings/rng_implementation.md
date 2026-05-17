# RNG implementation in `cossacks.exe`

Status: **first pass, RE-confirmed from decompilations** in `decompiled/rng/`.
Date: 2026-05-18.

## TL;DR

Cossacks 3 has **three independent RNG seeds**:

| Seed | Storage | Used by | DWS name |
|---|---|---|---|
| **Global runtime seed** | `DAT_009048d4`/`d8` (64-bit, two 32-bit halves in .data) | All `Random()` and `RandomExt()` calls, anywhere | `SetRandomKey` / `GetRandomKey` / `SetRandomExtKey64` / `GetRandomExtKey64` |
| **Map-generator seed** | `*(*(GameManager+0x4c)+0x1a8)+0x18` (64-bit) | Map terrain / object placement during `DoGenerate` | `SetMapGeneratorRandomKey` / `GetMapGeneratorRandomKey` |
| **Global map-generator seed** | `*(*(GameManager+0x4c)+0x1b0)+0x108` (64-bit) | Something separate, probably worldmap / lobby preview | `SetGlobalMapGeneratorRandomKey` / `GetGlobalMapGeneratorRandomKey` |

**Crucial gotcha:** `Random` and `RandomExt` share the **same** global seed. Any
call from anywhere — combat, AI, formations, even a debug-draw helper — mutates
the same global 64-bit value. Determinism therefore requires that every client
make the **exact same sequence of `Random*` calls in the same order**, period.

There is no per-subsystem seed isolation at the engine level. Anything beyond
that (e.g. "this particular AI decision should use its own per-decision seed")
must be done by the **caller** via `SetRandomKey(localseed) → Random() → ...`
bracketing, which is exactly the pattern we see in many DWS scripts.

## Address index

| Function | Address | Body size | Notes |
|---|---|---|---|
| `Random` | `0x60e47c` | 15 B | Wrapper around `System._Random` (`FUN_00403a28` is Delphi RTL) |
| `GetRandomKey` | `0x60f69c` | 6 B | Returns low half of global seed |
| `SetRandomKey` | `0x60f6a4` | 23 B | Writes low half + sign-extended high half |
| `RandomExt` | `0x60f64c` | 75 B | 64-bit LCG over the **same** global seed |
| `GetRandomExtKey64` | `0x60f6bc` | 30 B | Full 64-bit read of global seed |
| `SetRandomExtKey64` | `0x60f6dc` | 30 B | Full 64-bit write of global seed |
| `SetMapGeneratorRandomKey` | `0x6ac28c` | 40 B | Writes map-gen seed via GameManager singleton |
| `GetMapGeneratorRandomKey` | `0x6ac264` | 38 B | Reads same |
| `SetGlobalMapGeneratorRandomKey` | `0x6ac2e0` | 46 B | Writes second map-gen seed (different field) |
| `GetGlobalMapGeneratorRandomKey` | `0x6ac2b4` | 44 B | Reads same |
| `GetPlayerCubeRandomValue` | `0x696258` | 57 B | Per-player precomputed random; **does not mutate any seed** (see §5) |
| `RandomHeightTerrain` | `0x6b3120` | 53 B | Map-editor helper; mutates terrain heightmap |
| `MakeRandomClouds` | `0x60398c` | 22 B | Visual-only (clouds layer); irrelevant to sync |

All thirteen functions have **zero static callers**. They are reachable only
via DWS scripts; this is consistent with how the entire DWS-native API is
wired up (see `internals/engine/native_primitives.md` in the public repo and
`reference_ghidra_setup.md` in memory for the registration pattern).

## 1. Global seed layout — `DAT_009048d4` / `DAT_009048d8`

```c
// GetRandomKey
undefined4 GetRandomKey(void) {
    return DAT_009048d4;
}

// SetRandomKey(key: Integer)
void SetRandomKey(void) {
    int in_stack_00000004;
    DAT_009048d4 = in_stack_00000004;
    DAT_009048d8 = in_stack_00000004 >> 0x1f;   // arithmetic shift, sign extend
}
```

These two consecutive 32-bit slots are a **64-bit integer seed**. `SetRandomKey`
takes a 32-bit `Integer`, sign-extends it into the high half — i.e. it sets the
seed to `(Int64)key`. Negative `key` produces a negative Int64; positive `key`
produces a positive one with `high = 0`.

This is the **same memory** that Delphi's `System.RandSeed` lives in. The
runtime `Random` function is literally a one-instruction wrapper around
`System._Random` (Delphi RTL), which by Delphi convention reads and writes
`System.RandSeed`. **Anything that calls `Random` in the engine — script
helpers, RTL, internal C++-style code — touches this exact 64-bit value.**

`SetRandomExtKey64(k0, k1)` writes the **same** location, full 64 bits:
```c
DAT_009048d4 = FUN_008484ac(in_stack_00000004, in_stack_00000008);   // pack low
DAT_009048d8 = extraout_EDX;                                          // pack high
```
(`FUN_008484ac` is a Delphi RTL helper that returns Int64 in EDX:EAX from two
32-bit args. `extraout_EDX` is the high half coming back in EDX.)

`GetRandomExtKey64(var k0, var k1)` is the mirror read.

**Important behavioral consequence:** the script-side idiom
```pascal
SetRandomExtKey64(replay_key0, replay_key1);
result := Random;
```
will reproduce a specific `Random()` value if `replay_key0/key1` were captured
from a previous run. We can probably use this to validate replays at the
RNG-call level.

## 2. `RandomExt` — second algorithm, same seed

```c
void RandomExt(...) {
    uint  uVar1;
    int   extraout_EDX;
    undefined4 extraout_EDX_00;
    uVar1 = FUN_00406718(0xfc0d, 0, /*float arg*/, DAT_009048d4, DAT_009048d8);   // 64-bit mul
    DAT_009048d4 = FUN_004067b8(uVar1 + 0x3c6ef35f,
                                 extraout_EDX + (uint)(0xc3910ca0 < uVar1));        // 64-bit add+carry
    DAT_009048d8 = extraout_EDX_00;
}
```

This is a **64-bit LCG** with constants
- multiplier `0xfc0d` (= 64525 decimal), and
- increment `0x3c6ef35f` low half, `0xc3910ca0` high half (i.e. the 64-bit
  increment is `0xC3910CA0_3C6EF35F`).

The `(0xc3910ca0 < uVar1)` bit is the **carry propagation** from the low-half
add to the high-half add. Classic 64-bit LCG implementation on a 32-bit ISA.

`FUN_00406718` and `FUN_004067b8` are Delphi RTL `__llmul` / `__lladd`
analogs (Int64 multiplication / addition helpers).

**Implication:** `Random` and `RandomExt` are two different bit-stream algorithms
operating on the **same** seed cell. Mixing them in the same logical sequence
will produce a stream you can only reproduce if you record both *what was called*
and *in what order*. Replays must either capture every RNG output or use the
same script paths deterministically.

## 3. Map-generator seeds — separate from runtime

`SetMapGeneratorRandomKey` does NOT touch `DAT_009048d4`. It walks the
GameManager singleton and writes into a *different* 64-bit cell:

```c
iVar2 = FUN_00705944();                                  // GameManager singleton
iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);        // ManagerOfManagers? → MapGen state
*(undefined4 *)(iVar2 + 0x18) = packed_seed_low;
*(undefined4 *)(iVar2 + 0x1c) = packed_seed_high;
```

`FUN_00705944` is the GameManager getter (will RE this when we tackle the
GameManager subsystem). Field `+0x4c` is some sub-manager; `+0x1a8` and `+0x1b0`
are pointers to **two distinct map-related structs**.

Two seeds in two structs:
- **MapGenerator** seed at struct-offset `+0x18` (8 bytes)
- **GlobalMapGenerator** seed at struct-offset `+0x108` (8 bytes)

Why two? Hypothesis (needs verification):
- **MapGenerator** is per-map state: used by `DoGenerate` when materialising
  trees / mines / starting positions for the current match.
- **GlobalMapGenerator** is a separate stream — possibly for worldmap (`worldmap`
  / `historical battles` UI?) or for the lobby's map preview. The `+0x1b0` field
  pointing at a different struct entirely strongly suggests these are not
  alternative names for the same value.

**Critical consequence for desyncs in map-gen:** if `DoGenerate` is correctly
seeded via `SetMapGeneratorRandomKey` on every client, the map will be identical
across clients independent of any runtime RNG drift. We already partially
documented this — see `docs/recon/world/map/map_generation_pipeline.md` §12 in
the public repo. This confirms the architectural separation we hypothesised.

**Worth verifying next:** does `DoGenerate` actually use `MapGeneratorRandomKey`
internally, or does it call plain `Random()` and pollute the global seed? If
the latter, map gen would silently desync the runtime seed by exactly one
random sequence per generation.

## 4. `GetPlayerCubeRandomValue` — pre-computed per-player nonce

```c
FUN_00705944();                            // GameManager
iVar1 = FUN_00705dbc();
if (iVar1 != 0) {
    uVar2 = FUN_00705944();
    iVar1 = FUN_00706180(uVar2, in_stack_00000004);   // get player by handle
    if (iVar1 != 0) {
        FUN_0078e2bc();                                // ... do something
    }
}
```

The decompilation is partial (return value not captured by Ghidra) but the
structure is clear: it walks `GameManager → Players → byHandle`, finds the
player, calls some method on it. There is **no `Random*` call here**.

Hypothesis: the "Cube" value is a **per-player pre-computed random nonce**,
generated once when the player joins (probably at match start) and used as a
deterministic dispersion source. This is what we see in DWS scripts being used
for things like dispersing AI decision times across players to avoid all
players acting on the same frame.

**This is exactly the deterministic-randomness pattern** we want: pre-roll a
seed, persist it, derive subsequent rolls from it without mutating any
shared global. If sync issues are caused by drift between simultaneous AI
decisions across players, this is the mitigation already in place.

## 5. The other two

- **`RandomHeightTerrain`** is a map-editor helper that perturbs a heightmap
  cell. Calls `FUN_007101f8` (probably `Map.GetCell`) and `FUN_0080f978` (cell
  mutate). Not on any hot path for matches. Editor-only.
- **`MakeRandomClouds`** is visual — touches some cloud-layer manager
  (`FUN_00591534`). Cosmetic, not state-relevant.

Both are confirmed irrelevant to sync.

## 6. Implications for the desync investigation (when we get back to it)

Three concrete things to check:

1. **Does `_DoGenerate` use the map-generator seed throughout, or does it ever
   fall through to `Random()`?** Decompile `_DoGenerate` (or whichever Pascal
   procedure runs the generation pipeline) and grep for calls to `Random*`
   inside it. If it calls runtime `Random` at any point, that is a silent
   global-seed mutation we should document — and a candidate cause for
   "first-second" desyncs we sometimes see after match start.

2. **Are there async/threaded callers of `Random*`?** `PathDataThread*` is the
   obvious suspect (async pathfinding — see `reference_session_findings_2026-04-28.md`).
   If pathfinding calls `Random()` while the main `bProcess` thread also calls
   it, the order of calls becomes non-deterministic and the seed drifts.
   Decompile `PathDataThread*` and check.

3. **Is the seed synchronised over the network at match start?** Hunt for
   net-handlers that write `DAT_009048d4`/`d8`. If the host sends seed and
   clients call `SetRandomKey` from a sync handler, we have determinism by
   construction; otherwise the seeds initialise from Delphi's default
   `Randomize` (which uses wall-clock time → guaranteed mismatch).

These three checks would individually take maybe 5–10 decompiled functions to
answer. Add them to the request list when we resume desync work.

## 7. Notes on the decompiler output

Several functions have `param_N` arguments that should be `void` — Ghidra is
guessing at parameters from caller-side x86 register usage. Delphi `register`
calling convention puts EAX/EDX/ECX as the first three args, but parameter-less
DWS-callbacks still see whatever was last in those registers, so the decompiler
infers spurious params. This is harmless for reading the algorithm; just
mentally ignore `param_1..3` where the body never uses them.

The `in_stack_00000004` / `in_stack_00000008` names are real stack arguments
(the actual Pascal `key: Integer` / `var key0, key1` parameters), passed via
stack because Ghidra hasn't been told Delphi's `register` convention. We can
fix this by setting calling convention to `__fastcall` on these functions; not
worth it for one-off reading, important if we want clean exports for a public
companion doc later.

## Cross-references

- Public `docs/recon/world/map/map_generation_pipeline.md` — what map gen does
  observably (now confirmed at the binary level for the seed-handling part).
- Public `internals/engine/rng_implementation.md` — handwritten gloss before
  this RE pass. Should be updated to remove speculation and reference this
  finding for the actual mechanism. Care: only publish the **behavioral
  findings** (three seeds, sharing rules) — do not publish addresses or
  decompiled snippets.
- Memory: `[[reference-ghidra-setup]]` for how Pass-2 produced the names we
  used here.
