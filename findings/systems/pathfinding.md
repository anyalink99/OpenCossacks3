# Pathfinding subsystem

Статус: первый проход на основе `decompiled/path.c` (13 функций
управления тред-пулом) и нескольких `GameObjectMy*Path*` функций из
`decompiled/game/object/my.c`. Дата: 2026-05-18.

## Кратко

Pathfinding в Cossacks 3 — **асинхронный, на отдельном тред-пуле**.
Все скриптовые `PathDataThread*` функции (13 штук) — это **только
контроль приоритетов и lifecycle** тред-пула. Сам алгоритм поиска и
структуры данных живут глубже, не выставлены в DWS напрямую.

Pathfind-операции скрипта (`GameObjectMyCreatePath`,
`GameObjectMyAddPath`) **подают запрос в очередь** и возвращают
управление. Результат потом читается через тот же объект GameObject в
последующих тиках.

Это **классический producer-consumer asynchronous pattern** и
главный подозреваемый по необъяснённым рассинхронам — если main thread
читает данные пути до того, как тред их посчитал, поведение может
отличаться между клиентами в зависимости от их CPU/нагрузки.

## Архитектура

```
DMScriptRoot
  └─ +0x4c  главный суб-менеджер
       └─ +0x5c  ← самый горячий chain (358 usages, см. struct_layouts)
            └─ +4  PathDataThread pool object
```

Адрес тред-пула: `*(*(*(GetDMScriptRoot() + 0x4c) + 0x5c) + 4)`.

`+0x5c` в суб-менеджере — **самое часто используемое поле во всём
коде** (358 двухуровневых разыменований). Кроме pathfinding, через
него видимо проходят и другие worker-системы (требует проверки).

## API контроля тред-пула (13 функций)

Все одного шаблона: `iVar = GetDMScriptRoot(); FUN(*chain_to_pool,
val)`. Тонкая обёртка над методами пула.

### Lifecycle

| Функция | Что |
|---|---|
| `PathDataThreadResume()` | Возобновить работу всех тредов |
| `PathDataThreadSuspend()` | Поставить на паузу все треды |
| `PathDataThreadSuspended(): Boolean` | Проверить, на паузе ли пул |
| `PathDataThreadTerminate()` | Полная остановка тредов |
| `PathDataThreadSafeClean()` | Дождаться завершения текущих задач, очистить очередь |
| `PathDataThreadCount(): Integer` | Текущее число активных тредов |

### Приоритеты

| Функция | Параметр | Что |
|---|---|---|
| `PathDataThreadStaticPriority(val: Integer)` | int | Базовый приоритет тредов |
| `PathDataThreadDynamicPriority(val: Boolean)` | bool | Включить/выключить динамическое подстраивание приоритета по нагрузке |
| `PathDataThreadDeltaPriority(val: Integer)` | int | Шаг изменения приоритета при динамическом режиме |
| `PathDataThreadMinPriority(val: Integer)` | int | Минимальный приоритет (нижняя граница) |
| `PathDataThreadMaxPriority(val: Integer)` | int | Максимальный приоритет |
| `PathDataThreadSleepLength(val: Integer)` | int | Длительность сна треда, когда очередь пустая (мс) |
| `PathDataThreadSleepStep(val: Integer)` | int | Шаг увеличения времени сна при долгом простое |

Через эти rangefinder'ы скрипты могут балансировать нагрузку pathfind'а
против остального gameplay'а. По умолчанию, видимо, используется
**динамический приоритет** — пул автоматически снижает приоритет при
малом потоке запросов и поднимает при flood'е (типично для server
applications).

## Pathfind-операции уровня скрипта

Через `GameObjectMy*Path*` (в `decompiled/game/object/my.c`):

- `GameObjectMyCreatePath(startx, starty, startz, endx, endy, endz)` — создать новый путь от точки до точки. **451 байт body**, 9 callees — большая функция.
- `GameObjectMyAddPath(endx, endy, endz)` — добавить waypoint к текущему пути. 451 байт body, 12 callees.
- `GameObjectMySetupRotatingToDirection / ToTarget` — поворот по направлению (386 байт каждая).

