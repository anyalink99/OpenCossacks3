# Карта проекта `cossacks-deep` (Акт 2)

Основной справочник ролей каталогов и сборочных контуров.
Начальная точка: [README.md](README.md) · сборка: [docs/BUILDING.md](docs/BUILDING.md) ·
архитектура: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) · правила работы:
[CONTRIBUTING.md](CONTRIBUTING.md) и [AGENTS.md](AGENTS.md).

## Главное разделение: Акт 2 (`src/`) vs архив Акта 1 (`decomp/`, `recovery/`)

- **`src/` — активная кодовая база Акта 2.** Чистый, редактируемый, самостоятельно
  компилируемый Pascal-движок *Cossacks 3* без бинарных патчей, без `opaque.bin` и без
  зависимости от смешанной сборки. Поддерживает нативную сборку под **Win32**
  (Delphi 7.1 `DCC32.EXE`) и нативный порт под **Win64 (`x86_64-win64`)** на
  Free Pascal 3.2.2 + Lazarus 3.8 LCL.
- **`decomp/` и `recovery/` — замороженный архив Акта 1 (`100.000%` DRM-free `cossacks.exe`,
  `5 621 248 / 5 621 248` байт).** Содержит криптографическую доказательную базу
  (1 607 слоёв + 12 `data-layers`), эталонные справочники и быстрые `< 1 с` верификаторы.
  Подробности — в [docs/ACT1_ARCHIVE.md](docs/ACT1_ARCHIVE.md).
- **`decompiled/` — справочная база C-подобного псевдокода Ghidra** (только чтение,
  не собираемые исходники).

---

## Структура репозитория

| Путь от корня | Роль | Контур |
| --- | --- | --- |
| `src/` | Самостоятельный исходный код движка (`engine.dpr`, `cossacks64.lpi`, `engine.res`) | Акт 2 (основной) |
| `src/framework/` | Ядро движка и фреймворк OSW: рендер, геометрия, звук, математика, UI | Акт 2 (основной) |
| `src/game/` | Игровая симуляция *Cossacks 3*, юниты, карты, ИИ, скриптовый движок, камера (`X*`) | Акт 2 (основной) |
| `src/vendor/` | Сторонние библиотеки (`DirectX9`, `GLScene`, `SynEdit`, `TntUnicode`, `OpenAL`, `OggVorbis`, `TRegExpr`, `lNet`, `FastMM4` и др.) | Акт 2 (основной) |
| `src/compat/` | Шим-модули совместимости 64-битного FPC 3.2.2 / Lazarus LCL (`ScktComp`, `IdUDP*`, `JPEG`, `AppEvnts`, `PsAPI`, `TlHelp32`, `Consts`) | Акт 2 (Win64) |
| `src/engine_ext/` | Модульные расширения движка Акта 2 (`XCameraModern`, `XPathfindMT`, `XModBridgeAPI`, `XCrashGuard`, `XDisplayModern`) | Акт 2 (улучшения) |
| `src/resources/` | Ресурсы сборки (`SPIN.RES` и иконки/версии) | Акт 2 (основной) |
| `tools/build_standalone.py` | Автономная сборка Win32 (`DCC32.EXE`, ~7 с) и 11/11 проверок PE-целостности | Акт 2 (сборка) |
| `tools/build_win64.py` | Нативная сборка Win64 (`x86_64-win64`, FPC 3.2.2 + Lazarus 3.8 LCL из `.local/fpc64`) | Акт 2 (сборка) |
| `tools/test_engine_suite.py` | Автоматический набор проверок Акта 2 (`--static`, `--win32`, `--win64`, `--ext`, `--all`) | Акт 2 (тесты) |
| `.github/workflows/ci-win64.yml` | GitHub Actions CI: проверка синтаксиса `tools/*.py`, установка/кэш Lazarus 3.8 + FPC 3.2.2 и сборка Win64 | Акт 2 (CI) |
| `docs/` | Актуальная документация: [BUILDING.md](docs/BUILDING.md), [ARCHITECTURE.md](docs/ARCHITECTURE.md), [ACT1_ARCHIVE.md](docs/ACT1_ARCHIVE.md), [RECOVERY_HISTORY.md](docs/RECOVERY_HISTORY.md) | Документация |
| `docs/features/` | Спецификации и дизайн-документы расширений Акта 2 ([MODERN_CAMERA.md](docs/features/MODERN_CAMERA.md), [MODERN_DISPLAY.md](docs/features/MODERN_DISPLAY.md) и др.) | Акт 2 (документация) |
| `docs/recovery-progress-history/` | Исторические метрики и SVG-график покрытия Акта 1 до 100.000% | Архив Акта 1 |
| `decomp/` | Замороженная база Акта 1: 1 607 слоёв, 12 `data-layers`, закреплённый компилятор `decomp/recovered/tools/Delphi71/`, справочные исходники `decomp/reference/delphi7/`, `< 1 с` верификаторы ([decomp/README.md](decomp/README.md)) | Архив Акта 1 / Win32 toolchain |
| `recovery/` | Криптографический якорь Акта 1 (`anchor.json`) и реестр принятых функций (`accepted.json`, 27 784 тела / 3 813 214 Б) | Архив Акта 1 |
| `c3ai/` | Платформа ИИ-агентов для *Cossacks 3*: MCP-сервер, детерминированный исполнитель, плейбуки, RL-обучение ([c3ai/README.md](c3ai/README.md)) | AI / интеграция |
| `decompiled/` | Выгрузки псевдокода Ghidra (только чтение, справочник для исследования) | Исследование |
| `findings/`, `derived/`, `tooling/`, `engine_bugs/` | Заметки по подсистемам ([findings/README.md](findings/README.md)), индексы, инструменты экспорта ([tooling/README.md](tooling/README.md)) и разборы багов | Исследование |
| `native_mods/`, `mods/` | Исторические нативные патчи/инжектор и рабочие примеры модов | Моддинг |
| `.local/` | Локальные артефакты вне Git: `.local/build_win32/`, `.local/build_win64/`, `.local/fpc64/` и временные отчёты тестов | Локальная сборка (gitignored) |

