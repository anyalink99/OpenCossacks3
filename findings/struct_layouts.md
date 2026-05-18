# Layout ключевых структур в `cossacks.exe`

Статус: первый проход на основании grep'а по `decompiled/`. Не финальная
карта — собирается по мере того, как мы понимаем семантику полей.

> **Подход.** В Cossacks большинство глобального state'а живёт за
> цепочками разыменований от singleton'а `GetDMScriptRoot()`. Каждый
> offset в этих цепочках — поле структуры, которое мы либо понимаем
> (по семантике вызывающего кода), либо нет.

> **Что мы НЕ делаем здесь.** Не типизируем все 180+ полей `DMScriptRoot`
> в Ghidra. Это привело бы к именованию вроде `field_0x10`,
> `field_0x14` — переименование без смысла. Типизируем точечно — только
> когда понимаем семантику, и только для тех полей, которые регулярно
> встречаются и важны для расследования.

## 1. `DMScriptRoot` (= singleton TdwsUnit «DMScript»)

Возвращается из `GetDMScriptRoot()` (адрес `0x705944`). Lazy-init через
фабрику `FUN_005192f8(class_ref, 1, 'DMScript', 0)`. Хранится в
`DAT_00905134`.

Размер struct'а — не меньше 800 байт (видны offsets вплоть до `+0x300+`).
Большинство полей — pointer'ы на другие суб-менеджеры.

### Топ-10 горячих прямых offsets (по числу usages в decompiled/)

| Offset | Usages | Гипотеза о назначении |
|---:|---:|---|
| `+0x4c` | **2446** | **Главный суб-менеджер** (содержит указатели на большинство подсистем — карта, игроки, AI). Самый часто-используемый pointer в коде |
| `+0x74` | 111 | Неизвестно, второй горячий pointer |
| `+0x10` | 111 | Неизвестно |
| `+0xe8` | 70 | Второй крупный суб-менеджер (отдельная ветка) |
| `+0x50` | 68 | Неизвестно |
| `+0xc` | 63 | Неизвестно |
| `+0x54` | 48 | Неизвестно |
| `+0x118` | 48 | Неизвестно |
| `+0x20` | 31 | Неизвестно |
| `+0x1c` | 29 | Неизвестно |

Всего: **180 различных offsets** в use, длинный хвост.

### Известные 2-уровневые chain'ы через `+0x4c`

Это поля **главного суб-менеджера** (`*(root + 0x4c)`):

| Chain | Usages | Что (если знаем) |
|---|---:|---|
| `+0x4c → +0x5c` | **358** | Самое горячее поле суб-менеджера; неизвестно (вероятно центральный list/manager) |
| `+0x4c → +0x50` | 233 | Неизвестно |
| `+0x4c → +0x6c` | 144 | Неизвестно |
| `+0x4c → +0x68` | 106 | Неизвестно |
| `+0x4c → +0x60` | 13 | Players collection (через `GetPlayersCollection`) |
| `+0x4c → +0x1a8` | 5 | **MapGenState** (читает/пишет seed map-генератора) |
| `+0x4c → +0x1b0` | 4 | **GlobalMapGenState** (читает/пишет seed global map-gen) |

## 2. `MapGenState` (struct, типизирован)

Лежит по адресу `*(*(GetDMScriptRoot() + 0x4c) + 0x1a8)`. Управляется
`SetMapGeneratorRandomKey` и `GetMapGeneratorRandomKey`.

### Поля

| Offset | Тип | Имя | Заметки |
|---:|---|---|---|
| `+0x18` | `int` | `seed_lo` | Младшая половина 64-битного seed'а map-генератора |
| `+0x1c` | `int` | `seed_hi` | Старшая половина |

Размер struct'а — не меньше 32 байт; остальные поля не исследованы.

Типизировано в Ghidra как `MapGenState`. Применяется к параметру цепочки
`*(*(root + 0x4c) + 0x1a8)` → `MapGenState*`, чтобы в декомпиляции вместо
`*(undefined4 *)(iVar2 + 0x18)` появилось `state->seed_lo`.

## 3. `GlobalMapGenState`

Лежит по `*(*(GetDMScriptRoot() + 0x4c) + 0x1b0)`. Управляется
`SetGlobalMapGeneratorRandomKey`.

### Поля

| Offset | Тип | Имя | Заметки |
|---:|---|---|---|
| `+0x108` | `int` | `seed_lo` | Младшая половина 64-битного seed'а |
| `+0x10c` | `int` | `seed_hi` | Старшая половина |

Поля сдвинуты на `+0x108` (а не `+0x18`, как у `MapGenState`) — это
**другая** структура, не альтернативное имя той же.

Не типизировано (мало usages: 4 для chain'а, два getter/setter'а). Можно
будет позже, если разберёмся для чего GlobalMapGen реально используется.

## 4. `TStateMachine`

Per-entity FSM объект. Резолвится через `ValidateStateMachineHandle(root, handle)`.

| Offset | Тип | Имя | Заметки |
|---:|---|---|---|
| `+0x08` | `void*` | `current_state` | Указатель на state record. Имя state'а — это `current_state.+0x08` (PChar) |
| `+0x10` | `int` | `taghandle` | Текущий контекст исполнения (handle вызывающего) |
| `+0x18` | `void*` | `variables` | Указатель на коллекцию переменных |
| `+0x24` | `int` | `current_state_index` | Используется для short-circuit в state-by-name lookup |

