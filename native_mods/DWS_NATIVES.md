# DWS natives reference (c3patch surface)

Каталог нативов DWS-движка (cossacks.exe), которые сейчас используют
плагины c3patch и хост. Чисто справочно: «что есть, как зовётся, где
лежит, какие подводные».

Подробные lessons-learned (race-conditions, runtime-крах workerа,
авто-обёртка `try/except`) — в [findings/meta/modding_lessons.md](../findings/meta/modding_lessons.md).

Адреса — RVA из `cossacks.exe`. ASLR off, ImageBase=0x00400000 ⇒ RVA
= runtime virtual address, абсолютные хуки работают.
Источник: `derived/named_functions.json`.

---

## 1. Script eval / dispatch

| Native | Адрес | Сигнатура (Pascal) | Возврат |
|---|---|---|---|
| `EvaluateCode` | `0x006c4a0c` | `procedure (const code: String)` | — (синхронно, main thread) |
| `EvaluateCodeThread` | `0x006c4a34` | `function (const code: String): Boolean` | true = compile+dispatch ok |
| `EvaluateFile` | `0x006c4a20` | `function (const filename: String): Boolean` | — |
| `EvaluateFileThread` | `0x006c4a48` | `function (const filename: String): Boolean` | — |

**Использование в c3patch:** только `EvaluateCodeThread`, через `c3::safe_eval(name, script)` ([shared/c3_eval.h](shared/c3_eval.h)).

Гочи:
- Параметр — Delphi AnsiString с 8-байтовым header'ом (`refcount: Int32, length: Int32`). C-строку напрямую передавать нельзя — wrap'ить через `c3::make_delphi_string`.
- Return `true` ⇒ компиляция и dispatch OK. **Runtime-ошибки молча убивают worker** (modding_lessons §1). Защита: SEH в `safe_eval` (нативный AV), `try/except` внутри Pascal (Delphi exceptions).
- Stack-overflow при больших локальных массивах — DWS worker тихо умирает. Использовать `gIntegerList` или другие heap-коллекции.

---

## 2. Game state queries

| Native | Адрес | Сигнатура | Возврат |
|---|---|---|---|
| `GetProjectModeInt` | `0x006aa420` | `function: Integer` | 0=menu, 1=editor, 2=match |
| `GetGameTime` | `0x006ac7f4` | `function: Float` | game-seconds с начала матча |
| `IsLanGame` | `0x00684010` | `function: Boolean` | true = multiplayer-сессия |

`GetProjectModeInt` — главный гейт для большинства плагинов: тикать
только при `mode == 2` (match) или `>=1` (включая editor для visual-плагинов: `run_in_menu` в манифесте).

---

## 3. Player / world object handles

| Native | Адрес | Сигнатура |
|---|---|---|
| `GetPlayerHandleByIndex` | `0x006948a0` | `function (idx: Integer): Integer`  (0 = нет такого) |
| `GetPlayerGameObjectsCountByHandle` | `0x00696294` | `function (plhnd: Integer): Integer` |
| `GetGameObjectHandleByIndex` | `0x0064e6b4` | `function (idx: Integer, plhnd: Integer): Integer` |
| `GetGameObjectPositionXByHandle` | `0x006477dc` | `function (hnd: Integer): Float` |
| `GetGameObjectPositionYByHandle` | `0x00646abc` | `function (hnd: Integer): Float` |
| `GetGameObjectPositionZByHandle` | `0x00646aec` | `function (hnd: Integer): Float` |
| `GetGameObjectVisibleByHandle` | `0x0064d718` | `function (hnd: Integer): Boolean` |
| `GetGameObjectIsVolumeClippedByHandle` | `0x00652d30` | `function (hnd: Integer): Boolean` |
| `GetGameObjectPlayableObjectByHandle` | `0x0064ac80` | `function (hnd: Integer): Boolean` |

Канонический паттерн обхода всех юнитов:

```pascal
for plInd := 0 to gc_MaxPlayerCount-1 do begin
  plh := GetPlayerHandleByIndex(plInd);
  if plh = 0 then continue;
  count := GetPlayerGameObjectsCountByHandle(plh);
  for i := 0 to count-1 do begin
    hnd := GetGameObjectHandleByIndex(i, plh);
    if hnd = 0 then continue;
    // GetGameObjectVisibleByHandle, GetGameObjectPlayableObjectByHandle,
    // _unit_GetTObj(hnd), …
  end;
end;
```

