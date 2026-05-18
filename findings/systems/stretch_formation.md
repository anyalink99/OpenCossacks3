# Stretch / Brush formation system

Статус: первый проход на основе `decompiled/stretch.c` (25 функций)
и `decompiled/player/stretch.c` (35 функций). Дата: 2026-05-18.

## Кратко

«Stretch» — это **визуальный preview формации**, который Cossacks 3
показывает игроку при выделении юнитов и протягивании мышью. Игрок
видит призрачную сетку юнитов на земле, может тянуть её, поворачивать,
изменять размер; при отпускании ЛКМ юниты идут в эту позицию.

В Cossacks 3 этот UI-приём называется **«stretch brush»** — мазок
кистью по карте, который превращается в формацию. Один игрок может
одновременно работать с несколькими brush'ами (если выделено несколько
групп — каждая получает свой brush).

Тот же механизм используется для **построения стен** (`WallMode` flag),
когда игрок тянет линию стены.

## API уровней

### `stretch` (25 funcs) — сам объект brush'а

**Геометрия и направление:**
- `GetStretchCoord(...)` — координаты brush'а
- `GetStretchGameObject` — связанный GameObject (визуальный preview)
- `GetStretchBrushDirection` — направление
- `GetStretchBrushAngleByDir(...)` — конвертация направление → угол
- `GetStretchBrushDirByAngle(...)` — обратная

**Lock / restrictions:**
- `Get/SetStretchBrushLocked(bool)` — заблокировать перемещение
- `SetStretchBrushLockedStart` (67 байт, 2 callees)
- `SetStretchBrushLockedEnd`
- `SetStretchBrushLockedOffset`
- `SetStretchBrushLockedOffsetDir`

**Fade-in/out** — анимация появления/исчезания brush'а:
- `Get/SetStretchBrushFadeIn(bool)`
- `Get/SetStretchBrushFadeInTime(...)` — длительность fade-in
- `Get/SetStretchBrushFadeTime(...)` — длительность fade-out

**Collision и приоритет:**
- `Get/SetStretchBrushCollisionPriority`
- `Get/SetStretchBrushTestPriorityOption`
- `Get/SetStretchBrushUseGrid(bool)`

**Grid value** — связь brush'а с конкретными группами:
- `GetStretchGridValueByGroupHandle(grhnd, ...)` (217 байт, 5 callees)
- `SetStretchGridValueByGroupHandle(grhnd, val, ...)` (207 байт)

### `player/stretch` (35 funcs) — управление на уровне игрока

**Brush groups** (один brush = одна группа):
- `AddPlayerStretchBrushGroupHandle(grhnd)` — добавить группу к brush'у
- `ClearPlayerStretchBrushGroups()` — очистить все
- `Get/SetPlayerStretchBrushGroupHandle / ByIndex` — доступ
- `GetPlayerStretchBrushGroupsCount`
- `GetPlayerStretchBrushRowsCount`, `SetPlayerStretchBrushRowsCount`

**Target / преобразование brush → команда:**
- `SetPlayerStretchBrushGroupTargetAngle(angle)` (96 байт)
- `SetPlayerStretchBrushGroupTargetPosition(x, y)` (76 байт)
- `Get*GroupTargetAngle/PositionX/Y` — текущая цель
- `ApplyPlayerStretchBrush()` (75 байт) — **применить** brush — отдать
  команду группам идти в target position

**Cols / Rows** (per-group):
- `Get/SetPlayerStretchBrushGroupCols(grhnd, n)` — колонки
- `Get/SetPlayerStretchBrushGroupRows(grhnd, n)` — строки

**Row priority** — приоритет строки (передняя строка приоритетнее):
- `SetPlayerStretchBrushRowPriority(grhnd, prio)`

**Restrictions** (ограничения brush'а):
- `Get/SetPlayerStretchBrushRestrictMode`
- `Get/SetPlayerStretchBrushRestrictLTPoint` (left-top boundary)
- `Get/SetPlayerStretchBrushRestrictRBPoint` (right-bottom boundary)

**Misc:**
- `Get/SetPlayerStretchBrushAdditiveMode(bool)` — добавлять к
  существующим brush'ам vs заменять
- `Get/SetPlayerStretchBrushCompleted(bool)` — завершено ли
- `Get/SetPlayerStretchBrushWallMode(bool)` — режим строительства стен
- `Get/SetPlayerStretchBrushUseOffset`

**Raytracing:**
- `PlayerStretchBrushRayTrace(...)` — рейкаст brush-курсора (для
  определения куда указывает мышь)

**Logic lines** — линии-связи внутри brush'а:
- `Get/SetPlayerStretchLogicLinesGO`
- `ProcessPlayerStretchBrushLogicLines` (200 байт, 6 callees) —
  обработка линий

## Архитектурные выводы

1. **Brush — это intent UI**: игрок выражает желание «отряд встанет
   вот так» через визуальный preview. Команда не отправляется до
   `ApplyPlayerStretchBrush`.

2. **Per-brush group settings** (cols/rows/priority) — игрок может
   тянуть, изменять форму, и потом отпускать. Это даёт классический
   RTS-UX «нарисуй формацию мышью».

3. **WallMode** объединяет formation и building в один UI-механизм.
   То же визуальное протягивание используется и для отрядов, и для
   стен/частоколов.

4. **Restrict mode** позволяет ограничить brush'ом конкретной зоной
   (например, только своя территория). Полезно для AI'я.

5. **AdditiveMode** даёт **multi-brush command**: игрок может удерживая
   Shift нарисовать несколько brush'ей подряд, и каждый получит свою
   команду.

6. **LogicLines** — это, видимо, **линии-связи между brush'ами**
   (или между brush'ом и target'ом), показанные на экране как
   визуальная подсказка где будут юниты после движения.

## Открытое

1. **`ProcessPlayerStretchBrushLogicLines`** (200 байт) — крупная
   функция; декомпилировать для понимания visual feedback'а.
2. **Layout `TStretchBrush`** — не разобран, много offsets.
3. **`GetStretchGridValueByGroupHandle / Set`** — 217 / 207 байт; что
   точно делает «grid value»? Вероятно — целевая позиция конкретного
   юнита внутри сетки brush'а.
4. **Связь с PathDataThread** — apply brush должен спавнить path-tasks
   для каждого юнита. Проверить в `ApplyPlayerStretchBrush`.

## Перекрёстные ссылки

- `findings/systems/group_squad.md` — Group ← в Group живут юниты; brush
  оперирует Group целиком.
- `findings/systems/pathfinding.md` — apply brush → submit pathfind tasks.
- `findings/systems/gui_event_dispatch.md` — `OnPressGUI / OnUnPressGUI` и
  selection events связаны с началом и завершением brush'а.
- Публичный `docs/recon/world/combat/formations.md` — поведенческое
  описание формаций.
