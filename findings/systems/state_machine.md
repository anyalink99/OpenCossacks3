# State Machine system

Статус: первый проход на основе `decompiled/state/machine.c` (74 функции).
Дата: 2026-05-18.

## Кратко

State Machine (SM) — это **per-entity скриптовый исполнитель** Cossacks 3.
Каждый юнит, игрок, группа, карта и GUI имеют свой SM-инстанс с
собственным набором состояний, переменных и аргументов. SM выполняет
DMScript-программу как FSM: «текущее состояние» (state) — это блок
кода, в котором машина находится; `SwitchTo` переключает; `ExecuteState`
выполняет блок без переключения.

SM хранят данные в **трёх независимых полях** объекта:
- `+0x08` — указатель на текущее состояние (через нужно дополнительное
  разыменование `+0x08`, чтобы получить имя)
- `+0x10` — `taghandle` (контекст исполнения — обычно «кто меня запустил»)
- `+0x18` — указатель на коллекцию переменных

Все SM-объекты резолвятся из глобального handle через
`FUN_00706000(DMScriptRoot, handle)` (далее: `_GetStateMachineByHandle`).
Никаких прямых указателей — handle-based, как и у Player/GameObject.

## Уровни SM (специальные геттеры)

В DMScriptRoot есть зарезервированные SM-инстансы для разных уровней
игрового состояния:

| Функция | Что возвращает |
|---|---|
| `StateMachineGetMapSMHandle()` | SM для текущей карты |
| `StateMachineGetGUISMHandle()` | SM для GUI |
| `StateMachineGetObjSMHandle(handle)` | SM для GameObject (по handle юнита) |
| `StateMachineGetObjSMHandleByRaceInd(raceind, handle)` | SM для GameObject, выбранный по нации |
| `StateMachineGetPlrSMHandle(handle)` | SM для Player |
| `StateMachineGetPlrSMHandleByRaceInd(raceind, handle)` | SM для Player, выбранный по нации |
| `StateMachineGetGrpSMHandle(handle)` | SM для Group |
| `StateMachineGetGrpSMHandleByRaceInd(raceind, handle)` | SM для Group, выбранный по нации |

«По нации» (`ByRaceInd`) — это значит, что у одной и той же сущности
**разные SM в зависимости от нации**. Это объясняет, как один и тот же
юнит-крестьянин в England и Ukraine ведёт себя по-разному при
одинаковом sid'е: у каждой нации — свой `_unit.script` со своим SM.

## API по группам

### Lifecycle (создание, очистка, загрузка)

