# AV 0x4A4617 — matrix×vec writes to nil destination

**Module**: `cossacks.exe`
**Instruction**: `fstp dword ptr [ecx]` (`ecx` = output `Vec3` dest)
**Bad operand**: `ECX = nil` -> AV writing to address 0
**Triggered by**: render path, matrix-vector multiplication where dest pointer is uninitialized
**Frequency**: common, especially when entering a match / camera changes

## Disassembly

```asm
0x004a45fb  fld    dword ptr [eax]
0x004a45fd  fmul   dword ptr [edx]
0x004a45ff  fld    dword ptr [eax + 4]
0x004a4602  fmul   dword ptr [edx + 0x10]
0x004a4605  faddp  st(1)
0x004a4607  fld    dword ptr [eax + 8]
0x004a460a  fmul   dword ptr [edx + 0x20]
0x004a460d  faddp  st(1)
0x004a460f  fld    dword ptr [eax + 0xc]
0x004a4612  fmul   dword ptr [edx + 0x30]
0x004a4615  faddp  st(1)
0x004a4617  fstp   dword ptr [ecx]    ; ← CRASH: store float to [ecx]
0x004a4619  wait
0x004a461a  fld    dword ptr [eax]
0x004a461c  fmul   dword ptr [edx + 4]
```

## Diagnosis

Classic "vec*matrix transform -> store result" pattern:
- `[eax + N]` — vector components (`nx`, `ny`, `nz`, `w`)
- `[edx + N*0x10]` — rows of a 4×4 matrix
- `[ecx + N]` — destination vector

The function computes one component of the result (dot product of one matrix row with the input vector) and stores it to `[ecx]`. If `ECX == nil` -> AV.

This is either `Vector_TransformByMatrix` or `Matrix_MultiplyVec`. Without a specific root cause: some caller passed `nil` as the output buffer.

## Workaround in `c3patch`

`g_known_avs[]` entry `{0x004A4617, REG_ECX, ...}` — VEH replaces `ECX` with the address of `g_zero_buf` (writable). The instruction re-executes and writes into our scratch buffer instead of `nil`. The written result is ignored or unused by the caller (or the caller hits another handled fault).

## Root Cause (Not Found)

Caller chain needs tracing. Most likely the same render pipeline as `0x4A585D` — related to frustum / projection / camera transforms.

## Reproducibility

Continuous during rendering when visual plugins are active.
