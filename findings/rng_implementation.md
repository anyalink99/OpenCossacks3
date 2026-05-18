# Реализация RNG в `cossacks.exe`

Статус: **финальная версия после двух итераций интерпретации**. Дата: 2026-05-18.

> **История правок (важно для контекста).** Первая версия этого
> документа (утром 18 мая) предполагала, что `Random` и `RandomExt`
> делят общий 64-битный seed, потому что я увидел, что `SetRandomKey`
> пишет в `DAT_009048d4`/`d8`, а `RandomExt` оттуда читает. Это привело
> к серии «Поправлено по RE»-блоков в публичном репо. Вечерняя
> декомпиляция `_System_Random` (которая на тот момент ещё не была
> декомпилирована и существовала только как именованная обёртка)
> показала, что она мутирует **другую** глобальную — `DAT_008f2008`,
> то есть стандартный Delphi `System.RandSeed`. Это вернуло картину
> к корректной модели: `Random` и `RandomExt` сидят на **разных**
> seed-ячейках. Ниже — окончательная сборка.

## Кратко

В `cossacks.exe` **четыре независимых seed-хранилища** для случайности
на уровне runtime + два изолированных для генерации карт:

| Seed | Хранилище | Используется кем | Управляется как |
|---|---|---|---|
| **Delphi `System.RandSeed`** | `DAT_008f2008` (32 бита) | `Random()` (через `_System_Random`) | `Randomize` или прямая запись (DWS не выставляет; для синхронизации в C3 не используется) |
| **Расширенный 64-бит seed** | `DAT_009048d4` (low) + `DAT_009048d8` (high) | `RandomExt()` (мутирует), `GetRandomKey()` (читает low), `GetRandomExtKey64()` (читает обе) | `SetRandomKey(key)` — sign-extend 32→64; `SetRandomExtKey64(k0, k1)` — полные 64 бита |
| **Seed генератора карт** | `*(*(DMScriptRoot + 0x4c) + 0x1a8) + 0x18` (64 бита) | `_DoGenerate`-пайплайн | `SetMapGeneratorRandomKey(randkey0, randkey1)` |
| **Глобальный seed map-генератора** | `*(*(DMScriptRoot + 0x4c) + 0x1b0) + 0x108` (64 бита) | Параллельное хранилище (worldmap? lobby preview?) | `SetGlobalMapGeneratorRandomKey(randkey0, randkey1)` |

**Тонкость именования.** `SetRandomKey` назван так, будто он ставит
seed для `Random()`. На самом деле он управляет **расширенным** seed'ом
(тем, что читает `RandomExt`). `Random()` сидит на отдельном
`System.RandSeed` и его этой функцией не засеять. В скриптах
`lib/unit.script` встречается паттерн `SetRandomKey(N); arg.frnd :=
random;` — он либо ошибка (автор хотел синхронизировать `random`, а
синхронизировал `RandomExt`), либо рассчитан на следующий `RandomExt`,
который мы здесь не видим. Без декомпиляции конкретного скрипта точно
сказать нельзя.

## Карта адресов

