# Четырнадцатый маршрут публикации FG от 1 декабря 2026 (общий checkpoint)

Раунды, описания данных волны 8 (FRAG, DATAR, META) и инструментальные коммиты (правила волны 4, RULES4) поверх
bd75a9cf9 (публикация 13, origin/main), включая коммит карты покрытия 88a49837a. Как и маршрут 13, маршрут выполняет
один полный checkpoint и **останавливается перед публикацией**.

Локальный main растёт до конца подготовки, поэтому [batch.json](batch.json), [reviewed-inputs.json](reviewed-inputs.json)
и [inputs-sha256.json](inputs-sha256.json) не пишутся вручную: их порождает [prepare.py](prepare.py) из объектов Git на
HEAD и на BASE (не из рабочего дерева) и печатает каждый выведенный список для просмотра. Перед checkpoint ведущий
запускает его на окончательном HEAD (команды ниже). Числа этого README относятся к пробному прогону и заменяются
выводом `prepare.py`.

## Что выводит prepare.py

| Поле / файл | Правило |
| --- | --- |
| `rounds`, `fresh_verifiers` | эксперименты и их verifier'ы, которые `recovery/accepted.json` получил после BASE, в порядке ledger |
| `source_revisions`, `dcu_retirements` | новые слои Pascal с `source_revision` / `dcu_retirement`; слой с `source_extension` отклоняется: расширение исходников v1 (RULES4) маршрут не применяет, его раунд r1 не установлен |
| `data_overlays` | адаптеры, добавленные в `storage_adapters()` файла `native-index-audit-20261116/physical/inventory.py` после BASE, в порядке установки (в файле — новые сверху); новый каталог с `physical.py`, не зарегистрированный и не являющийся экспериментом ledger, отклоняется |
| `layer_checks` | соглашение маршрута 13: сначала `replay.py` / `compile_literals.py`, если есть; `verify.py INV`, если verifier берёт опись позиционно; иначе `verify.py` и, при голом `--inventory`, ещё `verify.py --inventory INV`. Исключения — словарь `OVERRIDES` (пока пуст) |
| `ledger_at_freeze` | новые семейства, чей замороженный proof.json считает читателей в ledger (`readers_in_ledger`), как initialized-globals-20261130 в маршруте 13 |
| `source_bytes` | числитель описи v4 (опись v3 — опись v2 с видом ledger index-split-v1, ниже — на объединённых записи и видах ревизий v1 + v2) в `.local/coverage30p14/physical`, свежей для текущего дерева (`--run-inventory` строит её; `--source-bytes N` записывает число как есть, его сверяют check_data и route_precheck) |
| reviewed-inputs.json | каждый файл BASE, изменённый на HEAD, и каждый новый файл в существующем историческом каталоге или вне `decomp/experiments` и `decomp/recovered` (`allowed_addition` validation-policy-80), кроме выходов, которые цепочка аудита обрабатывает сама (ledger, шарды манифеста, overlay каталога, карта, документация), и каталога маршрута; строки — точные идентичности Git (before = blob BASE или null, after = blob HEAD); удалённый файл отклоняется |
| inputs-sha256.json | SHA-256 blob'ов HEAD: все файлы новых семейств данных, код видов ревизий (v2 и v4) и index-split, манифест Delphi71, транспорт v1, переиспользуемые модули маршрута 13 и цепочка сборки EXE; без `UNPINNED` — файлов записи и видов ревизий (их продолжает каждая следующая ревизия) и `tools/d7_lifter/probe.py`, `rules_wave.py` (их правит каждая волна правил): опубликованный pin замораживается для всех следующих аудитов. Их переходы остаются строками reviewed-inputs, файлы v1 — pins маршрута 13 и SHA-256 в читателях v2 |

Затем prepare.py прогоняет древесную часть аудита (`audit_trees`: строки reviewed-inputs, историческое сравнение
деревьев, замороженные pins, pins маршрута против HEAD; секунды, без манифестов). `--check` порождает всё заново
(`source_bytes` из существующего batch.json) и отказывает при любом расхождении с закоммиченными файлами.

Правила проверены на собственном переходе маршрута 13 (938a58bf → bd75a9cf9): reviewed-inputs.json (1 365 строк),
`data_overlays` (24), `layer_checks` всех 24 семейств, `rounds`/`fresh_verifiers` (81) и `dcu_retirements`
совпадают с файлами маршрута 13 ([test_route.py](test_route.py), `Route13RuleTests`).

## Файлы маршрута

