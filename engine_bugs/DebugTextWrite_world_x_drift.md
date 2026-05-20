# DebugTextWrite — drift текста пропорционально world-X (engine bug)

**Module**: cossacks.exe
**Native**: `DebugTextWrite(id, font, text, x, y, z, scale, r,g,b,a, align, layout)` @ `0x006ec710`
**Symptom**: text screen-position смещается от анкера пропорционально
`world_x` относительно центра карты (world (0, _, 0)). Симметрично:
левая часть карты → drift влево, правая → вправо.
**Frequency**: всегда, intrinsic.
**Workaround в c3patch**: empirically dialed compensation factor.

## Воспроизведение

1. Включить любой text-overlay плагин использующий `DebugTextWrite`
   (например `resource_chunks`, `unit_groups`).
2. Поспавниться в разных частях карты.
3. Текст «уезжает» относительно анкера пропорционально расстоянию до
   центра карты.

Не зависит от:
- `text_align` / `text_layout` (всех комбинаций 0/1/2)
- `shadow_enabled` (выключение тени не помогает)
- наличия unit'а под текстом (текст drifts даже без юнита)

Не аффектит `DebugDrawLine` / `DebugDrawBox` — только `DebugTextWrite`.

## Гипотезы

1. **Camera-relative**: ОПРОВЕРГНУТА. Если бы движок ждал camera-relative
   coords, ручное вычитание GetCameraAbsolutePosition компенсировало бы.
   Тест показал — стало хуже (двойное вычитание).
2. **`text_scale` × `world_x` mixed in projection**: возможно, без
   подтверждения. Drift константа независимо от scale, но scale меняет
   видимость drift'а визуально.
3. **DebugTextWrite — editor-only API, не тестировался GSC в match-mode**.
   Confirmed: в `data/scripts/` grep по `DebugTextWrite` даёт 0 hits.
   Скорее всего API сделан под editor-камеру (top-down ortho, без
   panning), а в match с её tilted-perspective camera проекция съезжает.

## Empirical compensation

Передаём в DebugTextWrite не `world_pos`, а `world_pos * (1 - drift_factor)`:

```pascal
x := GetGameObjectPositionXByHandle(hnd) * (1 - 0.035);
z := GetGameObjectPositionZByHandle(hnd) * (1 - 0.035);
DebugTextWrite(id, 'sans14', text, x, y + height_offset, z, ...);
```

`drift_factor = 0.035` эмпирически даёт ~95% компенсацию. Точное
значение могло бы зависеть от карты / zoom level / FOV — пока не
исследовано (на rated default-zoom матче это число «достаточно
хорошее»).

## Implementation в c3patch

`resource_chunks.cpp` и `unit_groups.cpp` экспортируют INI knobs:
```
drift_x = 0.035
drift_z = 0.0
```
Дилить можно в матче (live re-read INI каждые ~1.5 сек). Если найдут
точное значение, апдейтнуть default в коде и тут.

## Root cause (не найден)

`DebugTextWrite` после string/font args зовёт `FUN_00890ca4(piVar4[0x11])`,
`FUN_00890bbc(piVar4[0x14])`, `FUN_004e9bf0(piVar4[0x2d])` — эти
функции консьюмят float-args (x/y/z/scale/r/g/b/a) со stack'а.
Декомпилы Ghidra'й их не показывают full body. Чтобы найти точную
формулу drift'а — нужен Pass-2 RE и трейс через rendering pipeline
вплоть до screen-space write.

См. также: `0x53C340_font_charwidth_nil.md`, `0x53D33E_text_layout_wild_ptr.md`
— другие AV'ы в той же ~`0x53Cxxx/0x53Dxxx` зоне (font/text layout helpers
с nil/uninit param на ранних тиках mode 0→2).
