# Журнал cleanup-проходов

Здесь фиксируем каждый раз, когда мы прогоняем массовую типизацию /
переименование / структурирование Ghidra-базы. Цель: чтобы при
восстановлении проекта с нуля можно было воспроизвести **то же
состояние знания**, а не только базовый Pass-2 набор имён.

Каждая запись — что сделано, какими скриптами, какой эффект до/после
на примере.

## 2026-05-18 — Первый cleanup-проход

### Что сделано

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
2. **`tooling/NameKnownAnonymous.py`** — назвал 6 анонимных функций,
   которые встречаются в большинстве native:
   - `0x00705944` → `GetGameManager` (singleton-геттер)
   - `0x00406718` → `_System_Mul64` (Delphi RTL 64-bit mul)
   - `0x004067b8` → `_System_Add64` (Delphi RTL 64-bit add)
   - `0x008484ac` → `_System_PackInt64` (Delphi RTL 2×32 → Int64)
   - `0x008484d0` → `_System_UnpackInt64` (Delphi RTL Int64 → 2×32)
   - `0x00403a28` → `_System_Random` (Delphi RTL System._Random)

### Безопасность

- Snapshot до прохода: `C:\re\snapshots\2026-05-18_01-21\` (201 MB).
- Скрипты идемпотентные: повторный прогон не ломает уже применённую
  типизацию (просто перезаписывает теми же значениями).
- 2 функции из 4856 не найдены (известные дубликаты Pass-2; <0.05%).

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
  iVar2 = GetGameManager();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
  return;
}
```

Видно сразу:
- Параметры — `randkey0`, `randkey1` вместо `in_stack_*`.
- `GetGameManager` вместо `FUN_00705944` — понятно, что мы лезем в
  singleton движка.
- `_System_PackInt64` — понятно, что мы упаковываем две половины в
  Int64 (а не «что-то делаем с непонятным RTL-хелпером»).

### Какие шумы остались (и почему)

- `undefined4 uVar1`, `undefined4 extraout_EDX` — это про **возврат**
  `_System_PackInt64`. Эта функция возвращает Int64 (low в EAX, high в
  EDX), но я её типизировал как анонимный helper без выраженного
  возвращаемого Int64. Чтобы убрать — нужно добавить точную
  сигнатуру для `_System_PackInt64` (return type = `long long`).
  TODO для следующего прохода.
- `*(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8)` — цепочка разыменований
  в структуре GameManager. Чтобы получить именованные поля, нужно
  определить **тип** `GameManagerStruct` со списком полей по
  смещениям. Серьёзная работа, делается когда сильно копаемся в одной
  подсистеме. Пока пропускаем.
- В `RandomExt`: `undefined4 in_ECX` — декомпилятор видит чтение из
  ECX внутри функции, которая по сигнатуре безпараметровая. Это
  фантом (или артефакт оптимизации в самой функции). Безвредно.

### План на следующие проходы

1. **Кандидаты для добавления в `NameKnownAnonymous`**:
   - Функции, вызываемые с handle сразу после `GetGameManager`
     (например, `FUN_00706180` в `GetPlayerCubeRandomValue` —
     похоже на `GetPlayerByHandle(manager, handle)`).
   - `FUN_00705dbc` — что-то проверяющее (валидность игрока?
     состояние игры?).
   - `FUN_00705e08` — вызывается из визуального кода (`MakeRandomClouds`).
2. **Типизация RTL-хелперов** — точные сигнатуры для `_System_Mul64`,
   `_System_Add64`, `_System_PackInt64`, `_System_UnpackInt64` (return
   `long long`, явные имена параметров). Уберёт оставшиеся `undefined4`
   у возвратов и `extraout_EDX`.
3. **Структура `GameManager`** — определить тип со смещениями для
   полей, которые мы уже наблюдали (`+0x4c` → суб-менеджер).
   Откроет именованные поля во всех декомпиляциях.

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
   tooling/NameKnownAnonymous.py          (мгновенно — 6 имён)
   tooling/ExportDWSFunctions.py          (~1 мин — обновить named_functions.json)
   ```
3. Опционально: пересинхронизировать `_ro` mirror.

Итого ~5 минут на восстановление **полного** базового состояния
проекта со всеми именами, типами и аннотациями.
