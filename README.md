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

Один `.c` на функцию. Шапка — машинно-сгенерированные метаданные
(адрес, имя, pascal-сигнатура, размер тела, вызывающие/вызываемые), дальше
декомпиляция из Ghidra. Группируем по подсистемам (`rng/`, `pathfinding/`,
`sync/`, ...). Источник истины — Ghidra-база; при изменении имён или
структур переэкспортировать.

### `findings/`

Одна `.md` на одну тему. Структура: TL;DR → карта адресов → разделы по
конкретным функциям/механизмам → выводы и открытые вопросы → перекрёстные
ссылки.

Текущий набор:
- `engine_overview.md` — карта движка верхнего уровня
- `decompilation_handbook.md` — как читать декомпиляцию, идиомы Delphi/Ghidra
- `rng_implementation.md` — закрытая тема: четыре независимых seed-хранилища, `Random` vs `RandomExt`, тонкости именования `SetRandomKey`
- `struct_layouts.md` — layout-ы ключевых структур (DMScriptRoot топ-горячие offsets, MapGenState, GlobalMapGenState). Дополняются точечно по подсистемам
- `cleanup_log.md` — журнал cleanup-проходов с примерами «до и после», self-correction по интерпретации RNG, план на следующие проходы

### `tooling/`

Единый источник истины для Ghidra-скриптов. Копии в
`~/ghidra_scripts/` и `C:/re/ghidra/Ghidra/Features/Base/ghidra_scripts/` —
**мирроры**. При правке любого скрипта здесь — нужно
синхронизировать копии (см. §«Поток работы» ниже).

