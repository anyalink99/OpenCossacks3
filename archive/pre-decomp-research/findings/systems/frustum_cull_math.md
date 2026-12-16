# Frustum Culling — Math Primitive + Call Chain

> **Historical / Speculative Notes Disclaimer:** This document contains early working notes and rough hypotheses gathered from raw Ghidra decompiler pseudocode *before* full Pascal source recovery was completed. Many assumptions, struct offsets, and interpretations here are approximate or speculative and have not been retroactively reconciled with the recovered source. For authoritative engine behavior, refer directly to [`src/`](../../../../src/).

Identified while diagnosing a `c3patch.dll` access violation
(`Read of 0x00000030` in `FUN_004a582c`) on the first tick of the
`unit_groups` plugin after entering a match (see context in memory
`[[reference-modding-lessons]]`).

## TL;DR

Three unnamed functions in the `0x004A` range form the frustum-culling
primitive family. Confirmed via raw disassembly (Ghidra loses them due to
x87 FPU math — their decompiled bodies appear as `void(void) { return; }`).

| VA | Body | Proposed Name | Purpose |
|---|---|---|---|
| `0x004A582C` | 85 | `_Plane_SignedDistance` | $(\vec n \cdot \vec p + d) / \|\vec n\|$ |
| `0x004A7F04` | 198 | `_Frustum_TestPoint` | Point vs. 6 planes, `true` if inside |
| `0x004A825C` | 488 | `_Frustum_TestAABB` | AABB (8 corners) vs. 6 planes + radius |
| `0x0082AB74` | 78 | `_Frustum_TestPointInline` | Inline variant of test-point from render pass |

## Evidence Chain

### `_Plane_SignedDistance` (`0x004A582C`)

Calling convention: Delphi `register` (`EAX = plane*`, `EDX = point*`).

Disassembly:

```asm
push   ebx
push   esi
add    esp, -0x1c
mov    esi, edx          ; esi = point  (EDX = 2nd arg)
mov    ebx, eax          ; ebx = plane  (EAX = 1st arg)
fld    dword ptr [ebx]   ; nx
fmul   st(0)             ; nx²
fstp   xword ptr [esp+4]
fld    dword ptr [ebx+4] ; ny
fmul   st(0)
fld    xword ptr [esp+4]
faddp  st(1)             ; nx² + ny²
fstp   xword ptr [esp+0x10]
fld    dword ptr [ebx+8] ; nz
fmul   st(0)
fld    xword ptr [esp+0x10]
faddp  st(1)             ; nx² + ny² + nz²
fsqrt                    ; sqrt(...) = |normal|
fld    dword ptr [ebx]   ; nx
fmul   dword ptr [esi]   ; nx*px   ← (0x4A585D — KNOWN CRASH SITE)
fld    dword ptr [ebx+4]
fmul   dword ptr [esi+4] ; ny*py
faddp  st(1)
fld    dword ptr [ebx+8]
fmul   dword ptr [esi+8] ; nz*pz
faddp  st(1)
fadd   dword ptr [ebx+0xc] ; + d
fdivrp st(1)             ; / |normal|
fstp   dword ptr [esp]
fld    dword ptr [esp]
add    esp, 0x1c
pop    esi
pop    ebx
ret
```

Canonical normalized `dot(normal, point) + d` — signed distance from
`point` to an oriented plane.

Struct layouts:
- `Plane` = 16 bytes: `nx, ny, nz, d` (4× `float32`)
- `Point` = 12 bytes: `px, py, pz` (3× `float32`)

### `_Frustum_TestPoint` (`0x004A7F04`)

Makes 6 calls to `_Plane_SignedDistance(point, plane[i])` across all
frustum planes. Returns `true` if all 6 distances are `> 0` (point is
inside the view frustum).

`Frustum` layout = 96 bytes (6 planes × 16):
- `[+0x00]` left, `[+0x10]` near, `[+0x20]` right, `[+0x30]` far,
  `[+0x40]` top, `[+0x50]` bottom (or another order — unverified).

Calling convention: Delphi `register` (`EAX = point*`, `EDX = frustum*`).

### `_Frustum_TestAABB` (`0x004A825C`)

Takes `(frustum*, box*, sphere_radius)`. Builds the 8 corner points of the
AABB via `FUN_004a7890` (8 distinct min/max combinations of fields
`[+0x28]/[+0x38]/[+0x48]` and `[+0x68]/[+0x78]`), and tests each with
`_Plane_SignedDistance`. Returns `false` if the AABB lies completely
outside any plane.

Additional bounding-sphere radius logic at the end (via `FUN_004a8078`) —
secondary bounding-sphere test.

### `_Frustum_TestPointInline` (`0x0082AB74`)

Loop variant of test-point: `for i := 0 to 5 do FUN_004a582c(frustum + 4 +
i*0x10, point)`. Returns `true` if distance `> 0` for all 6 planes.

Note: `frustum` is offset by `+4` here (likely hosted inside a larger
struct with a leading dword). Do not confuse with `_Frustum_TestPoint`
where `frustum` starts at base `+0`.

## Callers (Known Direct; Zero via Function Pointers)