| Файл | Зачем |
| --- | --- |
| [runner.py](runner.py) | шаги маршрута 13 без изменений: audit, свежие доказательства раундов через транспорт v2, проверки данных, каталог, EXE, сравнение образа, ledger; `revise()` маршрута 13; отказ слоям `source_extension` |
| [build.py](build.py) | [build.py маршрута 13](../run-20261130-publication-13/build.py) без изменений (цепочка checkpoint-speed-3 → итерация 149 → validation-manifest-121 → canonical-cache95); сверка файлов цепочки идёт по inputs-sha256.json этого маршрута, а `TRANSPORT` итерации 149 — [cache_inputs.py](cache_inputs.py) (ниже) |
| [cache_inputs.py](cache_inputs.py) | добавляет два replay-модуля RULES4 (закреплены здесь) и себя в `added_inputs` итерации 149, затем запускает транспорт v2 маршрута 13 без изменений |
| [check_data.py](check_data.py) | check_data маршрута 13 с batch.json этого маршрута, описью `.local/coverage30p14/physical`, `C3_MIXED_RUNNER` = mixed_runner.py маршрута 13 и проверкой данных v4 ([source-revision-views-20261201/check_data.py](../source-revision-views-20261201/check_data.py): v3 на описи v4 и записи ревизий v1 + v2) |
| [map.py](map.py) | map.py маршрута 13 с OUTPUT `.local/coverage30p14`, `--accepted-base` bd75a9cf9, [history_inventory.py v4](../source-revision-views-20261201/history_inventory.py) (history_inventory.py маршрута 13 для снимков без записи v2), описью v4 и видом ledger описи v3 (index_split.py) |
| [prepare.py](prepare.py) | порождение трёх файлов маршрута из HEAD (выше) |
| [test_route.py](test_route.py) | правила prepare.py на маршруте 13, файлы маршрута = вывод prepare.py для HEAD, древесная часть аудита, cache_inputs.py, `revise()`, точки входа сборки/данных/карты |

Модули маршрута 13 (транспорт `compiler_paths_v2.py`, `mixed_runner.py`, `history_inventory.py`, `build.py`)
используются из его каталога без копирования и закреплены в inputs-sha256.json.

## Входы RULES4 в контексте кэша сборки (решение ведущего 1 декабря)

inputs-sha256.json маршрута 13 закрепляет, кроме входов 24 замороженных описаний данных, шесть файлов его собственной
цепочки сборки EXE, в том числе `recovery-iteration-149-20261127/baseline.py`, а аудит
(`combined-53-20261124/checkpoint.py audit`) держит каждый исторический inputs-sha256.json замороженным. Коммит RULES4
(bd4868096) дописал в кортеж `added_inputs` этого файла два replay-модуля (`d7_basm_dead_end_ret.py`,
`d7_basm_indirect_dead_end_ret.py`), и аудит отказал бы: `Modified frozen proof input:
decomp/experiments/run-20261130-publication-13/inputs-sha256.json`. По решению ведущего исторические pins не
трогаются: правка `baseline.py` откатывается к байтам bd75a9cf9 (их и закрепил маршрут 13), а те же два входа
добавляет [cache_inputs.py](cache_inputs.py) — точка `TRANSPORT` итерации 149, которую назначает build.py. В момент
её запуска `backend.inputs.implementation` — замыкание `implementation(root)` из `main()` итерации 149; cache_inputs.py
проверяет, что это именно оно (имя и файл кода), что входов ещё нет и что оба модуля совпадают с pins этого маршрута,
дописывает их и свой файл в тот же словарь `added_inputs` и запускает транспорт v2 маршрута 13 без изменений. Поэтому
контекст кэша и допуск задач (`LeafStore.eligible` исключает `added_inputs` из инвентаря производителей) такие же, как
с правкой RULES4, плюс строка самого cache_inputs.py. prepare.py отказывает, пока файл цепочки отличается от BASE.

## Вид ledger index-split-v1 в описи (1 декабря)

Раунды RULES4 с index-split-v1 (`splits` в selection.json: строка владеет chunks записи индекса, лежащими целиком
внутри неё, остальное — у партнёра) останавливали опись v2 в виде ledger index-merge-v1:
`00405B18 overlaps index entries outside index-merge-v1: 00405B84`. Маршрут поэтому вызывает опись v3
([index-split-views-20261201](../index-split-views-20261201/README.md)): опись v2 и её адаптерные виды без изменений
(закреплены по SHA-256), вид ledger — index_split.py (index-merge-v1 в точности как v1 плюс index-split-v1 по правилу
`decomp/toolchain/c3/d7_index_split.py`, закреплённому там же и в FIXED_PINS). На ledger без split-строк вид побайтно
равен прежнему. Опись v3 запускают check_data.py (через check_data v3), `prepare.py --run-inventory`, проверка
свежести числителя (`fresh_numerator` требует отчёт v3) и map.py (вид для `git show HEAD:recovery/accepted.json` и
отчёт `index-split-views.json`).