Все эти функции работают через **current GameObject context** —
читают/пишут поля «текущего» юнита, не принимают handle. Контекст
получается через:

- `FUN_00705d38(root)` — получить указатель на «текущий» GameObject
  (контекст, в котором сейчас исполняется DMScript)
- `FUN_00705d48(root)` — проверить, что контекст валидный (returns bool)

Это объясняет именование `My*` — это методы, которые работают
**только** внутри tick-loop'а или event-handler'а конкретного юнита,
где контекст уже установлен снаружи.

## Layout pathfind-структур в GameObject

Из `GameObjectMyAddPath` видны такие смещения (от current GameObject pointer):

```c
iVar2 = FUN_00705d38();       // current GO ptr
*(int *)(iVar2 + 0xa8)        // некий контекст для path operations
*(int *)(iVar2 + 0xd0)        // PathData wrapper struct
  *(int *)(... + 0xd0) + 0xc  // PathData internal struct
    + 4                       // first path-related pointer
```

То есть в `TGameObject` есть как минимум два path-related поля:
- `+0xa8` — input для path-operations (хелпер?)
- `+0xd0` — собственно `PathData` структура, через которую путь хранится

Точная семантика требует декомпиляции `FUN_0078e2d4` (вероятно — получить
worker thread из пула) и `FUN_007d9374` (вероятно — submit path-task в
пул).

## Главное для расследования рассинхронов

1. **Race condition между main thread и path threads:** если main thread
   (читает результат пути) обгоняет path thread (записывает результат),
   то порядок операций зависит от планировщика ОС. На двух машинах
   с разным CPU это даст разные timings → разные state'ы → desync.

2. **`PathDataThreadSafeClean()`** — звучит как «дождаться завершения и
   очистить». Если эта функция используется как barrier перед чтением
   результата, то race условий нет. Если же скрипты читают результат
   **без** barrier'а — race реален.

3. **Динамический приоритет** добавляет недетерминизм поверх:
   приоритет треда зависит от нагрузки, которая зависит от
   количества активных запросов в данный момент. Если скрипты
   выставляют `PathDataThreadDynamicPriority(true)` для одного
   режима и `(false)` для другого — два клиента могут получать
   разные path-results, потому что приоритет тредов разный.

4. **`Random*` вызовы внутри path-thread'ов** — потенциальный
   убийца детерминизма. Если pathfinding использует `Random()` для
   выбора между equally-cost маршрутами (типичный pattern), и при
   этом мутирует `System.RandSeed` из произвольного потока — это
   моментально расходит seed'ы между клиентами. Нужно проверить
   декомпиляцию `FUN_007d9374` и соседних на наличие `_System_Random` /
   `RandomExt` вызовов.

## Открытое

1. **Декомпилировать `FUN_007d9374`** (path submit) и его соседей —
   ищем `Random*` вызовы и точку synchronisation с main thread.
2. **Декомпилировать `FUN_00705d38` / `FUN_00705d48`** (current-GO
   context getters) — понять как контекст устанавливается перед
   tick-исполнением SM.
3. **Найти `PathDataThread*Run` или `PathDataThread*Process`** — функцию,
   которая собственно выполняется в каждом треде. Это сердце
   pathfind-алгоритма.

## Второй уровень — `TTopology` (zone-граф)

**Открытие 2026-05-18:** в C3 pathfinding **двухуровневый**. PathDataThread —
это исполнительный пул async-A*, но **граф** для поиска строится
отдельной системой `TTopology` (~68 DWS-функций в `decompiled/topology.c`).

### Архитектура

