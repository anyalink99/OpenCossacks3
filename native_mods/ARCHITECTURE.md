# Архитектура native_mods/

Область документа — отдельный injection/mod-контур. Смешанная сборка всей
игры развивается в [decomp/](../decomp/README.md), а `decompiled/` служит
исследовательским справочником. Роли и границы контуров:
[PROJECT_LAYOUT.md](../PROJECT_LAYOUT.md).

Эта дока — для разработчиков патчей (включая Claude в будущих сессиях).
Пользовательская инструкция — в [`dist/README.md`](dist-readme.md)
(стейджится при сборке).

## Цели

1. **Расширяемость.** Лёгко добавить новый патч (баг-фикс или QoL),
   не трогая существующие.
2. **Декомпозиция.** Каждый патч — независимый DLL; конфликты не каскадируют.
3. **Конфигурируемость.** Пользователь включает/настраивает плагины
   через простой INI без перекомпиляции.
4. **Версионирование игры.** При обновлении cossacks.exe (если GSC
   внезапно патчнут) — runtime-проверка отказывается грузить мод,
   а не падает silently.
5. **Простота инсталляции.** Один EXE двойным кликом, никакого Python
   на стороне пользователя.

## Структура

```
native_mods/
├── README.md             onboarding (заходит сюда: «что это»)
├── ARCHITECTURE.md       этот файл (заходит сюда: «как устроено»)
├── CHANGELOG.md          версии релиза
├── build_all.bat         перестроить всё + стейджить dist/
├── c3patch.ini.example   шаблон конфига
│
├── shared/               header-only утилиты (включаются плагинами)
│   ├── c3_addrs.h        канонические адреса нативных функций cossacks.exe
│   ├── c3_eval.h         DWS EvaluateCode обёртка + Delphi-string builder
│   ├── c3_log.h          логгер в C:\Temp\cossacks_inject.log
│   ├── c3_config.h       INI-helper'ы (GetPrivateProfile*)
│   ├── c3_hook.h         5-байтный JMP-хук + trampoline (для прологов
│   │                     без relative-инструкций)
│   └── c3_version.h      runtime-проверка что cossacks.exe — supported build
│
├── loader/               c3patch.exe — multi-plugin injector
│   ├── loader.cpp        читает [loader] plugins= из INI, инжектит каждый
│   ├── c3patch.manifest  application manifest (asInvoker → нет PCA-диалога)
│   └── build.bat         vcvars32 + cl + mt embed manifest
│
├── plugins/              каждый плагин — отдельный DLL
│   ├── README.md         как писать новый плагин
│   └── give_resources/   плагин #1: настраиваемые стартовые ресурсы
│       ├── give_resources.cpp
│       └── build.bat
│
├── dev/                  dev-only Python-инжекторы (для отладки)
│   ├── inject.py         CreateProcess(SUSPENDED) + injection
│   ├── attach.py         attach к работающему PID
│   ├── hello.cpp         минимальный POC DLL
│   └── README.md
│
├── archive/              исторические попытки (с lessons learned)
│   └── starting_resources/ первый хук, не сработал для random map
│                          (но lessons зафиксированы в README внутри)
│
└── dist/                 (генерируется build_all.bat) — то что отгружается
    ├── c3patch.exe       loader
    ├── c3patch.ini       копия из c3patch.ini.example
    ├── README.md         end-user readme
    └── plugins/
        └── give_resources.dll
```

## Жизненный цикл инъекции

```
[пользователь]
    │
    ├─── 1. запускает cossacks.exe через Steam
    │       cossacks.exe (pid=N) loads, scripts compile, GUI на главном меню
    │
    └─── 2. двойной клик c3patch.exe
            │
            ▼
        c3patch.exe (наш 32-bit EXE с embedded manifest)
            ├─ Toolhelp32 → находит cossacks.exe pid=N
            ├─ OpenProcess(N, ALL_ACCESS)
            ├─ читает c3patch.ini [loader] plugins= (CSV)
            └─ для каждого DLL в списке:
               ├─ VirtualAllocEx(target_proc, path)
               ├─ WriteProcessMemory(path string)
               ├─ CreateRemoteThread(LoadLibraryA, path)
               └─ WaitForSingleObject — DLL загружен в target
            ▼
        В cossacks.exe:
        для каждого плагина → DllMain(DLL_PROCESS_ATTACH):
            ├─ c3::verify_game_version()
            │     compares известные сигнатуры с runtime-байтами
            │     если mismatch — лог + return (плагин не активируется)
            ├─ читает свою [section] из c3patch.ini
            ├─ опционально ставит JMP-хуки на нативы
            └─ _beginthreadex worker-thread, который:
               ├─ Sleep(несколько сек) — игра дозагрузится
               └─ loop:
                  ├─ опрашивает GetProjectModeInt() == 2 для match-state
                  └─ EvaluateCodeThread(pascal-snippet) когда match active
```

