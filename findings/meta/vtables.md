# Vtable inventory

Что лежит по конкретным offset'ам внутри VMT'ов классов, которые мы
встречаем чаще всего. Каждый раз, когда в декомпиляции попадается
`(**(code **)(*obj + 0xNN))()` — посмотри сюда.

> **Delphi VMT layout (общая база).** VMT — это указатель, который
> хранится первым полем объекта (`*obj`). От него идут две зоны:
>
> - **Отрицательные offset'ы** — стандартные метаданные класса
>   (имя, размер, parent VMT, AfterConstruction, BeforeDestruction,
>   class destructor, FinalizeRecord). Hardcoded в Delphi RTL.
> - **Положительные offset'ы** — overridable виртуальные методы,
>   декларированные в самом классе или унаследованные. Layout
>   формируется компилятором по порядку объявления `virtual`/`override`.
>
> Поэтому одинаковый offset (например `+0x30`) в **разных классах**
> почти всегда значит **разные вещи**. Слоты строго per-class.
> Исключение — стандартные слоты от TObject (см. §1).

## 1. TObject (общая база) — стандартные VMT-методы

Эти слоты есть у ВСЕХ объектов, потому что все классы наследуют от
`TObject`. Адреса слотов — отрицательные смещения от VMT pointer (так
устроен Delphi RTL).

| Offset | Что | Где видим |
|---:|---|---|
| `vmt[-0x04]` | Destructor (`Destroy`) | `_TObject_Free` (`0x00404574`) делает `(**vtable[-1])(self, 1)` |
| `vmt[-0x18]` | `AfterConstruction` | `_TObject_AfterConstruction` (`0x00404954`) |
| `vmt[-0x1c]` | `FinalizeRecord` | `_System_FinalizeRecord` (`0x00404944`) |
| `vmt[+0x00]` | Self-pointer | первое поле в VMT |
| `vmt[+0x04]` | Первый override-слот | для TThread → `Execute()`, см. §3 |

## 2. TGameObject (VMT @ `PTR_FUN_007c31ac`)

Самый горячий класс — практически вся игровая логика проходит через него.

| Offset | Метод | Сигнатура | Где видим |
|---:|---|---|---|
| `vmt[+0x30]` | `Progress` | `(self, dt_struct: *PFloat64)` | `GameObjectDoProgressByHandle` → `(**vtable[+0x30])(go, &dt_struct)`. dt_struct — 16 байт: `[dt:double][accumulated_time:double]` из cadencer'а. |
| `vmt[+0xa4]` | `AfterPositionChanged` | `(self, transform: *TTransform)` | `SetGameObjectPositionByHandle` зовёт его **ПОСЛЕ** записи новой позиции в transform. Это hook, не валидатор — не предотвращает teleport. |
| `vmt[+0xa8]` | `BeforePositionChanged` | `(self)` | Тот же `SetGameObjectPositionByHandle` зовёт **перед** `+0xa4`. Возможно нужен для spatial-index обновления — нужно копать. |

**Хотим знать дальше:**
- `vmt[+0x1c]` или похожий — наверняка где-то есть `Tick`/`OnCreate`/`OnDestroy` события.
- Где `OnDeath`, `OnAttack` — может быть в TBehaviour, может быть здесь.

## 3. TThread descendants (вторая позиция в VMT = Execute)

В Delphi `TThread.Execute` — первый объявленный виртуальный метод базового класса
`TThread`, поэтому он попадает в `vmt[+0x04]` (первый положительный слот после
self-ptr). Universal entry point `_TThread_ThreadProc` (`0x0042ddf0`) делает
именно так:

```c
(**(code **)(*param_1 + 4))();   // param_1 = TThread instance
```

Все наши 7 thread-классов (`_TPathDataWorkerThread`, `_TDWSScriptEvalThread`,
`_TGUIWorkerThread`, `_TPlayerWorkerThread`, `_TConnectionWorkerThread`,
`_THeartbeatThread`, `_TServerWorkerThread`) имеют свой Execute по
`vmt[+0x04]`. Адреса конкретных Execute'ов пока не извлечены — это
следующий natural follow-up (декомпилировать каждую vmt и найти что лежит по +4).

## 4. TBehaviour class — полиморфные property-методы

В отличие от других классов, TBehaviour'ы реально **полиморфны на уровне
class ref** — у каждого подкласса (Behaviour=Inertia, Behaviour=Ranged,
Behaviour=Capture, …) свой VMT. Все они реализуют один common interface:

| Offset | Метод | Сигнатура | Где видим |
|---:|---|---|---|
| `vmt[+0x54]` | `GetIntProperty` | `(self, name: PChar) → Integer` | `GetBehaviourIntProperty` (`0x006de7bc`) → `(**vtable[+0x54])(self, name)` |
| `vmt[+0x58]` | `GetFloatProperty` | `(self, name: PChar) → Float` | `GetBehaviourFloatProperty` (`0x006de7dc`) → `(**vtable[+0x58])(self, name)` |

Аналогичные слоты есть для Get/SetString, Get/SetBool, Get/SetVector,
Get/SetAffineVector — это следующие сосёди по offset'ам, но конкретные
числа нужно достать декомпиляцией соответствующих `GetBehaviourXxxProperty`.

