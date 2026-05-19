# Frustum culling — математический примитив + цепочка вызовов

Идентифицировано в ходе диагностики `c3patch.dll` access violation
`Read of 0x00000030` в FUN_004a582c при первом тике `unit_groups`
плагина после перехода в матч (см. контекст в memory
[[reference-modding-lessons]]).

## TL;DR

Три безымянных функции в `0x004A` range — это семейство frustum-cull
примитивов. Подтверждено raw-disassembly (Ghidra их теряет из-за FPU
math'а — body виден как `void(void) { return; }`).

| VA | Body | Предлагаемое имя | Назначение |
|---|---|---|---|
| `0x004A582C` | 85 | `_Plane_SignedDistance` | $(\vec n \cdot \vec p + d) / \|\vec n\|$ |
| `0x004A7F04` | 198 | `_Frustum_TestPoint` | Точка vs 6 плоскостей, true если внутри |
| `0x004A825C` | 488 | `_Frustum_TestAABB`  | AABB (8 углов) vs 6 плоскостей + radius |
| `0x0082AB74` | 78  | `_Frustum_TestPointInline` | Inline-вариант test-point из render-pass'а |

## Доказательная цепочка

### `_Plane_SignedDistance` (0x004A582C)

Calling convention: Delphi register (EAX = plane*, EDX = point*).

Disasm:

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

Каноническая `dot(normal, point) + d` нормализованная — signed
distance from `point` to oriented plane.

Layout структур:
- `Plane` = 16 байт: `nx, ny, nz, d` (4× float32)
- `Point` = 12 байт: `px, py, pz` (3× float32)

### `_Frustum_TestPoint` (0x004A7F04)

Делает 6 вызовов `_Plane_SignedDistance(point, plane[i])` для всех
плоскостей frustum'а. Возвращает true если все 6 distances > 0
(точка внутри усечённой пирамиды видимости).

Layout `Frustum` = 96 байт (6 plane'ов × 16):
- `[+0x00]` left, `[+0x10]` near, `[+0x20]` right, `[+0x30]` far,
  `[+0x40]` top, `[+0x50]` bottom (или другой порядок — не верифицировано).

Calling convention: Delphi register (EAX = point*, EDX = frustum*).

### `_Frustum_TestAABB` (0x004A825C)

Принимает (frustum*, box*, sphere_radius). Конструирует 8 угловых
точек AABB через `FUN_004a7890` (8 различных min/max комбинаций
полей `[+0x28]/[+0x38]/[+0x48]` и `[+0x68]/[+0x78]`), тестирует
каждую через `_Plane_SignedDistance`. Возвращает false если AABB
полностью снаружи любой из плоскостей.

Дополнительная sphere-radius логика в конце (через `FUN_004a8078`) —
вторичная проверка bound sphere.

### `_Frustum_TestPointInline` (0x0082AB74)

Loop-вариант test-point: `for i := 0 to 5 do FUN_004a582c(frustum + 4 +
i*0x10, point)`. Возвращает true если distance > 0 для всех 6 плоскостей.

Note: frustum здесь смещён на `+4` (вероятно потому что hosted
внутри большей структуры с одним dword в начале). Не путать с
`_Frustum_TestPoint` где frustum в base.

## Callers (известные direct, c3=0/каких через function pointers)

| Callee | Callers |
|---|---|
| `_Plane_SignedDistance` (0x4A582C) | `_Frustum_TestPoint`, `_Frustum_TestAABB`, `FUN_00813FF0`, `FUN_00825714`, `_Frustum_TestPointInline` |
| `_Frustum_TestPoint` (0x4A7F04) | `FUN_005D71A0`, `FUN_005D8A10`, `FUN_005D90C8` (4 direct call'а: 1+1+2) |
| `_Frustum_TestAABB` (0x4A825C) | `FUN_004A7E28`, `FUN_004A8448` |

`FUN_005D71A0` и `FUN_005D8A10`/`90C8` — render-проходы OpenGL для
коллекций спрайтов / лучей / billboard'ов; вызываются из
`FUN_005D85C0` (scene-render coordinator), который инициализирует
frustum в `param_1 + 0xFC` из view/projection matrices через
`glGetFloatv → FUN_004A405C → FUN_004A7D00`.

## Crash diagnostics (контекст)

Симптом: `Access violation at 0x4A585D, Read of 0x00000030`.

- `0x4A585D` — instruction `fmul dword ptr [esi]` (esi = point).
- `esi = 0x30` ⇒ caller передал `0x30` как point pointer.
- Все 4 direct callers `_Frustum_TestPoint` передают `&local_<vec3>`
  (stack-addresses, не могут быть `0x30`).
- Indirect callers через function pointers — отсутствуют (0
  occurrences of `4a7f04` LE в `cossacks.exe`).

Гипотеза: некоторая race / order-of-init проблема, при которой
рендер-проход получает «point» в виде малого константного integer'а
(возможно: enum/handle accidentally cast'ится в pointer, или
stack-buffer корраптится up-stream). Точный исток без runtime
debugger'а static-analysis'ом не пробивается.

**Workaround для c3patch (v1, недостаточный):** не вызывать визуальные
плагины (`hp_bars`, `unit_groups`) первые ~2 сек после перехода
`GetProjectModeInt() == 2`. Эмпирически НЕ помогает — AV срабатывает
не только на первом тике, может много раз за матч.

## Workaround v2: Vectored Exception Handler (РАБОТАЕТ)

Cossacks ловит этот AV через свой Delphi-handler (`Application.ShowException`)
и показывает модальный popup, замораживая игру до OK. Не fatal — игра
не падает, но UX ужасный (особенно когда «много раз за матч»).

Решение в `c3patch.dll` (`native_mods/host/host.cpp`):

```cpp
LONG CALLBACK veh_handler(EXCEPTION_POINTERS *info) {
    if (info->ExceptionRecord->ExceptionCode != EXCEPTION_ACCESS_VIOLATION)
        return EXCEPTION_CONTINUE_SEARCH;
    if ((uintptr_t)info->ExceptionRecord->ExceptionAddress != 0x004A585D)
        return EXCEPTION_CONTINUE_SEARCH;
    // Подсовываем валидный {0,0,0} Vec3 в ESI, instruction перевыполнится.
    info->ContextRecord->Esi = (DWORD)(uintptr_t)g_zero_point;
    return EXCEPTION_CONTINUE_EXECUTION;
}

// В DllMain:
AddVectoredExceptionHandler(1, veh_handler);
```

Effect:
- VEH ставится FIRST=1 → приоритетнее SEH/Delphi.
- Срабатывает ТОЛЬКО на точном адресе `0x4A585D`, любые другие AV
  пропускает через `CONTINUE_SEARCH` (штатное поведение).
- При срабатывании: подменяет ESI на адрес статичного `{0,0,0,0}` Vec3,
  возвращает `CONTINUE_EXECUTION`. Инструкция `fmul [esi]` перевыполняется,
  читает 0.0, computation продолжается. Frustum-cull даст
  `dot(normal, zero) + d = d` → знак `d` решает «inside/outside».
  Эффект: объект иногда рендерится, иногда нет, но без AV.
- Popup'а нет, игра не паузится.

Confirmed working 2026-05-19: `[host] suppressed frustum-cull AV at
0x4a585d ...` в логе, popup не появляется ни разу за матч.

Edge cases:
- Если ESI должен указывать на 12-байтовую Vec3, а наш буфер 16 — ок,
  лишние 4 байта тоже нули.
- FPU state остаётся консистентным (нет skip'а инструкции, просто
  retry с валидным указателем).
- Любая ДРУГАЯ frustum-related AV (другой адрес, другая инструкция,
  крах в `_Frustum_TestAABB` напр.) не подавляется — popup появится.
  Если такое возникнет, добавить адрес в filter.

Pattern переиспользуем для других engine-bugs которые мы не можем
исправить root-cause'ом: VEH с filter по exception address.

## Связанные документы

- `findings/systems/threading_model.md` — render thread, DWS thread, main loop.
- `findings/systems/camera_system.md` — view/projection matrix setup.
- `c3patch.dll` — `native_mods/host/host.cpp` (worker scheduler).
- Hosting note: при первой попытке диагностики (две сессии назад)
  адрес `0x4A585D` был ошибочно интерпретирован как
  `TObjWeapon.damage` access (offset 0x30 совпадал с реальным
  offset weapon.damage в гипотетической struct'е). Это привело к
  серии безрезультатных «фиксов» nil-проверок weapon[w]. Реальный
  виновник — frustum-cull, weapon вообще не при чём.
