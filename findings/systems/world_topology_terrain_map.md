# World / Topology / Terrain / Map

Статус: первый проход на основе `decompiled/topology.c` (62 функции),
`decompiled/terrain.c` (17), `decompiled/map/*.c` (≈100 в подбакетах).
Дата: 2026-05-18.

## Кратко

Три независимых подсистемы карты:

1. **Topology** (62 funcs) — **навигационный граф зон** для AI и
   pathfinding'а на больших расстояниях. Macro-уровень: карта
   разбита на зоны, между которыми проложены пути с весами. AI и
   long-distance pathfind работают на этом графе, не на тайлах.
2. **Terrain** (17 funcs) — **визуальный слой**: видимость, границы,
   цветовая раскраска, точность raycast'а. UI/render-only.
3. **Map** (≈100 funcs в подбакетах) — **данные карты и state**:
   высоты, тайлы, collision-теги, value-bag, map-state-machine для
   init/load/save.

Каждая подсистема живёт независимо. Topology может быть для одной
карты включена, для другой — нет (она опциональна, не критична для
геймплея, но критична для качества AI).

## Topology — навигационный граф зон

### Зачем нужно

Если бы pathfinding всегда работал tile-by-tile (A* по сетке тайлов),
поиск пути для большой карты был бы очень дорогим. Топология решает
это:

1. Карта разбита на N зон (макроблоки).
2. Между соседними зонами проложены связи с весами (стоимости).
3. Поиск пути на большой дистанции работает по этому графу:
   start zone → ... → end zone (быстро).
4. Tile-by-tile A* применяется только внутри зоны (мало тайлов,
   быстро).

Это **hierarchical pathfinding**, стандартный pattern для RTS с
большими картами.

### Lifecycle

- `TopologyCreate` — создать
- `TopologyBuild` — построить (зоны + связи) из карты
- `TopologyUpdate` (224 байт) — пересчитать после изменений
- `TopologyRecalcAllQuadTrees` — пересчитать spatial indexes
- `TopologyLoadFromFile / SaveToFile` — кэш (precomputed per-map)
- `IsTopologyExist` — есть ли топология у текущей карты

### Конфигурация

- `Get/SetMaxZoneSize` — макс. размер зоны (если зона > N тайлов, делится)
- `Get/SetZoneSize` — текущий размер
- `Get/SetConnectionRadius` — макс. расстояние для связи между зонами
- `Get/SetPosSearchRadius` — радиус поиска позиции в зоне
- `Get/SetBufferSize` — размер буфера для путей

### Приоритеты и quad-trees

- `Get/SetPathPriority`
- `Get/SetTopologyPriority`
- `Get/SetPathQuadTree(bool)` — использовать quadtree для путей
- `Get/SetTopologyQuadTree(bool)` — для топологии

### Pathfinding на графе

- `TopologyGetPath(...)` — найти путь
- `TopologyGetPathExt(...)` (144 байт, 6 callees) — расширенный
- `TopologyGetPathDistance` — только расстояние, без полного пути
- `TopologyGetPathAroundCollision` (127 байт) — путь, обходящий
  препятствие
- `TopologyGetPathToZone(...)` — путь к конкретной зоне
- `TopologyGetWeightPathFromZone` — взвешенный путь
- `TopologyGetZonesGraphDist` — кратчайшее расстояние в графе зон
- `TopologyGetZonesPath / GetZonesWeightPath` — путь как список зон

### Path tasks для объектов и групп

Топология может принимать задачи от GameObject'ов и Group'ов:

- `TopologyAddPathGameObjectByHandle(gohnd, ...)` — добавить GO в
  pathfind-очередь
- `TopologyAddPathGroupByHandle(grhnd, ...)` — то же для группы
- `TopologyClearPathGameObjects / ClearPathGroups` — очистить очереди

### Per-zone data

Каждая зона имеет:

- `TopologyGetZoneCenter(index)` (175 байт) — центр зоны
- `TopologyGetZoneExtents` (190 байт) — границы
- `TopologyGetZoneBuffer` (129 байт) — буферная зона
- `TopologyGetZoneRegion / Set` — region tag
- `TopologyGetZoneWeight / Set` — стоимость прохождения
- `TopologyGetZoneNeedPath / Set` — флаг «нужна path-пересборка»
- `TopologyGetZoneChecked / Set` — флаг «проверена»

### Соединения и соседи

- `TopologyGetZoneConnection(index, conn_index)` (210 байт, 3 callees) —
  N-я связь зоны
- `TopologyGetZoneConnectionDist` (211 байт) — её длина
- `TopologyGetZoneConnectionsCount` — сколько связей
- `TopologyGetZoneNeighbour / GetZoneNeighboursCount` — соседи

### Track points в зоне

В каждой зоне есть **trace points** (waypoints):
- `TopologyGetZoneTrackPointsCount(index)` (135 байт)
- `TopologyGetZoneTrackPointCoords(index, pt_index)` (236 байт — самая
  большая в bucket'е)

Это **детальная геометрия зоны** — точки, через которые проходят пути
внутри зоны.

### Lookup

- `TopologyGetZonesCount`
- `TopologyGetZoneIndex(x, y)` (144 байт) — зона по координате
- `TopologyGetZoneIndexByArrayIndices(i, j)` — зона по индексам
- `TopologyGetPositionInRegion` — позиция в region'е
- `TopologyGetDistValue(...)` (146 байт) — расстояние

## Terrain — визуальный слой

- `Get/SetTerrainVisible(bool)` — показывать ли terrain
- `Get/SetTerrainBordersVisible / Enabled / Step` — границы зон
- `TerrainBordersNormalize / TerrainBordersSmooth` — операции над
  границами
- `Get/SetTerrainColorMode / ColorData` (339 / 327 байт) — раскраска
  terrain'а (для overlay'ев, например, FOW)
