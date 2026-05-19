# Modding lessons (DWS Eval плагины)

Собрано по мере разработки `native_mods/plugins/*` через DWS
`EvaluateCodeThread` API. Все нетривиальные грабли — здесь, чтобы
не наступать снова в будущих сессиях.

## 1. Запуск pascal-кода через EvaluateCodeThread

**Что работает:** `EvaluateCodeThread(code: String): Boolean` @
`0x006c4a34` — компилирует Pascal-сниппет, диспатчит на
`TDWSScriptEvalThread` worker, возвращает Boolean = **успех compile
+ dispatch**, не runtime.

**Что важно:**

- Pascal-строка передаётся как Delphi `AnsiString` (8-byte header:
  `refcount: Int32, length: Int32`, затем данные + null). Из C++
  передавать через `c3::make_delphi_string(c_str)` — собирает
  правильный header с `refcount = -1` (constant string).
- **Возврат 1 ≠ успешное выполнение.** Если script вылетит в runtime
  (stack overflow, nil deref, out-of-bounds), thread тихо умирает,
  никаких логов. Чтобы диагностировать — добавлять `Log(...)` вызовы
  внутри script и смотреть DWS-debug output (но мы пока не нашли как
  его увидеть).
- **Stack-аллокации огромных массивов крашат worker.** Например
  `var grpN: array[0..gc_MaxCountryCount-1, 0..255] of Integer;` —
  это 16×256 = 4KB на одно поле, плюс несколько таких → ~100KB на
  stack worker'а DWS. Worker молча умирает (returned 1 от compile,
  никаких visible эффектов от script).
- **Решение для агрегации:** использовать `gIntegerList` (script-global
  TIntegerList, heap-аллокация). Или TFloatList / другие коллекции
  если есть. **Не** объявлять большие `array [..] of T` локально в
  evalled script'е.
- **fopen_s в DLL крашит на concurrent writes** — `[1.5 lock]`
  Windows CRT по дефолту deny-write. Несколько плагинов параллельно
  пишут → второй ждёт первого, может зависнуть/упасть. Использовать
  `CreateFileA` с `FILE_SHARE_READ|WRITE|DELETE` (см. `shared/c3_log.h`).

## 2. Debug-rendering: что работает, что нет

