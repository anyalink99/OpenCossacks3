# native_mods/ — community patches для Cossacks 3

Расширяемый набор DLL-патчей для Cossacks 3. Поскольку GSC не обновляет
игру с 2020+ годов, моды — единственный способ закрывать engine-баги
(freeze glitch, проблемы pathfinding'а, disconnect) и добавлять
QoL-опции которые комьюнити давно просит (50 000 ресурсов на старт,
лимиты юнитов, ...).

## Быстрый старт

| Я кто | Куда смотреть |
|---|---|
| **Пользователь** хочу установить | [`dist/README.md`](dist-readme.md) (генерируется build_all.bat) или просто скачать готовый релиз |
| **Разработчик** хочу написать плагин | **[`MODDING_GUIDE.md`](MODDING_GUIDE.md)** ← single entry point (quick-start, contract, schema, HostApi, gotchas, troubleshooting, tools, distribution). Дополнения: [`DWS_NATIVES.md`](DWS_NATIVES.md), [`ARCHITECTURE.md`](ARCHITECTURE.md) |
| **Claude** в новой сессии | [`ARCHITECTURE.md`](ARCHITECTURE.md) — design doc. [`MODDING_GUIDE.md`](MODDING_GUIDE.md) — practical workflow |

## Что есть сейчас

- **replay/**: однофайловый `c3replay.exe` со встроенным контроллером — внешний
  таймлайн для уже открытого реплея: play/pause, скорости, шаги и перемотка в
  обе стороны. Пользовательская инструкция и устройство: [`replay/README.md`](replay/README.md).
- **../c3ai/**: отдельная верхнеуровневая AI-подсистема. В ней находятся
  `c3agent.exe`, MCP, детерминированный исполнитель, игровые инструкции,
  отчёты партий и тренировочная среда. Начальная точка:
  [`../c3ai/README.md`](../c3ai/README.md).
- **loader**: `c3patch.exe` — user-facing инжектор, читает `c3patch.ini`,
  инжектит все enabled-плагины в работающий cossacks.exe.
- **plugins/give_resources**: настраиваемое количество стартовых ресурсов
  всем игрокам всех типов (default: 999999, конфигурируется в INI).
- **shared/**: header-only утилиты для плагинов (адреса, DWS eval,
  логгер, INI-helpers, JMP-hook, version check).
- **dev/**: Python инжекторы для отладки при разработке.
- **archive/**: исторические попытки с lessons learned.

## Сборка

```bash
cd native_mods
build_all.bat
```

Перебирает loader + все плагины, стейджит в `dist/`. После сборки в
`dist/` лежит готовый к раздаче набор: `c3patch.exe`, `c3patch.ini`,
`plugins/*.dll`, а также автономные однофайловые `c3replay.exe` и `c3agent.exe`.

Требования: MSVC 2022 Community с workload «Desktop development
with C++» (нужен 32-bit cl.exe + mt.exe + vcvars32).

## Тестирование при разработке

```bash
# Запустить cossacks через Steam, дойти до меню, потом:
python dev/attach.py --dll plugins/give_resources/give_resources.dll
```

Лог: `C:\Temp\cossacks_inject.log`.

См. [`dev/README.md`](dev/README.md) для деталей dev-workflow.

## Конфиг (c3patch.ini)

```ini
[loader]
plugins = plugins/give_resources.dll

[give_resources]
enabled = 1
amount = 50000
```

Шаблон в [`c3patch.ini.example`](c3patch.ini.example).

## Дальше

- См. [`CHANGELOG.md`](CHANGELOG.md) для версий и истории.
- См. [`ARCHITECTURE.md`](ARCHITECTURE.md) §«Что улучшать дальше»
  для roadmap'а.
