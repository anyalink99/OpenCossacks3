# Global state map — DMScriptRoot chain + DAT-globals registry

Один документ-навигатор по всему глобальному состоянию `cossacks.exe`.
Каждая будущая тематическая раскопка должна начинаться с этой страницы —
здесь собраны offsets из всех findings'ов и DAT-глобалов, на которые мы
натыкались.

> **Зачем это нужно.** Раньше offset'ы вроде `+0x4c → +0x6c → +0x118`
> были разбросаны по 8 разным findings'ам (record_sync, pathfinding,
> collision_and_cadencer, rng, ...). Теперь — одна таблица, одна
> точка входа.

## 1. `DMScriptRoot` — корень всех цепочек

Singleton TdwsUnit (DWScript component) с pascal-именем `'DMScript'`.
Возвращается `GetDMScriptRoot` (`0x705944`). Хранится в `DAT_00905134`.

> **Что лежит до +0x4c.** Диапазон `+0x0..+0x4b` — это **framework-поля
> TdwsUnit + ancestor'ы** (TComponent → TPersistent → TObject). По
> исходникам DWScript master (`Source/dwsComp.pas`, class `TdwsUnit =
> class(TdwsAbstractStaticUnit)`, ~стр. 1267): 18 private-полей
> (FArrays, FClasses, FConstants, FEnumerations, FSets, FForwards,
> FFunctions, FDelegates, FInstances, FRecords, FInterfaces,
> FSynonyms, FVariables, FOperators, FTable, FOnAfterInitUnitTable,
> FParseName, FDependencies) + TComponent base. Точные byte-offset'ы
> зависят от версии DWS, скомпилированной в `cossacks.exe`, и для
> gameplay-анализа не нужны — GSC не читает эти поля напрямую, **весь
> кастомный код у них с `+0x4c`**.

| Offset | Тип | Что | Где разобрано |
|---:|---|---|---|
| `+0x4c` | `TGameSubManager*` | **Главный submanager** (см. §2). Используется в **2446** местах. | везде |
| `+0x50` | `void*` | Текущий exec_context (его +0x10 = current target) | `IsCurrentExecutionTargetGameObject`, `GetCurrentExecutionTarget` |
| `+0xe8` | `void*` | **Вторичный submanager** (см. §3). 70+ usages | `GetVisualEffectManager` и др |
| `+0x10` | ? | ~111 usages, не разобран | — |
| `+0x74` | ? | ~111 usages, не разобран | — |
| `+0x54` | ? | ~48 usages | — |
| `+0x118` | ? | ~48 usages | — |
| `+0x20` | ? | ~31 usages | — |
| `+0x1c` | ? | ~29 usages | — |

Всего в use: **180+ различных offsets**, длинный хвост. Типизируем
точечно, не пытаемся обернуть всю структуру.

## 2. `TGameSubManager` — главный submanager (= `*(root+0x4c)`)

Самый горячий объект в exe — практически весь gameplay-код доступается
через него.

| Offset | Тип | Что | Где разобрано |
|---:|---|---|---|
| `+0x50` | ? | 233 usages, не разобран | — |
| `+0x58` | `TUIRootSubmanager*` | Корень UI-цепочки. `+0x58.+0x34 = UIRootManager`, `+0x58.+0x34.+0xb0 = SoundManager`, `+0x58.+0x34.+0xcc = GUI root` | `GetUIRootManager`, `GetSoundManager`, `GetGUIRoot` |
| `+0x5c` | `void*` | **Самое горячее поле**: 358 двух-уровневых usages. Контейнер, держащий PathDataThread pool + Topology | `../systems/pathfinding.md` |
| `+0x5c → +4` | `TPathDataThreadPool*` | Пул async path-worker'ов | `../systems/threading_model.md` §1 |
| `+0x5c → +4 → +0x60` | `TTopology*` | Zone-graph + bypass map для pathfind'а | `../systems/pathfinding.md` §«Второй уровень» |
| `+0x60` | `TPlayersCollection*` | Список TPlayer'ов | `GetPlayersCollection` |
| `+0x68` | ? | 106 usages, не разобран | — |
| `+0x6c` | `TRecordManager*` | Sync + replay write/read. **`+0x6c.+0x118` = write stream**, **`+0x6c.+0x128` = read stream** | `../systems/record_sync.md` |
| `+0x70` | `TCadencer*` | Per-frame tick controller. `+0xc0` = current dt | `../systems/collision_and_cadencer.md` |
| `+0x1a8` | `TMapGenState*` | Seed map-генератора (`+0x18/+0x1c` = lo/hi половины 64-bit seed'а) | `../systems/rng_implementation.md` §4 |
| `+0x1b0` | `TGlobalMapGenState*` | Глобальный map-gen (`+0x108/+0x10c` = seed) | `../systems/rng_implementation.md` §4 |

**`MapRequest` block** — inline-поля submanager'а `+0xea..+0x150` (29
полей: filename'ы, w/h, seed, season/water indices, GUI/script file
references). Заполняется `SetMapNeeded`/`GenerateMapNeeded`/`LoadMapNeeded`,
читается `_DoGenerate`-пайплайном. Полный layout — `struct_layouts.md`
§12.

