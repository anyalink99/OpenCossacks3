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
| `+0x18` | `void*` | `variables` | Указатель на коллекцию переменных (TVarsCollection) |
| `+0x20` | `PChar` | `owner_name` | Видно в `_StateMachine_GetStateByName` error-log: `TXStateMachine.IndexOfState(%s)` — `%s` это owner_name |
| `+0x24` | `int` | `current_state_index` | Используется для short-circuit в state-by-name lookup; reset to `-1` перед линейным поиском |

State record (которое лежит по `current_state`):
- `+0x08` — name (PChar)
- `+0x10` — обработчик/код

**Поведение `_StateMachine_GetStateByName`** (FUN_00863c3c):
1. Берёт state по cached index (sm.+0x24).
2. Сравнивает его name с искомым — если match, возвращает сразу.
3. Иначе обнуляет cache, линейно идёт по всем state'ам, обновляет cache при match.
4. Если не нашёл — пишет error в лог `error (owner_name): TXStateMachine.IndexOfState(state_name)`.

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

## 8a. `TPlayer` — partial **с поправкой**

Резолвится через `ValidatePlayerHandle(root, plhandle)`.

| Offset | Тип | Имя | Источник |
|---:|---|---|---|
| `+0x08` | `void*` | `race_info` | `(+0x10)` от него — race name PChar (видно в `GetPlayerRaceNameByHandle`) |
| `+0x0c` | `PChar` | `name` | `GetCurrentPlayerName`, `GetPlayerNameByHandle` |
| `+0x1c` | byte | `control_mode` | `GetPlayerControlMode` (индекс в локаль) |
| `+0x24` | `TStateMachine*` | `state_machine` | См. ниже |
| `+0x7c` | byte | `static_flag` | `GetPlayerStatic` (вернуть `*(player+0x7c)`) |

**Поправка по `+0x24`.** Раньше эта позиция была помечена как
`variables` (TVarsCollection). На самом деле `+0x24` — это полный
`TStateMachine*`. Доказательство — `RecordCustomBeginTagObject` Player
ветка:

```c
uVar4 = *(uint *)(player_ptr + 0x24);
uVar3 = _StateMachine_GetStateByName(uVar4, state_name);
_RecordManager_BeginTagWrite(record_mgr, uVar4, uVar3);
```

Передаётся как первый параметр в `_StateMachine_GetStateByName` —
функцию, которая трогает SM-specific поля (`+0x20` owner_name, `+0x24`
current_state_index).

Что насчёт `GetPlayerIntValueByHandle`, который тоже идёт через
`(player+0x24)` в `FUN_0086409c` (предыдущая интерпретация —
`_VarsCollection_GetInt`)? Это **тот же** SM, и `FUN_0086409c` — это
`_StateMachine_GetVariableInt(sm, key)`: внутри она дёргает
`sm.+0x18.variables[key]`. Старое имя `_VarsCollection_GetInt`
вводящее в заблуждение, потому что параметр — не TVarsCollection, а
именно TStateMachine. Переименование запланировано на следующий
проход (см. `cleanup_log.md`).

Размер: минимум 0x80; типизирован как 0x100 в `/Cossacks/TPlayer`.

## 9. `TGroup` (squad) — partial

Резолвится через `ResolveTaggedHandle(root, grhandle)` — это
tagged-handle подсистема. Все `Get*Group*ByHandle` идут через эту
цепочку.

| Offset | Тип | Имя | Источник |
|---:|---|---|---|
| `+0x0c` | `PChar` | `name` | `GetGroupNameByHandle` |
| `+0x18` | `TStateMachine*` | `state_machine` | `GetGroupCurrentStateByHandle` (передаёт в `_StateMachine_GetStateByName`) |
| `+0x64` | float | `position_x` | `GroupGetPositionXByHandle` |
| `+0x68` | float | `position_y` | `GroupGetPositionYByHandle` |
| `+0x6c` | float | `position_z` | `GroupGetPositionZByHandle` |
| `+0x9c` | float | `angle` | `GroupGetAngleByHandle` |
| `+0x164` | int | `flagman_handle` | `GetGroupFlagmanHandleByHandle` (handle лидера отряда) |

Размер: минимум 0x168. **`+0x18` — это `TStateMachine*`**, не «variables
collection», как у `TGameObject.+0xc8.+0x28`. То есть отряд хранит SM
прямо как поле, без обёртки sync_wrapper. Это согласуется с
`RecordCustomBeginTagObject` (ветка Tagged → берёт `iVar2 + 0x18`,
передаёт в `_StateMachine_GetStateByName`).

`GroupGetRadiusByHandle` вызывает `FUN_007bfc9c` (computed property —
видимо `sqrt(maxX-minX² + maxY-minY²) / 2` или подобное; не
field-чтение, поэтому не таблица).

## 10. `TBehaviour` — partial

Резолвится через `FUN_006d87ec` (kandidate name: `_ResolveBehaviourHandle`).
Все `Get/SetBehaviour*` идут через неё.

| Offset | Тип | Имя | Источник |
|---:|---|---|---|
| `+0x00` | `void*` | `class_ref` | `(**(vtable + 0x54))(self, name)` в `GetBehaviourIntProperty`; первое поле — vtable |
| `+0x08` | `PChar` | `key` | `GetBehaviourKey` |

