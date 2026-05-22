# Modding guide для c3patch

Single entry point для разработчиков плагинов. Если ты читаешь это
впервые — пройди разделы по порядку. Если возвращаешься — содержание
ниже, прыгай к нужному.

## Содержание

0. [Что c3patch умеет сегодня](#0-что-c3patch-умеет-сегодня) — overview platform'ы
1. [Quick start](#1-quick-start--новый-плагин-за-5-минут) — новый плагин за 5 минут
2. [Plugin contract](#2-plugin-contract) — что обязан экспортировать DLL
3. [Schema](#3-schema-self-describing-настройки) — self-describing настройки
4. [HostApi](#4-hostapi--что-плагин-получает) — что плагин получает
5. [DWS-eval'ed скрипты](#5-dws-evaled-скрипты-главное-оружие) — главное оружие модов
6. [Debug-rendering](#6-debug-rendering-текст--линии-в-world-space) — текст / линии в world-space
7. [Common patterns + gotchas](#7-common-patterns--gotchas) — устаканившиеся практики
8. [Troubleshooting](#8-troubleshooting) — когда что-то сломалось
9. [Dev tools](#9-dev-tools) — gen_plugin / build_all / логи
10. [Distribution](#10-distribution) — как раздать community
11. [Scripts vs Plugins](#11-scripts-vs-plugins--что-когда-использовать) — что когда использовать
12. [Hot-reload + debug-mode](#12-hot-reload--debug-mode-dev-workflow) — dev workflow

---

## 0. Что c3patch умеет сегодня

**Платформа** — DLL-инжектор для Cossacks 3, с host'ом который:
- Загружает множество plugin'ов из одного `c3patch.dll`
- Каждый плагин self-describing через schema → INI и GUI автогенерятся
- Ловит engine-bugs (Access Violations внутри cossacks.exe и GPU
  драйверов) через Vectored Exception Handler — popup'ы не появляются
- Поддерживает hot-reload плагинов без перезапуска игры
- Корректно завершается до Halt → FastMM → ExitProcess (без warning'а
  про FreeMem)
- Предоставляет 4 типа intra-mod коммуникации: hotkeys, events
  (`on_tick/on_match_start/...`), pub/sub messaging, prebuilt
  HostApi (iterate units, config IO, log)

**GUI** (`c3patch_gui.exe`) — Win32 + DX11 + ImGui:
- Авто-инжектит c3patch.dll при появлении PID Cossacks
- 4 tab'a: Плагины (schema-driven UI), Лог (live tail с подсветкой),
  Действия (inject/open log/INI), Скрипты (inline DWS-pascal editor)
- Не блокирует plugin DLL'и (deep-copy schema → FreeLibrary)

**10 stock плагинов** (можно отключить, заменить, дополнить):

| Plugin | Что делает |
|---|---|
| `game_settings` | Override lobby: peacetime / FOW / стартовые ресурсы / limit / startingunits |
| `balance_tweaks` | Множители HP / damage / attack speed / vision / cost / buildtime |
| `cheats` | Разблокирует gProfile.bCheat* (switch player, peace mode, no-fog, etc) |
| `hp_bars` | HP-полоски над юнитами (DebugDrawLine) |
| `unit_groups` | Текст N / DPS / HP над группами same-type юнитов |
| `resource_chunks` | Текст N/M (current/max peasants) над шахтами, деревьями, камнями |
| `trade` | Снимает ally-фильтр диалога «Передать ресурсы» (GUI-hook через DWS-eval) |
| `range_circles` | Attack-range окружность над selected unit'ом, обтягивает terrain |
| `cadencer_cap` | Клампит cadencer max_step — гасит dt-спайк (alt-tab/slow-PC), меньше desync |
| `pause_on_alttab` | Alt-tab → встроенная synchronized MP-пауза (WritePause), ноль рассинхрона |

**Distribution**: build_all → `dist/` (loader + host + GUI + plugins +
INI) → zip → готовый community release.

**Что НЕ умеет** (roadmap):
- Engine-event subscriptions через native-хуки (`OnUnitDied/
  OnDamageDealt` ещё не реализованы — пока только built-in: tick / match /
  second)
- Networking/multiplayer-mod-sync (rated-safe режим, fingerprint
  exchange между игроками)
- Auto-update механизм
- Installer (NSIS/Inno)
- Plugin marketplace

---

---

## 1. Quick start — новый плагин за 5 минут

```bat
cd c:\projects\other\cossacks-deep\native_mods\dev
gen_plugin.bat my_plugin
```

Создаст:
```
native_mods\plugins\my_plugin\
   build.bat
   my_plugin.cpp     <-- skeleton с c3plugin_* exports + schema
```

Дальше:

1. **Edit** `my_plugin.cpp` — заполни `read_cfg()`, `build_apply()` (DWS-pascal),
   расширь `FIELDS[]` под свои настройки.
2. **Build**: `plugins\my_plugin\build.bat` → создаст `my_plugin.dll`.
3. **Install**: добавь `plugins/my_plugin.dll` в `[loader] plugins=` в
   `c3patch.ini` (или просто скопируй `.dll` в `dist/plugins/` и
   `c3patch_gui.exe` подхватит при следующем re-scan).
4. **Test**: запусти Cossacks через `c3patch_gui.exe`. GUI автоматически
   создаст INI-секцию `[my_plugin]` со всеми defaults из твоей schema.

## 2. Plugin contract

Каждый плагин — DLL экспортирующая 5 функций (см. `shared/c3_plugin.h`):

```cpp
extern "C" {
    __declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void);
    __declspec(dllexport) const c3::PluginSchema   *c3plugin_get_schema(void);
    __declspec(dllexport) void c3plugin_init(const c3::HostApi *api);
    __declspec(dllexport) void c3plugin_tick(void);
    __declspec(dllexport) void c3plugin_shutdown(void);
}
```

- **manifest** — name, version, interval_ms (как часто host вызывает tick),
  run_in_menu (1 = тикать и в menu, 0 = только в матче).
- **get_schema** — описание INI-полей + GUI-контролов. См. §3.
- **init** — host вызывает один раз при загрузке. Сохрани `api` в global.
- **tick** — host вызывает по interval_ms. Здесь — INI-poll, состояние,
  eval DWS-скриптов.
- **shutdown** — при выгрузке DLL. Обычно ничего не нужно (статика
  очистится автоматом).

Skeleton от `gen_plugin.bat` уже содержит всё это.

## 3. Schema (self-describing настройки)

Schema это статический массив `PluginField`:

```cpp
static const c3::PluginField FIELDS[] = {
    {"enabled", "Enabled", "Описание для tooltip'а",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"threshold", "HP threshold (%)", "При HP ниже этого — alert.",
     c3::FT_INT, false,50,0,nullptr, 0,0,0, 0,100, nullptr,nullptr,nullptr},

    {"color", "Color", "",
     c3::FT_STRING_ENUM, false,0,0,"red", 0,0,0, 0,0,
     COLOR_LABELS, nullptr, COLOR_VALUES},
};
```

Поддерживаемые `FieldType`:
- `FT_BOOL` — checkbox
- `FT_INT`, `FT_FLOAT` — numeric input (используй `imin/imax/idef` или `fmin/fmax/fstep/fdef`)
- `FT_STRING` — text input
- `FT_INT_ENUM` — combo box с int-значениями (заполни `enum_labels + enum_int_vals`)
- `FT_STRING_ENUM` — то же но string-значения (`enum_labels + enum_str_vals`)
- `FT_PEACETIME_SPECIAL` — ad-hoc widget (использует только `game_settings`)

**Что хост делает с schema:**
- На load плагина — для каждого field, если ключа НЕТ в INI, пишет default.
  Existing keys не трогает (preserve user customisations).
- GUI читает schema, рендерит контролы автоматически.

Добавил новый field в FIELDS — при следующем запуске INI авто-засеется,
GUI отрисует новый widget без правок где-либо ещё.

## 4. HostApi — что плагин получает

В `init(api)` сохрани указатель. Доступно:

Базовые методы (api_version=1):

```cpp
api->log(plugin_name, fmt, ...);      // printf-style в c3patch.log
api->safe_eval(name, script);          // запустить DWS-pascal код, см. §5
api->get_project_mode();               // 0=menu, 1=editor, 2=match
api->config_int(section, key, fallback);
api->config_bool(...);
api->config_float(...);
api->config_str(section, key, fallback, out, outlen);
api->ini_path;                         // путь к c3patch.ini
api->host_self;                        // HMODULE c3patch.dll
```

R3 extensions (api_version >= 2):

**Iterate game state без DWS-eval** — быстрее чем `safe_eval`, можно
в hot path плагина:

```cpp
int n = api->get_player_count();                  // 12
for (int pi = 0; pi < n; pi++) {
    int plh = api->get_player_handle(pi);
    if (!plh) continue;
    int cnt = api->get_unit_count(plh);
    for (int ui = 0; ui < cnt; ui++) {
        int hnd = api->get_unit_handle(plh, ui);
        if (!api->get_unit_visible(hnd)) continue;
        float x = api->get_unit_pos_x(hnd);
        ...
    }
}
```

Доступно: `get_player_count/handle`, `get_unit_count/handle`,
`get_unit_pos_x/y/z`, `get_unit_visible`, `get_unit_playable`,
`get_project_mode_int`. Для TObj-derived полей (cid/id/hp/pl)
пока через DWS-eval (раскроем offsets в V2).

**Hotkey API** — регистрация callback'а на клавишу:

```cpp
void my_callback(void *user_data) {
    g_api->log("my_plugin", "F5 pressed!\n");
}

// В init():
int id = api->register_hotkey("my_hotkey", VK_F5,
                               c3::HOTKEY_MOD_CTRL,  // или _NONE/_SHIFT/_ALT
                               my_callback, nullptr);
```

Callback бежит на отдельной hotkey-poll-thread (~40ms latency). Должен
быть быстрым. Если нужна тяжёлая работа — `publish("my_event", ...)` и
плагин подпишется на следующем tick'е.

**Event subscriptions** — built-in events host publish'ит автоматически:

```cpp
void on_match_start(const char *event, const void *data, int size, void *ud) {
    g_api->log("my_plugin", "match started!\n");
}

// В init():
api->subscribe_event("on_match_start", on_match_start, nullptr);
```

Topics: `on_tick`, `on_match_start`, `on_match_end`, `on_second`.
TODO дополнить engine-event'ами через хуки natives:
`OnUnitDied/OnBuildingCompleted/OnDamageDealt`.

**Cross-plugin messaging** — pub/sub любых custom topic'ов:

```cpp
// Плагин A publish'ит:
api->publish("damage_dealt", &damage_data, sizeof(damage_data));

// Плагин B подписан:
void on_damage(const char *topic, const void *data, int size, void *ud) {
    auto *d = (DamageData*)data;
    // рисуем floating-damage-number...
}
api->subscribe_msg("damage_dealt", on_damage, nullptr);
```

## 5. DWS-eval'ed скрипты — главное оружие

`safe_eval(name, pascal_code)` запускает Pascal-snippet в DWS-script
context'е Cossacks'а. Из него доступны ВСЕ глобальные scripting-перeменные
игры (`gPlayer`, `gMap`, `gObjProp`, ...) и все DWS-natives (см.
[`DWS_NATIVES.md`](DWS_NATIVES.md)).

Это **самый мощный** механизм — можно менять game state, читать любые
структуры, рендерить overlays через DebugTextWrite/DebugDrawLine.

### Главные правила

**ВСЕ правила собраны в [`findings/meta/modding_lessons.md`](../../findings/meta/modding_lessons.md).**
Прочитай ВЕСЬ раздел §6, особенно §6.7-§6.11. Кратко самое важное:

- **Var declarations СНАЧАЛА** на top-level скрипта, никаких statements
  между ними. Иначе compile-OK + runtime-fails silently.
- **DWS не делает short-circuit** boolean — `if (p<>nil) and (p^.x>0)`
  упадёт на nil. Только nested if или separate guards.
- **TIntegerList.GetCount**, не `.Count`. Несоблюдение — silent runtime
  death.
- **DebugTextWrite ADDS**, не REPLACE — используй `DebugTextClean(id);
  DebugTextWrite(id, ...)` пару. Per-id, не `Clean('')` (стирает чужое).
- **Y-coord для DebugTextWrite** — реальная высота terrain'а / объекта,
  не фиксированный 5. Иначе render-cull AV.

### Шаблон загрузки скрипта

```cpp
void build_apply(char *out, size_t out_size) {
    snprintf(out, out_size,
        "DebugTextClean('myid'); "
        "DebugTextWrite('myid', 'sans14', 'hello', 0, 5, 0, 0.05, "
        "  1, 1, 1, 1, 1, 1); ");
}

// В tick():
char buf[4096];
build_apply(buf, sizeof(buf));
g_api->safe_eval("my_plugin", buf);
```

## 6. Debug-rendering: текст + линии в world-space

См. [`DWS_NATIVES.md`](DWS_NATIVES.md) §4 для full API. И
`modding_lessons.md` §2 для семантики коллекций и cleanup-стратегий.

Краткая шпаргалка:

| Нужно | Native |
|---|---|
| Текст в world-space | `DebugTextWrite(id, 'sans14', text, x, y, z, scale, r,g,b,a, align, layout)` |
| Линия | `DebugDrawLine(name, x1,y1,z1, x2,y2,z2, r,g,b)` |
| Куб (wireframe) | `DebugDrawBox(name, x,y,z, size, r,g,b)` |
| Сфера | `DebugDrawSphere(name, x,y,z, radius, slices, stacks, r,g,b)` |
| Cleanup per-id | `DebugTextClean(id)` / `DebugDrawClean(name)` (exact match, NO prefix) |

Font names: `sans10..sans21`, `serif12`. Scale `0.03..0.05` = subtitle,
`1.0` = огромный.

## 7. Common patterns + gotchas

### Per-tick INI re-read

```cpp
DWORD now = GetTickCount();
if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
    read_cfg();
    g_last_ini_check = now;
}
```

→ Plugin замечает изменения в INI в течение ~1.5 сек (без перезапуска).

### Active state guard

```cpp
int mode = g_api->get_project_mode();
bool active = (mode == 1 || mode == 2) && g_cfg.enabled;
if (active != g_was_active) {
    g_api->log("my_plugin", "state: %s\n", active ? "ACTIVE" : "INACTIVE");
    g_was_active = active;
}
if (!active) return;
```

### Defensive iteration

```pascal
for plInd := 0 to gc_MaxPlayerCount-1 do begin
   var plh: Integer = GetPlayerHandleByIndex(plInd);
   if plh = 0 then continue;
   count := GetPlayerGameObjectsCountByHandle(plh);
   for i := 0 to count-1 do begin
   try
      hnd := GetGameObjectHandleByIndex(i, plh);
      if hnd = 0 then continue;
      pObj := _unit_GetTObj(hnd);
      if pObj = nil then continue;
      if TObj(pObj).hp <= 0 then continue;
      ...
   except end;
   end;
end;
```

`try/except end` обязательно — иначе одиночный exception в script kill'ит
весь evalled tick.

### Env-objects (деревья, камни, поля)

НЕ возвращаются через `GetPlayerGameObjectsCountByHandle`. Итерируются
через **`gResGrid[gx][gy]`** (160×160 cells of 4 tiles each). См.
`modding_lessons.md` §6.8 — там полный pattern. Engine pre-aggregated:
`fResCount[restype]` и `fWorkerCount[plInd][restype]` на ячейку.

## 8. Troubleshooting

### Plugin не загружается

Лог `c3patch.log` (рядом с `c3patch.exe`):
- `[host] LoadLibrary FAILED` → DLL не валидный, missing deps
- `[host] plugin <name> missing exports` → не экспортирован `c3plugin_*`
- `[host]   no schema export (legacy plugin)` → старый плагин без `c3plugin_get_schema`

### Plugin загружен но ничего не происходит

Лог:
- `[<name>] state: ACTIVE` → tick'и идут, eval вызывается
- `[<name>] safe_eval: compile FAILED` → синтаксис Pascal
- `[<name>] safe_eval: SLOW dispatch Nms` → eval тяжёлый, оптимизируй

Если ни одного из этих и script не работает → silently dies в DWS
worker. Прочитай `modding_lessons.md` §6.9 / §6.10.

### Popup «Access violation at 0x...»

См. [`engine_bugs/`](../engine_bugs/) — каталог known engine-AVs.
Если адрес ваш не там → добавь в `g_known_avs[]` в
`native_mods/host/host.cpp`, см. как сделаны другие. Также см.
`modding_lessons.md` §6.7 «Vectored Exception Handler pattern».

### Текст не рисуется

- Y-coord неверный (не на уровне terrain'а)
- ID коллизия с другим плагином (используй уникальный prefix)
- Font invalid (silent no-op)
- См. `modding_lessons.md` §6.8 («Y координата из реального объекта»)

## 9. Dev tools

### `dev/gen_plugin.bat <name>`

Scaffold нового плагина (см. §1).

### `build_all.bat`

Билдит loader + host + GUI + все плагины, копирует в `dist/`.
**Preserve `dist/c3patch.ini`** — не перезатирает user customisations.

### Per-plugin `build.bat`

Билдит только один DLL. Полезно при изменении одного плагина.

### `dev/attach.py` и `dev/inject.py`

Python скрипты для injection при разработке (как альтернатива
`c3patch_gui.exe`).

### Лог `c3patch.log`

Главный диагностический ресурс. Tail его в отдельном окне при
тестировании. GUI Actions tab имеет «Открыть c3patch.log в редакторе».

## 10. Distribution

Финальная сборка для community:

1. `build_all.bat` (full rebuild + stage)
2. Содержимое `dist/`:
   - `c3patch.exe` — console loader (legacy fallback)
   - `c3patch_gui.exe` — main GUI launcher
   - `c3patch.dll` — host
   - `c3patch.ini` — config
   - `c3patch.ini.example` — defaults template
   - `plugins/*.dll` — все плагины
   - `README.md` — user instructions

3. Zip `dist/` целиком → share.
4. User extract'ит куда угодно, запускает `c3patch_gui.exe`. GUI
   auto-injects при запуске Cossacks.

---

## 11. Scripts vs Plugins — что когда использовать

GUI имеет вкладку «Скрипты» — multiline editor для inline DWS-pascal.
Жмёшь Run → код записывается в `dist/inline_script.dws`, host
подхватывает на следующем worker-tick'е и eval'ит через `safe_eval`.
Output от `Log('...')` идёт в `c3patch.log` (видно в Лог-вкладке).

**Scripts могут делать многое из того что plugins**, но не всё:

| Возможность | Scripts | Plugins |
|---|---|---|
| Запустить DWS-pascal | ✓ | ✓ |
| Доступ к gPlayer / gMap / gObjProp | ✓ | ✓ |
| Любые DWS-natives (DebugTextWrite, etc) | ✓ | ✓ |
| One-shot выполнение | ✓ | ✗ |
| **Persistent state** между тиками | ✗ (каждый Run — fresh eval) | ✓ (globals в C++) |
| **Периодический tick** | ✗ (нужна руками re-Run или таймер в скрипте) | ✓ (`c3plugin_tick` interval_ms) |
| **INI config + GUI controls** | ✗ | ✓ (через schema) |
| **HostApi** (hotkey/event/messaging) | ✗ (no C++ side) | ✓ |
| **Hot-reload** через INI flag | n/a (script переписывается между Run) | ✓ (`_reload=1`) |
| **Crash isolation** через SEH | ✓ через VEH | ✓ через VEH + per-tick SEH |
| **Уровень готовности** | Прототип / эксперимент | Production / релиз |

**Когда использовать Scripts:**
- Быстрый one-shot эксперимент («дай мне 999999 золота прямо сейчас»)
- Тестирование DWS-паттерна перед обёрткой в plugin
- Debug-инспекция game-state'а («что у TObj.individual.addpeasantabsorber?»)
- Прототип идеи для будущего плагина

**Когда нужен Plugin:**
- Любая фича которая должна работать каждый тик / каждый матч
- Любая фича с настройками которые user меняет
- Любая фича использующая hotkey / event / messaging
- Любое distribution для community

**Workflow перехода Script → Plugin:**

1. Прототипировал в Scripts tab — работает
2. `dev/gen_plugin.bat my_plugin` — scaffold
3. Перенёс DWS-код из script'а в `build_apply()`
4. Добавил FIELDS[] в schema под нужные настройки
5. `plugin_<name>/build.bat` → dll → `dist/plugins/`
6. В GUI: «Re-scan plugin list» → твой плагин появился с UI

## 12. Hot-reload + debug-mode — dev workflow

С R2-фичами цикл разработки плагина стал:

**Старый workflow** (до hot-reload):
```
edit plugin .cpp → close Cossacks → build → start Cossacks via Steam →
дойти до матча → проверить → close → ...
```
~30 сек на итерацию.

**Новый workflow** (с hot-reload):
```
edit plugin .cpp → build → write [plugin] _reload=1 в c3patch.ini →
host подхватит → ~3 сек на итерацию
```

**Подробности:**

- **GUI больше не блокирует plugin DLL'и** — после `LoadLibrary` GUI
  сразу deep-copy'ит schema в свой heap и `FreeLibrary`. Можно
  пересобирать plugin'ы пока GUI открыт.
- **`_reload = 1`** в plugin-секции INI — host видит, делает
  `shutdown_fn → FreeLibrary → LoadLibrary → init_fn` для этого
  плагина. После reload — обнуляет `_reload` обратно в 0. В логе
  `[host] reload OK: 'plugin_name'`.
- **`_debug = 1`** — host пишет `[plugin] tick start / tick done in Xms
  (avg Y, max Z, count N)` в лог на каждый тик. Сразу видно если плагин
  тормозит / падает.
- **Crash bundle** в `dist/crashes/<ts>_0xADDR.txt` — для каждого
  нового exception address полный dump: registers, stack, module info.
  Лимит 10 unique IP'ов per host-lifetime (anti-flood). Удобно для
  диагностики НЕопознанных AV'ов которые ещё не в нашем VEH-списке.

**Полезные команды:**

```bat
:: Hot-reload одного плагина
echo. >> dist\c3patch.ini
echo [hp_bars]>> dist\c3patch.ini
echo _reload = 1>> dist\c3patch.ini

:: Включить verbose-tick-log для одного плагина
echo. >> dist\c3patch.ini
echo [resource_chunks]>> dist\c3patch.ini
echo _debug = 1>> dist\c3patch.ini

:: Tail лог в отдельном окне
powershell Get-Content dist\c3patch.log -Wait -Tail 30
```

Или просто открой `c3patch.ini` в Notepad, добавь ключ, save — host
заметит через ~1.5 сек.

## Связанные документы

- [`README.md`](README.md) — proj overview
- [`ARCHITECTURE.md`](ARCHITECTURE.md) — design decisions
- [`DWS_NATIVES.md`](DWS_NATIVES.md) — full reference API DWS-нативов
- [`CHANGELOG.md`](CHANGELOG.md) — version history
- [`../findings/meta/modding_lessons.md`](../findings/meta/modding_lessons.md) — gotchas + patterns
- [`../engine_bugs/`](../engine_bugs/) — known engine AVs catalog
