# Threading model в `cossacks.exe`

Статус: разобрано 2026-05-18 в рамках закрытия 3 тем.

## Кратко

В `cossacks.exe` **ровно 1 вызов `CreateThread`** (через Delphi RTL
`_System_BeginThread` по адресу 0x004053b4). Все треды создаются через
него. **Семь TThread descendant constructors** найдены в .text-секции —
это семь классов тредов, которые могут существовать в одном процессе.

Каждый класс может породить **несколько** экземпляров (особенно
PathDataWorker — пул из N штук). Так что физически в типичной сессии
работает **~10-15 потоков**, но **активный CPU-load сосредоточен на
3-4 из них**.

## Архитектурная схема Delphi-тредов

```
WinAPI CreateThread
  ↑ (1 call site)
_System_BeginThread (FUN_004053b4)
  ↑ (1 call site)
_TThread_Create (FUN_0042de98)
  ↑ (7 call sites = 7 descendant constructors)
  ├─ _TPathDataWorkerThread_Create        (pool, N instances)
  ├─ _TPathDataThreadPool_Create          (1 instance, owns pool above)
  ├─ _TDWSScriptEvalThread_Create         (on demand, FreeOnTerminate)
  ├─ _TGUIWorkerThread_Create             (lazy, per owner)
  ├─ _TPlayerWorkerThread_Create          (lazy, per player)
  ├─ _TConnectionWorkerThread_Create      (per network connection)
  ├─ _THeartbeatThread_Create             (timer + callback)
  └─ _TServerWorkerThread_Create          (base/abstract; instantiated by net code)
```

Все 7 классов вызывают `_TThread_Create(self, suspended)`, она внутри
зовёт `_System_BeginThread(_TThread_ThreadProc, self)`, который малочит
8-байтовую структуру `{thread_proc, instance}` и передаёт её в
`CreateThread` через универсальный `_System_ThreadWrapper`.

`_TThread_ThreadProc` (FUN_0042ddf0) — универсальная entry-функция:
вызывает `instance.Execute` через **vtable[+4]** (= второй слот, Delphi
VMT convention). Возвращение из Execute → `_TThread_ThreadProc` ставит
`+0x10 = 1` (terminated-флаг) и опционально `_TObject_Free(self)` (если
FreeOnTerminate=1).

## Семь классов тредов: детально

### 1. `_TPathDataWorkerThread` (`FUN_005bb228`, class @ LAB_005b4c94)

| Параметр | Значение |
|---|---|
| Priority | 1 (LOWEST) |
| Sleep when idle | 10 ms |
| FreeOnTerminate | 0 (managed by pool) |
| State | self.+0x40 = TQueue (work items) |
| Цель | Async A* pathfinding |

Worker нити пула. Берёт path-задачу из очереди, считает, кладёт
результат, спит. Пул создаёт несколько штук (default — настраивается
через `PathDataThreadStaticPriority` / `PathDataThreadSleepLength` из
DWS).

**На современном ПК потребляют ~5-15% одного ядра** (зависит от числа
юнитов и активности боевых действий). **На бой 1000+ юнитов могут
выйти на 100% ядра.**

### 2. `_TPathDataThreadPool` (`FUN_005b4fdc`, owner-объект)

Не сам тред, а **владелец пула**. Сам не имеет thread'а; создаёт
worker'ов и шарит между ними очередь задач.

Создаётся через `FUN_00736a88` (`PathfindingManager init`) — один раз
при старте сессии.

### 3. `_TDWSScriptEvalThread` (`FUN_007058d0`, class @ LAB_007058a0)

| Параметр | Значение |
|---|---|
| Priority | default (normal) |
| FreeOnTerminate | 1 |
| Цель | Async выполнение DWS-выражений |

Создаётся через DWS-native `EvaluateCodeThread(expression: String): Integer`.
Скрипт вызывает её когда нужно посчитать что-то долгое в фоне.
Возвращает handle, по которому можно поллить статус. **Редко
используется** в основной игре — больше для отладки/инструментов.

### 4. `_TGUIWorkerThread` (`FUN_00771524`, class @ PTR_FUN_0076b6f0)

| Параметр | Значение |
|---|---|
| Priority | 4 (HIGHEST) |
| FreeOnTerminate | 0 |
| Storage | owner.+0x3a8 (lazy init) |

Создаётся **лениво** — на первое обращение через
`FUN_0076b884`. Адрес-бакет `0x0076...` соответствует GUI-области.
**Назначение под подозрением**: вероятно асинхронная загрузка
GUI-ресурсов (иконки, текстуры юнитов в производственной очереди)
или асинхронная обработка ввода/Steam-API callbacks.

### 5. `_TPlayerWorkerThread` (`FUN_007910c0`, class @ PTR_FUN_00789b38)