**Vtable методы (видимые в Get*Property):**
- `vtable[+0x54]` — `GetIntProperty(self, name: PChar): Integer`
- `vtable[+0x58]` — `GetFloatProperty(self, name: PChar): Float`

`GetBehaviourClassName` идёт через цепочку
`(behaviour_ptr).*0(class_ptr) → FUN_004044c4(class_ptr, buf256) →
buf256` — то есть class name получается через виртуальный геттер на
class-ref, а не прямое поле. Это означает, что behaviour-классы
полиморфны (как и должно быть для component-системы).

`GetBehaviourIndex` (`FUN_004c45e8`) и `GetBehaviourBaseObject`
(`FUN_004cc5c8`) — поля behaviour-объекта; точные offsets ещё не
извлечены, требуют отдельной декомпиляции.

## 11. `TAIRegion` — partial

Резолвится через `ValidateAIRegionHandle(root, reghnd)` — тот же
type-check pattern, что у GameObject/StateMachine/Player.

| Offset | Тип | Имя | Источник |
|---:|---|---|---|
| `+0x0c` | `PChar` | `name` | `GetAIRegionNameByHandle` |
| `+0x10` | byte | `enabled` | `GetAIRegionEnabledByHandle` |
| `+0x14` | float | `extends_minx` | `GetAIRegionExtendsByHandle` |
| `+0x18` | float | `extends_miny` | `GetAIRegionExtendsByHandle` |
| `+0x1c` | float | `extends_maxx` | `GetAIRegionExtendsByHandle` |
| `+0x20` | float | `extends_maxy` | `GetAIRegionExtendsByHandle` |
| `+0x48` | int | `interval` | `GetAIRegionIntervalByHandle` (g-frames между сканами) |
| `+0x6d` | byte | `scanmode` | `GetAIRegionScanModeByHandle` |

Размер: минимум 0x70.

Класс-tag `DAT_006af004` (виден в `ValidateAIRegionHandle`). ~30
callers из `AIRegion*ByHandle`.

## 12. `MapRequest` — sub-struct at `DMScriptRoot.+0x4c+0xea..+0x150`

Это не отдельный объект, а **диапазон полей внутри главного
суб-менеджера** (`*(DMScriptRoot + 0x4c)`). Используется как
inbox-описание следующей карты, которую нужно сгенерировать или
загрузить. Заполняется `SetMapNeeded` / `GenerateMapNeeded` /
`LoadMapNeeded`, считывается `GetMapNeeded`. Главный потребитель —
скрытая функция `_DoGenerate` (ещё не декомпилирована), которую
engine main-loop вызывает, увидев `+0xf1 == 1`.

| Offset | Тип | Имя | Заметки |
|---:|---|---|---|
| `+0xea` | byte | `load_needed` | Выставляется в 1 `LoadMapNeeded` |
| `+0xec` | `PChar` | `load_filename` | Что грузить |
| `+0xf1` | byte | `generate_needed` | Выставляется в 1 при `GenerateMapNeeded`; флаг «движок, забери задание» |
| `+0xf4` | `PChar` | `filename` | Output (save) или input map filename |
| `+0xf8` | `PChar` | `zonename` | Zone preset (например `'eu'`) |
| `+0xfc` | `PChar` | `presetname` | Map preset (`'land'`, `'highlands'`) |
| `+0x100` | int | `width` | Tiles |
| `+0x104` | int | `height` | Tiles |
| `+0x108` | int | `c` | Скорее всего player-count или center-count |
| `+0x110` | int | `seed_lo` | 64-bit seed (low) — packed из `k0, k1` |
| `+0x114` | int | `seed_hi` | High half |
| `+0x118` | int | `setind` | Set index (Ext / SetMapNeeded variants) |
| `+0x11c` | int | `seasind` | Season |
| `+0x120` | int | `watind` | Water |
| `+0x124` | `PChar` | `mapinffile` | |
| `+0x128` | `PChar` | `trigfile` | Trigger script |
| `+0x12c` | `PChar` | `sndvolfile` | Sound volumes |
| `+0x130` | `PChar` | `ambsndfile` | Ambient sound |
| `+0x134` | `PChar` | `inimachfile` | Initial machine script |
| `+0x138` | `PChar` | `inimachstate` | Initial state |
| `+0x13c` | `PChar` | `guifile` | |
| `+0x140` | `PChar` | `guistate` | |
| `+0x144` | `PChar` | `lightname` | Lighting preset |
| `+0x148` | `PChar` | `casttype` | Castin (mode) — пишет только Ext-вариант, обычный clear'ит |
| `+0x14c` | byte | `border` | Border flag |
| `+0x150` | `PChar` | `poststate` | State to switch to after load |

**Важно для desync:** все 19+ строковых полей и 7 числовых полей
**целиком определяют** содержимое сгенерированной карты. Если хост
и клиент видят одинаковые значения здесь — карты идентичны (при
условии, что `_DoGenerate` сам не дёргает несинхронные RNG; см.
[rng_implementation.md §7](rng_implementation.md)).

## 13. План работы со struct'ами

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

- `findings/systems/rng_implementation.md` §4 — где описаны `MapGenState` и
  `GlobalMapGenState` в контексте RNG.
- `findings/meta/engine_overview.md` §2.1 — общее описание singleton'а.
- `decompiled/map.c`, `decompiled/_misc/_misc.c` — самые частые callers
  цепочек.
