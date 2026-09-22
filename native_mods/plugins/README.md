# plugins/ — community-патчи Cossacks 3

Каждый плагин — отдельный DLL который инжектируется в `cossacks.exe`
через `c3patch.exe` loader. Плагины независимы: можно ставить
любую комбинацию.

## Существующие

| Plugin | Что делает | Конфиг |
|---|---|---|
| [`anticheat`](anticheat/README.md) | Защита от злоумышленников, которые вторгаются в идущий матч | `[anticheat] enabled=0/1`; логирование: `log_kills`, `log_roster`, `log_allow`, `log_system` |
| [`give_resources`](give_resources/) | Заливает кастомное количество ресурсов всем игрокам при старте каждого матча | `[give_resources] amount=N enabled=0/1` |

## Как написать новый плагин

1. **Скопировать template.** Самый простой работающий пример —
   `give_resources/` (использует DWS Eval, без хуков). Скопируй папку
   под новым именем:
   ```
   cp -r plugins/give_resources plugins/my_plugin
   cd plugins/my_plugin
   ren give_resources.cpp my_plugin.cpp
   ```
2. **Прави `my_plugin.cpp`** — изменить `c3::log_attach_banner` имя,
   секцию INI `[my_plugin]`, логику worker'а.
3. **Прави `build.bat`** — `give_resources.cpp/dll` → `my_plugin.cpp/dll`.
4. **Build.** `build.bat`.
5. **Зарегистрируй в `c3patch.ini.example`** — добавить
   `plugins/my_plugin.dll` в `[loader] plugins=` и свою секцию.
6. **Тест.** Запусти cossacks через Steam → меню → Python
   `dev/attach.py --dll plugins/my_plugin/my_plugin.dll`.

## Доступные shared-утилиты

Все в [`../shared/`](../shared/) (header-only, инклюдь как
`#include "../../shared/c3_eval.h"`):

| Header | Что даёт |
|---|---|
| `c3_addrs.h` | Канонические адреса всех нативных функций cossacks.exe |
| `c3_eval.h` | `c3::eval_pascal("...")` — выполнить произвольный pascal-snippet |
| `c3_log.h` | `c3::log_line(fmt, ...)` → `C:\Temp\cossacks_inject.log` |
| `c3_config.h` | `c3::config_int/bool/str` для INI |
| `c3_hook.h` | `c3::install_jmp_hook(target, hook, &tramp)` для 5-байтных JMP-хуков |
| `c3_version.h` | `c3::verify_game_version()` — проверка билда cossacks.exe |

## Паттерны (примеры)

### A. Eval-only плагин
Простейший case. Worker-thread опрашивает `GetProjectModeInt()`, при
match-active зовёт `c3::eval_pascal(...)` со script-snippet'ом.

Пример: [`give_resources/give_resources.cpp`](give_resources/give_resources.cpp).

### B. Hook + Eval combo
Хук на native которая срабатывает в момент match-start, в callback'е —
eval нужного скрипта. Точнее по timing'у чем polling.

### C. Pure hook
JMP-хук на конкретную нативу + замена / обёртка C-логикой.
Используется когда нужно перехватить параметры или return-value.
См. `archive/starting_resources/start_resources.cpp` как пример
(сам POC не сработал по другим причинам, но техника хука корректная).

## Принципы

- **DLL_PROCESS_ATTACH `DisableThreadLibraryCalls`** — не нужны thread
  notifications, лишнее CPU.
- **Workers через `_beginthreadex`, НЕ `CreateThread`** — иначе CRT
  (fopen_s и др.) ломается в `/MT` static-link DLL.
- **`c3::verify_game_version()` в DllMain** — отказаться грузиться если
  cossacks.exe не supported, чтобы не корраптить чужой процесс.
- **Конфиг через `c3::config_path_near_exe/dll`** — не хардкодить
  путь к INI.
- **Никаких С-strings в Delphi-API** — использовать `c3::make_delphi_string`.
