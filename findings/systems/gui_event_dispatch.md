# GUI / Event dispatch system

Статус: первый проход на основе `decompiled/gui/event.c` (70 функций).
Дата: 2026-05-18.

## Кратко

«GUIEvent» — это **общий callback-механизм** Cossacks 3, не только для
GUI. Через него dispatched: GUI-события (click, mouse-down/up,
keyboard), camera-ввод (rotate, distance), map lifecycle (load/save),
unit selection, network state change, command execution.

Каждое событие имеет **зарегистрированное состояние** в SM
(state machine name), которое выполняется при наступлении. Все
`SetGUIEventStateOn*(state: String)` устанавливают это имя; все
`GetGUIEventStateOn*` его читают.

## Архитектура

```
DMScriptRoot
  └─ +0x4c  главный суб-менеджер
       └─ ?  GUIRoot (через FUN_00710248(submanager))
            ├─ +0x390  byte  current event type (индекс в PTR_PTR_008fbae0 строковую таблицу)
            ├─ +0x398  int   sender handle (handle GUI-элемента, кто фирил)
            └─ ... поля состояний-handler'ов для каждого event type
```

`FUN_00710248(submanager)` — это **`GetGUIRoot`** (270 callers, мы видели
его в anonymous_candidates). Все GUI-функции (не только event'ы)
проходят через него.

## Список событий (37 типов)

Каждое имеет Get/Set state-name пару — итого 74 функции (плюс
~6 хелперов для текущего event'а).

### Lifecycle GUI
- `OnCreateGUI(state)` — создание элемента
- `OnDestroyGUI(state)` — удаление
- `OnUpdateGUI(state)` — тик-обновление
- `OnResizeGUI(state)` — изменение размера

### Mouse
- `OnMouseDown / OnMouseUp / OnMouseMove`
- `OnMouseEnterGUI / OnMouseLeaveGUI` — hover в/из элемента
- `OnMouseWheel` — прокрутка
- `OnPressGUI / OnUnPressGUI / OnClickGUI` — пресс / отпуск / клик
- `OnHintGUI` — показ tooltip
- `OnProgressGUI` — drag progress (?)
- `OnPressMiniMap` — клик по мини-карте (выделено отдельно)

### Keyboard
- `OnKeyDown` — нажатие клавиши

### Selection (выделение юнитов в игре)
- `OnBeginSelection` — начало рамки выделения
- `OnEndSelection` — окончание
- `OnProcessSelection` — обработка выделенных

### Camera ввод
- `OnCameraRotate` — поворот камеры пользователем
- `OnCameraDistance` — изменение зума

Это **скриптовые hook'и на камеру** — скрипт может перехватить и,
например, отменить поворот, или подкорректировать угол. Полезно для
анимированных кат-сцен.

### Map lifecycle
- `OnBeforeLoadMap / OnAfterLoadMap / OnAfterFullLoadMap` — фазы загрузки карты
- `OnBeforeSaveMap / OnAfterSaveMap` — сохранение

«AfterFullLoadMap» (vs «AfterLoadMap») — двухфазная загрузка: сначала
данные карты, потом полная инициализация объектов. Это hook между
этими стадиями.

### Commands
- `OnBeforeCmdExecute` — перед выполнением скриптовой команды
- `OnCmdExecute` — момент выполнения

Скрипт-команда — это, видимо, команда из DMScript к движку (например,
`MoveUnit`, `BuildBuilding`). Hook позволяет валидировать / отменить.

### Misc
- `OnChange` — изменение значения какого-либо элемента
- `OnGUIHookEvent` — generic event hook
- `OnLanChange` — изменение состояния LAN-соединения

## Event data accessors

В момент выполнения SM-state'а handler'а событие имеет контекст,
доступный через:

- `GUIEventSender: Integer` — handle GUI-элемента, который вызвал событие (или 0)
- `GUIEventInfo: String` — текстовая информация о событии (например, имя event-type'а, или payload)
- `GetGUIEventMouseWheelDelta: Integer` — для `OnMouseWheel`, текущая дельта прокрутки

## Event propagation

- `GUIEventAccepted(index)` — пометить событие как обработанное
- `GUIEventToParent(index): Boolean` — передать событие родителю
- `GUIEventToInherited(index): Boolean` — передать унаследованному handler'у (паттерн «наследование» в GUI tree)

Это **классический event-bubbling pattern** как в Web: событие
поднимается по дереву GUI-элементов, каждый элемент может или
обработать (`Accepted`) или передать дальше.

## Архитектурные выводы

1. **Event system унифицирован для всего ввода**: пользовательский ввод
   (mouse/keyboard/wheel), camera-input, GUI lifecycle, gameplay
   (selection), map lifecycle, network — всё проходит через одну
   систему. Скрипты регистрируют SM-state как handler.

2. **Перехват через hook'и** — почти каждое действие игрока (включая
   камеру и выделение) можно перехватить и изменить из скрипта.
   Это огромная гибкость для модов.

3. **`OnBeforeCmdExecute`** — критическая точка для **anti-cheat и
   валидации в multiplayer**. Если скрипт может отменить команду до
   выполнения, server-authoritative модель имеет здесь
   точку входа для проверок.

4. **PTR_PTR_008fbae0** — это глобальная **таблица имён event-types**.
   Через индекс byte'а на `+0x390` GUI root'а получает строковое имя
   текущего event'а. Размер таблицы = количество поддерживаемых
   event-types (минимум 37 из нашего списка).

5. **`OnLanChange`** — единственный network event, выставленный в DWS.
   Низкоуровневые packet'ы (RecordSynch) скрипт напрямую не получает —
   только готовый изменённый state.

## Открытое

1. **Какой offset у GUI root в submanager'е?** `FUN_00710248(*(root + 0x4c))`
   возвращает GUI root. Если декомпилировать `FUN_00710248`, получим
   конкретный offset.
2. **`PTR_PTR_008fbae0`** — посмотреть строки в этой таблице, получим
   полный список event-types (возможно их больше 37).
3. **`FUN_00770ed4` / `FUN_00770f4c` / `FUN_00770ff0`** — методы GUI
   root'а для event-bubbling. Если декомпилировать, увидим как именно
   реализован propagation.
4. **`OnGUIHookEvent`** — generic hook. Что такое «hook event»? Возможно,
   точка для регистрации произвольных кастомных событий из мода.

## Перекрёстные ссылки

- `findings/systems/state_machine.md` — handlers — это SM-state'ы, которые
  выполняются при срабатывании события.
- `findings/meta/struct_layouts.md` — chain `+0x4c → +?` (GUI root) не
  задокументирован, требует декомпиляции `FUN_00710248`.
- Публичный `internals/engine/server_sync_architecture.md` —
  `OnBeforeCmdExecute` может быть точкой валидации команд перед
  отправкой по сети.