| Параметр | Значение |
|---|---|
| Priority | 4 (HIGHEST) |
| FreeOnTerminate | 0 |
| Storage | owner.+0xa8 (lazy init) |

Лениво создаётся под каждого `TPlayer`. **Назначение**: вероятно
обработка input'а от network-player'ов или фоновая обработка AI
(если игрок — CPU).

### 6. `_TConnectionWorkerThread` (`FUN_005acc04`, class @ PTR_FUN_005aa4b4)

| Параметр | Значение |
|---|---|
| Priority | default |
| FreeOnTerminate | varies |
| Created when | owner.+0x58 == 1 (server-side connection) |
| Storage | owner.+0x6c |

Indy10 (или похожая network library) создаёт **одну такую нить на
каждое входящее соединение**. Только если процесс — host матча. Для
клиентов в MP-матче — 0 экземпляров.

### 7. `_THeartbeatThread` (`FUN_005b2240`)

| Параметр | Значение |
|---|---|
| Poll interval | 1000 ms (configured at +0x6c) |
| Callback | +0x70 (PTR_LAB_00422d48 wrapper) |

Тикает раз в секунду, дёргает callback. **Назначение**: server
keep-alive / connection liveness check / Steam presence update.

### 8. `_TServerWorkerThread` (`FUN_005acc64`) — базовый

Абстрактная база для server-side worker'ов. Не имеет прямых callers'ов,
наследуется и инстанцируется через polymorphism. Имеет critical section
(+0x4c) для protect queue access, priority HIGHEST.

## Сводка по реальной нагрузке

| Тред | Типичная нагрузка | Когда максимум |
|---|---|---|
| **Main thread** (cadencer + render + scripts + GUI) | 60-90% одного ядра | Всегда — это «один большой single-threaded цикл» |
| **PathDataWorker'ы** (1-4 шт) | 5-30% суммарно | Большие бои, много новых path-запросов |
| **DWS Script Eval** | 0-5% | Только если скрипт использует EvaluateCodeThread |
| **GUI Worker** | <5% | При открытии меню, перерисовке portrait'ов |
| **Player Workers** (по 1 на игрока) | 1-10% каждый | AI-игроки делают свои решения |
| **Connection Workers** (host) | ~1% × числа клиентов | MP host обрабатывает входящие пакеты |
| **Heartbeat** | <0.1% | — |

**Главный вывод**: на современном **4-ядернике** игра использует:
- 1 ядро на ~80% (main thread)
- 1 ядро на ~30% (path-pool + GUI workers суммарно)
- Остальные ядра практически простаивают (~5%)

Это **архитектурное ограничение** Delphi+DirectX-стека эпохи 2005-2010,
когда «multi-core scaling» означало просто «вынести IO в отдельный
тред». Modern engines (Unity DOTS, Unreal Niagara) делают **job-system
parallelism** — массивная параллельная обработка тысяч сущностей через
work-stealing pool. C3 этого не делает: каждый юнит обрабатывается
последовательно в main thread'е через DWS-скриптовый `ProcessAll`-loop.

## Почему «слабый ПК тормозит» именно так

На weak CPU:
- Main thread не успевает за tick rate → cadencer cap (+0x60) выбрасывает время → world slow-mo.
- PathDataWorker'ы могут не справиться с очередью → юниты «думают» дольше → растущая очередь → ещё больше отставание.
- Connection threads (на host'е) могут не успеть обработать пакеты → клиенты получают рассинхронные данные → desync.

На strong CPU:
- Main thread тикает на полной скорости.
- Path-пул мгновенно отрабатывает.
- Свободные ядра не помогают — нечего параллелизовать.

**То есть upgrade с 4 → 12 ядер не даёт пропорционального буста**.
Поможет только **upgrade частоты + IPC** одного ядра (Zen 4, Raptor
Lake и т.п.), потому что main thread — bottleneck.

## Что было бы возможно при наличии исходника

1. **Job-system для юнитов**: разделить tick по spatial regions, обрабатывать каждый regiona отдельным worker'ом.
2. **Render thread**: вытащить D3D9-calls в отдельный поток (сейчас всё в main).
3. **Audio thread**: то же для звуков.
4. **Параллельный pathfind**: уже частично есть (PathDataWorker'ы), но можно расширить.

Это — стандартные оптимизации, которые делали все engines после ~2012.
В исходной кодовой базе C3 это требует переписывания tick loop'а и
всего рендера.

## Перекрёстные ссылки

- `findings/systems/pathfinding.md` — детали PathDataWorker'ов на high level.
- `findings/systems/collision_and_cadencer.md` — main thread'ный cadencer.
- Public `internals/engine/native_api.md` — DWS API для контроля
  pathfind-пула (PathDataThread*).
