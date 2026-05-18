# Behaviour component system

Статус: первый проход на основе `decompiled/behaviour.c` (38 функций).
Дата: 2026-05-18.

## Кратко

`Behaviour` — это **ECS-like компонент**, который прикрепляется к
`GameObject` по имени класса (опционально с уникальным ключом). Каждый
GameObject имеет **список Behaviours**, через который добавляются
поведенческие свойства: физика (inertia/force/torque), типизированные
property-bags, кастомные behaviour'ы из мода.

Это **главный механизм расширения** функциональности юнита/здания без
наследования. Базовая логика — в TGameObject. Все «надстройки» (есть ли
у этого юнита физика, как он реагирует на столкновения, какие у него
кастомные поля) — это Behaviours.

## API по группам

### Lifecycle

- `BehaviourCreate(gohnd, classname, uniq, usecurrentparser): Integer` —
  создать и прикрепить. `uniq=true` означает «не создавать если уже есть
  такого класса». `usecurrentparser` — инициализировать поля из
  текущего parser-контекста (что-то вроде «прочитать значения из .nat-файла»).
- `BehaviourCreateWithKey(gohnd, classname, key, ...): Integer` —
  то же + явный ключ для последующего поиска
- `BehaviourDestroy(handle)` — удалить
- `BehaviourClear(gohnd)` — удалить все behaviour'ы у объекта
- `BehaviourClearRequested(gohnd)` — удалить только помеченные «к удалению»
  (deferred destroy через флаг)

### Идентификация и поиск

- `GetBehaviourCount(gohnd): Integer` — сколько behaviour'ов на объекте
- `GetBehaviourByIndex(gohnd, ind): Integer` — handle по индексу
- `GetBehaviourByClassName(gohnd, classname): Integer` — по имени класса
- `GetBehaviourByKey(gohnd, classname, key): Integer` — по имени и ключу
- `GetBehaviourUniqueItem(gohnd, classname): Integer` — первый/единственный по классу
- `GetBehaviourIndex(bhnd) / SetBehaviourIndex` — позиция в списке (можно менять порядок)
- `GetBehaviourClassName(bhnd) / GetBehaviourKey / SetBehaviourKey` — метаданные
- `GetBehaviourBaseObject(bhnd): Integer` — handle GameObject-владельца
- `IsBehaviour(handle): Boolean` — проверка типа

### Properties (типизированный property-bag)

Каждый Behaviour может иметь **именованные поля** разных типов. API
get/set:

| Тип | Get / Set функции |
|---|---|
| Integer | `GetBehaviourIntProperty / SetBehaviourIntProperty` |
| Float | `GetBehaviourFloatProperty / Set` |
| Boolean | `GetBehaviourBoolProperty / Set` |
| String | `GetBehaviourStringProperty / Set` |
| Vector (3D) | `GetBehaviourVectorProperty / Set` |
| AffineVector (4D) | `GetBehaviourAffineVectorProperty / Set` |

Это **runtime property bag** — поля хранятся как имя→значение, скрипт
читает и пишет их по строковому ключу. Удобно для модов и для случаев,
когда заранее неизвестно какие поля будут.

### Persistence

- `GetBehaviourPropertiesToParser(bhnd)` — сериализовать в parser-tree
- `GetBehaviourPropertiesToParserByHandle(bhnd, parser_hnd)`
- `SetBehaviourPropertiesFromParser(bhnd)` — загрузить из parser-tree
- `SetBehaviourPropertiesFromParserByHandle(bhnd, parser_hnd)`

Через эти функции behaviour'ы загружаются/сохраняются в `.nat`-файлах
наций (где каждый юнит описан как список property-значений).

### Inertia / physics

