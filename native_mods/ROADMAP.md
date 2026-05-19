# ROADMAP — улучшение инфраструктуры c3patch

Активный roadmap (декабрь 2026, user-driven). Если ты Claude в новой
сессии после компактизации — **прочитай этот файл целиком**,
переключись в текущий task, продолжи откуда остановились.

## Состояние

Базовая инфраструктура работает: 5 плагинов (game_settings,
balance_tweaks, cheats, hp_bars, unit_groups) + loader + INI-toggle.
Это roadmap для **улучшения качества** (debug, перформанс, GUI).

Roadmap-задачи делаются строго **по порядку**. После каждого task'а:
коммит + push + обновить «Статус» здесь.

---

## Task 1: DWS Log() bridge

**Цель**: позволить evalled-pascal вызвать `Log('whatever')` и увидеть
это в `C:\Temp\cossacks_inject.log`.

**Зачем**: сейчас debug любой проблемы в скрипте слепой. `Log()`
существует в DWS, пишет во внутренний debug-stream, мы из C-плагинов
его не видим. С bridge'ем: `Log('checkpoint A')` в скрипте → видим
в логе → знаем где упало.

**Подход**:
1. Найти DWS `Log` native (`derived/named_functions.json` для `"name":
   "Log"`). Получить адрес.
2. Декомпилировать — понять куда оно пишет. Либо в файл, либо в
   internal collection, либо в OutputDebugString.
3. Если в internal collection — periodic-read через C из плагина,
   forward в наш log. Если OutputDebugString — установить debug-listener.
4. Если в файл — просто читать тот файл, или hook'нуть Log и писать
   ОДНОВРЕМЕННО в обе локации.

**Артефакты**: новый файл `shared/c3_log_bridge.h` (или модификация
`c3_log.h`). Возможно hook через `c3_hook.h`.

**Статус**: ⏳ pending

---

## Task 2: `c3::safe_eval(name, script)` wrapper

**Цель**: стандартизированный шим вокруг `EvaluateCodeThread`.

**Сейчас**: каждый плагин пишет:
```cpp
const char *ds = c3::make_delphi_string(script);
bool ok = c3::EvaluateCodeThread()(ds);
c3::log_line("[plugin] eval returned %d\n", ok);
```

**После**:
```cpp
c3::safe_eval("plugin_name", script);
```

Внутри:
- Wrap script в Pascal `try/except` автоматически
- При except → вызов `Log('plugin_name eval error: ' + e.Message)`
  (использует Task 1 — bridge)
- Замер времени (Task 3)
- Result-логирование при failure

**Артефакты**: расширение `shared/c3_eval.h`.

**Статус**: ⏳ pending (зависит от Task 1 для error-logging через Log
bridge; без bridge просто try/except без message)

---

## Task 3: Per-plugin perf metrics

**Цель**: видеть какой плагин и какой тик тормозит.

**Подход**:
- `c3::safe_eval(name, script)` мерит `GetTickCount` до/после
- Если duration > SLOW_THRESHOLD_MS (например 50ms) → log с
  пометкой `[plugin] SLOW tick: Xms`
- Опционально: rolling-avg в C-side per-plugin, лог раз в N тиков

**Артефакты**: интегрировано в `safe_eval` из Task 2.

**Статус**: ⏳ pending

---

## Task 4: Host DLL pattern

**Цель**: один `c3patch.dll` host вместо N independent plugin-DLL'ов.

**Текущее**: 5 DLL, каждый сам полл'ит INI каждые 1.5с, держит свой
`_beginthreadex` worker. Overhead растёт линейно. Multiple worker
threads → потенциальные race на DWS-eval (хотя пока работает).

**После**:
- `c3patch.dll` — host (один worker thread, один INI-poll, один
  state-machine для match/menu transition)
- Plugins — DLL'ы которые **экспортируют** функции:
  ```cpp
  extern "C" __declspec(dllexport) void c3plugin_init(c3::HostApi *api);
  extern "C" __declspec(dllexport) void c3plugin_tick(double dt_ms);
  extern "C" __declspec(dllexport) void c3plugin_shutdown();
  extern "C" __declspec(dllexport) const c3::PluginManifest *c3plugin_manifest();
  ```