## Паттерны плагинов

Три способа что-то менять в игре:

### A. Pure DWS Eval (give_resources — образец)
Самый простой. Плагин в worker-thread'е опрашивает game-state и зовёт
`c3::eval_pascal("...")` со снippet'ом который пишет в `gPlayer[i].setres[]`
или вызывает script-procedures. Не нужны хуки, не нужен disassembler.

Когда подходит: всё что можно выразить как pascal-операцию над script-
глобалами (ресурсы, characteristics, AI-флаги, etc).

### B. JMP-хук + custom logic в C
Когда нужно перехватить нативу и поменять параметры или return-value.
Через `c3::install_jmp_hook(target, &our_hook, &trampoline)`.

Когда подходит: client-side bug fix (например freeze glitch — переписать
sync-wait timeout-логику), per-call modification (логирование, фильтр).

Ограничение: пролог цели не должен содержать relative-инструкции в
первых 5 байтах. См. `c3_hook.h` § комментарии.

### C. Hook + Eval combo
Хук на native, который зовётся в момент match-start (например
`AddPlayerEnemyPlayerByHandle`). В callback'е хука зовём EvaluateCodeThread
со script'ом — комбинирует точность триггера хука и универсальность eval'а.

## Шаблон нового плагина

```cpp
#include <windows.h>
#include <process.h>
#include "../../shared/c3_addrs.h"
#include "../../shared/c3_eval.h"
#include "../../shared/c3_log.h"
#include "../../shared/c3_config.h"
#include "../../shared/c3_version.h"

static unsigned __stdcall worker(void*) {
    // sleep + poll GetProjectModeInt() + eval_pascal when active
    return 0;
}

BOOL APIENTRY DllMain(HMODULE h, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(h);
        c3::log_attach_banner("my_plugin.dll");
        if (!c3::verify_game_version()) return TRUE;
        // read config from [my_plugin] section
        _beginthreadex(NULL, 0, worker, NULL, 0, NULL);
    }
    return TRUE;
}
```

Сборка через `build.bat` (см. give_resources/build.bat — шаблон).
После — добавить в `c3patch.ini.example` под `[loader] plugins=` и
свою `[my_plugin]` секцию.

## Версионирование cossacks.exe

Адреса в `shared/c3_addrs.h` соответствуют конкретному билду игры.
Если GSC обновляет cossacks.exe — адреса сдвигаются. `c3_version.h`
проверяет несколько сигнатур (первые байты известных функций) в runtime
и отказывается грузить мод при mismatch.

Когда выйдет новый билд:
1. RE-репо: перегенерировать derived/named_functions.json через
   Ghidra Pass-2 на новой exe.
2. Обновить адреса в `shared/c3_addrs.h`.
3. Обновить сигнатуры в `shared/c3_version.h`.
4. (опционально) Multi-version dispatch — если хотим поддерживать
   несколько билдов одновременно. Пока YAGNI.

## Граница cossacks-deep (private) vs public release

cossacks-deep — приватный RE-workspace (DMCA-чувствительный
декомпилированный C-код).

native_mods/ — наш собственный код, публикуем:
- ✓ shared/, loader/, plugins/, dev/, archive/ — public
- ✓ адреса в shared/c3_addrs.h — RE-derived facts, публикуемы как в
  BWAPI / SKSE
- ✓ build scripts, README, ARCHITECTURE
- ✗ ничего из decompiled/, findings/, derived/

При первом public-release: fork `native_mods/` в отдельный github-репо
`c3-community-patch`. Дальше — синхронизируем (правки сюда, потом push в
public). Cossacks-deep остаётся приватным навсегда.

## Что улучшать дальше (roadmap)

- **Host DLL pattern** — если будет >5 плагинов или начнут конфликтовать
  хуки на одинаковую функцию. c3patch.dll становится host'ом, плагины
  регистрируются через `c3_plugin_init(&host_api)`. Host детектит
  hook-conflicts и медиирует.
- **GUI loader** — Qt/WTL/SDL-based GUI с чекбоксами «enable freeze_fix»
  и т. п. вместо INI-редактирования.
- **Multi-version game support** — runtime-dispatch адресов по версии
  cossacks.exe.
- **Plugin auto-update** — loader проверяет github releases на новые
  версии плагинов.
- **Integration tests** — headless: запустить cossacks, инжектить,
  программно стартовать матч, проверить эффект.

## Перекрёстные ссылки

- `findings/systems/freeze_glitch.md` — кандидат на freeze_fix plugin
- `findings/systems/pathfinding.md` — кандидат на pathfind_quality
- `findings/meta/engine_overview.md` §1 — почему ASLR=off (адреса
  стабильны между запусками)
- `internals/engine/native_api.md` (в public репо `cossacks`) — DWS
  native API общий обзор
