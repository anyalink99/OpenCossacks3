# Modding guide для c3patch

Single entry point для разработчиков плагинов. Если ты читаешь это
впервые — пройди разделы по порядку. Если возвращаешься — содержание
ниже, прыгай к нужному.

## Содержание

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

⚠️ TODO HostApi extensions (Round 3 архитектуры):
- iterate units напрямую через HostApi (без DWS)
- hotkey registration
- event subscriptions (OnUnitDied и т.п.)
- cross-plugin messaging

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

## Связанные документы

- [`README.md`](README.md) — proj overview
- [`ARCHITECTURE.md`](ARCHITECTURE.md) — design decisions
- [`DWS_NATIVES.md`](DWS_NATIVES.md) — full reference API DWS-нативов
- [`CHANGELOG.md`](CHANGELOG.md) — version history
- [`../findings/meta/modding_lessons.md`](../findings/meta/modding_lessons.md) — gotchas + patterns
- [`../engine_bugs/`](../engine_bugs/) — known engine AVs catalog
