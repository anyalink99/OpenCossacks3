# Статический checkpoint — 17 ноября 2026

Результат: отдельный собираемый EXE/DLL-кандидат с настоящими native hooks и
offline-расшифровкой его транспорта. Установленная игра, baseline, recovered
manifest, accepted ledger и main не изменялись. Ни EXE, ни DLL не исполнялись.

| Проверка | Результат |
| --- | --- |
| x86 MSVC /W4 /WX, DLL exports, PE sections/import/bootstrap | PASS |
| 41 hook site: baseline SHA, инструкции, границы, отсутствие stolen-relative/relocation operands | PASS |
| Исходные секции EXE на диске сохранены побайтово | PASS |
| Layout x86 CONTEXT/fault transport, compile-time assertions | PASS |
| Compiled VEH: direct-call allowlist, все 3 выхода CONTINUE_SEARCH | PASS |
| Native transport → G0 → script filename/line/token, synthetic input | PASS |
| Host/static suite нового адаптера | 12 PASS |
| Существующие G0/A/B/C/D host suites | 10 + 10 + 7 + 10 + 18 PASS |
| Свежий Pascal/MAP/CFG/relocation/replay ранее принятых тел | 26 MATCH / 1669 bytes |
| Перенос D7 line assignments в native map | 122 spans / 26 functions |
| Дополнительные SetCommand/AppendCommand recovery drafts | 2 DEFERRED; 0 installed |
| Загрузка diagnostic EXE/DLL, поведение игры, реальный script/engine fault | **NOT RUN** |
| Скорость, конкурентные компиляции, исключения при нехватке стека, аварийное сохранение | **NOT RUN** |
| Полный G0 DLL API / exact expression provenance / все восстановленные Pascal-модули | **NOT COMPLETE** |

Хеши конкретных EXE/DLL, компилятора и build sources — [static-build.json](static-build.json).
Аудит привязан к SHA той же DLL: [callback-audit.json](callback-audit.json).
Архив исходников и карта Pascal: [pascal-lines.json](pascal-lines.json).
Неуспешные recovery-попытки сохранены в [copies-deferred.json](copies-deferred.json).

Скриптовая строка сейчас anchor оператора; это не доказанная точная инструкция
сложного выражения. Native `.pas` map содержит строки текущего восстановленного
исходника и исключает runtime-переписанные hook intervals. Поведение `.bind`/Steam
entry с изменёнными импортами остаётся первым runtime-вопросом.

Следующий необходимый шаг — разрешённый запуск этой пары в owned asset snapshot
с проверкой наблюдений загрузчика/компилятора и контролируемого fault. Пользователь
поручил работать до этой границы; она достигнута, запуск не выполнялся. Принятие
всего A/B/C/E/I и готовность для конечных пользователей не объявляются.