| Файл | Назначение |
|---|---|
| `AnnotateCossacksNative.py` | Pass 1: расставляет labels на signature-строки в .rdata |
| `AnnotateCossacksNativeP2.py` | Pass 2: через xref'ы переименовывает реальный код функций |
| `CleanupDWSNatives.py` | Cleanup: для 4856 DWS native ставит `__stdcall`, типы и имена параметров, тип возврата — превращает декомпиляции из шума в читаемый C |
| `NameKnownAnonymous.py` | Назначает осмысленные имена анонимным `FUN_xxxxxxxx`, которые мы опознали (`GetDMScriptRoot`, `GetPlayersCollection`, `_System_Random`, RTL Int64-хелперы). Дополнять по мере наименования новых |
| `TypeRTLHelpers.py` | Назначает сигнатуры RTL Int64-хелперам с `__register` convention и `undefined4` return type (важно не `long long` — провоцирует Ghidra на странные cast'ы) |
| `ResetRTLHelpers.py` | Откатывает типизацию RTL обратно к default — на случай если что-то пошло не так с TypeRTLHelpers. В стандартном workflow не нужен, оставлен для документации |
| `ListCallingConventions.py` | Утилита-проба: показывает доступные calling convention'ы в проекте (так зафиксировали, что default для этой PE32 — `__register`) |
| `ExportDWSFunctions.py` | Выгружает `derived/named_functions.json` — индекс именованных функций для query/поиска |
| `ExportAnonymousCandidates.py` | Выгружает `derived/anonymous_candidates.json` — топ-500 ещё анонимных FUN_xxxxxxxx с эвристикой «callers + body_size», источник для следующих кандидатов в `NameKnownAnonymous.py` |
| `CategoriseNamedFunctions.py` | Кластеризует 5619 именованных функций по name-prefix в 145 бакетов / 70 топ-папок. Результат — `derived/function_categories.json` |
| `TypeStructs.py` | Определяет partial-struct'ы в Ghidra `/Cossacks/` (сейчас: `MapGenState`, `GlobalMapGenState`). Не auto-применяется к переменным — это отдельная операция. Дополняется по мере раскопок |
| `DecompileAll.py` | Bulk-декомпиляция всех 5619 функций в `decompiled/<bucket>.c` (один `.c` на категорию, с TOC). Используется как массовый refresh после cleanup-проходов |
| `DecompileByName.py` | Batch-декомпиляция по списку имён в `decomp/` |
| `run_decompile.bat` | Headless-launcher для DecompileByName.py против `_ro` мирора |
| `snapshot_ghidra.bat` | Снимок живого Ghidra-проекта в `C:/re/snapshots/` (вне репо) |
| `sample_request.txt` | Пример формата request-файла для DecompileByName.py |

### `derived/`

Канонические машинные артефакты, которые имеет смысл держать в репо
(не пере-генерируются мгновенно, переживают сессии):

| Файл | Размер | Источник | Зачем |
|---|---|---|---|
| `named_functions.json` | ~1.2 MB | `ExportDWSFunctions.py` против Ghidra-базы | Индекс всех ~5620 именованных функций (имя, адрес, размер, plate-comment, callers). Я по нему фильтрую/ищу при выборе следующих целей декомпиляции. |
| `anonymous_candidates.json` | ~150 KB | `ExportAnonymousCandidates.py` против Ghidra-базы | Топ-500 ещё анонимных `FUN_xxxxxxxx`, отсортированных по эвристике «callers + body_size». Источник кандидатов на следующие имена в `NameKnownAnonymous.py`. |
| `cossacks_idr.map` | ~1.3 MB | IDR против `cossacks.exe` | Borland-MAP с именами RTL и WinAPI-импортов. Полезно для опознания вызовов в декомпиляции и потенциально для импорта в Ghidra. |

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

1. **Выбрать функции** — посмотреть `derived/named_functions.json`,
   собрать 10–30 имён по теме.
2. **Записать в request** — `C:\re\out\decompile_request.txt`, одно
   имя на строку.
3. **Запустить headless** — `tooling/run_decompile.bat`. Идёт против
   `C:\re\projects_ro\`, не конфликтует с GUI.
4. **Перенести в репо** — `mv C:\re\out\decomp\*.c
   decompiled/<subsystem>/`.
5. **Написать finding** — `findings/<topic>.md` по шаблону из
   `decompilation_handbook.md` §9.
6. **Закоммитить** — `git commit -m "topic: ..."`.

### Пересинхронизация `_ro` мирора

После заметных правок в живом Ghidra-проекте (rename'ы, типизация
структур, кастомные комментарии):

```bash
rm -rf C:/re/projects_ro/* && cp -r C:/re/projects/* C:/re/projects_ro/
rm -f C:/re/projects_ro/*.lock C:/re/projects_ro/*.lock~
```

### Синхронизация tooling/ копий

Если правил `tooling/*.py`, обнови мирроры:

```bash
cp C:/projects/other/cossacks-deep/tooling/*.py C:/Users/stasi/ghidra_scripts/
cp C:/projects/other/cossacks-deep/tooling/*.py C:/re/ghidra/Ghidra/Features/Base/ghidra_scripts/
```

### Снапшот живого Ghidra-проекта

`tooling/snapshot_ghidra.bat` (закрыть GUI перед запуском). Создаёт
`C:\re\snapshots\<datestamp>\` со всем содержимым `projects/`. Эти
снапшоты вне репо.

## Восстановление с нуля

Если потерян живой Ghidra-проект (`C:\re\projects\`), а снапшота нет.
Прогоняется через headless по очереди (закрыть Ghidra GUI):

1. Создать пустой проект в `C:\re\projects\`, импортировать
   `cossacks.exe`, auto-analyze (~3 мин). Можно вручную через GUI,
   можно через `analyzeHeadless ... -import`.
2. `tooling/AnnotateCossacksNativeP2.py` — именует 4854 / 4856 DWS native
   через паттерн регистрации MOV ECX/EDX.
3. `tooling/CleanupDWSNatives.py` — выставляет `__stdcall`, типы и имена
   параметров, тип возврата.
4. `tooling/NameKnownAnonymous.py` — именует 7 анонимных функций
   (`GetDMScriptRoot`, `GetPlayersCollection`, RTL Int64 хелперы,
   `_System_Random`).
5. `tooling/TypeRTLHelpers.py` — назначает сигнатуры RTL Int64-хелперам.
6. `tooling/ExportDWSFunctions.py` — пересобирает
   `derived/named_functions.json`.
7. `tooling/ExportAnonymousCandidates.py` — пересобирает
   `derived/anonymous_candidates.json` (источник кандидатов на
   следующие наименования).

Полный цикл — ≈5 минут. Подробности и журнал — в `findings/cleanup_log.md`.

## Язык

Все документы — **на русском**. Технические термины (RTTI, vtable, RVA,
LCG, xref) остаются как есть. Имена функций и адреса — латиницей и
шестнадцатеричные. См. также `findings/decompilation_handbook.md` про
стиль и соглашения.
