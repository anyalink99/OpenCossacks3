# Журнал cleanup-проходов

Здесь фиксируем каждый раз, когда мы прогоняем массовую типизацию /
переименование / структурирование Ghidra-базы. Цель: чтобы при
восстановлении проекта с нуля можно было воспроизвести **то же
состояние знания**, а не только базовый Pass-2 набор имён.

Каждая запись — что сделано, какими скриптами, какой эффект до/после
на примере.

## 2026-05-18 (поздний) — Инфра-капстоун: измерения, cascade-typing, vtable structs

Серия сессий по «причёсыванию шума» в декомпиляциях + установка
базы для тематических раскопок без re-discovery workflow'а.

### Главное событие — cascade `GetDMScriptRoot → DMScriptRoot*`

Одной правильной сигнатурой убрали **38.1% raw field accesses** в
названных декомпиляциях (6132 → 3795). Конкретно `+0x4c`
(`DMScriptRoot.submanager`) упал с 2201 до 102 occurrences. Это
валидировало стратегию «типизируй корневые getter'ы — остальное
распространяется само».

Дальнейшие типизации (TCollection_Internal struct + 6 сигнатур)
дали ещё -1.8%. Easy cascade'ы saturated, дальше прогресс per-theme.

### Добавлено

**Tooling:**
- `apply_all.bat` — единая точка входа: NameKnown → TypeStructs →
  TypeRTLHelpers → 4 export'а → ExportGlobalRefs → BuildFunctionIndex
  (9 шагов, 2-3 мин). Заменяет ручную последовательность headless'ов.
- `DetectFieldOffsets.py` + `derived/field_offsets.md` — частотная
  карта raw `*(type *)(... + 0xNN)` паттернов.
- `DetectVtableCalls.py` + `derived/vtable_calls.md` — то же для
  vtable-вызовов.
- `ExportGlobalRefs.py` + `derived/data_globals.json` — top-500
  DAT-globals по refcount (7397 всего).
- `ExportXrefs.py` + `derived/xrefs.json` — call graph.
- `BuildFunctionIndex.py` + `derived/functions.md` — browsable
  markdown индекс по бакетам.

**Новые typed structs в `/Cossacks/`:**
- TGameSubManager (cadencer, record_mgr, players, mapgen, MapRequest).
- TRecordManager (write_stream/read_stream).
- TCollection_Internal (cossacks-specific TList: +8 items, +0xc count,
  +0x10 cap, +0x14 grow).
- TGameObject_VTable / TBehaviour_VTable / TThread_VTable — populated.
- TStateMachine_VTable / TPlayer_VTable / TAIRegion_VTable — skeleton.

**Сигнатуры (TypeRTLHelpers):**
- `GetDMScriptRoot → DMScriptRoot*` (THE cascade)
- `GetPlayersCollection(TGameSubManager*)`
- `_Collection_*` family — все принимают `TCollection_Internal*`

**Найдено + названо ~40 анонимных функций** (RTL helpers, Collection
family, vector ops, _TGameObject children helpers, TThread descendants,
Topology phases). Покрытие: 5732 → 5769 (+37).