| Callee | Callers |
|---|---|
| `_Plane_SignedDistance` (`0x4A582C`) | `_Frustum_TestPoint`, `_Frustum_TestAABB`, `FUN_00813FF0`, `FUN_00825714`, `_Frustum_TestPointInline` |
| `_Frustum_TestPoint` (`0x4A7F04`) | `FUN_005D71A0`, `FUN_005D8A10`, `FUN_005D90C8` (4 direct calls: 1+1+2) |
| `_Frustum_TestAABB` (`0x4A825C`) | `FUN_004A7E28`, `FUN_004A8448` |

`FUN_005D71A0` and `FUN_005D8A10`/`90C8` are OpenGL render passes for
sprite / ray / billboard collections; invoked from `FUN_005D85C0`
(scene-render coordinator), which initializes the frustum at `param_1 + 0xFC`
from the view/projection matrices via `glGetFloatv → FUN_004A405C → FUN_004A7D00`.

## Crash Diagnostics (Context)

Symptom: `Access violation at 0x4A585D, Read of 0x00000030`.

- `0x4A585D` — instruction `fmul dword ptr [esi]` (`esi = point`).
- `esi = 0x30` ⇒ caller passed `0x30` as the point pointer.
- All 4 direct callers of `_Frustum_TestPoint` pass `&local_<vec3>`
  (stack addresses, cannot be `0x30`).
- Indirect callers via function pointers: none (0 occurrences of
  `4a7f04` LE in `cossacks.exe`).

Hypothesis: some race / order-of-initialization issue where a render pass
receives a "point" that is actually a small constant integer (perhaps an
enum/handle accidentally cast to a pointer, or a stack buffer corrupted
upstream). The exact origin cannot be traced statically without a runtime
debugger.

**Workaround for `c3patch` (v1, insufficient):** skip running visual
plugins (`hp_bars`, `unit_groups`) for the first ~2 seconds after
`GetProjectModeInt() == 2`. Empirically does NOT solve it — the AV occurs
not only on the first tick, and can fire multiple times during a match.

## Workaround v2: Vectored Exception Handler (WORKS)

Cossacks catches this AV through its Delphi handler (`Application.ShowException`)
and displays a modal popup, freezing the game until OK is pressed. Not
fatal (the game does not terminate), but awful UX — especially when it
fires multiple times per match.

Solution in `c3patch.dll` (`native_mods/host/host.cpp`):

```cpp
LONG CALLBACK veh_handler(EXCEPTION_POINTERS *info) {
    if (info->ExceptionRecord->ExceptionCode != EXCEPTION_ACCESS_VIOLATION)
        return EXCEPTION_CONTINUE_SEARCH;
    if ((uintptr_t)info->ExceptionRecord->ExceptionAddress != 0x004A585D)
        return EXCEPTION_CONTINUE_SEARCH;
    // Substitute a valid {0,0,0} Vec3 in ESI; the instruction will retry.
    info->ContextRecord->Esi = (DWORD)(uintptr_t)g_zero_point;
    return EXCEPTION_CONTINUE_EXECUTION;
}

// In DllMain:
AddVectoredExceptionHandler(1, veh_handler);
```

Effect:
- VEH is registered with `First=1` → runs before SEH/Delphi.
- Fires ONLY at exact address `0x4A585D`; all other AVs pass through via
  `CONTINUE_SEARCH` (normal behavior).
- On hit: substitutes `ESI` with the address of a static `{0,0,0,0}` Vec3
  and returns `CONTINUE_EXECUTION`. The `fmul [esi]` instruction retries,
  reads `0.0`, and computation continues. Frustum culling computes
  `dot(normal, zero) + d = d` → the sign of `d` decides inside/outside.
  Effect: the object occasionally renders or is culled, without crashing.
- No popup, game never pauses.

Confirmed working 2026-05-19: `[host] suppressed frustum-cull AV at
0x4a585d ...` appears in the log, and the popup never appears during a match.

Edge cases:
- `ESI` points to a 12-byte `Vec3`, and our buffer is 16 bytes — fine,
  the extra 4 bytes are also zero.
- FPU state stays consistent (no instruction skipping, just retrying with
  a valid pointer).
- Any OTHER frustum-related AV (different address, different instruction,
  crash in `_Frustum_TestAABB`, etc.) is NOT suppressed — the popup will
  appear. If one surfaces, add its address to the filter.

This pattern is reusable for other engine bugs whose root cause we cannot
fix directly: a VEH filtered strictly by exception address.

## Related Documents

- `findings/systems/threading_model.md` — render thread, DWS thread, main loop.
- `findings/systems/camera_system.md` — view/projection matrix setup.
- `c3patch.dll` — `native_mods/host/host.cpp` (worker scheduler).
- Note on diagnosis history: on the first diagnosis attempt (two sessions
  earlier), address `0x4A585D` was misidentified as a `TObjWeapon.damage`
  access (offset `0x30` matched `weapon.damage` in a hypothesized struct).
  That led to a series of fruitless `nil`-check "fixes" on `weapon[w]`.
  The real culprit is frustum culling; weapons have nothing to do with it.
