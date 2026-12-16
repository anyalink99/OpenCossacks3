# AV 0x4A585D — frustum-cull `_Plane_SignedDistance` receives nil point

**Module**: `cossacks.exe`
**Instruction**: `fmul dword ptr [esi]` (`esi` = point `Vec3` pointer)
**Bad operand**: `ESI = nil` (or small constant like `0x30`) -> AV reading `[0x30]`
**Triggered by**: render path, especially when plugins emit many `DebugTextWrite`/`DebugDrawLine` entries. Fires per entry, up to dozens/sec.
**Frequency**: continuous during rendering, **many times per match** without VEH

## Disassembly

```asm
0x004a582c  push   ebx
0x004a582d  push   esi
0x004a582e  add    esp, -0x1c
0x004a5831  mov    esi, edx            ; esi = point (2nd arg, EDX)
0x004a5833  mov    ebx, eax            ; ebx = plane (1st arg, EAX)
0x004a5835  fld    [ebx]               ; nx
0x004a5837  fmul   st(0)
0x004a5859  fsqrt                       ; |normal|
0x004a585b  fld    [ebx]               ; nx (for dot product)
0x004a585d  fmul   [esi]               ; ← CRASH: nx * px
0x004a585f  fld    [ebx+4]
0x004a5862  fmul   [esi+4]
...
```

## Diagnosis

`FUN_004a582c = _Plane_SignedDistance(plane, point) -> Float`. Canonical `(dot(normal, point) + d) / |normal|`.

Caller chain (from static analysis):
- `_Frustum_TestPoint (0x4A7F04)` calls it 6 times for the 6 frustum planes
- Which is called from render passes `FUN_005D71A0`/`FUN_005D8A10`/`FUN_005D90C8`
- Which are called from scene-render coordinator `FUN_005D85C0`

All 4 direct callers of `_Frustum_TestPoint` pass `&local_<vec3>` from the stack (valid). Indirect callers via function pointers = 0 (checked via grep). Source of the nil point was NOT found via static analysis (likely a race or order-of-initialization bug in the render pipeline).

## Workaround in `c3patch`

`g_known_avs[]` entry `{0x004A585D, REG_ESI, ...}` — VEH replaces `ESI` with the address of `g_zero_buf` (256 zero bytes, read-write). The instruction re-executes, reads `0.0`, the frustum test reports "point outside" -> the object is simply skipped (visually fine, no error popup).

## Root Cause (Not Found)

Candidates:
- Race between scene init and render pass on the first tick of `mode == 2`
- Stale stack from a previous call frame
- Some edge case where `local_<vec3>` is uninitialized

Exact pinpointing requires a runtime debugger.

## Reproducibility

100% reproducible when entering a match with visual plugins active (`hp_bars`, `unit_groups`, `resource_chunks`). Without them, rarer.

## Related

- `../findings/systems/frustum_cull_math.md` — full disassembly of the entire frustum function family + caller analysis