## 5. TCadencer listeners (полиморфный subscriber pattern)

`TCadencer.Progress` (`_TCadencer_Progress`, `0x0050b090`) на каждом
subtick'е итерирует listener'ы из своего `+0x30` (TList) и для каждого
делает:

```c
piVar2 = list.items[i];
(**(code **)(*piVar2 + 0x30))(piVar2, &dt_struct);
```

То есть **listener'ы — это объекты с `vmt[+0x30] = Progress`-callback'ом**.
Тот же слот что у TGameObject в §2 — но это **разные классы**: TGameObject
сам не subscribed в cadencer, его Progress зовёт **скрипт через
`GameObjectDoProgressByHandle`**. Listener'ы cadencer'а — это менеджеры
(sound, particle, AI controller'ы), которые subscribed напрямую.

| Offset | Метод | Где видим |
|---:|---|---|
| `listener.vmt[+0x30]` | `Progress(self, dt_struct)` | Loop в `_TCadencer_Progress` около строки 152 |

## 6. TList add/remove (cleared in Phase 4)

Когда добавляем behaviour к объекту, идёт через `vmt[+0x1c]`:

```c
// BehaviourListAdd (FUN_004c4a80):
(**vtable[+0x1c])(behaviour, parent_list_or_self);
```

И при clean (`BehaviourListClear`):

```c
(**parent_vtable[+0x0c])(parent, behaviour);  // signal remove
_TObject_Free(behaviour);
```

| Offset | Метод | Класс |
|---:|---|---|
| `vmt[+0x0c]` | `OnBehaviourRemoved(parent, behaviour)` | TGameObject |
| `vmt[+0x1c]` | `AddToParent(behaviour, parent)` | TBehaviour subclasses |

## 7. Что НЕ знаем (открытые follow-up'ы)

- Полные Execute'ы 7 thread descendants — каждый из них имеет свой
  алгоритм, и понимание PathDataWorker.Execute закроет тему async A*
  полностью.
- TStateMachine VMT (`DAT_008624a8`) — слотов не извлечено. Кандидаты:
  ExecuteState, SwitchToState, IndexOfState (последний мы видели как
  `_StateMachine_GetStateByName`, но это не виртуальный — обычная
  функция). Все эти state-операции должны быть virtual.
- TPlayer VMT (`DAT_007899cc`) — таже история.
- TBehaviour subclasses VMT для нелисленных в §4 типов (string/bool/
  vector property getters/setters).

## Источник адресов VMT'ов

| Класс | VMT адрес | Где найден |
|---|---|---|
| TGameObject | `PTR_FUN_007c31ac` | `ValidateGameObjectHandle` (`0x00706090`) |
| TStateMachine | `DAT_008624a8` | `ValidateStateMachineHandle` (`0x00706000`) |
| TPlayer | `DAT_007899cc` | `ValidatePlayerHandle` (`0x00706180`) |
| TAIRegion | `DAT_006af004` | `ValidateAIRegionHandle` (`0x0070631c`) |
| TBehaviour | `PTR_FUN_004c66f8` | `_ResolveBehaviourHandle` (`0x006d87ec`) |

Чтобы найти VMT нового класса: открой `Validate{Class}Handle` в Ghidra,
посмотри на второй аргумент `_System_IsClass` — это VMT.

## Зарегистрированные struct'ы VMT в `/Cossacks/`

| Struct | Заполненные слоты | Назначение |
|---|---|---|
| `TGameObject_VTable` | +0x04 Destroy, +0x30 Progress, +0xa4 AfterPositionChanged, +0xa8 BeforePositionChanged | Применён к `TGameObject.+0x0` — calls автоматически декомпилируются как `go->vtable->Method()` |
| `TBehaviour_VTable` | +0x54 GetIntProperty, +0x58 GetFloatProperty | Полиморфные property-методы |
| `TThread_VTable` | +0x04 Execute | Универсальный Delphi-стандарт |
| `TStateMachine_VTable` | **+0x04 Destroy (skeleton)** | Готов для добавления (ExecuteState, SwitchToState и др. — по мере открытий) |
| `TPlayer_VTable` | **+0x04 Destroy (skeleton)** | Готов для добавления |
| `TAIRegion_VTable` | **+0x04 Destroy (skeleton)** | Готов для добавления |

Skeleton-vtable'ы определены без заполненных слотов — это пустая
шаблонная структура с правильным именем и базовым `Destroy`. Когда
тематическая сессия натыкается на virtual call на этом классе, **сразу
добавляет в `tooling/TypeStructs.py`** новый слот в соответствующий
`T*_VTable` + обновляет здесь.

## Перекрёстные ссылки

- `findings/meta/struct_layouts.md` §6 (TGameObject), §8a (TPlayer), §4 (TStateMachine)
- `findings/systems/threading_model.md` — Execute для всех 7 TThread descendants
- `findings/systems/collision_and_cadencer.md` — TCadencer listener loop
- `findings/systems/behaviour_components.md` — TBehaviour class registry
