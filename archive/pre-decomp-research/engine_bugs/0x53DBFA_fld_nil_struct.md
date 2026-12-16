# AV 0x53DBFA — `fld [eax+0x24]` where `eax = nil`

**Module**: `cossacks.exe`
**Instruction**: `fld dword ptr [eax + 0x24]`
**Bad operand**: `EAX = nil` -> read `[0x24]`
**Triggered by**: render/scene path (needs tracing)
**Frequency**: rare-occasional

## Disassembly

```asm
0x0053dbfa  fld    dword ptr [eax + 0x24]    ; ← CRASH
0x0053dbfd  fcomp  dword ptr [0x53dc70]      ; compare with literal float
0x0053dc03  fnstsw ax
```

## Diagnosis

Loads a float from field offset `0x24` of some structure and compares it with a constant (located at absolute address `0x53dc70` — a read-only float literal in `.text`/`.rdata`, not a bug).

Candidate structures with a float at offset `0x24`: bounding sphere (center + radius), camera state, sound source, animation cycle.

`EAX = nil` -> structure was not initialized or not retrieved.

## Workaround in `c3patch`

`g_known_avs[]` entry `{0x0053DBFA, REG_EAX, ...}` — VEH replaces `EAX` with `g_zero_buf`. `fld` reads `0.0`, `fcomp` compares against the constant, and `fnstsw` updates the FPU status word accordingly. The caller likely branches on the comparison with `0`.

## Root Cause (Not Found)

## Reproducibility

Rare.
