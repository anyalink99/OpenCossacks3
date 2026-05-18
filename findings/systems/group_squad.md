# Group / Squad system

Статус: первый проход на основе `decompiled/group/*.c`
(338 функций в 8 sub-buckets). Дата: 2026-05-18.

## Кратко

`Group` — это **отряд юнитов** Cossacks. Это центральная структура,
через которую игрок и AI оперируют коллективом юнитов как единым
целым: построения, движение, бой, реакции. Группа имеет позицию,
направление, размер, состав, состояние, командира (flagman), сетку
формации и общий behavior.

338 функций в 8 sub-buckets — одна из самых больших подсистем (вторая
после game/object и WinAPI). Это и понятно: всё, что игрок видит как
«отряд», проходит через этот API.

## Sub-buckets

| Bucket | Кол-во | Что |
|---|---:|---|
| `group/_misc` | 186 | Главное API: позиции/состояние/values/enemy/friend detection |
| `group/get` | 58 | Геометрические getters: координаты bounding-box'а, направления, расстояния, углы |
| `group/game` | 38 | GameObjects внутри group: grid layout, defragmentation, batch set values/execute states |
| `group/set` | 12 | Setters для основных полей группы |
| `group/friend` | 9 | Друзья-союзники: counts/handles в quarter/area |
| `group/action` | 9 | Group actions (per-action variables: Int/Float/Bool/Value) |
| `group/nearest` | 6 | Поиск ближайших групп |
| `group/ext` | 6 | Расширенные get-операции |

## Архитектура группы

### Состав

- **Flagman** (`FlagmanHandle`) — командир группы. Когда даётся
  команда — она передаётся flagman'у, остальные следуют.
- **GameObjects list** (`CountGameObjects`, `GOHandleByGOIndex`) —
  юниты в группе.
- **Grid layout**: юниты выстроены в **сетку cols × rows** для
  формации. Доступ:
  - `GameObjectsGridGetColumns / GetRows` — текущий размер сетки
  - `GameObjectsGridGetGameObjectHandlePosition(grhnd, gohnd)` — где
    конкретный юнит в сетке
  - `GameObjectHandleByGridColRow(col, row)` — юнит в ячейке
  - `GridFormat` — формат сетки (линия / колонна / каре / ...)

### Defragmentation

Сетка может **разрежаться** (юниты гибнут / уходят). Defragmentation —
переупорядочивание оставшихся юнитов:

- `GameObjectsGridGetCountNullCellsHandle` — сколько пустых ячеек
- `GameObjectsGridGetIsDefragmentationNeededByHandle` — нужна ли
- `GameObjectsGridDefragmantationByHandle` — выполнить (вертикально)
- `GameObjectsGridDefragmantationHByHandle` — горизонтально
- `DefragBalanceModes`, `DefragHoleModes`, `MaxHoleHorizontal/Vertical`,
  `MaxUnbalanceHorizontal/Vertical` — параметры defrag-логики

### Геометрия

Bounding-box (4 угла × 3 координаты):
- `GroupGetTopLeftCoord X/Y/Z`, `TopRightCoord X/Y/Z`,
  `BottomLeftCoord X/Y/Z`, `BottomRightCoord X/Y/Z`

Центр и измерения:
- `GroupGetPositionX/Y/Z`, `CentralPositionX/Y/Z`
- `GetCenterFirstRowX/Z`, `CenterLastRowX/Z`,
  `GetCenterFirstCol / LastCol` — центры передней/задней линий
- `GroupGetAbsoluteWidth/Height`, `GetRadius`
- `GroupGetMinX/Y`, `GetOffsetX/Y`

Направление:
- `GroupGetDirectionX/Y/Z`, `GetAngle`
- `GetCenterDirection`, `CCDirToPos` (направление к точке)
- `AngleToGroup`, `AngleViaCentralDirection`, `InvertAngleViaCentralDirection`

### Состояние и behavior

- `GetGroupCurrentState` — текущее SM-state имя
- `GetGroupEnabled / SetGroupEnabled` — активна ли
- `GroupGetIsTrackMode` — режим трека (движение по path?)
- `GetGroupBaseReflected / FinalReflected` — флаги пройденного pathfind
- `GetGroupControlModeInt` — режим контроля (ручной / AI?)
- `GetGroupAdditingMode` — режим добавления юнитов (in-formation / individual?)

### Per-group key-value bag

Каждая группа имеет именованные/индексированные значения:

- `GroupGetInt/Float/Bool/Value ByHandle` + `IndByHandle` варианты
- `GroupGetKeyNameInd` — список ключей

Это то же что у Behaviour, но на уровне группы.

### Frend/Enemy detection (group/_misc + group/friend)

Cossacks предоставляет богатый API для AI:

- `CountOfEnemy/FriendGroup` — счётчики
- `MinDistTo Enemy/Friend Group` + `MinDistHandle/Index` — ближайший
- `ExistEnemy/Friend InDist/InQuarter` — boolean check
- `Enemy/FriendGRHandleInArea` — все враги/друзья в area (211 / 222 байт)
- `EnemyGroupData (Dist/Handle/HisRQ/MyRQ)` — структурированный read