| Функция | Что |
|---|---|
| `BehaviourInertiaApplyForce(bhnd, fx, fy, fz)` | Приложить силу (импульс по 3 осям) |
| `BehaviourInertiaApplyTorque(bhnd, tx, ty, tz)` | Приложить вращающий момент |
| `BehaviourInertiaApplyTranslationAcceleration(bhnd, ax, ay, az)` | Приложить ускорение трансляции |
| `BehaviourInertiaMirrorTranslation(bhnd)` | Зеркально отразить вектор движения (отскок) |
| `BehaviourInertiaSurfaceBounce(bhnd, ...)` | Отскок от поверхности |

Это **полноценная физическая Behaviour для динамических объектов**:
ядра пушек, осколки, дебрис, физические эффекты разрушений. Не для
юнитов (юниты не имеют инерции, они «телепортируются» по pathfind'у).

## Архитектура

```
TGameObject
  └─ Behaviour list (via FUN_004cc3e4(go), accesses some field of TGameObject)
       +0xc        count
       items via FUN_004cc8bc(list, index)
            TBehaviour
              ├─ +0  vtable pointer (PTR_FUN_004c66f8 = TBehaviourBase, иные = derived)
              ├─ +6  pointer to ??? (set to FUN_007175f0 in Create)
              ├─ +7  pointer to DMScriptRoot.+0x4c (submanager)
              └─ ... typed property bag (parsed via vtable methods)
```

`FUN_00706090` — это **`GetGameObjectByHandle`** (687 callers — #2 в
anonymous_candidates). Стоит назвать в `NameKnownAnonymous.py`.

`FUN_004cc3e4` — `_GetGameObjectBehaviours` (геттер behaviour-списка из
GO). `FUN_004cc40c` — `_GameObjectHasBehaviours` (boolean check).

## Архитектурные выводы

1. **Behaviours = composable mod-friendly extension**. Чтобы добавить
   новое свойство юниту, не нужно править его базовый класс — нужно
   создать новый Behaviour и в `.nat`-файле добавить
   `BehaviourCreateWithKey(...)`.

2. **Property bags** — типы хранятся в самом параметре (Int/Float/Bool/...).
   Это runtime-checked typing, не compile-time. Если скрипт читает Int
   из поля, где лежит String, поведение не определено (вероятно — error
   или 0).

3. **`BehaviourClearRequested`** — паттерн **deferred destroy**.
   Поведение помечается «к удалению», но удаляется не сразу — в
   следующий «безопасный» момент (вероятно, после tick'а). Это
   предотвращает удаление behaviour'а, пока другой код его обрабатывает.

4. **Inertia API ограничен**: только дискретные операции (Apply*,
   Mirror, Bounce). Полноценного solver'а столкновений в DWS не
   выставлено — он работает на уровне движка C++. Скриптовый API даёт
   только триггеры.

5. **`usecurrentparser` flag в Create** — это эвристика **«если мы
   сейчас парсим nat-файл, прочитай properties из parser-state»**.
   Объясняет, как `.nat`-файлы декларативно создают behaviour'ы при
   загрузке нации.

## Открытое

1. **Декомпилировать `FUN_004c4254(classname)`** — это lookup behaviour
   class by name. Через неё можно получить список **всех зарегистрированных
   behaviour-классов** в exe.
2. **Полный список Behaviour-классов** известен из RTTI
   (`internals/engine/rtti_class_map.md` — 22 класса `TXBehaviour*`).
   Сопоставить с тем, что выставлено в DWS.
3. **Точные смещения полей TBehaviour** — нужны если будем типизировать
   struct. Сейчас только `+6` и `+7` видны.
4. **Как реализован deferred destroy?** Где хранится «to-be-destroyed»
   флаг? Видимо в `+? байт от начала behaviour`-struct.

## Перекрёстные ссылки

- Публичный `internals/engine/rtti_class_map.md` — `TXBehaviour*` (22
  класса) — полный список classes.
- `findings/meta/struct_layouts.md` — `+0x4c → ?` поле в behaviour'ах
  (хранится в TBehaviour.+7).
- `findings/systems/state_machine.md` — Behaviour может содержать SM, к которому
  обращается через property `state_machine_handle` (гипотеза).
