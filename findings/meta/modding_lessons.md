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

## 2. Debug-rendering native API

Две отдельные коллекции, не пересекаются:
- **Lines** в `DAT_008fa4dc` — `DebugDrawLine/Box/Sphere/Clean`
- **Text** в `DAT_008fa4e0` — `DebugTextWrite/Clean/IndexByID/WriteByIndex/Delete`

### Line API

| Native | Что делает | Кэш |
|---|---|---|
| `DebugDrawLine(name, x1y1z1, x2y2z2, r,g,b)` | Рисует линию в world-space | Same name **НЕ заменяет**, а **добавляет** (накопление). Чисти руками. |
| `DebugDrawBox(name, x,y,z, size, r,g,b)` | 12× DebugDrawLine для рёбер куба | То же. |
| `DebugDrawSphere(name, x,y,z, radius, slices, stacks, r,g,b)` | Wireframe sphere | То же. |
| `DebugDrawClean(name)` | `name=''` → ВСЕ entries. `name='foo'` → матчинг по LStrEqu (exact id). | Нет prefix-match. |

### Text API

| Native | Что делает | Семантика |
|---|---|---|
| `DebugTextWrite(id, font, text, x,y,z, scale, r,g,b,a, align, layout)` | World-space text | **Стоково: ADDS** новую entry каждый вызов (даже с тем же id). С нашим хуком c3_debugtext_bridge.h становится REPLACE-by-id (см. §6.11). |
| `DebugTextClean(id)` | `id=''` → ВСЕ entries. `id='foo'` → exact match. | Нет prefix-match. |
| `DebugTextIndexByID(id)` | Linear scan: возвращает индекс entry по id, или -1. | Полезно для нашего hook'а. |
| `DebugTextWriteByIndex(idx, id, font, text, ...)` | Обновляет existing entry на месте (in-place). | Не создаёт новую — модифицирует. |
| `DebugTextDelete(idx)` | Удаляет entry по индексу. | |
| `DebugTextCount` | Возвращает число entries. | |
| `DebugTextReadByIndex(idx)` | Читает поля existing entry. | |

**Font** — string из набора: `'sans10'..'sans21'`, `'serif12'`.
Если font не найден — silent no-op (см. §3 для полного списка).
Scale ~0.03 для subtitle-size, 1.0 = огромный screen-filling.
World-space coords. Align/layout: `1,1` = центрирован вокруг (x,y,z).

### Cleanup-стратегии — НЕ использовать `Clean('')` если есть второй text-плагин

`DebugTextClean('')` стирает ВСЁ — entries чужих плагинов тоже. Если
в проекте два text-плагина, оба зовут `Clean('')` на своих тиках →
flicker (alternating wipe).

Стратегии (по убыванию надёжности):