Гочи:
- `Playable` фильтрует декорации, эффекты, projectile-объекты.
- `Visible` — игровая видимость (live, не убит), не путать с FOW.
- `IsVolumeClipped` — frustum-cull, не относится к FOW.

---

## 4. Debug visuals

| Native | Адрес | Сигнатура |
|---|---|---|
| `DebugDrawLine` | `0x006ebda0` | `(id, x1,y1,z1, x2,y2,z2, r,g,b)` |
| `DebugDrawBox` | `0x006ebe80` | `(id, x,y,z, size, r,g,b)` |
| `DebugDrawSphere` | `0x006ec364` | `(id, x,y,z, radius, slices, stacks, r,g,b)` |
| `DebugDrawClean` | `0x006ebd30` | `(id)`  — id `''` чистит всё |
| `DebugTextWrite` | `0x006ec710` | `(id, font, text, x,y,z, scale, r,g,b,a, align, layout)` |
| `DebugTextClean` | `0x006ec824` | `(id)`  — id `''` чистит всё |

Шрифты (см. modding_lessons §3): `'sans10'..'sans21'`, `'serif12'`.
Если шрифт не найден → silent no-op.

Гочи:
- Same id не заменяет, а **добавляет** в коллекцию → нужен `DebugDrawClean` каждый тик.
- DrawLine и TextWrite — раздельные коллекции; `DebugDrawClean('')` НЕ трогает тексты, и наоборот.
- Если два плагина зовут `DebugDrawClean('')` — стирают друг другу линии. Использовать prefix-id-namespace.
- `align`/`layout` для текста: `1,1` = центрированный по обеим осям (см. unit_groups).
- `scale` для текста: `0.03..0.05` — нормальный subtitle, `1.0` — гигантский.

---

## 5. World-state mutators

| Native | Адрес | Сигнатура |
|---|---|---|
| `SetFOWEnable` | `0x006b817c` | `procedure (enabled: Boolean)` |

Прочие меняем напрямую через присваивания DWS-глобалам (`gbool_peacemode`, `gMap.settings.additional.<field>`, `gPlayer[i].setres[j]` и т.п.). См. game_settings plugin для образцов.

---

## 6. Logging / strings

| Native | Адрес | Сигнатура |
|---|---|---|
| `Log` | `0x0060dbd8` | `procedure (msg: String)` |
| `IntToStr` | `0x0060e140` | `function (n: Integer): String` |

`Log` — хук установлен в [shared/c3_log_bridge.h](shared/c3_log_bridge.h),
вызовы из любого DWS-скрипта пишутся в `c3patch.log` с префиксом
`[dws_log]`. Включая стоковые движковые `Log()` (видно `:: STEAM
CALLBACK ::` и подобные).

---

## 7. DWS-script globals (поля, не функции)

Не имеют отдельных адресов — это символы скриптового рантайма,
доступны напрямую из любого `EvaluateCodeThread`-скрипта.

### Игроки и юниты

```
gPlayer: array [0..gc_MaxPlayerCount-1] of TPlayer
  .res[gc_ResCount]         — текущие ресурсы
  .setres[gc_ResCount]      — buffered, применяется next tick
  .lanres[gc_ResCount]      — LAN-sync копия
  .objbase[cid][id]: TObjBase
    .maxhp                  — Integer
    .buildtime              — Float (g-сек)
    .weapon[gc_obj_MaxWeapon] — array of TObjWeapon (может быть nil)
      .damage               — Integer
      .pause                — Float (g-сек между ударами)
    .price[gc_ResCount]     — Integer

gMap
  .settings.additional      — балloon/cannons/century18/limit/startingunits
  .players[plInd].color     — индекс в gKeyColor

gObjProp[cid][id]
  .bbuilding                — Boolean
  .vision                   — Integer (FOW-радиус, тайлы)

gKeyColor[colorIdx]: array[0..2] of Float — RGB 0..1

gProfile
  .bCheatSwitchPlayer / .bCheatPeaceMode / etc. — Boolean
```

### Глобальные тех. флаги

```
gbool_peacemode    : Boolean
gfloat_peacetime   : Float  (game-seconds)
gIntegerList       : TIntegerList  (heap-аллок, безопасен для агрегации)
```

### Типы для cast'инга unit-pointers

```
_unit_GetTObj(hnd): Pointer          — script-helper
TObj(p)                              — cast Pointer → TObj-запись
  .pl                                — player index (Integer)
  .cid                               — country id (Integer, 0..gc_MaxCountryCount-1)
  .id                                — unit type id (Integer, 0..gc_country_maxmembers-1)
  .hp                                — Integer (0 = dead)

TObjWeapon(p)                        — cast Pointer → weapon-запись
  .damage, .pause                    — см. выше
```

