# AV 0x4C9F33 — `push [eax+0x1c]` where `eax = nil`

**Module**: `cossacks.exe`
**Instruction**: `push dword ptr [eax + 0x1c]`
**Bad operand**: `EAX = nil` (or `0`), loaded earlier from `[ebx+0x50]`
**Triggered by**: render/UI subsystem, unclear which path
**Frequency**: occasional

## Disassembly

```asm
0x004c9f15  xor    edx, edx
0x004c9f17  mov    eax, ebx
0x004c9f19  mov    ebx, dword ptr [eax]
0x004c9f1b  call   dword ptr [ebx + 0x7c]    ; vtable call
0x004c9f1e  mov    eax, esi
0x004c9f20  pop    esi
0x004c9f21  pop    ebx
0x004c9f22  ret
0x004c9f23  nop
0x004c9f24  push   ebx                       ; function entry
0x004c9f25  add    esp, -0x10
0x004c9f28  mov    ebx, eax
0x004c9f2a  test   byte ptr [ebx + 0x54], 1  ; check some flag
0x004c9f2e  je     0x4c9f98                  ; skip if 0
0x004c9f30  mov    eax, dword ptr [ebx + 0x50]  ; ← load pointer that's nil
0x004c9f33  push   dword ptr [eax + 0x1c]    ; ← CRASH: read [nil+0x1c]
0x004c9f36  lea    edx, [esp + 4]
0x004c9f3a  mov    eax, ebx
```

## Diagnosis

The function assumes `(this->[0x50])` points to a valid object containing a field at offset `0x1c`. However `(this->[0x50]) == nil`, even though flag `(this->[0x54] & 1)` is true (which normally implies "field initialized").

Likely a race condition: the flag is true, while the pointer has not yet been assigned.

## Workaround in `c3patch`

`g_known_avs[]` entry `{0x004C9F33, REG_EAX, ...}` — VEH replaces `EAX` with the address of `g_zero_buf`. Pushes 4 zero bytes from the scratch buffer. The function then continues normally with zero data (`lea edx, [esp+4]` and `mov eax, ebx`). Worst case: some operation does nothing meaningful due to zero input.

## Root Cause (Not Found)

Requires tracing which structure has `[0x54]&1 == true` while `[0x50] == nil`. Not possible without a runtime debugger.

## Reproducibility

Occasional. Not consistent when entering a match.