- Host загружает plugin-DLL'ы, зовёт init, в свой tick зовёт plugin tick'и
- `HostApi` даёт plugin'ам: `safe_eval`, `log_line`, `read_config`,
  `register_hook` etc

**Артефакты**: новый `host/` (рядом с `loader/`), refactor всех
plugin'ов в `plugins/*.dll` стиля. `shared/c3_plugin.h` — plugin
contract.

**Статус**: ⏳ pending (большой refactor, ~день)

---

## Task 5: API natives reference doc

**Цель**: единый каталог DWS-натив'ов которыми пользуемся, с
signature + gotchas + примером.

**Подход**: новый файл `internals/dws_natives_used.md` (или
`findings/meta/`):

```
## EvaluateCodeThread

`function EvaluateCodeThread(const code: String): Boolean`  
Address: 0x006c4a34

Compiles and dispatches Pascal-snippet в TDWSScriptEvalThread worker.
Returns true if compile+dispatch successful; runtime errors silent.

Gotchas:
- returned 1 != script успешно выполнился (только compile ok)
- script бежит в отдельном thread'е — gProfile может расходиться с
  main thread cache на пару тиков
- передаваемая string должна быть валидной Delphi-AnsiString
  (см. c3::make_delphi_string)

Example:
```pascal
gPlayer[0].setres[3] := not 999999;
```

## DebugTextWrite
...
```

Покрыть: EvaluateCodeThread, EvaluateCode, GetProjectModeInt,
DebugDrawLine, DebugDrawClean, DebugTextWrite, DebugTextClean,
GetPlayerHandleByIndex, GetPlayerGameObjectsCountByHandle,
GetGameObjectPositionXByHandle (+Y/Z), GetGameObjectVisibleByHandle,
GetGameObjectIsVolumeClippedByHandle, GetGameObjectPlayableObjectByHandle,
_unit_GetTObj (script), SetFOWEnable, ModLibrary* family,
StateMachineLibrary* family (для будущего hot-reload),
Log (после Task 1).

**Артефакты**: `internals/dws_natives_used.md` или
`findings/meta/dws_api_reference.md`.

**Статус**: ⏳ pending

---

## Task 6: GUI для c3patch

**Цель**: native GUI взамен INI-редактирования + live log.

**Tabs**:
1. **Plugins** — checkbox per plugin (enabled), expanded область с
   slider/textbox для каждого настраиваемого поля (multipliers, etc).
   Save в c3patch.ini автоматически (with debounce).
2. **Log** — tail c3patch.log realtime, фильтр по плагину,
   severity (если будут levels)
3. **Actions** — кнопки одноразовых операций:
   - Inject (re-inject c3patch.dll)
   - Force eval-flush (clear all DebugText/DebugDraw)
   - Reload mods (после Task 4 — если host DLL поддержит)

Не auto-close, sit-in-tray (опционально).

**Технологии**: 
- **Plain Win32** — 0 deps, ~1000 LOC boilerplate, native look
- **Dear ImGui** — ~25 файлов библиотеки compiled-in, modern look,
  быстрее в разработке для итераций
- Выбрать на момент старта task'а

**Артефакты**: `gui/` новая папка рядом с `loader/`. `c3patch.exe`
становится этим GUI'м (заменяет console loader).

**Статус**: ⏳ pending (~1-2 дня, в основном Win32/ImGui boilerplate)

---

## Принципы выполнения

- После каждого task'а: коммит + push + обновить «Статус» здесь
  (✅ done / ⏳ pending / 🔄 in-progress)
- Поддерживать обратную совместимость где возможно
- Документировать новое в `findings/meta/modding_lessons.md` и в
  memory (`reference_modding_lessons.md`)
- Не trogать `archive/` (исторические артефакты)

## Контекст для будущих Claude-сессий

- Проект: `c:\projects\other\cossacks-deep\native_mods\`
- Текущая структура: см. `ARCHITECTURE.md`
- Lessons learned: `findings/meta/modding_lessons.md`
- Memory hint: `reference-modding-lessons` (auto-loaded)
- Если что-то сломано: `git log` покажет последний коммит к каждому
  task'у
