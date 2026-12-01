# Пятнадцатый маршрут публикации FG от 1 декабря 2026 (общий checkpoint)

Маршрут доносит до origin карту покрытия на 5 582 041 / 5 621 248 байт (99,302521433%) поверх 2f6a2c770
(публикация 14, origin/main). Новых раундов, ревизий исходников и слоёв данных в переходе нет: только
[history inventory v5](../source-revision-views-20261202/history_inventory.py) для снимков карты, выходы карты и
документация. Как и маршруты 13–14, маршрут выполняет один полный checkpoint и **останавливается перед публикацией**.

## Почему v5, а не правка v4

Маршрут 14 закрепил в inputs-sha256.json каталог `source-revision-views-20261201/` целиком, включая
`history_inventory.py` (v4), а аудит `combined-53-20261124/checkpoint.py audit` держит каждый опубликованный pin
замороженным. Исправление снимков карты (снимок 7c678b3d6 дописывал запись v1 и виды v1 на месте, до их восстановления
в ac21f8655, и v4 давал ему восстановленные виды v1 рабочего дерева, не подходящие к его записи) было сделано правкой
v4 и pin маршрута 14; аудит отказал бы (`Modified frozen proof input`). Поэтому оба файла восстановлены побайтно к
2f6a2c770, а исправление лежит в новом файле v5: history_inventory.py маршрута 13 и опись v4 закреплены в нём по
SHA-256 и выполняются без изменений, снимок с видами v1, продолженными на месте, получает свои виды v1 после проверки
«закреплённые виды v1 + префикс видов v2» и «запись v1 + префикс записи v2». v5 загружает только map.py (отдельный шаг
после checkpoint), поэтому маршрут 15 его **не закрепляет**: следующее исправление карты не потребует v6.

## Файлы маршрута

| Файл | Зачем |
| --- | --- |
| [prepare.py](prepare.py) | prepare.py маршрута 14 с BASE 2f6a2c770, описью в `.local/coverage30p15/physical` и двумя добавленными pins (build.py и cache_inputs.py маршрута 14); правила те же, пустые списки раундов и слоёв принимаются как есть, ничего не ослаблено |
| [runner.py](runner.py) | runner маршрута 14 с BASE, OUTPUT `.local/coverage30p15` и build.py этого маршрута; шаги те же (audit, свежие proofs — 0, check_data, каталог, EXE, сравнение образа, ledger) |
| [build.py](build.py) | сверяет pins build.py и cache_inputs.py маршрута 14 и запускает build.py маршрута 14 без изменений: контекст кэша тот же, что у проверенного маршрута 14 |
| [check_data.py](check_data.py) | check_data маршрута 14 с описью `.local/coverage30p15/physical`; без слоёв данных остаётся пересчёт описи v4 против `source_bytes` и проверка записи ревизий |
| [map.py](map.py) | map.py маршрута 14 с OUTPUT `.local/coverage30p15`, `--accepted-base` 2f6a2c770 и history inventory v5 |
| [test_route.py](test_route.py) | правила prepare.py на переходе маршрута 14 (bd75a9cf9 → 2f6a2c770: reviewed-inputs, слои данных, layer_checks, раунды, ревизии), пустой переход маршрута 15, файлы маршрута = вывод prepare.py, древесная часть аудита, cache_inputs.py маршрута 14, `revise()`, точки входа сборки/данных/карты, побайтное восстановление двух файлов |

inputs-sha256.json не закрепляет `UNPINNED` маршрута 14 (записи и виды ревизий, probe.py, rules_wave.py) и v5; всё
остальное в нём уже заморожено pins маршрутов 13–14, кроме build.py и cache_inputs.py маршрута 14, которые этот маршрут
выполняет.

## Команды для ведущего (на окончательном HEAD)

Python — `C:/cossacks-deep/.local/recovery310/Scripts/python.exe` (абсолютный путь). Шаги по очереди, без параллельных
задач в основном дереве (check_data подменяет `decomp/recovered/project.json`).

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
$r = 'decomp/experiments/run-20261201-publication-15'
# ворота
& $py "$r/prepare.py" --check
& $py "$r/test_route.py"
& $py tools/checkpoint_prepare.py --runner "$r/runner.py" --gates-only --fix-markers
& $py decomp/experiments/combined-53-20261124/checkpoint.py audit --stage run-20261201-publication-15 --previous 2f6a2c770d19b5d54c837480b8cc9899083ccac5 --head HEAD
# окно публикации и validate
& $py tools/recovery.py claim --actor FG --task "combined checkpoint route 15" --resource main-publication-window
& $py "$r/runner.py" validate --claim UUID --cache .local/cache310
```

Карта строится отдельно: `& $py "$r/map.py" --copy` (свежая опись v4) или `--reuse-inventory`. Публикация
(`tools/recovery.py publish --claim UUID`) в маршрут не входит. Правки исходников и поведение в игре этим маршрутом не
проверяются; точный EXE их не заменяет.