- `Get/SetTerrainRayCastPrecison` — точность raycast'а

Это **только рендеринг и debug-overlay**. На геймплей не влияет.

## Map — данные и state карты

### Состояние карты (Init/Load/Save)

Каждая карта имеет 4 встроенных state'а в init-machine:

- `MapGetInitState()` — состояние инициализации
- `MapGetLoadState()` — загрузки
- `MapGetLoadFullState()` — полной загрузки
- `MapGetSaveState()` — сохранения

И отдельные геттеры:
- `GetMapInitMachineHandle` — SM handle инициализатора карты
- `MapGetInitMachineFileName` — имя файла init-скрипта
- `MapGetStateMachineStore / Reset` — stack store/reset state machine

### Info struct и stack

- `MapGetInfoStructStore` — сохранить info-struct карты
- `MapGetInfoStructReset` — сбросить
- `MapGetStackStore` — сохранить стек

Это интерфейс между **загруженной картой и хост-движком**: данные о
карте, версия, метаданные.

### Heights — runtime queries

Большие функции (всё runtime, не precomputed):

- `GetMapHeight(x, z)` (32 байт) — высота в точке
- `GetMapAverageHeight` (610 байт), `GetMapAverageHeightInRect` (423 байт)
- `GetMapMinHeight`, `MaxHeight` (620 байт каждая), `MinMaxHeight` (712 байт)
- Соответствующие `*InRect` варианты
- `GetMapAverageAngle` (**1085 байт — самая большая в map/_misc**) —
  средний угол поверхности
- `GetMapMinMaxAngle*` — углы

Эти функции анализируют heightmap, что объясняет их большие body sizes.
Используются для AI-решений («можно ли поставить здание здесь?»,
«какой угол откоса?»).

### Tiles

- `GetMapMostFrequentTile` (868 байт, 13 callees) — преобладающий тип
  тайла в области (используется в скриптах для определения «лесная это
  карта или степь»)
- `MapGetTileBlockByTileIndex` (94 байт)
- `MapGetTileIndexByTileBlock` (111 байт)
- `MapGetAngleByAxisX / Z` — угол наклона тайла

### Collision

- `GetMapCollisionTag(x, z)` (306 байт) — collision-тег по точке
- `GetMapCollisionTagInRadius` (426 байт) — в радиусе

«Collision tag» — это, видимо, **тип проходимости** ячейки: trees,
rocks, water, etc.

### Value bag

- `GetMap[Int/Float/Bool]Value / ValueInd` — типизированные значения

### Map RNG (уже разобрано)

- `GetMapGeneratorRandomKey` — см. `findings/systems/rng_implementation.md`

### Versioning

- `GetMapCoreVersion: Integer` — версия движка карты

## Архитектурные выводы

1. **Hierarchical pathfinding через Topology** — стандартный pattern,
   но **очень богато выставлен в DWS**. AI-скрипты могут запрашивать
   пути на уровне зон, без углубления в тайлы. Это **главное
   объяснение** почему AI в Cossacks может управлять сотнями юнитов
   без CPU-collapse'а.

2. **Topology — опциональна и precomputable**. `LoadFromFile/SaveToFile`
   значит, что для каждой карты топология может быть **прекомпилирована**
   и закэширована. Это объясняет почему первый запуск новой карты
   медленнее: топология строится в первый раз.

3. **Map heights и углы — runtime**. Это означает, что они **не**
   кэшируются (или кэшируются только в Topology zones). Скрипты,
   часто запрашивающие `GetMapAverageHeight`, дороги.

4. **`GetMapMostFrequentTile`** — отличный пример «query for AI
   decision making»: AI может определить «лесная карта» / «степь» /
   «горы» и адаптировать стратегию.

5. **Terrain — чисто визуальный**. Гэймплей-логика не зависит от того,
   что игрок видит. Можно `SetTerrainVisible(false)` без влияния
   на симуляцию.

6. **Map InitStateMachine** — каждая карта имеет собственный
   skript-init, который выполняется при загрузке. Это даёт map'мейкерам
   возможность кастомизировать поведение под конкретную карту
   (триггеры, миссии, специальные условия).

## Открытое

1. **Декомпилировать `TopologyBuild / TopologyUpdate`** — алгоритм
   построения зон. Это полезно для модов, которые меняют макро-настройки
   карты.
2. **Полный список `CollisionTag` значений** — нужно глянуть в коде,
   где они используются.
3. **Связь Topology с PathDataThread** — Topology поднимает задачи
   через `TopologyAddPathGameObject/Group`, а PathDataThread их
   выполняет. Цепочка не до конца разобрана.
4. **Формат файла Topology** (`*.top`?) — какой формат
   `SaveToFile/LoadFromFile`?

## Перекрёстные ссылки

- `findings/systems/pathfinding.md` — PathDataThread pool делает per-task work;
  Topology поставляет ему задачи на уровне зон.
- `findings/systems/ai_region.md` — AIRegion работает на той же карте, но это
  spatial trigger zones, не нав-граф. Разные системы.
- `findings/systems/rng_implementation.md` §3-§4 — MapGenerator seed
  определяет генерацию карты, после которой возможно построение
  Topology.
- Публичный `docs/recon/world/map/map_generation_pipeline.md` —
  генерация карты.
- Публичный `internals/engine/native_api.md` §2.4 — map RNG-streams.