1. **С хуком c3_debugtext_bridge установленным** (он по дефолту
   ставится в host'е) → каждый плагин просто зовёт
   `DebugTextWrite(id, ...)` со стабильным id. Hook делает атомарный
   replace-by-id. Никакого `Clean` не нужно. **Recommended**.

2. **Без хука** (если плагин запускается вне нашего host'а) — per-id
   `DebugTextClean(id); DebugTextWrite(id, ...)` пара. Каждый плагин
   стирает только свои id (по prefix-конвенции). Trade-off: между
   Clean и Write окно ~1-2 ms когда entry физически отсутствует →
   render-thread может read'нуть в этот момент → один пропавший
   frame. Видимо как лёгкое мигание при движении камеры.

3. **На transition ACTIVE→INACTIVE** можно сделать `Clean('')` —
   мы выходим в menu, все плагины тоже выйдут и сами re-clean'ятся
   при следующем входе.

Для **lines** аналогично: hp_bars владеет линиями. Других line-плагинов
пока нет, поэтому `DebugDrawClean('')` в hp_bars безопасен. Если
добавятся ещё line-плагины — придётся ввести per-id cleanup или хук
аналогичный c3_debugtext_bridge для линий.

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

## 6. Visual overlays — практика

### Текст в world-space — gotcha и решения

**Centering**: `DebugTextWrite(id, font, txt, x,y,z, scale, r,g,b,a, align, layout)`.
По умолчанию `align=0, layout=0` — анкер в left/top. Текст рисуется
ВПРАВО+ВНИЗ от (x,y,z). Чтобы centered around (x,y,z) — передавать
`align=1, layout=1`.

**Color**: пишется в R,G,B,A floats 0..1. Цвет конкретного игрока:
- `gMap.players[plInd].color` — integer color index
- `gKeyColor[colorIdx][0..2]` — RGB triplet floats. Bounds check
  через `gc_MaxColorCount`.

**Shadow для читаемости**:
- Одна тёмная копия чуть смещённая (X, -Y, ±Z) — даёт лёгкий outline
  без шума. Multi-direction outline (4-8 копий) шумит.
- Empirical default: `offset = (0.03, -0.06, -0.06)` — тень снизу+вниз
  по depth.
- Порядок вызовов важен: render «earlier-on-top» в C3 — первая
  отрисовка ВЫШЕ финально. Значит для shadow-ПОД-текстом писать
  shadow FIRST, main SECOND.
- Cleanup: см. §2 «Cleanup-стратегии». С c3_debugtext_bridge хуком
  просто стабильный id, без `Clean` calls.

### DPS-расчёт для разных типов юнитов

Поля weapon[w] в `gPlayer[pl].objbase[cid][id].weapon[]`:
- `damage: Integer` — урон за атаку
- `pause: Float` — пауза между атаками (g-сек). **Для melee = 0**
  (timing из анимации `.acl`, не из скрипта)

DPS-стратегия:
1. Пробуем найти ranged weapon: первый с `pause > 0` и `damage > 0` →
   DPS = damage / pause
2. Если ни одного ranged — fallback на weapon[0] с DEFAULT_MELEE_PAUSE
   (1.5 сек — эмпирический разумный default)
3. **Не использовать только weapon[0]**: у польского мушкетёра
   weapon[0] = штык (мели pause=0), weapon[1] = мушкет (ranged) —
   нужен второй. У гренадера weapon[0] = мушкет (ranged) — нужен первый.

```pascal
const DEFAULT_MELEE_PAUSE = 1.5;
var perUnitDps: Float = 0;
var w: Integer; var wp: Pointer;
for w := 0 to gc_obj_MaxWeapon-1 do begin
   wp := gPlayer[plInd].objbase[cid][id].weapon[w];
   if wp = nil then continue;
   if TObjWeapon(wp).damage <= 0 then continue;
   if TObjWeapon(wp).pause <= 0 then continue;  // skip melee для поиска ranged
   perUnitDps := TObjWeapon(wp).damage / TObjWeapon(wp).pause;
   break;
end;
if perUnitDps = 0 then begin  // fallback на melee
   wp := gPlayer[plInd].objbase[cid][id].weapon[0];
   if (wp <> nil) and (TObjWeapon(wp).damage > 0) then
      perUnitDps := TObjWeapon(wp).damage / DEFAULT_MELEE_PAUSE;
end;
```

### Defensive patterns

Юнит может умереть mid-iteration → pObj невалидный → access violation.
Защита:
```pascal
if hnd = 0 then continue;
pObj := _unit_GetTObj(hnd);
if pObj = nil then continue;
if TObj(pObj).hp <= 0 then continue;  // dying unit
cid := TObj(pObj).cid; id := TObj(pObj).id;
if (cid < 0) or (cid >= gc_MaxCountryCount) then continue;
if (id < 0) or (id >= gc_country_maxmembers) then continue;
```

### DWS strict `var` placement — нельзя авто-wrap'ать чужие scripts

DWS Pascal требует чтобы `var` declarations были **в начале scope**.
Конкретно: внутри `begin..end` блока — после первого statement
вставить `var x: Integer;` = compile-error.

Пример того, как это сломало `c3::safe_eval` v1:
```pascal
// user написал:
gMap.settings.X := 8;
var i: Integer;
for i := ... do ...

// safe_eval v1 авто-wrap'ал в:
try begin
  gMap.settings.X := 8;     // statement
  var i: Integer;            // <-- var ПОСЛЕ statement → compile fail!
  for i := ... do ...
end except ... end
```

`EvaluateCodeThread` возвращает 1 потому что **dispatch** в worker
прошёл — но сам compile падает silently внутри worker'а и script не
выполняется. Внешне выглядит как «всё OK но эффекта нет».

**Правило**: НЕ оборачивать user scripts в дополнительные begin..end
или try..except автоматически. Каждый плагин должен сам решать
где нужны inner try/except. `safe_eval` теперь только passthrough +
perf metrics + log на compile-fail.

Если очень нужно wrap: либо preprocess script (вытащить var
declarations в начало wrapped block), либо использовать procedure-
based wrapping (`procedure Inner; begin ... end; Inner();` — но
тогда globals scope теряется?).

### try/except в DWS Pascal — главное оружие против random crashes

DWS поддерживает Delphi-style try/except. **Без него любая uncaught
exception в evalled-script вызывает игровой error-dialog «Access
violation at 0x..., read of 0x...» и stop simulation**.

Wrap всю per-unit логику:
```pascal
try
   for ...iterate units... do begin
      try
         ... per-unit work ...
      except end;
   end;
except end;
```

Inner try — пропускает проблемный юнит, продолжаем остальных.
Outer try — на случай если итерация сама взорвётся.

**Цена**: exceptions silently swallowed. Для debug — добавить
`Log(e.Message)` в except clause (но `Log()` пишет во внутренний
DWS log, который мы из C-плагина не видим — нужен pipe-bridge,
TODO).

## 6.5. DWS boolean — full eval, не short-circuit

DWS по умолчанию вычисляет **оба** операнда `and`/`or`, не как
Delphi C-style short-circuit (`and then`/`or else`). Это значит:

```pascal
// БАГ: краш если wp = nil — второй операнд всё равно дёргает .damage
if (wp <> nil) and (TObjWeapon(wp).damage > 0) then ...
```

**Правило:** если правая часть `and`/`or` дёргает поле через
указатель — нельзя комбинировать с nil-чеком в одном `and`. Только
вложенными `if`:

```pascal
if wp <> nil then
  if TObjWeapon(wp).damage > 0 then
    perUnitDps := TObjWeapon(wp).damage / DEFAULT_MELEE_PAUSE;
```

Или каскадом `if-continue` (как в основной DPS-петле unit_groups).

## 6.7. Vectored Exception Handler для подавления engine-bug popup'ов

Когда engine-баг приводит к Delphi-handled AV (Cossacks ловит через
`Application.ShowException` → модальный popup, замораживающий игру до
OK) — корректировать сам engine-код мы обычно не можем. Но можно
поставить **Vectored Exception Handler** в нашей DLL, который
срабатывает ДО Delphi-handler'а и swallow'ит конкретное исключение.

Pattern (см. `native_mods/host/host.cpp` для боевого примера с
frustum-cull `0x4A585D`):

```cpp
constexpr DWORD64 KNOWN_BUG_ADDR = 0x004A585D;
static float g_safe_buffer[4] = {0,0,0,0};

LONG CALLBACK veh_handler(EXCEPTION_POINTERS *info) {
    auto er = info->ExceptionRecord;
    if (er->ExceptionCode != EXCEPTION_ACCESS_VIOLATION) return EXCEPTION_CONTINUE_SEARCH;
    if ((uintptr_t)er->ExceptionAddress != KNOWN_BUG_ADDR) return EXCEPTION_CONTINUE_SEARCH;
    // Подменяем регистр на валидный pointer, retry инструкцию:
    info->ContextRecord->Esi = (DWORD)(uintptr_t)g_safe_buffer;
    return EXCEPTION_CONTINUE_EXECUTION;
}

// В DllMain DLL_PROCESS_ATTACH:
g_veh_handle = AddVectoredExceptionHandler(/*first=*/1, veh_handler);
// В DLL_PROCESS_DETACH:
RemoveVectoredExceptionHandler(g_veh_handle);
```

Правила:
- **Filter жёстко по `ExceptionAddress`** — не подавлять «все AV»
  иначе скроем настоящие баги в своём коде.
- **`CONTINUE_EXECUTION` retry'ит инструкцию** с обновлённым context'ом
  — choose такую подмену чтобы computation продолжилась корректно.
- **Не skip инструкции** через `Eip += instr_size` — оставляет FPU/
  stack inconsistent. Лучше valid retry с подменой регистра.
- **Log только первое срабатывание + каждое N-ное** — popup'ы могут
  спамить десятки раз/сек, лог нельзя засорять.
- **Подсматривай в decomp** какой регистр держит проблемный pointer
  и что считается «безопасным» дефолтом (обычно нулевой буфер).

Когда применять: engine-bug, root-cause недоступен (либо приватный
RE-долг слишком большой), но точный crash-site и регистр известны.

См. `systems/frustum_cull_math.md` §"Workaround v2" — наш реальный кейс.

## 6.6. Crash signature `Read of 0x00000030` ≠ TObjWeapon.damage

Эта же AV-сигнатура (`Access violation at 0x004A585D, Read of
0x00000030`) приходит от совсем другой подсистемы — frustum-cull.
Подробное разбирательство и raw-disassembly: см.
[`systems/frustum_cull_math.md`](../systems/frustum_cull_math.md).

Краткая разница:
- `0x4A585D` — это `fmul dword ptr [esi]` в `_Plane_SignedDistance`.
  `esi = 0x30` ⇒ point-pointer есть constant value 0x30, не nil-deref
  weapon-структуры.
- Срабатывает на **первом тике** после `GetProjectModeInt() == 2`,
  когда сцена ещё не развёрнута.

**Workaround**: SETTLE_MS = 2500 ms задержки в hp_bars/unit_groups
после ACTIVE-transition. Эмпирический, не root-cause — точный
caller-chain через статический Ghidra не пробивается (4 direct call'а
`_Frustum_TestPoint` все передают валидные `&local_<vec3>`, indirect
callers через function pointers отсутствуют — нужен runtime debugger).

**Опасность misdiagnosis**: при той же сигнатуре в прошлых сессиях
делалось четыре «фикса» nil-проверок weapon[w]/maxhp которые ничего
не решали. Если этот AV вылез — не лезть автоматом в weapon code,
сначала проверить timing (свежий ACTIVE-transition?).

## 6.8. Env-объекты (деревья/камни/поля) — итерация и доступ

**Где живут.** Env-объекты (`leaftree`, `spruce`, `pine`, `oak`, `stones`,
`rocks`, `field`, mines типа `minegold`/`minecoal`/`mineiron`) — это
полноценные TObj, но **они НЕ принадлежат игровому игроку**. Поэтому
итерация `for i := 0 to GetPlayerGameObjectsCountByHandle(plh)-1 do ...`
их НЕ возвращает. (Mines — исключение: они buildings, owned by player
который их построил.)

**Где находить env.** Глобал `gResGrid : array [0..159][0..159] of
TResGridList` — spatial index с pre-aggregated stats:

```pascal
gResGrid[gx][gy].fResCount[restype]                  // # ресурсов в ячейке
gResGrid[gx][gy].fWorkerCount[plInd][restype]        // workers per player per restype
gResGrid[gx][gy].GetCount                            // # объектов в ячейке
gResGrid[gx][gy].Get(idx)                            // handle конкретного env-объекта
```

`gc_resgrid_size = 4` (тайла на ячейку), `gc_resgrid_countx = 160`,
`gc_resgrid_county = 160` → grid 640×640 тайлов (map area).

**Max concurrent attackers** per restype — глобальные константы:

| restype | константа | значение |
|---|---|---|
| `wood` | `gc_gameplay_resource_maxattackers_wood` | **2** |
| `stone` | `gc_gameplay_resource_maxattackers_stone` | **3** |
| `food` | `gc_gameplay_resource_maxattackers_food` | **3** |
| `none` | `gc_gameplay_resource_maxattackers_none` | 4 |

Так что cap для cluster = `fResCount[type] × maxattackers_type`.

**Per-object access.** Если нужны конкретные fields, через
`_misc_GetObjectArgData(hnd, gc_argenv_res)` — возвращает `TRes`-указатель:

```pascal
type TRes = record
   baseid: Integer;
   hp: Integer;          // current HP остатка
   itype: Integer;       // restype (wood/stone/food)
   radius: Integer;
   worktransorm: Integer;
   timetransormlast: Float;
   resgrid: Integer;
   brised: Boolean;
end;
```

Список «текущие peasants на этом дереве» — `gc_argenv_attlist`:
```pascal
pAtt := _misc_GetObjectArgData(hnd, gc_argenv_attlist);
if pAtt <> nil then cur := TIntegerList(pAtt).GetCount;
```

**NB про координаты для DebugTextWrite.** Если text-позиция Y не
совпадает с реальной высотой terrain'а — render-pass дико взбрыкивает
frustum-cull'ом и текст НЕ рисуется (плюс VEH'у работа). Брать Y
ТОЛЬКО из реального env-объекта: `GetGameObjectPositionYByHandle(hnd) + offset`.
Фиксированный `y := 5` не работает, даже если X/Z валидны.

## 6.9. DWS `var` — НИКАКИХ statements между ними на top-level

Top-level vars в DWS-evaled scripts должны идти **ОДНИМ блоком** без
вкраплений statement'ов. Иначе скрипт молча НЕ исполняется (compile
возвращает true, но execution dies до первого Log()).