## Проверки

Те же шаги, что в маршруте 13, ни один не убран: audit перехода манифеста/ledger/входов, свежее доказательство
каждого нового раунда, каждый новый слой данных на своём виде манифеста, каталог, весь EXE через канонический кэш и
сравнение с эталоном (5 768 048 байт, SHA-256 1a88936e…), `ledger --check`.

## Команды для ведущего (на окончательном HEAD, после интегратора)

Предусловие: в main закоммичены откат `recovery-iteration-149-20261127/baseline.py` к bd75a9cf9 и фикстуры RULES4
(до этого prepare.py отказывает: «differs from BASE (route 13 pinned it)»).

Python — `C:/cossacks-deep/.local/recovery310/Scripts/python.exe` (абсолютный путь; `$py` ниже). Все шаги по очереди,
без параллельных задач в основном дереве (check_data подменяет `decomp/recovered/project.json`).

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
$r = 'decomp/experiments/run-20261201-publication-14'
# 1. порождение файлов маршрута (дерево чистое; опись v3 ≈3 мин)
& $py "$r/prepare.py" --run-inventory
git add $r
git commit -m "Publication route 14: full checkpoint route (rounds, wave 8 data families, rules wave 4)"
# 2. ворота
& $py "$r/prepare.py" --check
& $py "$r/test_route.py"
& $py tools/checkpoint_prepare.py --runner "$r/runner.py" --gates-only --fix-markers
& $py decomp/experiments/combined-53-20261124/checkpoint.py audit --stage run-20261201-publication-14 --previous bd75a9cf9f74dae1e683ec103ff5e5aed9bc63aa --head HEAD
& $py tools/d7_lifter/route_precheck.py $r
# 3. прямая сборка EXE (≈9 мин)
& $py "$r/build.py" --cache .local/cache310 --workers 1 --nonce ([guid]::NewGuid().ToString('N'))
# 4. окно публикации и validate (≈40 мин)
& $py tools/recovery.py claim --actor FG --task "combined checkpoint route 14" --resource main-publication-window
& $py "$r/runner.py" validate --claim UUID --cache .local/cache310
# 5. карта покрытия отдельным шагом с замером
Measure-Command { & $py "$r/map.py" --reuse-inventory --copy }
```

Если HEAD сдвинулся после шага 1, `prepare.py --check` и `test_route.py` отказывают: повторить шаг 1 и закоммитить.
`--source-bytes N` вместо `--run-inventory` экономит опись, если числитель известен (последнее «Guarded inventory
numerator» интегратора после последней установки); неверное число остановит check_data в route_precheck.
Публикация (`tools/recovery.py publish --claim UUID`) в маршрут не входит.

## Пробный прогон (1 декабря 2026, 06:06)

На HEAD 4ad13b908 (раунды 327–329, FRAG 1–6: linker-alignment-fill-21, compiled-literal-pools,
linker-alignment-fill-emitted, literal-pool-zero-fill-2, compiled-body-trailers, compiled-body-heads; числитель
интегратора 5 575 540): `prepare.py --source-bytes 5575540` за 4 с — 3 раунда, 6 слоёв данных в порядке установки,
1 строка reviewed-inputs (`inventory.py`), 84 pins, древесная часть аудита проходит; полный
`combined-53-20261124/checkpoint.py audit` маршрута (переход манифеста с отслаиванием 6 семейств, ledger, 1 431
исторический pin-манифест, pins маршрута) — 54 с, проход; `prepare.py --check` и `test_route.py` (31 тест) — проход.
Опись v2, проверки данных (route_precheck), сборка EXE и validate не запускались: интегратор всё время работал в
основном дереве, а check_data подменяет `project.json`.

На HEAD bd4868096–350b98b2b (раунд 330, коммит RULES4, раунд 331 — первый раунд index-split-v1) первый вариант
маршрута проходил полный audit только с освобождением pin `baseline.py` маршрута 13; по решению ведущего вместо этого
правка откатывается (выше). Проверка нового варианта во временном отсоединённом worktree на 49c561c9d (раунды
327–333, из них 331–333 — index-split-v1) с откатом `baseline.py` к байтам bd75a9cf9 и четырьмя фикстурами RULES4
(временный коммит только в этом worktree): prepare.py — 7 раундов, 6 слоёв данных, 23 строки reviewed-inputs (без
`baseline.py`, с фикстурами), 86 pins; полный audit — 41 с, проход без какой-либо подмены pins; `test_route.py`
(29 тестов) и `prepare.py --check` — проход; тесты RULES4: `test_d7_*.py` в c3 — 272 OK (36 новых), инструменты
(`test_recovery_source_extension`, `_source_revision`, `_source_revision_history`, `_preflight`, `_preflight_reuse`,
`_dcu_retirement`) — 59 OK (16 новых). Файлы маршрута в каталоге порождены для этого дерева (`source_bytes` 5 576 152
— оценка, не опись).

Четыре бинарные фикстуры RULES4 (`decomp/toolchain/c3/fixtures/d7_rules4/delphi7{0,1}/GameProbe.{dll,map}`) в коммит
bd4868096 не вошли (`decomp/.gitignore`: `*.dll`, `*.map`); их добавляет интегратор (`git add -f`, `.map` с LF, как в
RULES3), prepare.py включает их в reviewed-inputs.

Опись v3 во временном отсоединённом worktree на ddf7f3286 (раунды 327–336, из них 331–336 — index-split-v1; каталог
index-split-views-20261201 и файлы маршрута — временными коммитами только в этом worktree): опись v3 — `passed`,
числитель 5 577 690 = 5 576 005 + 1 685 (3 мин 17 с); `prepare.py` без `--source-bytes` (свежесть по отчёту v3) —
10 раундов, 6 слоёв данных, 92 pins; `prepare.py --check`, `test_route.py` (30 тестов) и полный audit маршрута
(36 с) — проход; `check_data.py` маршрута — опись v3 и все 6 слоёв данных FRAG, проход (8 мин 55 с; в первом прогоне
одна невоспроизводимая ошибка свидетеля compiled-body-trailers «Literal not reproduced by the fresh compile:
trailer@008a2c57.Initialization»; четыре повтора на том же виде — три отдельных и полный check_data — проход); привязка вида ledger в map.py
(bound_view и `git show HEAD:recovery/accepted.json`) — проход, сама карта не строилась.

## Окончательный HEAD 7c678b3d6 (1 декабря, 08:55): блокер аудита

`prepare.py --source-bytes 5582041` (числитель описи v3 интегратора): 15 свежих verifier'ов (раунды 327–338 и три
ревизии XTerrainDataLite, OSWZipFile, RealUnits), 17 слоёв данных, `ledger_at_freeze` = initialized-globals-3,
31 строка reviewed-inputs, 304 pins; добавлены pins NEST (d7_catch_class.py, фикстура, probe.py, rules_wave.py) и
FLAKE (каталог compiled-typeinfo-tails-v2-20261201), применён route14.patch SPLITV (опись v3). `checkpoint_prepare
--gates-only` — проход. Переход манифеста/ledger (ревизии через `revise()`, 17 отслаиваний), интервалы ledger и pins
маршрута — проход (отдельный диагностический прогон этих шагов аудита). **Аудит `combined-53` отказывает**:
`Modified frozen proof input: decomp/experiments/run-20261130-publication-13/inputs-sha256.json` — маршрут 13
закрепил `decomp/recovered/source-revisions.json` и `source-revision-views-20261130/views.json`, а процедура ревизий
дописала в них ревизии 7–9 (строго дописыванием: список `revisions` 7 → 10, `groups` 3 → 4, остальные ключи те же,
кроме `recorded_revisions`). У маршрута 13 механизма для этого нет: оба файла появились внутри его окна (before =
null); его единственный прецедент для закреплённого общего файла — восстановление `decomp/.gitignore` — здесь
невозможен. Нужно решение ведущего/владельца; `prepare.py --check` и `test_route.py` (29 из 30) упираются в тот же
отказ.

### Решение: запись и виды ревизий v2 (REVV2, 1 декабря)

Ослабление аудита отклонено; по образцу профилей v2 на закреплённом v1 оба файла восстановлены побайтно к bd75a9cf9,
а продолжение лежит в новых файлах ([source-revision-views-20261201](../source-revision-views-20261201/README.md)):
`decomp/recovered/source-revisions-2.json` (ревизии 8–10, `continues` закрепляет запись v1) и `views.json` того же
каталога (группа 4, `continues` закрепляет виды v1). Все читатели переходят на объединение через новые модули
(`tools/recovery_source_revision_history_v2.py`, опись v4, check_data v4, history_inventory v4); замороженные модули не
правятся. `revise()` маршрута и `tools/recovery_preflight.py` записи не читают (они сравнивают манифесты через
`tools/recovery_source_revision.py`). Объединение равно записи и видам 7c678b3d6, поэтому числитель тот же.

Не проверено и ожидает окончательного HEAD: каталог и исторический переход ledger с раундами index-split-v1 после их
повторной упаковки; семейства DATAR/META (их `layer_checks` выведены правилом — просмотреть вывод prepare.py).
Правки исходников и поведение в игре ожидаются; точный EXE их не заменяет.
