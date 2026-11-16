# Диагностика скриптовых и native-ошибок

Текущий checkpoint: 16 ноября 2026. Все дальнейшие задачи исполняет координатор
`FG-coordinator` в этом клоне. Пользователь отключил второго исполнителя и
передал его маршрут A -> C координатору. Его исследование A0 уже получено через
bundle, проверено и принято; дальнейшая ручная передача файлов не требуется.

**Готового диагностического EXE пока нет.** Реализована и проверена offline-часть,
эталонные модели карт и сохранения, скомпилирован внутренний native-буфер. В игру
они ещё не подключены. Все проверки выполнялись без запуска игры, полученной
DLL и native runtime-проб. Затем пользователь разрешил публикацию ветки
`work/FG/script-error-diagnostics-roadmap` для продолжения на другом
компьютере. Перенос и принятие роли описаны в [CONTINUE.md](CONTINUE.md).
Main этой работой не публикуется.

| Пакет | Состояние доски | Реальный результат |
| --- | --- | --- |
| G0 | accepted | [Форматы, ABI, ownership](contracts/README.md), 10 host-проверок |
| A0 | accepted | [Исследование загрузки](../experiments/diagnostics-source/README.md), 30 native entries; [приёмка](reviews/A0.md) с доказанным различием LF/CRLF справочных файлов |
| B0 | accepted | [Исследование финального кода и lifecycle](../experiments/diagnostics-code/README.md), bounded native witnesses |
| A | active | [Карта наблюдаемых вставок](source/README.md), 10 host-проверок; native loader/token adapters pending |
| B | active | [Финальные spans и реестр поколений](code/README.md), 7 host-проверок; исследованы 24 parser callsites и debugger bridges; native producer pending |
| C | active | [Буфер и сохранение отчётов](capture/README.md), 10 host-проверок, D7 compile/PE/layout; VEH/game adapter и полный DLL API pending |
| D | accepted | [Offline-расшифровщик](resolve/README.md), 18 host-проверок, JSON/текст, script fault/callsite/last-observed отдельно |
| I | planned | Не закрывается: зависимости A/B/C ещё не приняты как завершённые |
| E | planned | Строки восстановленного Pascal пока не подключены; D показывает module/RVA |

Таблица отражает завершённый рабочий checkpoint до передачи компьютера. При
`handoff` незавершённые A/B/C возвращаются в `planned` для нового владельца;
это не удаление результата. Актуальные статусы и открытая передача — на доске.

Сквозной synthetic case в `capture/verify.py` проходит весь путь: байты источника
и наблюдённая вставка A -> окончательная карта/поколение B -> сохранение события C
-> чтение архива и точный файл/строка/текст D. Это проверка совместимости частей,
а не доказательство перехвата настоящего исключения игры.

## Продолжение native-этапа

1. A: подключить наблюдения выбранного потока и вставок `007089B8`, проверить
   совпадение с реальными compiler input bytes. Не эмулировать неизвестные
   callback/mod precedence. Inline source без parser provenance оставить unknown.
2. B: сохранить Token +04 на установленных 24 parser callsites; провести origin
   через создание/копирование/flatten команд. Снимать Position вокруг encoder,
   bytes после relocation, регистрацию/retirement до освобождения. Согласовать
   атомарный снимок и sequence с C. Debugger watcher копировать только внутри
   callback, сохранять прежнего получателя; это отдельный last-observed канал.
3. C: реализовать адаптер VEH и конкретного Delphi/game report path с защитой от
   вложенного сбоя и чтения повреждённых указателей. Внутренний CoreCapture
   требует уже доступной памяти и эту задачу не решает. Доделать G0 DLL API,
   загрузку до компиляций, helper transport и наблюдаемую потерю событий.
4. После завершения native-частей A/B/C принять пакеты, взять I и собрать отдельный
   диагностический EXE/DLL с проверяемым путём сборки. Baseline checker не ослаблять.
   Source-edit/runtime сценарии остаются pending в текущем static-only scope.

Неизменённые исходники recovered-проекта, установленная игра, frozen proofs и
source credit не изменялись. Во время работы upstream продвинулся до `a4b1f2ae`;
он интегрирован в рабочую ветку без конфликтов. Первый запуск A был остановлен
guard-ом `stale_base`, после интеграции проверки прошли. Историческая неудача
не записана как успешный тест.

Общий план: [roadmap](../../docs/SCRIPT_ERROR_DIAGNOSTICS_ROADMAP.md).
Доска: `python tools/diagnostics_workflow.py status`.
