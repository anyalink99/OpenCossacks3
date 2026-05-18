# AI Region system

Статус: первый проход на основе `decompiled/ai.c` (78 функций).
Дата: 2026-05-18.

## Кратко

`AIRegion` — это **именованная область карты с реестром объектов**,
которая AI отслеживает периодически. Каждый region:
- Имеет границы (`Extends` — rect или polygon)
- Содержит список GameObjects и Groups внутри
- Имеет свой State Machine с handler'ами на события вход/выход/уведомление/тик
- Серверный режим обновления (`ScanMode`, `Interval`, фильтры)

Это **основной механизм spatial awareness** для AI. Вместо сканирования
всей карты каждый тик, AI определяет регионы интереса, и движок
автоматически поддерживает их актуальность.

## API по группам

### Lifecycle и persistence

- `CreateAIRegion(name)` — создать
- `DeleteAIRegionByHandle / ByIndex` — удалить
- `AIRegionLoadFromTextFile(filename)` — загрузить из текстового файла
- `AIRegionSaveToTextFile(filename)` — сохранить
- `AIRegionFromParserStruct(parser_handle)` / `ToParserStruct` —
  сериализация в parser-tree (используется в .aix-формате редактора)

### Идентификация

- `GetAIRegionHandleByIndex(index)` / `ByName(name)` — handle региона
- `GetAIRegionIndexByHandle / NameByHandle / NameByIndex / CustomNameByIndex`

### Геометрия

- `GetAIRegionExtends() / ByHandle` — границы (видимо `(x, y, w, h)`
  или массив точек)
- `SetAIRegionExtendsByHandle(x, y, w, h, ...)` — установить (6 callees,
  большая функция)

### Содержимое

**GameObjects:**
- `GetAIRegionCountOfGameObjects() / ByHandle` — сколько GO внутри
- `GetAIRegionGOHandleByGOIndexByHandle(reghnd, ind)` — GO по индексу
- `GetAIRegionObjectExists / Exists2 / ObjectIndex` — поиск GO

**Groups:**
- `GetAIRegionCountOfGroups() / ByHandle`
- `GetAIRegionGRHandleByGroupIndex` (две версии)
- `GetAIRegionGroupExists / Exists2 / GroupIndex / GroupNameByGroupIndex / PlayerNameByGroupIndex`

`Exists2` — это, скорее всего, версия с дополнительным параметром
(включать ли filter'ы вроде Visible). Точно — нужно глянуть код.

### State Machine и event handlers

Каждый AIRegion имеет **собственный SM** для логики реакции:

- `GetAIRegionStateMachineHandle / ByName` — handle SM
- `GetAIRegionNotifyStateName / ByHandle` / `SetAIRegionNotifyStateName*` — имя state'а для notify

**Event-handler state names** (Set/Get-пары):

| Событие | Когда срабатывает |
|---|---|
| `OnInclude` | Объект вошёл в регион |
| `OnDeclude` | Объект вышел из региона |
| `OnNotify` | Произвольное notify-событие (вручную из скрипта) |
| `OnProgress` | Периодически по `Interval` |

Эти handler'ы — имена state'ов в **региональной SM**, которые
выполняются при наступлении соответствующего события.

### Scan / поведение AI

- `Set/GetAIRegionEnabled / ByHandle` — включить/выключить регион
- `Set/GetAIRegionIntervalByHandle` — частота scan'а (в каких-то юнитах времени)
- `Set/GetAIRegionScanModeByHandle` — режим (continuous / triggered / off)
- `Set/GetAIRegionScanObjectsByHandle` — включать ли scan GO
- `Set/GetAIRegionScanPlayerByHandle` — scan для конкретного игрока

### Фильтры (что включать в scan)

| Флаг | Что фильтрует |
|---|---|
| `UseCollision` | Только объекты с collision-shape |
| `UseInitialized` | Только полностью инициализированные (готовые) |
| `UsePlayableObj` | Только playable объекты (юниты/здания, не визуал) |
| `UseScanPlayer` | Только объекты `ScanPlayer`-владения |
| `UseVisible` | Только видимые (под FOW не учитывать) |

### Execution

- `Set/GetAIRegionExecuteAsFuncByHandle(bool)` — выполнять SM-handler как
  функцию (с return value) vs как procedure. Влияет на то, может ли
  скрипт получить результат handler'а.

### Manager-level

- `GetAIRegionManagerEnabled / SetAIRegionManager` — глобальный switch
  для всех AI-region'ов

### Manual operations

- `AIRegionDoScanObjects / DoScanObjectsExtByHandle` — принудительный scan
- `AIRegionDoClearObjects / DoClearObjectsByHandle` — очистить содержимое
- `AIRegionDoUpdateObject(reghnd, gohnd, ...)` — принудительное обновление
  одного объекта (например, после телепортации)

## Архитектурные выводы

1. **AIRegion = spatial trigger zone**, как trigger volumes в FPS. Когда
   объект пересекает границу — handler срабатывает. Это даёт AI
   возможность реагировать на ситуации (пришёл враг в регион → проверь
   что делать) **без сканирования всей карты каждый тик**.

2. **Per-region SM** — каждый region имеет независимую логику. AI-игрок
   может иметь десятки регионов с разными приоритетами и стратегиями
   (например, «защита базы», «контроль ресурсов», «фланговая позиция»).

3. **`Interval` + `ScanMode`** — позволяет настроить частоту scan'а.
   Региону, который проверяется раз в секунду, не нужен real-time
   scan; редкие проверки экономят CPU.

4. **`OnProgress` periodic handler** — это **tick'ovый callback для AI**.
   AI-скрипты могут использовать его как «свой клок»: каждые N секунд —
   принять решение.

5. **`AIRegion*FromParserStruct/ToParserStruct`** — region'ы
   сериализуются в parser-text формат, который используется в
   `.aix`-файлах редактора AI. Это видимо тот формат, что мы упоминали
   в `internals/data/file_formats.md` как «бинарный, не разобран» —
   на самом деле он **текстовый** (parser-syntax).

## Открытое

1. **Декомпилировать `FUN_00705de0`** — судя по тому, что её вызывают
   все `AIRegionDo*Objects` без параметров, это **getter «текущего» AI
   manager'а** (тот же паттерн что `GetDMScriptRoot` → submanager).
   Назвать.
2. **`FUN_00767fdc / FUN_00768e04 / FUN_00768824 / FUN_00768dec / FUN_0076857c`**
   — внутренние методы AIRegion-менеджера. Если декомпилировать, увидим
   structure layout AIRegion.
3. **Точная семантика `ScanMode`** — какие значения и что они значат
   (continuous=0, on-demand=1, ...).
4. **`.aix`-формат** — теперь известно, что он serializable через parser,
   так что текстовый. Найти точный grammar.

## Перекрёстные ссылки

- `findings/systems/state_machine.md` — AIRegion использует SM для handler'ов
  (OnInclude/Declude/Notify/Progress).
- `findings/meta/engine_overview.md` §2.5 — AIRegion упомянут как одна из
  трёх параллельных систем (GameObject / LibActor / AIRegion).
- Публичный `internals/engine/rtti_class_map.md` — `TXAIRegion*` (5
  классов) — RTTI-карта.
- Публичный `docs/recon/world/combat/ai_*.md` (если есть) —
  поведенческий разбор AI.