| Native | Работает? | Особенности |
|---|---|---|
| `DebugDrawLine(name, x1y1z1, x2y2z2, r,g,b)` | ✓ | Хранит линию в `DAT_008fa4dc`. Same name **НЕ заменяет**, а **добавляет** (накопление trail'ов). Очистка `DebugDrawClean(name)` или `DebugDrawClean('')` для всех. |
| `DebugDrawBox(name, x,y,z, size, r,g,b)` | ✓ | Внутри вызывает 12× DebugDrawLine для рёбер куба. Также накапливает. |
| `DebugDrawSphere(name, x,y,z, radius, slices, stacks, r,g,b)` | ✓ probably | Аналогично. |
| `DebugDrawClean(name)` | ✓ | `name=''` → удаляет ВСЕ debug-draw entries. `name='foo'` → удаляет матчинг (LStrEqu compare). |
| `DebugTextWrite(id, font, text, x,y,z, scale, r,g,b,a, align, layout)` | ✓ | Работает в release! Font должен быть валидным (`'sans14'`, `'sans10'`, etc., см. §3). Если font не найден — `FUN_005a47c0` возвращает 0, функция silent return. Coords в world-space. Scale — множитель размера шрифта (0.03 = нормальный subtitle, 1.0 = огромный). |
| `DebugTextClean(id)` | ✓ | Отдельная коллекция `DAT_008fa4e0`, **не пересекается с line-collection**. `id=''` → очистить все тексты. |

### Race между line-cleaners

Если два плагина пишут лайны и оба делают `DebugDrawClean('')` на
своих тиках — они стирают линии друг друга. **Trail-free hp_bars
работал благодаря `DebugDrawClean('')`**, но это конфликтует с любым
другим плагином использующим линии. Решения:
- Названия с уникальным prefix + `DebugDrawClean('prefix_N')` для своих
- Один плагин, объединяющий все linе-drawing
- Использовать text-collection (`DebugTextWrite`) вместо линий — она
  separate от line-collection

## 3. Шрифты для DebugTextWrite

Имена шрифтов из `data/scripts/lib/classes.script:4707+`:

```
gc_font_none           → ''                     (пустой → ничего не нарисует)
gc_font_default        → 'sans12'
gc_font_default_sans   → 'sans12'
gc_font_default_serif  → 'serif12'
gc_font_sans_10        → 'sans10'
gc_font_sans_11        → 'sans11'
gc_font_sans_12        → 'sans12'
gc_font_sans_13        → 'sans13'
gc_font_sans_14        → 'sans14'
gc_font_sans_15..21    → 'sans15'..'sans21'
```

В DebugTextWrite передавать строкой напрямую: `DebugTextWrite('id',
'sans14', ...)`. Если передать `''` — silent no-op.

## 4. Поля скрипта для unit-iteration

**Все игроки:**

```pascal
for plInd := 0 to gc_MaxPlayerCount-1 do begin
  var plh: Integer = GetPlayerHandleByIndex(plInd);
  if plh = 0 then continue;
  count := GetPlayerGameObjectsCountByHandle(plh);
  for i := 0 to count-1 do begin
    hnd := GetGameObjectHandleByIndex(i, plh);
    ...
  end;
end;
```

**Один локальный (UI-игрок):**

```pascal
myPlHnd := GetPlayerHandleInterfaceIO;
myPlInd := GetPlayerIndexByHandle(myPlHnd);
```

В **редакторе** `GetPlayerHandleInterfaceIO` может вернуть 0 (нет
локального игрока). **Итерируй всех игроков** если хочешь работать
и в редакторе.

**Фильтры:**

```pascal
if not GetGameObjectPlayableObjectByHandle(hnd) then continue;
if not GetGameObjectVisibleByHandle(hnd) then continue;
// Только в frustum'е камеры (для doubleclick-style группировки):
if not GetGameObjectIsVolumeClippedByHandle(hnd) then continue;
```

**TObj fields** (через `pObj := _unit_GetTObj(hnd)`):

```pascal
TObj(pObj).cid      // country (nation) id
TObj(pObj).id       // unit type id внутри country
TObj(pObj).pl       // player index — владелец
TObj(pObj).hp       // current HP
TObj(pObj).squad    // squad index или -1
```

**Stats** (per-player):

```pascal
gPlayer[plInd].objbase[cid][id].maxhp      // макс HP при спавне
gPlayer[plInd].objbase[cid][id].buildtime  // время постройки
gPlayer[plInd].objbase[cid][id].price[r]   // цена по ресурсу r
gPlayer[plInd].objbase[cid][id].weapon[w].damage  // урон оружия w
gPlayer[plInd].objbase[cid][id].weapon[w].pause   // интервал атаки
```

**Stats** (global per-type):

```pascal
gObjProp[cid][id].bbuilding       // здание ли (true) vs юнит (false)
gObjProp[cid][id].vision          // радиус обзора
gObjProp[cid][id].walkintervalfactor  // anim-speed (НЕ movement speed!)
```

⚠ `weapon[w]` может быть **nil** для свободных слотов или после
некоторых апгрейдов. Всегда `if weapon[w] <> nil then ...` перед
обращением к полям.

⚠ `walkintervalfactor` контролирует **только** анимацию ходьбы, не
реальный movement speed. Чтобы менять скорость передвижения — нужен
другой механизм (TODO: исследовать `refspeed.acl`).

## 5. Триггер «матч активен»

`GetProjectModeInt(): Integer` — read submanager.field_0x74:

| Value | Значение |
|---|---|
| 0 | `pmNone` (главное меню) |
| 1 | `pmEdit` (редактор) |
| 2 | `pmRun` (активный матч ИЛИ test-play из редактора) |

В стоковом editor'е без test-play режим=1. Когда жмёшь Test → mode=2.
В обычном Single Player / Multiplayer — mode=2 после загрузки карты.

Для visual overlay'ев (hp_bars, unit_groups) — `mode IN (1, 2)`.
Для game-state mod'ов (give_resources, balance_tweaks, peacetime) —
`mode == 2` (в editor пусто без test-play).

## 6. Перекрёстные ссылки

- `decompiled/debug.c` — DebugDraw*/DebugText* implementations
- `decompiled/_misc/_misc.c` — EvaluateCode/Thread implementations
- `native_mods/shared/c3_eval.h` — make_delphi_string helper
- `native_mods/shared/c3_log.h` — concurrent-safe CreateFileA-based logger
- `native_mods/plugins/hp_bars/` — пример line-based per-unit overlay
- `native_mods/plugins/unit_groups/` — пример text + agreggation
- `native_mods/plugins/game_settings/` — пример lobby-override через
  direct globals (gfloat_peacetime, gMap.settings.additional.*)