**Decompiled state:**
- 26 MB декомпиляций в репо (15 326 анонимных в `_anonymous/<addr>.c`,
  все 5769 именованных в bucket'ах, `_scratch/` архив запросов).
- DecompileAll прогнан дважды для refresh.

**Findings docs (новые/обновлённые):**
- `findings/meta/global_state.md` — навигационный хаб DMScriptRoot +
  DAT-globals + VMT-адреса; footnote про TdwsUnit framework (по
  DWScript source `dwsComp.pas`).
- `findings/meta/vtables.md` — описание заполненных + skeleton vtable
  struct'ов.
- `findings/meta/data_globals_registry.md` — roadmap для именования globals.
- `findings/meta/decompilation_handbook.md` §11 — методология именования
  FUN_xxx (6 сигналов, anti-patterns, iteration policy).
- `findings/systems/threading_model.md`, `findings/systems/collision_and_cadencer.md`,
  `findings/systems/pathfinding.md` (extended) — три тематических deep-dive'а
  закрыли вопросы по нагрузке ядер, quantum tunneling, юнитам в воду.

### Что НЕ удалось

- **Big-bang noise reduction после первого cascade'а** — easy gains
  кончились. Следующие проходы дают -2..-5% за typing batch.
- **DAT_xxx massive naming** — это per-symbol работа. Сделана
  только инфра + 7 опознанных глобалов; top-30 candidates в
  `data_globals_registry.md` как roadmap.
- **Точная типизация TdwsUnit полей (+0x0..+0x4b)** — без version-
  matched DWS-сборки точные byte offset'ы не воспроизвести; не нужно
  для gameplay-анализа.

### Метрика читабельности

- Named functions: 5732 → **5769** (27.4% coverage).
- Typed structs: 9 → **17** (вкл. 6 vtable struct'ов).
- Raw field accesses в named bucket'ах: **6132 → 3728 (-39.2%)**.
- `apply_all.bat` атомарно собирает всё за 2-3 минуты.

### Готовность к тематическим раскопкам

Инфра в состоянии где **любая тематическая сессия не требует prep-work**:
выбираешь тему → `run_decompile.bat` → анализ → правки в
`NameKnownAnonymous.py` / `TypeStructs.py` → `apply_all.bat` → коммит.
Per-session наименование структур и vtable-слотов происходит как
побочный продукт самой раскопки.


## 2026-05-18 — Первый cleanup-проход + self-correction по RNG

Большая инфраструктурная сессия в два захода. Сначала — типизация
4856 DWS native, потом — наименование RTL-хелперов и singleton'а
DMScript. Параллельно — две итерации интерпретации RNG: первая
оказалась неверной, вторая — финальная.

### Что в итоге сделано

1. **`tooling/CleanupDWSNatives.py`** — типизировал 4854 из 4856
   DWS native функций:
   - calling convention `__stdcall` (DWS native — это callback'и,
     зовутся DWS-движком, который кладёт аргументы на стек);
   - типы параметров из Pascal-сигнатур (`Integer → int`,
     `Float → float`, `Boolean → bool`, `String → char*`,
     `var X → X*`, `out X → X*` и т. д.);
   - имена параметров из сигнатур (`key`, `randkey0`, `randkey1`,
     `playerhandle` вместо `param_1`, `in_stack_00000004`);
   - типы возврата (`function ... : Float` → `float`,
     `function ... : Integer` → `int`, `procedure ...` → `void`).
2. **`tooling/NameKnownAnonymous.py`** — назвал 7 анонимных функций,
   которые встречаются в большинстве native:
   - `0x00705944` → **`GetDMScriptRoot`** (singleton TdwsUnit «DMScript»)
   - `0x00705dbc` → **`GetPlayersCollection`** (геттер players-collection
     поля из суб-менеджера)
   - `0x00406718` → `_System_Mul64` (Delphi RTL 64-bit mul)
   - `0x004067b8` → `_System_Add64` (Delphi RTL 64-bit add)
   - `0x008484ac` → `_System_PackInt64` (Delphi RTL 2×32 → Int64)
   - `0x008484d0` → `_System_UnpackInt64` (Delphi RTL Int64 → 2×32)
   - `0x00403a28` → `_System_Random` (Delphi RTL System._Random)
3. **`tooling/TypeRTLHelpers.py`** — типизировал 5 RTL-хелперов с
   умеренной точностью: `__register` calling convention, тип возврата
   `undefined4` (НЕ `long long` — это провоцировало Ghidra на странные
   `(longlong *)` cast'ы), `int` параметры. High-half от Int64 показывается
   через `extraout_EDX` в callers, что точно отражает EDX:EAX-возврат.
4. **`tooling/ExportAnonymousCandidates.py`** — собирает топ-500 ещё не
   именованных функций (FUN_xxxxxxxx), отсортированных по эвристике
   «callers + body_size». Результат — `derived/anonymous_candidates.json`.
   Используется для выбора следующих кандидатов на ручное наименование.

### Self-correction по RNG

**Первая итерация** (утром 18 мая) построила модель «`Random` и `RandomExt`
делят общий 64-битный seed `DAT_009048d4/d8`». Это привело к серии
«Поправлено по RE»-блоков в публичном `internals/engine/rng_implementation.md`
и переписанной таблице в `native_api.md` §2.4.

**Откуда взялась ошибка:** я увидел, что `SetRandomKey` пишет в
`DAT_009048d4`, а `RandomExt` оттуда читает. Затем предположил, что
`_System_Random` (которая на тот момент ещё не была декомпилирована,
только именована) тоже использует ту же ячейку. Спекулятивно. Не
проверил.

**Что показала декомпиляция (вечером того же дня):**

```c
void _System_Random(void) {
  DAT_008f2008 = DAT_008f2008 * 0x8088405 + 1;
  return;
}
```

`_System_Random` мутирует **другую** глобальную — `DAT_008f2008`. Это
стандартный Delphi `System.RandSeed`, не связанный с расширенным
seed'ом `DAT_009048d4`. То есть `Random()` и `RandomExt()` действительно
**на разных seed'ах**, как и говорила оригинальная модель.

**Откат и финальная версия:**
- Публичный `../systems/rng_implementation.md`: убраны «Поправлено по RE»-блоки в
  §3, §4, §7, §8. Восстановлена корректная модель «4 независимых
  seed-хранилища». Добавлен «История правок» блок с честным признанием.
- Публичный `native_api.md` §2.4: таблица переписана обратно к 4
  хранилищам (System.RandSeed / расширенный 64-бит / MapGen /
  GlobalMapGen).
- Публичный `determinism_audit.md` §1: блок-предупреждение перефразирован:
  seed'ы у `Random` и `RandomExt` **разные**.
- Приватный `findings/systems/rng_implementation.md`: полностью переписан с
  финальной картиной (адреса, цепочки, формула `seed * 0x8088405 + 1`
  для Delphi-LCG). Сохранена «История правок» секция чтобы при
  будущих изменениях можно было понять, как мы дошли до текущего
  состояния.

**Что это значит для дальнейшего:** прежде чем «синхронизировать
публичный с RE-валидацией», нужно декомпилировать конкретные функции,
а не догадываться по именам соседних. Особенно когда у функции
«говорящее» имя вроде `_System_Random` — оно может ввести в
заблуждение, если фактическое тело не проверено.

### Безопасность

- Snapshot до прохода: `C:\re\snapshots\2026-05-18_01-21\` (201 MB).
- Все три скрипта (`Cleanup`, `NameKnown`, `TypeRTL`) — идемпотентные:
  повторный прогон не ломает уже применённое (просто перезаписывает
  теми же значениями).
- 2 функции из 4856 не найдены (известные дубликаты Pass-2; <0.05%).
- `ResetRTLHelpers.py` (специальный скрипт) пригодился внутри сессии
  для отката плохого типизирования (`long long` создавал странные
  cast'ы); в финальном workflow он не нужен, оставлен для документации.

### Эффект — пример «до и после»

#### `SetRandomKey`

Было:

```c
void SetRandomKey(void)

{
  int in_stack_00000004;

  DAT_009048d4 = in_stack_00000004;
  DAT_009048d8 = in_stack_00000004 >> 0x1f;
  return;
}
```

Стало:

```c
void __stdcall SetRandomKey(int key)

{
  DAT_009048d4 = key;
  DAT_009048d8 = key >> 0x1f;
  return;
}
```

#### `Random`

Было:

```c
void Random(void)

{
  FUN_00403a28();
  return;
}
```

Стало:

```c
float __stdcall Random(void)

{
  float fVar1;

  fVar1 = (float)_System_Random();
  return fVar1;
}
```

#### `SetMapGeneratorRandomKey`

Было:

```c
void SetMapGeneratorRandomKey(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;

  uVar1 = FUN_008484ac(in_stack_00000004,in_stack_00000008);
  iVar2 = FUN_00705944();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
  return;
}
```

Стало:

```c
void __stdcall SetMapGeneratorRandomKey(int randkey0,int randkey1)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;

  uVar1 = _System_PackInt64(randkey0,randkey1);
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
  return;
}
```

Видно сразу:
- Параметры — `randkey0`, `randkey1` вместо `in_stack_*`.
- `GetDMScriptRoot` вместо `FUN_00705944` — точное имя singleton'а
  TdwsUnit «DMScript».
- `_System_PackInt64` вместо `FUN_008484ac` — понятно, что упаковываем
  две половины в Int64.

#### `RandomExt`

Было:

```c
void RandomExt(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int extraout_EDX;
  undefined4 extraout_EDX_00;

  uVar1 = FUN_00406718(0xfc0d,0,param_3,DAT_009048d4,DAT_009048d8);
  DAT_009048d4 = FUN_004067b8(uVar1 + 0x3c6ef35f,
                              extraout_EDX + (uint)(0xc3910ca0 < uVar1));
  DAT_009048d8 = extraout_EDX_00;
  return;
}
```

Стало:

```c
float __stdcall RandomExt(void)

{
  uint uVar1;
  int in_ECX;
  int extraout_EDX;
  undefined4 extraout_EDX_00;

  uVar1 = _System_Mul64(0xfc0d,0,in_ECX,(int)DAT_009048d4,DAT_009048d8);
  DAT_009048d4 = (float)_System_Add64(uVar1 + 0x3c6ef35f,
                                       extraout_EDX + (uint)(0xc3910ca0 < uVar1));
  DAT_009048d8 = extraout_EDX_00;
  return DAT_009048d4;
}
```

- Тип возврата `float` (был `void`).
- `_System_Mul64` / `_System_Add64` названы.
- Безпараметровая сигнатура `RandomExt(void)` корректна (по pascal-сигнатуре).
- Видны константы LCG: множитель `0xfc0d`, инкремент `0xC3910CA0_3C6EF35F`.
- `extraout_EDX` корректно отражает high-half от Int64-возвратов.

### Какие шумы остались (и почему)

- `undefined4 uVar1`, `undefined4 extraout_EDX_00` — это про возврат
  64-битных функций (`_System_PackInt64`, `_System_Add64`). Точная
  типизация `long long` создавала странные cast'ы в callers
  (`(longlong *)0xfc0d`), что хуже. Текущее `undefined4 + extraout_EDX`
  паттерн — это **правильное** Ghidra-представление EDX:EAX-возвратов,
  просто многословное.
- `int in_ECX` в `RandomExt` — Ghidra видит чтение ECX внутри
  функции, которая по сигнатуре безпараметровая. Артефакт самой функции
  (вероятно, какая-то оптимизация компилятора). Безвредно.
- `*(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8)` — цепочка разыменований
  в структурах. Чтобы получить именованные поля, нужно определить
  **типы** соответствующих struct'ов (DMScriptRoot, его суб-менеджер,
  MapGen state). Серьёзная работа, имеет смысл когда копаем конкретную
  подсистему глубоко.

### Второй проход 2026-05-18 — иерархия и bulk-decompile

**Контекст:** до этого `decompiled/rng/` была разовая папка наугад,
полагались на on-demand декомпиляции. После — нужен системный обзор.

Сделано:
1. **`tooling/CategoriseNamedFunctions.py`** — двухуровневая (где нужно
   трёхуровневая) кластеризация имён по «топик»-токену после strip'а
   verb-prefix'ов (Get/Set/Is/...). Свёртка мелких бакетов в `_misc`,
   спец-маршрут для WinAPI-thunks (`_imports/winapi`). Результат:
   **5619 функций в 145 бакетах, 70 топ-папок**.
2. **`tooling/DecompileAll.py`** — bulk-декомпиляция в **aggregated**
   формат: один `.c` на бакет вместо одного на функцию. С TOC в начале
   и метаданными перед каждым телом. Размер: **6 MB / 145 файлов**
   вместо потенциальных 22 MB / 5618 файлов.
3. **`tooling/TypeStructs.py`** — определены первые два partial-struct'а
   в Ghidra `/Cossacks/`: `MapGenState` (поля `seed_lo` @ +0x18,
   `seed_hi` @ +0x1c) и `GlobalMapGenState` (`seed_lo` @ +0x108,
   `seed_hi` @ +0x10c). **Не auto-применяются** к переменным — это
   разовая ручная операция в Ghidra или отдельный pass.
4. **`findings/meta/struct_layouts.md`** (новый) — карта верхнего уровня
   `DMScriptRoot`: 180 полей, топ-горячие offsets, 2-уровневые
   chain'ы. Не претендует на полноту — растёт по мере конкретных
   расследований.

**Принципиальное решение по типизации struct'ов:** полная типизация
`DMScriptRoot` со всеми 180 полями нецелесообразна — большинство полей
мы не понимаем семантически, типизация `field_0x10` = бессмысленное
переименование. Делаем точечно: когда подсистема исследуется и нужны
именованные поля — определяем struct по тому, что мы реально знаем.

**Что осталось шумом после прохода 2:**

- В декомпиляциях по-прежнему видны цепочки `*(int *)(*(int *)(...
  + 0x4c) + 0x5c)` для большинства полей. Это будет так всегда, пока
  не определим имена для конкретных подсистем.
- `_imports/winapi.c` — 753 WinAPI-thunks, каждая по 6 байт. Шумный
  бакет, но семантически однородный (один большой «здесь живут все
  WinAPI-импорты»).

### План на следующие проходы

1. **Кандидаты на следующее наименование (через `derived/anonymous_candidates.json`):**
   - `FUN_00405400` (1708 callers, body 35) — самый используемый
     RTL-хелпер. Похоже на AnsiString-related (имена callers включают
     `GetCurrentStateName`, `GetGameObjectPlayerNameByHandle`).
   - `FUN_00706090` (687 callers, body 58) — рядом с
     `GetDMScriptRoot` (`0x705944`); вероятно геттер какого-то поля
     этого root'а.
   - `FUN_00705d38` / `FUN_00705d48` — тоже рядом с DMScriptRoot,
     похожи на getter/setter (`GetGameObjectMy*` callers).
   - `FUN_00710248` — GUI-related (`GUIEvaluateDelayStates`,
     `SetGUIEventStateOnMouseWheel` callers).
   Любой добавлять в `NameKnownAnonymous.py` после декомпиляции.
2. **Типизация struct'ов:**
   - `DMScriptRoot` со списком полей (`+0x4c` = суб-менеджер, и т. д.).
   - State map-генератора (`+0x18` = seed_low, `+0x1c` = seed_high, …).
   - `TPlayer` (handle-based, с массивом полей).
   Серьёзная работа; имеет смысл, когда копаем подсистему, где это даст
   уведомительный выигрыш.
3. **Декомпиляция следующей подсистемы** (см. follow-up'ы в
   `findings/systems/rng_implementation.md` §8):
   - `_DoGenerate` (карта-генератор; проверить, не падает ли в `Random()`).
   - `PathDataThread*` (асинхронный pathfind; проверить race-условия).
   - net-handlers для seed-sync.

Каждый из этих проходов идёт по той же схеме:
- Скрипт в `tooling/` (новый или дополненный существующий).
- Прогон через `analyzeHeadless.bat` (закрыть Ghidra GUI).
- Пересинхронизировать `_ro` mirror.
- Пере-экспортировать затронутые декомпиляции и проверить эффект.
- Описать здесь в `cleanup_log.md`.

## Восстановление с нуля после потери Ghidra-проекта

В нынешнем состоянии полное восстановление выглядит так:

1. Создать пустой проект Ghidra, импортировать `cossacks.exe`,
   auto-analyze (≈3 мин).
2. Прогнать в headless по очереди:
   ```
   tooling/AnnotateCossacksNativeP2.py    (~1 мин — 4856 native имён)
   tooling/CleanupDWSNatives.py           (~1 мин — типы + stdcall)
   tooling/NameKnownAnonymous.py          (мгновенно — 7 имён)
   tooling/TypeRTLHelpers.py              (мгновенно — 5 RTL-сигнатур)
   tooling/TypeStructs.py                 (мгновенно — MapGenState + GlobalMapGenState)
   tooling/ExportDWSFunctions.py          (~1 мин — обновить named_functions.json)
   tooling/CategoriseNamedFunctions.py    (~1 мин — function_categories.json)
   tooling/ExportAnonymousCandidates.py   (~1 мин — anonymous_candidates.json)
   tooling/DecompileAll.py                (~5-10 мин — все 5618 функций в decompiled/)
   ```
3. Опционально: пересинхронизировать `_ro` mirror.

Итого ~10-15 минут на восстановление **полного** базового состояния
проекта со всеми именами, типами, аннотациями, категоризацией и
аггрегированным decompiled-корпусом.