- `StateMachineLoadFromFile(handle, filename)` — загрузить компилированный SM из файла
- `StateMachineClear(handle)` — полная очистка (state'ы + переменные)
- `StateMachineClearStates(handle)` — только state'ы
- `StateMachineClearVariables(handle)` — только переменные
- `StateMachineStateAdd(handle, name)` — добавить новый state
- `StateMachineStateAddCodeLine(handle, stateind, line)` — добавить строку кода в state

### Control (исполнение)

- `StateMachineSwitchTo(handle, state)` — переключить в state
- `StateMachineExecuteState(handle, state, taghandle)` — выполнить state без переключения, с заданным `taghandle` (контекст)
- `StateMachineExecuteByInd(smhnd, stateind)` — то же, но по индексу state'а
- `StateMachineCurrentState(handle): String` — имя текущего state'а

### Variables (`StateMachine[Get/Set/Delete]*Value*`)

Полный set: `Int`, `Float`, `Bool`, `String` (через `Value`) — and
**ByName** и **ByIndex** варианты. Также `DeleteVariableByIndex`,
`GetIndexByName`, `GetNameByIndex`, `GetVarsCount`, `SetVarsCount`.

Это **per-SM-instance state**: каждый объект имеет свои переменные,
которые сохраняются в save'ах и сетевых snapshot'ах.

### Arguments (для текущего исполнения state)

- `StateMachineGetArgsCount(handle)` — количество аргументов в текущем state-call'е
- `StateMachineGetArgKeyByInd(handle, ind)` — имя N-го аргумента
- `StateMachineGetArgIndByKey(handle, key)` — индекс по имени
- `StateMachineGetArgInfoByInd(handle, ind)` — type/info
- `StateMachineGetArgDataByInd(handle, ind)` — value
- `StateMachineSetArgDataByInd(handle, ind, value)` — set value

Аргументы — это как параметры в вызове функции: установлены вызывающим,
read-only для callee state.

### State enumeration

- `StateMachineGetStateHndByInd(smhnd, ind): Integer` — handle state'а по индексу
- `StateMachineGetStateHndByName(smhnd, name): Integer` — handle state'а по имени
- `StateMachineGetStateIndByName(smhnd, name): Integer` — индекс по имени
- `StateMachineGetStateNameByInd(smhnd, ind): String` — имя по индексу

### Library (компиляция и кэш скриптов)

SM-скрипты компилируются в Library. Library живёт по адресу
`*(*(DMScriptRoot + 0x4c) + 0x4c)`.

- `StateMachineLibraryGet(filename): Integer` — загрузить уже компилированный
- `StateMachineLibraryGetOrAdd(filename): Integer` — загрузить или добавить новый
- `StateMachineLibraryGetOrAddExt(filename, compile, compilestate)` — то же + опционально скомпилировать конкретный state сразу
- `StateMachineLibraryCompile()` — перекомпилировать всю библиотеку
- `StateMachineLibraryFlush()` — сбросить компилированный код
- `StateMachineLibraryReloadGUI/Global/Script/Library` — горячая перезагрузка
- `StateMachineLibraryCodeSize / InstrSize / CodeMD5Checksum / InstrMD5Checksum` — диагностика библиотеки

MD5-checksum поверх скомпилированного кода — это **детерминированная
проверка целостности** скриптов между клиентами. Если разные клиенты
имеют разные версии скриптов (например, один намодифицировал
`unit.script`), checksum разойдётся и сетевая игра не запустится.

### Global variables (для всей library, не per-SM)

- `StateMachineGlobalCodeSize / GlobalInstrSize` — размеры глобальной таблицы
- `StateMachineGlobalVariables*` — load/save в parser-формат или в стек

«Global» — это общие переменные библиотеки скриптов, доступные из любого
SM. Используются для констант, общих счётчиков, ссылок на ресурсы.

## Layout StateMachine object

| Offset | Тип | Что |
|---:|---|---|
| `+0x08` | `void*` | Указатель на текущее состояние (state object). Имя: `*(int *)(sm + 0x08) + 0x08` |
| `+0x10` | `int` | `taghandle` — контекст исполнения, заданный вызывающим (через `ExecuteState`) |
| `+0x18` | `void*` | Указатель на коллекцию переменных |

Размер struct'а — минимум 32 байта, остальные поля не исследованы.

Из патернов `*(int *)(*(int *)(iVar5 + 0x50) + 8)` (в `LibraryCompile`)
видно, что в DMScriptRoot есть поле `+0x50`, указывающее на «default»
или «current» SM (предположительно — на главную map-SM или GUI-SM,
используется как fallback при компиляции).

## Архитектурные выводы

1. **SM — это сериализуемый state.** Все переменные, текущее состояние,
   аргументы — всё это в struct'ах, которые сохраняются save/load'ом и
   синхронизируются по сети. То есть SM — это центральный носитель
   gameplay-state'а на стороне скриптов.

2. **Per-race specialization** через `ByRaceInd`-геттеры — нации
   действительно имеют разный код юнитов, не просто разные параметры
   (HP/damage). Это согласуется с тем, что мы видели в `data/scripts/eng/`
   vs `data/scripts/ukr/`.

3. **Hot reload через `Reload*`** — Library можно перезагрузить без
   рестарта игры. Это важно для разработки мода и для горячих патчей.

4. **MD5-checksum скриптов** = механизм anti-cheat / sync-guard для
   мультиплеера. Если поведение клиента не соответствует общей версии
   library, сетевая игра ломается на checksum-сравнении.

## Открытое

1. **Как именно SM вызывает native API?** В скриптах мы видим
   `RandomExt`, `SetPlayerResource` и т. п. Это значит, что SM как
   интерпретатор знает, что такое DWS-native. Цепочка: SM-state →
   bytecode-op → call DWS-native (через паттерн регистрации, который
   мы документировали в `../meta/engine_overview.md` §3). Это уже механизм
   DWS-engine, не самой SM.

2. **Где живут per-unit SM-state'ы в памяти?** Гипотеза: внутри
   `TGameObject` (через `GetGameObjectMyStateMachineHandle` или
   аналогичный геттер). Нужно проверить, типизировать поле в
   `TGameObject` struct.

3. **Как работает `+0x10` `taghandle`?** Это контекст, переданный при
   `ExecuteState`. Если SM запускается из tick-loop'а, `taghandle` =
   handle самого юнита. Если запускается извне (например, событием
   игрока), `taghandle` = handle инициатора. Подтвердить через анализ
   call sites.

## Перекрёстные ссылки

- `findings/meta/engine_overview.md` §2.1 — общий singleton GameManager (теперь DMScriptRoot)
- `findings/meta/struct_layouts.md` — layout DMScriptRoot
- `decompiled/state/machine.c` — все 74 функции
- Публичный `internals/scripts/structure.md` — общая структура DMScript из открытых исходников