## 3. `TVisualEffectSubmanager` — вторичный submanager (= `*(root+0xe8)`)

| Offset | Тип | Что | Где разобрано |
|---:|---|---|---|
| `+0xb4` | `TVisualEffectManager*` | Облака, частицы, визуал | `GetVisualEffectManager`, `MakeRandomClouds` |
| `+0xa4` | ? | замечен в chain'ах | — |
| `+0xf8` | ? | замечен в chain'ах | — |

Меньше разобран чем главный submanager. Раскопка ждёт своего часа.

## 4. `DAT_xxxxxxxx` — именованные глобалы

| Адрес | Что | Тип | Источник |
|---|---|---|---|
| `DAT_00905134` | DMScriptRoot singleton (lazy-init через `_TObject_Construct`) | `DMScriptRoot*` | `GetDMScriptRoot` body |
| `DAT_008f2008` | Delphi `System.RandSeed` (32-bit) | `int32` | `_System_Random` мутирует это |
| `DAT_009048d4` | RandomKey64 low half (управляется `SetRandomKey`) | `int32` | `RandomExt`, `GetRandomKey` |
| `DAT_009048d8` | RandomKey64 high half | `int32` | `SetRandomExtKey64` |
| `DAT_008fd04d` | Delphi `IsMultiThread` (=1 после первого `BeginThread`) | `bool` | `_System_BeginThread` |
| `DAT_00902e70` | Global behaviour-class registry | `?` | `BehaviourClassByName` |
| `DAT_00902ef8` | Cadencer-related (некий callback list?) | `?` | `_TCadencer_Progress` body |

**Не разобрано:** ~95% всех `DAT_xxx` — это в основном RTL state +
DirectX/audio дескрипторы + Delphi RTTI-таблицы. Топ-50 по references
будут точечно именованы в следующих проходах.

## 5. VMT-адреса опознанных классов

| Класс | VMT адрес | Где найден |
|---|---|---|
| `TGameObject` | `PTR_FUN_007c31ac` | `ValidateGameObjectHandle` |
| `TStateMachine` | `DAT_008624a8` | `ValidateStateMachineHandle` |
| `TPlayer` | `DAT_007899cc` | `ValidatePlayerHandle` |
| `TAIRegion` | `DAT_006af004` | `ValidateAIRegionHandle` |
| `TBehaviour` | `PTR_FUN_004c66f8` | `_ResolveBehaviourHandle` |

Слоты VMT'ов — отдельный документ `vtables.md`.

## 6. Сводный chain-cheatsheet

Что встречается в декомпиляциях чаще всего:

```text
GetDMScriptRoot()
  ├─ +0x4c (submanager — горячее всех)
  │    ├─ +0x5c → +4 (PathPool) → +0x60 (Topology)
  │    ├─ +0x60 (Players)
  │    ├─ +0x6c (RecordMgr)
  │    │    ├─ +0x118 (write stream)
  │    │    └─ +0x128 (read stream)
  │    ├─ +0x70 (Cadencer → +0xc0 dt)
  │    ├─ +0x58 → +0x34 (UIRoot)
  │    │    ├─ +0xb0 (Sound)
  │    │    └─ +0xcc (GUI)
  │    ├─ +0x1a8 (MapGenState → +0x18/+0x1c seed)
  │    ├─ +0x1b0 (GlobalMapGenState → +0x108/+0x10c seed)
  │    └─ +0xea..+0x150 (inline: MapRequest 29 полей)
  ├─ +0x50 (exec_context → +0x10 current target)
  └─ +0xe8 (submanager2 → +0xb4 visual effects)
```

## 7. Открытые follow-up'ы

1. **`submanager.+0x50`** (233 usages) — что это? Самое распространённое
   неизвестное поле в submanager'е.
2. **`submanager.+0x68`** (106 usages) — аналогично.
3. **`root.+0x10` и `root.+0x74`** (по 111 usages каждое) — следующие
   крупные DMScriptRoot-поля.
4. **DAT-globals топ-50 по references** — нужен новый
   `tooling/ExportGlobalRefs.py`, потом точечная именование.
5. **`submanager2` (root.+0xe8) chain** — разобрано меньше 10%.

## 8. Перекрёстные ссылки

- `findings/meta/struct_layouts.md` — детальные layout'ы конкретных структур (TGameObject, TPlayer, TStateMachine, TGroup, …)
- `findings/meta/vtables.md` — слоты VMT для тех же классов
- `findings/systems/rng_implementation.md` §4 — MapGenState + GlobalMapGenState
- `findings/systems/pathfinding.md` — Topology subsystem
- `findings/systems/collision_and_cadencer.md` — TCadencer
- `findings/systems/record_sync.md` — RecordManager + streams
- `findings/systems/threading_model.md` — TThread descendants
- `findings/meta/engine_overview.md` — общая карта подсистем