```
DMScriptRoot
  └─ +0x4c
       └─ +0x5c
            └─ +4 (PathDataThread pool)
                 └─ +0x60 (TTopology)
                       ├─ +0x04  width  (in zones)
                       ├─ +0x08  height (in zones)
                       ├─ +0x0c  zone_size_tiles
                       ├─ +0x14  TWorldGrid* (на нём cmp_mode/cmp_val)
                       ├─ +0x38  dynamic obstacles list
                       ├─ +0x4c  zones (TList of TZone)
                       └─ +0x50  bypass map (2D, low-level walkability)
```

Зоны строятся на регулярной grid'е (`zone_size_tiles` на сторону), потом
flood-fill'ом расширяются на все связные walkable-тайлы. Каждая зона
получает соседей, веса, connections. Поверх — bypass map: 2D-массив
ячеек, где для каждого тайла хранится `(zone_index, path_index)`.

### Сборка топологии (`_Topology_Build`, FUN_007dcbc0)

Полная пересборка, 7 фаз:

| Фаза | Функция | Что делает |
|---|---|---|
| 1 | `_Topology_ClassifyTilesIntoZones` | Разместить зоны + flood-fill в свободные тайлы |
| 2 | `_Topology_BuildZoneGraph` | Соседи зон по тайлам границы |
| 3 | `_Topology_ComputeConnections` | Connection-records (пути между соседними зонами) |
| 4 | `_Topology_ComputeZoneWeights` | Вес зоны для A* |
| 5 | `_Topology_FinalizeZones(full=1)` | Валидация |
| 6 | `_Topology_ComputeBypassMap` | Low-level bypass map |
| 7 | `_Topology_PostBuildFinalize` | Финализация |

Дорогая операция. На карте 256×256 тайлов с зоной 16×16 — это 256
зон + flood-fill всего поля.

### Инкрементальное обновление (`_Topology_UpdateRect`, FUN_007de2c0)

`TopologyUpdate(minx, miny, maxx, maxy)` вызывает её. Алгоритм:

1. Найти все зоны, чьи тайлы пересекают bbox; пометить их «грязными» (`zone.+0x31 = 1`).
2. Для всех cell'ов в bbox: если их зона грязная — удалить запись (zone-idx → -1, path-idx → -1).
3. Перезапустить фазы 1-3 (re-classify, re-graph, re-connections) **только для грязного bbox** — расширенного до соседей грязных зон.
4. Перерасчитать веса (фаза 4), инкрементальная валидация (`_Topology_FinalizeZones(full=0)`).
5. Перерасчитать bypass map только в bbox.

**Ключевое для багов:** обновление **не выходит за пределы bbox**, который дал caller. Если скрипт строит частокол и вызывает `TopologyUpdate` для bbox самой постройки — соседние зоны не пересчитываются, **зональные connections через эту постройку остаются**. Path-engine верит, что зоны соединены, а физически — нет.

## Walkability predicate — `_World_IsCellWalkable` (FUN_0084a7d8)

Параметрический; **параметры не передаются per-call**, а лежат на query-структуре (TWorldGrid):

| Поле | Что |
|---|---|
| `world.+0x14` | `cmp_val` (число для сравнения с `tile_class`) |
| `world.+0x28` | `cmp_mode` (1 байт): `0/1` = всегда walkable; `2` = blocked если `tile_class <= cmp_val`; `3` = `<`; `4` = `!=`; `5` = `>`; `6` = `>=`; `7` = `=` |

Для каждого тайла:

1. Если `cell.+0x1c == 1` (tile_class `1`) → walkable (земля без модификаторов).
2. Иначе по `cmp_mode` проверить tile_class против `cmp_val`. Если выходит «blocked» — return 0.
3. Иначе пройти список occupier'ов (`cell.+0x8`, длина `cell.+0xc`). Для каждого, кроме самого query-объекта, проверить тем же режимом — если occupier «выше класса» (или что задаёт mode) — блокирует.
4. Иначе → walkable.

**Где «вода»:** вода — это просто `tile_class` ≠ 1. Допустим `tile_class = 5` для мелководья, `6` для глубокой воды.