«MyRQ / HisRQ» — это, вероятно, **request strength values**: «насколько
я готов к нему / он ко мне». Используется AI для оценки боевых
шансов.

### Group actions (group/action)

Group action — это **именованное состояние выполнения** группы. Каждый
action имеет per-name typed values:

- `GetGroupActionIntValueByName / FloatValueByName / BoolValueByName`
- `GetGroupActionValueByName` — generic
- `SetGroupAction*ValueByName`
- `GetGroupActionsCount`
- `GroupActionRemoveByIndex` — удалить action

Это **per-action runtime context**. Например, у action `Attack` может
быть параметр `target_handle: Integer`; у `Move` — `destination_x/y/z`.
Скрипт-handler внутри SM может прочитать эти параметры через
`GetGroupActionIntValueByName(action_handle, "target_handle")`.

### Batch operations (group/game)

Очень мощные — за раз менять что-то у всех юнитов группы:

- `SetGroupGameObjectsBoolValue/IntValue/FloatValue/Value ByHandle` (+ Ind)
- `SetGroupGameObjectsExecuteStateByHandle` (202 байт, 10 callees)
- `SetGroupGameObjectsExecuteStateByCollideTagByHandle` (216 байт)
- `SetGroupGameObjectsDelayExecuteStateByHandle` (759 байт — самая
  большая в bucket'е, 13 callees)
- `SetGroupGameObjectsSwitchToStateByHandle` (111 байт)
- `SetGroupGameObjectsCurrentPointByHandle` — переместить всех в точку
- `SetGroupGameObjectsTrackPointClearByHandle` — очистить waypoints

### Visibility / line-of-sight

- `GetGroupDirectVisibleGroupByHandle`
- `GetGroupCheckLineToGroup`
- `GetGroupInFrontOfGroup` — фронтальная позиция
- `GetGroupBVRayCastIntersected` — bounding-volume raycast

### Прочее интересное

- `GroupGetRandomOffset/SetRandomOffset` — random offset для дисперсии
  юнитов в формации (это **gameplay-RNG**, потенциальная sync-точка)
- `GroupGet/SetStaticGrid` — статичная vs динамическая сетка
- `GetGroupCircular`, `CircularBuilded` — круговая формация (для зданий-стен)
- `GetGroupAlignmentToFlagman` — выравнивание относительно flagman'а
- `GetGroupCollisionPriority` — приоритет в collision resolution
- `GroupGetTrackAngle/TrackCols/TrackPosition ByIndex` — за каждой точкой
  трека есть конфигурация (угол, ширина, позиция)
- `GetGroupEndPointsCount` (125 байт, 6 callees) — анализ концов
  движения

## Архитектурные выводы

1. **Group — это primary actor unit для команды**, не индивидуальный
   юнит. Игрок выделяет «отряд» (selection), команда даётся group'е,
   group распространяет её через flagman'а и batch-операции на
   юниты.

2. **Grid-based formation** — формация хранится как cols × rows матрица
   юнитов. Defragmentation — алгоритм консолидации сетки после потерь.
   Это **дешевле** chestной реформации, но более гибко.

3. **Enemy/friend detection extensively экспонировано в DWS** — AI
   на скриптовом уровне может делать сложные тактические запросы
   («есть ли враг в моём фронтальном квадрате?») без C++-доступа.

4. **MyRQ / HisRQ** — request-quotient values. Без полного контекста
   точную семантику не определю, но очевидно — **AI threat assessment**.

5. **GroupRandomOffset** — потенциальная точка sync-bug'а в мультиплеере.
   Если используется без guard'а, разные клиенты могут получить разные
   позиции юнитов внутри формации.

## Открытое

1. **`GridFormat`** — какие значения и что они значат (линия / каре /
   круг / клин / ...)?
2. **`ControlModeInt`** — int code для контроля. Не разобран.
3. **MyRQ / HisRQ** — точная семантика request-quotient.
4. **`SetGroupGameObjectsDelayExecuteStateByHandle`** (759 байт) —
   самая большая функция в bucket'е. Декомпилировать для понимания
   delayed-execution mechanic'а.
5. **Layout `TGroup`** struct — много offsets используется, но не
   типизирован.

## Перекрёстные ссылки

- `findings/systems/state_machine.md` — group имеет свой SM
  (`GroupSMHandle / GroupSMHandleByRaceInd`), используется для
  group action handler'ов.
- `findings/systems/ai_region.md` — AIRegion отслеживает Groups (`GetAIRegionCountOfGroups`)
  и реагирует на их движение.
- `findings/systems/behaviour_components.md` — group по структуре похожа на
  большой Behaviour, но это отдельная архитектура с собственным API.
- Публичный `internals/engine/rtti_class_map.md` — `TGroup*` классы.
- Публичный `docs/recon/world/combat/formations.md` — поведенческий
  разбор формаций (теперь можем подтвердить как реализовано).
