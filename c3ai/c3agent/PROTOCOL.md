# C3Agent protocol v12

Документ описывает внутренний контракт между `c3agent.exe` и
`agent_controller.dll`. Публичный клиент использует MCP JSON-RPC; бинарные
структуры ниже не являются публичным сетевым API.

## Жизненный цикл

1. MCP-клиент запускает один `c3agent.exe` по stdio.
2. Первый инструмент, которому нужна игра, находит `cossacks.exe`.
3. EXE извлекает встроенную DLL с hash-именем в `%TEMP%\c3agent-runtime` и
   инжектирует её, если совместимого pipe ещё нет.
4. DLL проверяет сигнатуру поддержанного build и создаёт
   `\\.\pipe\c3agent_v<version>_<pid>`.
5. EXE держит один последовательный `AgentClient`; command и response — по
   одному атомарному message-mode сообщению.
6. Закрытие pipe выключает simulation control. Новая версия использует новое
   имя pipe и зарегистрированного оконного сообщения, поэтому может быть
   hot-load-инжектирована рядом со старой DLL; старый контроллер остаётся
   неактивным до завершения `cossacks.exe`.

Named pipe локальный, имеет один instance и не предназначен для нескольких
конкурирующих writers. MCP-сервер сериализует native-запросы, в том числе
команды deterministic executor.

## Wire envelope

Источник истины — [`c3agent_protocol.h`](c3agent_protocol.h). Все структуры
`#pragma pack(push, 1)`, little-endian, фиксированного размера:

| Структура | v12 size | Назначение |
|---|---:|---|
| `Command` | 1152 | тип операции, bounded handles, координаты, SID и параметры |
| `UnitState` | 188 | один объект наблюдения |
| `PlayerState` | 32 | игрок/команда/исход |
| `QueueState` | 84 | слот производства или исследования |
| `EventState` | 204 | штатное UI-уведомление |
| `Response` | 46612 | header, macro/simulation telemetry и bounded payload arrays |

Каждый message содержит magic `CAG3`, `version`, полный `size` и `request_id`.
Несовпадение любого поля является protocol mismatch; структуры не расширяются
молча. При изменении layout нужно повысить `PROTOCOL_VERSION`, поправить
`static_assert`, server version и smoke-тест.

Максимумы: 256 handle на атомарную команду, 192 объекта в странице наблюдения,
8 игроков, 96 элементов очередей и 8 активных событий. Большие армии EXE
разбивает на несколько валидных команд; чтение объектов пагинируется.

## Команды

Команды 1–24 покрывают status/observe/move/attack/gather, производство,
строительство, рынок, rally, исследования, очереди, шахты, события, мирную
границу, помощь стройке и отмену производства.

Команды управления средой:

| ID | Enum | Семантика |
|---:|---|---|
| 25 | `CMD_GET_SIMULATION` | лёгкий status без DWS-обхода объектов |
| 26 | `CMD_SET_SIMULATION` | opt-in speed и background cadence либо disable |
| 27 | `CMD_START_SKIRMISH` | настройка offline random map и штатный переход `DoNewGame` |

`CMD_SET_SIMULATION` использует `Command.x` как multiplier 0.1–20.0 и flags
`SIMULATION_BACKGROUND_PROGRESS` / `SIMULATION_DISABLE`. Контроллер повторно
проверяет диапазон и сетевой режим, даже если JSON уже проверен EXE.

`CMD_START_SKIRMISH` доступна только из `gc_gamemode_mainmenu`, повторно
проверяет offline/network guard и вызывает штатный GUI state machine. Ответ
означает принятие запуска, а не окончание генерации: клиент опрашивает
`session_state` до `game_mode=1` и ненулевого `own_units`.

## Simulation telemetry v12

Базовая часть каждого `Response` содержит:

- `monotonic_time_ms` — `GetTickCount64`, не игровые часы;
- `engine_speed_multiplier` — реально записанный factor, нормализованный так,
  что обычная скорость равна 1.0;
- `requested_speed_multiplier` — цель active control;
- `achieved_speed_multiplier` — EWMA приращения game time / wall time;
- `simulation_control_active`, `background_progress_enabled`;
- `window_foreground`.

MCP добавляет производное `efficiency = achieved / requested`. Это telemetry,
а не обещание: CPU/render/pathfinding могут не позволить получить requested
20x.

При первом enable сохраняется исходный native factor. Disable, конец матча,
обнаружение network mode, disconnect и shutdown восстанавливают этот factor и
выставляют cadencer active из фактического foreground окна. Обычные MCP-команды
никогда сами не включают ускорение.

## Threading contract

Pipe обслуживает собственный worker DLL без блокировки игрового окна. Команды,
которым нужен DWS/native world state, проходят существующий synchronous eval
bridge и исполняются оконным/симуляционным потоком между сообщениями кадра.
Worker не должен обходить изменяемые world collections самостоятельно.

Исключение v9 ограничено исследованными простыми runtime-полями скорости и
однобайтовым состоянием cadencer. Они guarded, регулярно проверяются и
автоматически восстанавливаются. Любое будущее расширение обязано сначала
ответить, на каком потоке безопасно читать и писать конкретную структуру.

## Отображение на MCP

`server/main.cpp` выполняет три отдельные задачи:

1. строгий разбор JSON schema и построение `Command`;
2. преобразование `Response` в bounded JSON без выдачи скрытого fog state;
3. хранение внешнего exact plan/worker mechanics.

DLL ничего не знает о `queue_plan`, зависимостях, playbook или стратегии. Эти
сущности не должны появляться в wire-протоколе, пока не доказана необходимость
атомарной операции внутри игры.

## Проверка изменений

```bat
cd C:\projects\other\cossacks-deep\c3ai\c3agent
build.bat
server\c3agent.exe --self-test
powershell -ExecutionPolicy Bypass -File tests\mcp_smoke.ps1
```

`--self-test` проверяет embedded DLL и wire sizes. Smoke-тест проверяет MCP
версию, полный список инструментов, schema validation и то, что стратегия не
вернулась в инжектируемый контроллер.
