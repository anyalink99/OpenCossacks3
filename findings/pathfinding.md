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

## Перекрёстные ссылки

- `findings/rng_implementation.md` §8 — pathfinding указан как открытый
  follow-up по рассинхронам.
- `findings/struct_layouts.md` — `+0x4c → +0x5c` это #1 chain.
- `findings/state_machine.md` — SM вызывается с current-GO контекстом
  из tick-loop'а, тот же контекст используется в `GameObjectMy*Path*`.
- Публичный `internals/engine/server_sync_architecture.md` —
  server-authoritative модель (потенциально pathfind на хосте
  определяет path, клиенты получают результат через sync).