State record (которое лежит по `current_state`):
- `+0x08` — name (PChar)
- `+0x10` — обработчик/код

Размер struct'а — минимум 0x28; типизирован как 0x40 в Ghidra `/Cossacks/TStateMachine`.

## 5. `TList` — Delphi standard container

Стандартная Delphi `TList` из `classes.pas`. ~250+ usages в коде (через `_TList_GetItem`).

| Offset | Тип | Имя |
|---:|---|---|
| `+0x00` | `void*` | vtable |
| `+0x04` | `void**` | `items` (массив указателей) |
| `+0x08` | `int` | `count` |
| `+0x0c` | `int` | `capacity` |

Типизирован как `/Cossacks/TList` (0x10 байт).

## 6. `TGameObject` — partial

Базовый объект юнита/здания. Резолвится через `ValidateGameObjectHandle(root, handle)`.

| Offset | Тип | Имя | Источник |
|---:|---|---|---|
| `+0x44` | `TTransform*` | `transform` | Все `GetGameObjectPosition*ByHandle` (читают `transform.position_x/y/z`) |
| `+0x64` | byte | `visible_byte` | `GetGameObjectVisibleByHandle` |
| `+0xa8` | int | `player_handle` | `GetGameObjectPlayerHandleByHandle`, `GetGameObjectIndexByHandle` |
| `+0xac` | `void*` | `group_struct` | `GetGameObjectGrHandleByHandle` (через `_GroupStruct_GetHandle`) |
| `+0xc8` | `void*` | `sync_wrapper` | `_TGameObject_GetSyncContext` через цепочку `+0xc8.+0x28.+0x10` |
| `+0x150` | byte | `picked_byte` | `GetGameObjectPickedByHandle` |
| `+0x174` | int | `unique_id` | `GetGameObjectUniqueIdByHandle` |
| `+0x188` | int | `states_tag` | `GetGameObjectStatesTagByHandle` |

Размер: минимум 0x190; типизирован как 0x200 в `/Cossacks/TGameObject`.

**Vtable методы (видимые в `SetGameObjectPositionByHandle`):**
- `vtable[+0xa4]` — обработчик после изменения позиции
- `vtable[+0xa8]` — аналогичный (вероятно update transform-chain)

## 7. `TTransform` — позиция/ориентация (sub-struct TGameObject.+0x44)

| Offset | Тип | Имя |
|---:|---|---|
| `+0x1c` | float | `position_x` |
| `+0x20` | float | `position_y` |
| `+0x24` | float | `position_z` |

Остальное (rotation, scale) не разобрано.

## 8. `TStream` — буфер записи RecordManager

Используется RecordManager для `RecordCustomWrite*` и `RecordCustomRead*`. Layout определён из `_Stream_WriteBit`, `_Stream_WriteBytes`.

| Offset | Тип | Имя | Заметки |
|---:|---|---|---|
| `+0x08` | `void*` | `buffer` | Указатель на данные |
| `+0x0c` | int | `position` | Текущая позиция/размер записанного |
| `+0x14` | byte | `bit_accumulator` | Для bit-packing |
| `+0x15` | byte | `bit_mask` | Маска для битов; начинается с `0x01`, сдвигается влево, обнуляется после 8 бит (flush) |

В RecordManager:
- `+0x118` — current **write** stream pointer
- `+0x128` — current **read** stream pointer

## 9. План работы со struct'ами

Структуры типизируются **по запросу**: когда мы расследуем конкретную
подсистему и в её декомпиляциях много `*(int *)(... + 0xXX)` — определяем
struct для соответствующей цепочки, добавляем в `tooling/TypeStructs.py`,
прогоняем.

Полностью раскрыть `DMScriptRoot` — задача на длинную дистанцию. Каждая
новая подсистема добавляет одно-два поля. Через 20-30 проходов получим
~70% полей; оставшиеся 30% могут и не быть документированы (как часть
private engine state).

### Кандидаты на следующие проходы

1. **Players collection** — через `GetPlayersCollection` (`+0x4c → +0x60`)
   и далее `+0x60 → ?` (нужно посмотреть). Если структура `TPlayer`
   имеет handle-based индекс — типизировать её и `GetPlayerByHandle`-вызов.
2. **Самые горячие 2-level chain'ы** (`+0x4c → +0x5c/50/6c/68`) — каждый
   ~100-400 usages. Если разобрать что они значат, это закроет огромный
   кусок шума в декомпиляциях.
3. **`+0xe8` ветка** (70 прямых usages + chain `+0xe8 → +0xa4/0xb4/0xf8`)
   — отдельный крупный manager.

## 5. Перекрёстные ссылки

- `findings/rng_implementation.md` §4 — где описаны `MapGenState` и
  `GlobalMapGenState` в контексте RNG.
- `findings/engine_overview.md` §2.1 — общее описание singleton'а.
- `decompiled/map.c`, `decompiled/_misc/_misc.c` — самые частые callers
  цепочек.