**Bad** (silently dies, no error):
```pascal
DebugTextClean('');
var x: Integer;
x := 0;            // <-- statement BETWEEN var declarations
var y: Integer;    // <-- DWS не handle'ит
for ...
```

**Good** (unit_groups pattern):
```pascal
DebugTextClean('');
gIntegerList.Clear;
const X = 1;
var x, y: Integer;
var p: Pointer;
for ...
```

Statements → const → var → for. Внутри `begin...end` блоков inline-var
с init работает (`var z: Integer = 5`), но на top-level НЕТ.

**Diagnostic**: если `safe_eval: SLOW dispatch ...` появляется но
`compile FAILED` НЕ появляется и DWS-Log'и тишина — почти точно это
правило нарушено.

## 6.11. c3_debugtext_bridge — атомарный replace-by-id для DebugTextWrite

Hook на `DebugTextWrite (0x6ec710)` в `shared/c3_debugtext_bridge.h`,
устанавливается в host'е (`c3patch.dll`) при инжекте. Меняет семантику:

- **Без хука**: каждый вызов ADDS новую entry в DAT_008fa4e0, даже если
  entry с таким id уже есть. Плагин вынужден делать `Clean(id); Write(id)`
  пару, что race-prone (render-thread может попасть в окно когда entry
  нет в коллекции).