---

## Основные команды сборки и проверки (Акт 2)

Из корня репозитория:

### 1. Автономная сборка Win32 (Delphi 7.1 `DCC32.EXE`)

```powershell
python tools/build_standalone.py --verify-pe
```

- Результат: `.local/build_win32/cossacks.exe` (промежуточные `.dcu` изолированы в `.local/build_win32/dcu/`).
- Выполняет 11/11 проверок PE (подсистема GUI, `LARGE_ADDRESS_AWARE`, экспорты высокопроизводительных GPU, секции, импорты, ресурсы).
- Использует закреплённый `DCC32.EXE` из `decomp/recovered/tools/Delphi71/` и **не** требует `opaque.bin`, Wine, Docker или файлов установленной игры.

### 2. Нативная сборка Win64 (`x86_64-win64`, FPC 3.2.2 + Lazarus 3.8 LCL)

```powershell
# Полная сборка проекта
python tools/build_win64.py --clean

# Быстрая компиляция отдельного модуля
python tools/build_win64.py src/engine_ext/XCameraModern.pas
```

- Использует локальный тулчейн в `.local/fpc64` (без изменения глобального `PATH`).
- Результат и диагностика: `.local/build_win64/exe/`, `.local/build_win64/build.log`, `.local/build_win64/diagnostics.json`.

### 3. Автоматический тестовый набор Акта 2

```powershell
python tools/test_engine_suite.py --all
```

Поддерживает выборочный запуск секций: `--static` (64-битная гигиена inline `asm` и целостность `.RES`), `--win32`, `--win64`, `--ext` (двухкомпиляторная проверка всех модулей в `src/engine_ext/`).

---

## Быстрая проверка архива Акта 1 (`< 1 с`)

Эталонная база Акта 1 сохранена в неизменном виде. При необходимости её можно перепроверить без полной пересборки (подробнее — в [docs/ACT1_ARCHIVE.md](docs/ACT1_ARCHIVE.md)):

```powershell
# Физический учёт всех 5 621 248 / 5 621 248 байт DRM-free (source-inventory-v13)
python decomp/experiments/source-inventory-v13-20261214/inventory.py `
  --anchor recovery/anchor.json `
  --head 345abe47733ee8dde7489d6d2354fff280fafefb

# Индуктивная poisoned-opaque верификация целого EXE (delta_exe_build)
python decomp/toolchain/c3/delta_exe_build.py `
  --anchor recovery/anchor.json `
  --head 345abe47733ee8dde7489d6d2354fff280fafefb
```

---

## Соглашения по сохранности и чистоте дерева

- **Активная разработка ведётся в `src/` и `tools/`** (плюс документация в `docs/` и `PROGRESS.md`). Не редактируйте замороженные материалы в `decomp/reference/delphi7/`, `decomp/recovered/` и `recovery/` без явной задачи на сопровождение архива Акта 1.
- **Все временные артефакты сборки** (`.dcu`, `.ppu`, `.o`, `.or`, `.exe`, `.map`, `.drc`, `.log`) должны оставаться в `.local/` или `build/` (оба каталога в `.gitignore`).
- **Справочные каталоги (`decompiled/`, `findings/`, `derived/`)** не участвуют в сборке, но сохраняются как исследовательская база знаний по устройству движка и форматов данных.
- **Игровые ресурсы не хранятся в репозитории.** Для локального runtime-запуска используйте изолированную копию данных из собственной лицензионной установки *Cossacks 3* и не модифицируйте пользовательские моды/assets без явного запроса.
