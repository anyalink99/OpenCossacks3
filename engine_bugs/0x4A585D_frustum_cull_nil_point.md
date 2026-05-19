# AV 0x4A585D — frustum-cull `_Plane_SignedDistance` получает nil point

**Module**: cossacks.exe
**Instruction**: `fmul dword ptr [esi]` (esi = point Vec3 pointer)
**Bad operand**: ESI = nil (или small constant like 0x30) → AV reading [0x30]
**Triggered by**: render path, особенно когда наши плагины пишут много
DebugTextWrite/DebugDrawLine entries. Срабатывает per-entry, может десятки/сек.
**Frequency**: continuous-during-rendering, **много раз за матч** без VEH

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
0x004a585b  fld    [ebx]               ; nx (для dot product)
0x004a585d  fmul   [esi]               ; ← CRASH: nx * px
0x004a585f  fld    [ebx+4]
0x004a5862  fmul   [esi+4]
...
```

## Diagnosis

`FUN_004a582c = _Plane_SignedDistance(plane, point) → Float`. Каноническая
`(dot(normal, point) + d) / |normal|`.

Caller chain (по static-analysis):
- `_Frustum_TestPoint (0x4A7F04)` зовёт 6 раз для 6 плоскостей frustum'а
- Который зовётся из render-passes `FUN_005D71A0`/`FUN_005D8A10`/`FUN_005D90C8`
- Который зовутся из scene-render coordinator `FUN_005D85C0`

Все 4 direct callers `_Frustum_TestPoint` передают `&local_<vec3>` со
стека (валидные). Indirect callers через function pointers = 0
(проверено grep'ом). Source of nil point — НЕ найден static analysis'ом
(вероятно race / order-of-init в render pipeline).

## Workaround в c3patch

`g_known_avs[]` entry `{0x004A585D, REG_ESI, ...}` — VEH подменяет ESI
на адрес `g_zero_buf` (256 zero bytes, read-write). Инструкция
перевыполняется, читает 0.0, frustum-test даёт «point не внутри» →
объект просто не рендерится (visually ок, нет popup'а).

## Root cause (не найден)

Кандидаты:
- Race между scene-init и render-pass на первом тике mode==2
- Stale stack от предыдущего call frame'а
- В каком-то edge case `local_<vec3>` не инициализирован

Полный пинпойнт требует runtime debugger'а.

## Reproducibility

100% появляется при entering match с активными visual-плагинами
(hp_bars, unit_groups, resource_chunks). Без них — реже.

## Связанные

- `findings/systems/frustum_cull_math.md` — полный disasm всей семьи
  frustum-функций + caller analysis