---

## 8. DWS-script константы

| Имя | Семантика |
|---|---|
| `gc_MaxPlayerCount` | макс. число игроков (8) |
| `gc_MaxCountryCount` | макс. число наций |
| `gc_country_maxmembers` | макс. unit-id-ов на нацию |
| `gc_obj_MaxWeapon` | слотов оружия у юнита |
| `gc_ResCount` | число типов ресурсов |
| `gc_MaxColorCount` | палитра gKeyColor |

Конкретные числа не хардкодим — конструкции `for i := 0 to gc_X-1 do` независимы от значений.

---

## 9. Bounds-checks (обязательные перед доступом к gPlayer/gObjProp)

Уже наступали на грабли: при `hp=0` или для transient-объектов
`pl/cid/id` могут вылезти за границы массивов → AV `Read of 0x00000030`
(оффсет `.damage` / `.maxhp`). Канонический guard перед любым `gPlayer[pl].objbase[cid][id].…` / `gObjProp[cid][id].…`:

```pascal
pl  := TObj(pObj).pl;
cid := TObj(pObj).cid;
id  := TObj(pObj).id;
if (pl  < 0) or (pl  >= gc_MaxPlayerCount)     then continue;
if (cid < 0) or (cid >= gc_MaxCountryCount)    then continue;
if (id  < 0) or (id  >= gc_country_maxmembers) then continue;
if TObj(pObj).hp <= 0                          then continue;
```

И для weapon[w]:

```pascal
wp := gPlayer[pl].objbase[cid][id].weapon[w];
if wp = nil                       then continue;
if TObjWeapon(wp).damage <= 0     then continue;
if TObjWeapon(wp).pause  <= 0     then continue;
```

**NB: DWS не делает short-circuit boolean.** Комбинированное
`if (wp <> nil) and (TObjWeapon(wp).damage > 0) then ...` крашит
с тем же `Read of 0x00000030` потому что DWS вычисляет ОБА операнда
`and`, и второй лезет в `.damage` у nil-pointer. Только отдельные
`if-continue` или вложенные `if`:

```pascal
if wp <> nil then
  if TObjWeapon(wp).damage > 0 then ...
```

Дополнительно — Pascal `try/except end;` вокруг внутреннего цикла
(ловит Delphi-исключения; native AV ловит SEH в `safe_eval`, см. §1).

---

## 10. Парсер игры (config-tree, для будущих задач)

| Native | Адрес | Назначение |
|---|---|---|
| `ParserGetIntValueByKeyByHandle` | `0x006eabd4` | Читает int из `.script`-дерева в runtime |

Пока не используется ни одним плагином, но в `c3_addrs.h` объявлено
для будущих кейсов: подмена параметров без `EvaluateCodeThread`.

---

## 11. Lan / session management (для будущих задач)

| Native | Адрес | Назначение |
|---|---|---|
| `LanShutdown` | `0x006841ec` | Закрыть сетевой стек |
| `LanTerminateGame` | `0x00685354` | Прервать текущий матч |

Тоже не используются. Объявлены для GUI-actions (Task 6) или
graceful-disable cheats в rated-режиме.

---

## 12. Не покрыто здесь (на будущее)

- `Mod*` family (`ModLibrary*`) — для hot-reload скриптов мода в runtime. Пока не разбирали.
- `StateMachineLibrary*` — для модификации поведенческих state-machines (атака, патруль, …). Пока не разбирали.
- Animation API (`GetGameObjectAnimation*`) — могут пригодиться визуальным плагинам (HP-bars поверх sprite, etc).
- `_unit_*` script-helpers кроме `_unit_GetTObj` — не каталогизированы, искать в `data/scripts/lib/unit.inc/`.

---

## Источники

- Адреса нативов: `derived/named_functions.json` (Ghidra Pass-2, см. memory `reference_ghidra_setup`).
- Сигнатуры и семантика: `data/scripts/lib/classes.script`, `data/scripts/lib/unit.inc/*`, реверс декомпилятором.
- Поведенческие гочи и lessons learned: [findings/meta/modding_lessons.md](../findings/meta/modding_lessons.md).
- Канонические Pascal-паттерны: [plugins/unit_groups/unit_groups.cpp](plugins/unit_groups/unit_groups.cpp), [plugins/hp_bars/hp_bars.cpp](plugins/hp_bars/hp_bars.cpp).
