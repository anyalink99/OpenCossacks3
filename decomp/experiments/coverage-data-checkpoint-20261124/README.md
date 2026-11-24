# Половина EXE из исходников

Партия от 24 ноября 2026 года добавила **318 428 физических байт** относительно `43419b64`. Общая карта насчитала **2 899 859 / 5 768 048 байт (50,274529616%)**. Границы отдельных областей и доказательства владения сохранены в экспериментах.

| Что устанавливает основная сборка | Новые байты |
| --- | ---: |
| Пять методов XCover и двенадцать скриптовых функций Steam | 556 |
| Имена экспортов Steam | 16 063 |
| Имена функций OpenGL и WGL | 23 346 |
| Статические AnsiString из выражений Pascal | 33 555 |
| Заголовки классов и слоты виртуальных методов Delphi | 110 880 |
| Записи PE HIGHLOW для слотов VMT, полей заголовков и операндов Pascal | 134 028 |

Для кода сохранены исходный Pascal, MAP, CFG и точный replay. [XCover](../game-template-bodies-XCover-20261124/README.md) · [Steam callbacks](../game-template-bodies-SteamScalars-20261124/README.md).

Для данных проверяются происхождение имён и значений, границы, положение в конечном файле и восстановление после подмены входных байтов. Имена Steam сверены с экспортами поставляемой DLL, имена OpenGL — с принятыми загрузчиками Pascal. Число и положение релокаций выводятся из типизированных полей. Заголовки классов сохраняют именованные привязки к ещё нативным методам. [Steam](../steamwrap-export-storage-20261124/README.md) · [OpenGL](../opengl-loader-export-storage-20261124/README.md) · [AnsiString](../installed-ansi-literals-20261124/README.md) · [Классы и методы](../composed-vmt-storage-20261124/README.md) · [Релокации](../composed-relocations-20261124/README.md).

Из корня подготовленного клона интегратора используются команды ниже. `$cache` указывает на принадлежащий клону canonical cache, `$storage` — на его короткий путь рабочего каталога, `$claim` — на окно публикации.

```powershell
$route = 'decomp/experiments/coverage-data-checkpoint-20261124/runner.py'
python tools/checkpoint_prepare.py --runner $route --gates-only
python tools/checkpoint_prepare.py --runner $route --cache $cache --fast-build
python $route validate --claim $claim --storage $storage --cache $cache --workers 4
python tools/recovery.py publish --claim $claim
```

Маршрут использует checkpoint-speed-2, сверяет полный EXE с закреплённым образом, ledger и физическую карту. Проверка изменения именованного поля VMT проведена на целевом EXE. Исполнение изменённой игры и новые тесты поведения для этой партии остаются отдельным этапом.