| Юнит | Желаемый запрос | cmp_mode | cmp_val |
|---|---|---|---|
| Пехота | блокировать всё ≥ 5 | 6 (`val ≤ cls` блок) | 5 |
| Корабль | блокировать всё ≤ 4 | 3 (`cls < val` блок) | 5 |
| Крестьянин (умеет в мелководье) | блокировать только 6 | 4 (`cls != val` ... здесь не подходит) | ... |

То есть **walkability — это функция класса юнита, выраженная в (mode, val) на world-объекте**. Если кто-то поставил «walkable for any» (mode=0) и не сбросил перед другим запросом — pathfinder бодро ходит ВЕЗДЕ, включая воду.

## Почему юниты заходят в воду

Совместная вина трёх механизмов:

### Причина А: stale topology graph

Stale connection через свежепостроенную стену → A* возвращает путь через стену → исполнитель пути упирается → fallback на `TopologyGetPathAroundCollision` → 3×3 окрестность → если все «дрy» соседи заняты (плотная стройка), единственный «free» сосед — water-тайл.

Это **не «глюк»**, это **точное следствие архитектуры**: топология обновляется ленивым bbox-запросом, инициируемым скриптом. Если скрипт даёт слишком маленький bbox или забыл вызвать — граф врёт.

### Причина B: параметрическая walkability с глобальным state

`TWorldGrid.+0x28` (cmp_mode) и `+0x14` (cmp_val) — **общие** на весь топологический pathfind. Между вызовами разных юнитов (пехота → крестьянин → корабль) их **обязательно сбрасывает кто-то** перед запросом. Если для конкретного класса cmp_mode не сменился или сменился слишком поздно — predicate возвращает walkability с фильтром предыдущего юнита.

### Причина C: 3×3 fallback в `_Topology_FindPathAroundCollision`

```c
for di in [-1, 0, 1]:
  for dj in [-1, 0, 1]:
    if (di, dj) != (0, 0):
      if (_World_IsCellWalkable(world, x+di, y+dj) == 0):  // walkable
        if (cell not occupied by another unit):
          good_neighbor = (x+di, y+dj)
```

Берётся **последний** найденный «walkable + free». При плохом фильтре и плотной коллизии это легко может быть water-сосед, потому что на него «выйти можно» (predicate сказал walkable), а юнитов там нет (кто пойдёт в воду стоять).

### Совокупно

В нормальной игре: A* → straight path → walkable → норм. В плохой игре: дюжина крестьян + 5 палисад + 3 башни в узком проходе → stale graph → A* возвращает невалидный путь → fallback к `FindPathAroundCollision` → 3×3 поиск + неаккуратный walkability → water.

**Это объясняет «70% случаев их только удалять»**: юнит, попавший в water-тайл, для дальнейшего pathfind'а **сидит в этом тайле как «свободный начальный»**. Любой новый запрос «выйти отсюда» снова прогоняет 3×3 fallback, и так далее. Скрипт не имеет встроенного «escape from water» поведения — это task игрока.

## Как починить (если бы был исходник)

1. **Передавать (cmp_mode, cmp_val) явно** в `_World_IsCellWalkable` — убрать глобальный state.
2. **`_Topology_FindPathAroundCollision`** должна различать «walkable for moving» и «walkable for stop» — water может быть в первом, но не во втором.
3. **`TopologyUpdate`** при постройке расширять bbox автоматически до соседних зон.
4. **«Escape from water»** как явный fallback-state в FSM юнита, аналог current «unstuck».

## Перекрёстные ссылки

- `findings/systems/rng_implementation.md` §8 — pathfinding указан как открытый
  follow-up по рассинхронам.
- `findings/meta/struct_layouts.md` — `+0x4c → +0x5c` это #1 chain.
- `findings/systems/state_machine.md` — SM вызывается с current-GO контекстом
  из tick-loop'а, тот же контекст используется в `GameObjectMy*Path*`.
- Публичный `internals/engine/server_sync_architecture.md` —
  server-authoritative модель (потенциально pathfind на хосте
  определяет path, клиенты получают результат через sync).
