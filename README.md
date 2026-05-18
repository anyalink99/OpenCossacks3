# cossacks-deep

Закрытое рабочее пространство для глубокого reverse-engineering движка
Cossacks 3.

## Не для публикации

Здесь лежат декомпиляции из `cossacks.exe` и производные от них заметки.
Cossacks 3 — закрытый коммерческий продукт компании GSC Game World.
Публикация декомпилированного кода даёт повод для DMCA. Всё держим локально.

Публичный компаньон (`c:/projects/other/cossacks`) содержит только
наблюдаемое поведение, формулы и анализы открытых скриптов из
`data/scripts/`. Всё, что требует чтения бинаря, живёт здесь.

## Структура репо

```
README.md                этот файл — карта репо и поток работы
.gitignore               исключает Ghidra-проекты, лог-файлы, snapshots/
decompiled/              сырые .c-выгрузки из Ghidra, по подсистемам
findings/                рукописные заметки по конкретным механизмам
tooling/                 Ghidra-скрипты, headless-launcher'ы, шаблоны
derived/                 канонические машинные артефакты RE
```

### `decompiled/`

Декомпиляции из Ghidra, агрегированные по нескольким схемам — все
машинно-генерёные `DecompileAll.py`. Каждая функция начинается баннером
с адресом / размером / callers / callees.

