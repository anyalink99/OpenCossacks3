# Changelog

Версии и заметные изменения в инфраструктуре community-патчей.

## Unreleased (внутренняя реорганизация 2026-05-18)

- **Реструктуризация native_mods/** в multi-plugin архитектуру:
  - `lib/` → `shared/` (header-only утилиты)
  - `hello_inject/` → `dev/` (Python-инжекторы для отладки)
  - `give_resources/` → `plugins/give_resources/`
  - `starting_resources/` → `archive/starting_resources/` (failed POC)
  - Новые: `loader/`, `dist/` (генерируется), `plugins/` (контейнер)
- **loader.cpp**: переписан под multi-plugin — читает `[loader] plugins=`
  список из INI, инжектит каждый по очереди (вместо одного хардкоженного).
- **build_all.bat**: новый top-level orchestrator — пересобирает loader +
  все плагины + стейджит готовое в `dist/`.
- **shared/c3_config.h**: новый helper для INI (ищет c3patch.ini рядом
  с EXE или рядом с DLL).
- **shared/c3_hook.h**: вынесен 5-байтный JMP-хук из старого
  `archive/starting_resources/` — переиспользуемый.
- **shared/c3_version.h**: новый runtime-checker сигнатур функций.
  Плагины используют через `c3::verify_game_version()`; при mismatch
  отказываются грузиться (вместо silent crash).

## v0.2 (2026-05-18, validated)

- **DWS Eval подход** через `EvaluateCodeThread` @ 0x006c4a34.
  Random map starting resources mod работает end-to-end.
- **GetProjectModeInt** @ 0x006aa420 как match-active indicator.
- **attach.py**: OpenProcess + WriteProcessMemory + CreateRemoteThread
  (cross-bitness 64-bit Python → 32-bit cossacks через PE-парс
  SysWOW64\\kernel32.dll).
- **c3patch.exe loader** (32-bit, с embedded UAC manifest чтобы PCA
  не считал installer'ом).

## v0.1 (2026-05-18, learning)

- **hello_inject POC**: DLL injection через CreateProcess(SUSPENDED) +
  CreateRemoteThread(LoadLibraryA). Подтверждено end-to-end.
- **Finding**: ASLR в cossacks.exe выключен (Delphi default,
  DllCharacteristics=0x0000) → адреса из Ghidra = runtime адреса.
- **Finding**: Steam держит mutex на cossacks → CreateProcess для
  уже работающей игры даёт stub-процесс который мгновенно умирает,
  фокус переключается на старое окно. Решение: attach к существующему PID.
- **starting_resources/**: попытка хука `ParserGetIntValueByKeyByHandle`
  для random map ресурсов — НЕ сработала (random map использует
  bytecode-литерал 5000 в `_res_SetResToPlayerByIndex`, не идёт через
  native bridge). Архивирован с lessons в `archive/`.

## Roadmap (планируется)

- **freeze_fix plugin** — фикс freeze glitch (см.
  `findings/systems/freeze_glitch.md`).
- **pathfind_quality plugin** — улучшения pathfinding'а.
- **Host DLL pattern** — если будет >5 плагинов или конфликты хуков.
- **GUI loader** — checkbox-based выбор плагинов вместо INI.
- **Public github repo** — c3-community-patch, fork из native_mods/.