| Функция | Адрес | Размер тела | Заметки |
|---|---|---|---|
| `Random` | `0x60e47c` | 15 байт | Обёртка над `_System_Random` |
| `_System_Random` | `0x403a28` | 39 байт | Delphi RTL System._Random; формула `RandSeed := RandSeed * 0x8088405 + 1`, мутирует `DAT_008f2008` |
| `GetRandomKey` | `0x60f69c` | 6 байт | `return DAT_009048d4` (low half расширенного seed'а) |
| `SetRandomKey` | `0x60f6a4` | 23 байта | Пишет младшую половину `DAT_009048d4` + sign-extend в `DAT_009048d8` |
| `RandomExt` | `0x60f64c` | 75 байт | 64-битный LCG над `DAT_009048d4/d8` |
| `GetRandomExtKey64` | `0x60f6bc` | 30 байт | Чтение `DAT_009048d4/d8` через `_System_UnpackInt64` |
| `SetRandomExtKey64` | `0x60f6dc` | 30 байт | Запись `DAT_009048d4/d8` через `_System_PackInt64` |
| `SetMapGeneratorRandomKey` | `0x6ac28c` | 40 байт | Пишет в чейн `DMScriptRoot+0x4c+0x1a8+0x18` |
| `GetMapGeneratorRandomKey` | `0x6ac264` | 38 байт | Читает оттуда же |
| `SetGlobalMapGeneratorRandomKey` | `0x6ac2e0` | 46 байт | Пишет в чейн `DMScriptRoot+0x4c+0x1b0+0x108` |
| `GetGlobalMapGeneratorRandomKey` | `0x6ac2b4` | 44 байта | Читает оттуда же |
| `GetPlayerCubeRandomValue` | `0x696258` | 57 байт | Не мутирует никакой seed; возвращает per-player nonce |
| `RandomHeightTerrain` | `0x6b3120` | 53 байта | Редакторский хелпер |
| `MakeRandomClouds` | `0x60398c` | 22 байта | Косметика |
| `GetDMScriptRoot` | `0x705944` | — | Singleton-геттер TdwsUnit «DMScript» — корень всех глобальных state-цепочек |
| `_System_Mul64` | `0x406718` | 35 байт | Int64 mul, EDX:EAX |
| `_System_Add64` | `0x4067b8` | — | Int64 add с переносом |
| `_System_PackInt64` | `0x8484ac` | — | Two 32-bit → Int64 |
| `_System_UnpackInt64` | `0x8484d0` | — | Int64 → two 32-bit (через out-pointers) |

## 1. `Random` — Delphi `System.RandSeed`

```c
float __stdcall Random(void) {
  float fVar1;
  fVar1 = (float)_System_Random();
  return fVar1;
}

void _System_Random(void) {
  DAT_008f2008 = DAT_008f2008 * 0x8088405 + 1;
  return;
}
```

`_System_Random` — стандартный Delphi `System._Random`: 32-битный LCG
с классическими константами Borland (`multiplier = 0x08088405 =
134775813`, `increment = 1`, неявный `mod 2³²` через целочисленное
переполнение Cardinal). Мутирует **`DAT_008f2008`** — это и есть
`System.RandSeed`.

`Random()` оборачивает вызов, кастует возврат (новое значение seed'а)
к float и возвращает. Декомпилятор показывает каст напрямую, но в
реальном Delphi-коде здесь должно быть масштабирование `seed / $FFFFFFFF`
для получения `[0, 1)`. Конкретный шаг масштабирования Ghidra
отображает скудно; принципиально не важно — формула классическая.

`DAT_008f2008` **не пересекается** с `DAT_009048d4/d8`. Это разные
адреса, разные жизненные циклы, разные алгоритмы.

## 2. Расширенный seed — `DAT_009048d4/d8`

```c
void __stdcall SetRandomKey(int key) {
  DAT_009048d4 = key;
  DAT_009048d8 = key >> 0x1f;   // sign-extend
}

undefined4 __stdcall GetRandomKey(void) {
  return DAT_009048d4;
}

void __stdcall SetRandomExtKey64(int key0, int key1) {
  undefined4 extraout_EDX;
  DAT_009048d4 = _System_PackInt64(key0, key1);
  DAT_009048d8 = extraout_EDX;
}
```

Две подряд 32-битные ячейки `DAT_009048d4` + `DAT_009048d8` образуют
**64-битный целочисленный seed**. `SetRandomKey(key)` принимает
32-битный `Integer`, делает sign-extend (>> 31 для signed = `0` или
`-1`) и пишет в обе половины. `SetRandomExtKey64(k0, k1)` пишет
напрямую обе половины.

`GetRandomKey` возвращает только младшую половину — это «совместимый»
геттер, симметричный с `SetRandomKey`. `GetRandomExtKey64` читает обе.

## 3. `RandomExt` — 64-битный LCG над расширенным seed'ом

```c
float __stdcall RandomExt(void) {
  uint uVar1;
  int in_ECX;
  int extraout_EDX;
  undefined4 extraout_EDX_00;

  uVar1 = _System_Mul64(0xfc0d, 0, in_ECX, (int)DAT_009048d4, DAT_009048d8);
  DAT_009048d4 = (float)_System_Add64(uVar1 + 0x3c6ef35f,
                                       extraout_EDX + (uint)(0xc3910ca0 < uVar1));
  DAT_009048d8 = extraout_EDX_00;
  return DAT_009048d4;
}
```

Это 64-битный LCG: `seed64 := seed64 * 0xfc0d + 0xC3910CA0_3C6EF35F`,
выполненный как 64-битная арифметика на 32-битной ISA:
- `_System_Mul64(0xfc0d, 0, _, seed_low, seed_high)` → 64-битное
  произведение в EDX:EAX (low = `uVar1`, high = `extraout_EDX`).
- `_System_Add64(uVar1 + low_inc, extraout_EDX + carry)` → 64-битная
  сумма в EDX:EAX. Carry `(0xc3910ca0 < uVar1)` пропагается от
  переполнения младших половин.

Multiplier `0xfc0d` (=64525) и increment `0xC3910CA0_3C6EF35F` —
характерные константы какого-то 64-битного LCG (не классический
Park-Miller, не SubMul, не Knuth MMIX; вероятно собственный или
заимствованный из менее известного источника).

**Мутирует `DAT_009048d4/d8`** — то есть пишет и читает ту же ячейку,
которой управляют `SetRandomKey` / `SetRandomExtKey64`. **Не трогает
`DAT_008f2008`** (то есть `System.RandSeed`).

Каст `(float)` в строке `DAT_009048d4 = (float)_System_Add64(...)` —
интерпретация декомпилятора. На уровне asm это просто `mov [DAT_], eax`;
EAX содержит low half нового seed'а; функция возвращает `(float)DAT_009048d4`
тем же значением, потому что обе записи (в `DAT_009048d4` и возврат)
читают из EAX.

## 4. Map-генератор и Global map-генератор seed'ы

```c
void __stdcall SetMapGeneratorRandomKey(int randkey0, int randkey1) {
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  uVar1 = _System_PackInt64(randkey0, randkey1);
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
}
```

`SetMapGeneratorRandomKey` **не трогает** ни `DAT_008f2008`, ни
`DAT_009048d4`. Идёт по цепочке `DMScriptRoot → +0x4c (суб-менеджер)
→ +0x1a8 (state map-генератора) → +0x18 (поле seed)` и пишет туда
обе половины 64-битного seed'а.

`SetGlobalMapGeneratorRandomKey` идёт по похожей, но другой цепочке:
`DMScriptRoot → +0x4c → +0x1b0 (другое поле) → +0x108`. Это **отдельная**
структура, со своим 64-битным seed'ом.

Зачем два? Гипотеза: «MapGenerator» — для текущей карты в матче,
«GlobalMapGenerator» — для worldmap (UI исторических битв) или для
превью карты в лобби. Тот факт, что `+0x1a8` и `+0x1b0` указывают
на разные структуры (не два поля в одной), сильно намекает, что
это полностью разные подсистемы.

## 5. `GetPlayerCubeRandomValue` — per-player nonce

Не мутирует никакой RNG-seed (ни `DAT_008f2008`, ни `DAT_009048d4`).
Идёт `GetDMScriptRoot() → GetPlayersCollection(root) → resolve player
by handle → вернуть некоторое float-поле игрока`. Это **пре-вычисленное
значение**, заранее проинициализированное (вероятно при коннекте
игрока в матч) и стабильное весь матч.

Это и есть тот самый паттерн **детерминированной случайности без
дрейфа**: сгенерировать seed один раз, сохранить как часть state
игрока, выводить из него последующие значения, не трогая никакое
общее глобальное состояние.

## 6. Прочее

- **`RandomHeightTerrain`** — карто-редакторский хелпер, перемещает
  значение одной ячейки heightmap'а. На горячем пути матча отсутствует.
- **`MakeRandomClouds`** — визуал, дёргает менеджер слоя облаков.
  Косметика, состояние матча не задевает.

## 7. Что значит для рассинхронов

Раздельность seed'ов — это **хорошая** новость для детерминизма:

1. Если `Random()` зовут только из visual / UI / неважного-для-сетки
   кода, его дрейф между клиентами **не повлияет** на gameplay.
2. Если gameplay-критичный путь обёрнут в `SetRandomKey(stable_source);
   RandomExt(); ...` — он будет детерминирован независимо от
   `Random`-вызовов из других подсистем.
3. Map-генерация со своим seed'ом — полностью изолирована.

**Плохая** новость — это потенциальные ошибки в скриптах:

1. Если автор ожидает, что `SetRandomKey` ставит seed для `Random` (по
   имени так звучит), а на самом деле управляется `RandomExt` —
   синхронизация не сработает, как задумано.
2. Если `_DoGenerate` где-то падает в обычный `Random()` (мы это пока
   не проверяли), это **молча сдвинет `System.RandSeed`** во время
   генерации карты. Если генерация запускается в момент, когда другие
   подсистемы тоже опираются на `RandSeed` — будет дрейф.

## 7.5. Обновление по PackedFloat (для replay-парсера, не RNG)

Хотя это не про RNG, отметим находку: **`RecordCustomWritePackedFloat`
теперь полностью декодирован**.

Формула write:
```c
normalized = (value - min) / (max - min);   // в [0, 1]
clamp(normalized, 0, 1);
uint16_repr = float_to_uint16(normalized);  // через FUN_004a6a5c
WriteBytes(stream, &uint16_repr, 2);
```

То есть **PackedFloat = 2 байта, представляющие value в диапазоне
[min, max] с ~16 битами точности**. Используется в network sync для
полей где не нужна полная 32-бит точность (углы, дроби, нормированные
значения).

В replay-парсере нужно читать:
- 2 байта (uint16 LE)
- value = min + (uint16 / 65535.0) * (max - min)

Min/max не записываются в поток — они **подразумеваются** контекстом
(каждый use-site передаёт свои min/max). То есть для парсинга
PackedFloat-поля нужно **знать его семантический диапазон**, который
определяется тем, какой именно `RecordCustomWritePackedFloat` его
записывал.

## 8. Follow-up'ы

1. **Декомпилировать `_DoGenerate`** и проверить, есть ли там `Random()`
   (мутации `System.RandSeed`).
2. **Декомпилировать `PathDataThread*`** — есть ли там `Random*` вызовы
   (race condition с основным `bProcess`).
3. **Найти, где инициализируется `System.RandSeed`** на старте матча —
   передаётся ли он по сети или каждый клиент стартует с локального
   времени.
4. **Подтвердить, что `GetPlayerCubeRandomValue` инициализируется при
   создании TPlayer** (а не позже).
5. **Связать паттерны в `lib/unit.script`** с фактической семантикой —
   действительно ли использование `random` после `SetRandomKey`
   подразумевает баг, или скрипт правильно работает по неочевидной
   причине.

## 9. Перекрёстные ссылки

- Публичный `internals/engine/rng_implementation.md` — поведенческий
  компаньон без адресов и декомпиляций. Теперь синхронизирован с
  этой финальной картиной.
- Публичный `internals/engine/native_api.md` §2.4 — таблица
  RNG-хранилищ.
- Публичный `internals/engine/determinism_audit.md` §1 — короткое
  упоминание, что seed'ы у `Random` и `RandomExt` разные.
- `cleanup_log.md` — журнал cleanup-проходов с self-correction
  history.
- `decompiled/rng/` — сырые `.c`-файлы по адресам в этой статье.