| Подкаталог / файл | Содержимое | Источник |
|---|---|---|
| `<bucket>.c` (например `topology.c`, `path.c`) | **Именованные** функции данного бакета (имя по `derived/function_categories.json`). ~145 файлов. | `DecompileAll.py` фаза 1 |
| `_anonymous/<addr_prefix>.c` (`0040.c`, `0050.c`, …) | **Анонимные** `FUN_xxxxxxxx`, бакетированные по высоким 16 битам адреса. ~10 файлов, ~15 K функций. Закрывает «где у нас хранятся анонимные?» — теперь они тут, можно грепать. | `DecompileAll.py` фаза 2 |
| `_scratch/<name>.c` | Архив ad-hoc запросов, выполненных через `DecompileByName.py`. Когда я даю имя `FUN_xxx → _Something`, исходный анонимный snapshot сохраняется тут. Накапливается. | `DecompileByName.py` (зеркалит из `C:\re\out\decomp\`) |

Источник истины — Ghidra-база; при заметных изменениях имён —
переэкспортировать через `DecompileAll.py`. Apply_all этого **не**
делает (медленно), запускается отдельно.

### `findings/`

Одна `.md` на одну тему. Структура: TL;DR → карта адресов → разделы по
конкретным функциям/механизмам → выводы и открытые вопросы → перекрёстные
ссылки.

Текущий набор (по тематическим группам):

**Меta / справочники (читать первым в новой сессии):**
- `decompilation_handbook.md` — как читать декомпиляцию, идиомы Delphi/Ghidra
- `engine_overview.md` — карта движка верхнего уровня
- `struct_layouts.md` — layout-ы ключевых структур (TGameObject, TPlayer, TStateMachine, TGroup, TBehaviour, TAIRegion, TTopology, TCadencer, MapGenState и др.)
- `vtables.md` — что лежит по конкретным offset'ам VMT для часто встречающихся классов (`vmt[+0x30]` = Progress у TGameObject и т.п.)
- `cleanup_log.md` — журнал cleanup-проходов с примерами «до и после»

**Закрытые подсистемы:**
- `rng_implementation.md` — четыре независимых seed-хранилища, `Random` vs `RandomExt`
- `threading_model.md` — все 7 TThread descendants в exe + CPU-нагрузка
- `collision_and_cadencer.md` — TCadencer, per-tick loop, «quantum tunneling» на слабых ПК
- `pathfinding.md` — двухуровневый pathfind (zone-graph + bypass map), walkability predicate, «юниты в воду»
- `record_sync.md` — RecordManager + PackedFloat + sync packet format
- `state_machine.md` — TStateMachine, как state-handler'ы исполняются
- `group_squad.md` — TGroup, отрядная логика
- `behaviour_components.md` — class registry + per-class virtual methods
- `ai_region.md` — TAIRegion
- `world_topology_terrain_map.md` — terrain grid, world coordinates
- `camera_system.md` — TCamera + tracks
- `gui_event_dispatch.md` — GUI event pipeline
- `stretch_formation.md` — boid-style formation logic

### `tooling/`

Единый источник истины для Ghidra-скриптов. Копии в
`~/ghidra_scripts/` и `C:/re/ghidra/Ghidra/Features/Base/ghidra_scripts/` —
**мирроры**. При правке любого скрипта здесь — нужно
синхронизировать копии (см. §«Поток работы» ниже).

| Файл | Назначение |
|---|---|
| **Bootstrapping (запускать единожды на свежем проекте):** | |
| `AnnotateCossacksNative.py` | Pass 1: расставляет labels на signature-строки в .rdata |
| `AnnotateCossacksNativeP2.py` | Pass 2: через xref'ы переименовывает реальный код 4856 DWS native |
| `CleanupDWSNatives.py` | Cleanup: для 4856 DWS native ставит `__stdcall`, типы и имена параметров, тип возврата |
| **Mutating (применяются регулярно после правки):** | |
| `NameKnownAnonymous.py` | Назначает осмысленные имена анонимным `FUN_xxxxxxxx` (~120 entries) |
| `TypeStructs.py` | Определяет partial-struct'ы в Ghidra `/Cossacks/` (TGameObject, TPlayer, TStateMachine, TGroup, TBehaviour, TAIRegion, TTopology, TCadencer, …) |
| `TypeRTLHelpers.py` | Назначает сигнатуры RTL + ValidateXxxHandle → возвращают типизированные `TXxx*` для автоматической propagation полей в callers |
| **Exporting (генерируют `derived/`):** | |
| `ExportDWSFunctions.py` | `derived/named_functions.json` — все ~5732 именованные функции с n_callers/n_callees/plate |
| `ExportAnonymousCandidates.py` | `derived/anonymous_candidates.json` — топ-500 ещё анонимных `FUN_xxxxxxxx` с эвристикой |
| `CategoriseNamedFunctions.py` | `derived/function_categories.json` — bucket-классификация по name-prefix |
| `ExportXrefs.py` | `derived/xrefs.json` — call graph для всех 20992 функций (caller/callee имена) |
| `BuildFunctionIndex.py` | `derived/functions.md` — browsable markdown index по бакетам (CPython, без Ghidra) |
| `DetectVtableCalls.py` | `derived/vtable_calls.md` — частотная карта `(**(code **)(*X + 0xNN))()` паттернов в декомпиляциях; помогает заметить vtable-слоты которых ещё нет в `findings/vtables.md` (CPython) |
| **Decompilation:** | |
| `DecompileAll.py` | Bulk-декомпиляция всех именованных функций в `decompiled/<bucket>.c` (с TOC) |
| `DecompileByName.py` | Batch-декомпиляция по списку имён из `C:\re\out\decompile_request.txt` → `C:\re\out\decomp\` |
| **Утилиты + orchestration:** | |
| `apply_all.bat` | **Единая точка входа.** Прогоняет в правильном порядке: NameKnown → TypeStructs → TypeRTLHelpers → все Export* → BuildFunctionIndex. Пишет в `derived/`. Если запустить с `sync` — сначала robocopy live → `_ro`. |
| `run_decompile.bat` | Headless-launcher для DecompileByName.py против `_ro` мирора |
| `snapshot_ghidra.bat` | Снимок живого Ghidra-проекта в `C:/re/snapshots/` (вне репо) |
| `ResetRTLHelpers.py` | Откатывает типизацию RTL — для отладки TypeRTLHelpers |
| `ListCallingConventions.py` | Утилита-проба: показывает доступные calling convention'ы |
| `sample_request.txt` | Пример формата request-файла для DecompileByName.py |

### `derived/`

Канонические машинные артефакты, которые имеет смысл держать в репо
(не пере-генерируются мгновенно, переживают сессии):

| Файл | Размер | Источник | Зачем |
|---|---|---|---|
| `named_functions.json` | ~1.4 MB | `ExportDWSFunctions.py` | Индекс всех ~5700 именованных функций (имя, адрес, размер, plate, n_callers, n_callees). Машинно-читаемая база для остальных derived'ов. |
| `function_categories.json` | ~1.2 MB | `CategoriseNamedFunctions.py` | Bucket-классификация (top/sub) по name-prefix. ~150 бакетов. |
| `xrefs.json` | ~5.4 MB | `ExportXrefs.py` | Call graph: для каждой функции — список имён callers + callees. Замещает «давай декомпилируем ещё раз чтобы посмотреть кто зовёт». |
| `functions.md` | ~880 KB | `BuildFunctionIndex.py` (CPython) | Browsable markdown index по бакетам. Открывается в любом MD-viewer, поиск через grep. |
| `anonymous_candidates.json` | ~165 KB | `ExportAnonymousCandidates.py` | Топ-500 ещё анонимных `FUN_xxxxxxxx`, отсортированных по «callers + body_size». Источник кандидатов в `NameKnownAnonymous.py`. |
| `cossacks_idr.map` | ~1.3 MB | IDR против `cossacks.exe` | Borland-MAP с именами RTL и WinAPI-импортов. |

**Не лежит здесь, потому что живёт в публичном репо:**
- `derived/dws_native_signatures.json` (2.8 MB) — pascal-сигнатуры
  4856 native. Это **public API**, описывает что движок выставляет в
  открытые скрипты. Сами скрипты с этими именами лежат в
  `data/scripts/`, так что сигнатуры публичны по определению. Источник
  правды — `parser/engine_recon/extract_dws_signatures.py` в публичном
  репо; аннотаторы здесь читают этот файл по абсолютному пути.

## Внешние ресурсы (вне репо, но критичные)

```
C:\re\ghidra\                     ← Ghidra 12.1 PUBLIC (инструмент, ~1.5 GB)
C:\re\idr\                        ← IDR (инструмент, ~5 MB)
C:\re\projects\                   ← живой Ghidra-проект (~200 MB)
C:\re\projects_ro\                ← read-only mirror живого (~200 MB)
C:\re\snapshots\                  ← датированные снапшоты (вне git, не в репо)
C:\re\out\                        ← scratch: decompile_request.txt, decomp/
```

Ghidra-проекты не в git: 200 MB бинарного блоба, меняется при каждом
открытии. Восстановимость: при потере живого проекта можно регенерировать
за ~5 минут (см. §«Восстановление с нуля»). Снапшоты — для защиты
ручных правок (rename'ы структур, кастомные комментарии), которые Pass-2
не воспроизводит.

## Поток работы

### Стандартный цикл: «понять подсистему X»

1. **Найти функции** — открой `derived/functions.md`, ищи по теме или по
   bucket'у (`topology`, `path`, `state/machine`, …). Альтернативно
   grep по `derived/named_functions.json`.
2. **Понять зависимости** — для интересной функции глянь в
   `derived/xrefs.json` чтобы увидеть callers/callees, прежде чем
   тратить декомпиляцию.
3. **Записать в request** — `C:\re\out\decompile_request.txt`, одно
   имя на строку.
4. **Запустить headless** — `tooling/run_decompile.bat`. Идёт против
   `C:\re\projects_ro\`, не конфликтует с GUI.
5. **Прочитать `C:\re\out\decomp\*.c`**.
6. **Назвать новые функции** — добавить entry в `NameKnownAnonymous.py`.
   Поля структур — в `TypeStructs.py`. Сигнатуры — `TypeRTLHelpers.py`.
7. **Применить + переэкспортировать** — `tooling/apply_all.bat`. Это
   обновит `derived/` (включая `functions.md` и `xrefs.json`) с
   новыми именами.
8. **Написать finding** — `findings/<topic>.md` по шаблону из
   `decompilation_handbook.md` §9. Сослаться на `vtables.md` и
   `struct_layouts.md` при новых открытиях по vtable/полям.
9. **Закоммитить** — `git commit -m "topic: ..."`.

### Стандартная пересборка после правки `tooling/`

**Один шаг:**

```bash
"C:/projects/other/cossacks-deep/tooling/apply_all.bat"
```

Прогоняет все 8 шагов (NameKnown → TypeStructs → TypeRTLHelpers → все
Export'ы + BuildFunctionIndex). ~2-3 минуты. Работает на `_ro` мирore,
живой проект не трогает.

> **Важное замечание.** `apply_all` обновляет **состояние Ghidra-проекта
> и индексы в `derived/`**, но **не пересоздаёт `decompiled/*.c`**.
> Эти .c-снимки — heavy artefact: они генерятся отдельным
> `DecompileAll.py` (15-25 минут на 21 K функций). После крупных правок
> типов/сигнатур (когда хочется увидеть как cleanup отразился на
> читабельности кода в репо) — запускай явно:
>
> ```bash
> "C:/re/ghidra/support/analyzeHeadless.bat" "C:/re/projects_ro" cossacks \
>   -process cossacks.exe -noanalysis \
>   -scriptPath "C:/projects/other/cossacks-deep/tooling" \
>   -postScript DecompileAll.py
> ```
>
> Без этого `derived/field_offsets.md` и `derived/vtable_calls.md` будут
> мерить stale snapshot, не текущее состояние.

Если перед apply нужно синкнуть live → `_ro` (например, ты делал
ручные правки в GUI):

```bash
"C:/projects/other/cossacks-deep/tooling/apply_all.bat" sync
```

Это сначала robocopy'нет `C:\re\projects\` → `C:\re\projects_ro\`, а
потом погонит обычный цикл. Требует чтобы Ghidra GUI был закрыт (lock
проверяется автоматически).

### Снапшот живого Ghidra-проекта

`tooling/snapshot_ghidra.bat` (закрыть GUI перед запуском). Создаёт
`C:\re\snapshots\<datestamp>\` со всем содержимым `projects/`. Эти
снапшоты вне репо.

## Восстановление с нуля

Если потерян живой Ghidra-проект (`C:\re\projects\`) и снапшота нет.
Закрыть Ghidra GUI, затем:

1. Создать пустой проект в `C:\re\projects\`, импортировать
   `cossacks.exe`, auto-analyze (~3 мин — вручную через GUI или
   `analyzeHeadless ... -import`).
2. `tooling/AnnotateCossacksNative.py` (Pass 1) — labels на
   signature-строки в .rdata.
3. `tooling/AnnotateCossacksNativeP2.py` (Pass 2) — переименовывает
   4854 / 4856 DWS native через xref-паттерн MOV ECX/EDX.
4. `tooling/CleanupDWSNatives.py` — `__stdcall` + типы параметров + тип
   возврата для DWS native.
5. **`tooling/apply_all.bat`** — единым прогоном:
   `NameKnownAnonymous → TypeStructs → TypeRTLHelpers → все Export*
   → BuildFunctionIndex`. Все наши осмысленные имена + структуры +
   индексы за один заход.

Полный цикл — ≈10 минут. Подробности и журнал — в `findings/cleanup_log.md`.

## Quick-reference: «где это лежит?»

| Нужно | Куда |
|---|---|
| Имя функции по адресу | `derived/named_functions.json` (jq/grep) |
| Все функции в bucket'е | `derived/functions.md` (browsable) |
| Кто зовёт X / что X зовёт | `derived/xrefs.json` (по имени → callers/callees) |
| Какие FUN_xxx стоит назвать дальше | `derived/anonymous_candidates.json` |
| Layout структуры TXxx | `findings/struct_layouts.md` |
| Что значит `vmt[+0xNN]` | `findings/vtables.md` |
| Сама декомпиляция функции | `decompiled/<bucket>.c` (one-shot: `tooling/run_decompile.bat`) |
| Полная картина подсистемы | `findings/<topic>.md` |

## Язык

Все документы — **на русском**. Технические термины (RTTI, vtable, RVA,
LCG, xref) остаются как есть. Имена функций и адреса — латиницей и
шестнадцатеричные. См. также `findings/decompilation_handbook.md` про
стиль и соглашения.