- **С хуком**: handler сначала зовёт `DebugTextIndexByID(id)`. Если
  entry с таким id уже есть → `DebugTextWriteByIndex(idx, ...)` —
  in-place update. Если нет → fallthrough к оригинальной DebugTextWrite
  через trampoline (создаёт новую).

Плагины могут писать `DebugTextWrite('myid', font, txt, ...)` без
предварительного Clean, без потенциального flicker'а. Same-id calls
обновляют existing entry атомарно (entry никогда не исчезает из
коллекции — render видит её в каком-то state).

Pattern переиспользуем для других engine-нативов которые надо сделать
idempotent. Шаблон в `c3_log_bridge.h` (хук на `Log`); copy-paste +
adjust addresses/signatures.

## 6.10. DWS evaled script — `Log()` на top-level не fires если script ниже неправилен

Если script содержит compile-OK-runtime-bad construction (например
top-level var-with-init), даже **первая инструкция `Log('start')`
не выполняется**. Похоже DWS делает 2-phase processing (parse → run)
и если runtime-prepare упирается в проблему, выполнение не стартует
вообще.

Diagnostic checkpoints типа `Log('checkpoint 1')` в начале скрипта
помогают только если ВЕСЬ скрипт «прошел» runtime-prepare.

## 7. Перекрёстные ссылки

- `decompiled/debug.c` — DebugDraw*/DebugText* implementations
- `decompiled/_misc/_misc.c` — EvaluateCode/Thread implementations
- `native_mods/shared/c3_eval.h` — make_delphi_string helper
- `native_mods/shared/c3_log.h` — concurrent-safe CreateFileA-based logger
- `native_mods/plugins/hp_bars/` — пример line-based per-unit overlay
- `native_mods/plugins/unit_groups/` — пример text + agreggation
- `native_mods/plugins/game_settings/` — пример lobby-override через
  direct globals (gfloat_peacetime, gMap.settings.additional.*)
