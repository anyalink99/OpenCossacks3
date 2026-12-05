# Семнадцатый маршрут публикации FG от 5 декабря 2026 (общий checkpoint волн 12 и 13)

Волны 12 и 13 поверх e74791b47 (origin/main: опубликованный маршрут 16, 01cf06bab, плюс обновление README от
anyalink99): шаблонные раунды 349–356, ревизии исходников без зачёта (анонимные TypeInfo, XTerrainData, OSW/GLScene,
OSWSound и др.), слои System interfaced-object, SynEdit LoadNewStyle (профиль delphi71-xpvm), TNT и GLScene clr*,
поглощающие раунды 353–355 (source absorption v1), снятие слота DCU раундом 350 и партии данных волн 12–13 (точные
списки и числа — [batch.json](batch.json)). Маршрут выполняет один
полный checkpoint (`runner.py validate`); публикация — отдельная команда `tools/recovery.py publish`.

Маршрут 16 отказывает при другом remote base («Upstream changed»), а его файлы опубликованы и заморожены, поэтому
это новый маршрут с BASE e74791b47. Файлы — маршрута 16 с константами этого маршрута и инструментами, которые волны
12–13 добавили после него; ни одна проверка маршрута 16 не убрана и не ослаблена.

## Отличия от маршрута 16

| Файл | Отличие |
| --- | --- |
| [prepare.py](prepare.py) | BASE e74791b47, опись `.local/coverage30p17/physical`; числитель — guarded inventory v7 (`source-inventory-v7-20261205`); слои с `source_absorption` перечисляются в `source_absorptions` (маршрут 16 таких не знал), `source_extension` по-прежнему отклоняется; pins дополнены версионированным кодом, который исполняют шаги маршрута и который позже не правится (каталоги описи v5/v5-absorption/v6/v7, record v3–v7, source revision v3, source absorption v1); `absorption-views.json` продолжается каждой следующей абсорбцией и не закрепляется (как views.json) |
| [runner.py](runner.py) | `revise()` в порядке `tools/recovery_preflight.py`: сначала source absorption v1 — каждая поглощённая запись ledger проверяется `absorbed_entry` (как в preflight), поглощённые строки уходят из ранних слоёв базы; затем source revision v3 (полностью снятые слои, Q-ANONI3) с `revised_entry`. Историческая цепочка (append-only контракт epoch62) сравнивает принятые записи и ревизованных, и поглощённых VA. Цепочки ревизий и record — через record v7 |
| [check_data.py](check_data.py) | последовательность v2 (опись → числитель; record и views; проверки слоёв данных от новых к старым на собственном виде манифеста; снятие chunk-строк; побайтовое восстановление project.json) на описи v7; вид манифеста для слоя — тот, что объект Views описи v7 даёт адаптеру того же эксперимента: сначала отменены поглощения от группы `absorption-views.json`, затем ревизии от группы `views.json` (README v6/v7: «Pending: data checks … counterparts» — это они) |
| [build.py](build.py), [cache_inputs.py](cache_inputs.py) | маршрута 16 с файлами этого маршрута; replay-модули головы установщика выводятся из HEAD: теперь 7 (новые `d7_except_pop_leave.py` — Q-SYNPROF-1, `d7_rtl_except_handler_v2.py` — Q-EXECC-2) |
| [compiler_paths_v3.py](compiler_paths_v3.py) | транспорт DCC v3: транспорт v2 маршрута 13 исполняется без изменений из закреплённых байтов; к двум его компиляторам добавлен третий — `bin/DCC32.EXE` закреплённого манифеста `decomp/recovered/tools/Delphi71-xpvm` (профиль delphi71-xpvm, Q-SYNORD4-1 = A), сверяемый по SHA-256; v2 отказывал слою SynEdit xpvm и сборке («Unauthenticated DCC path transport»). Решение координатора Q-PUB-1 (расширение одобренного правила; каждый путь компилятора закреплён по SHA-256) |
| runner.py: `owned_temp()` | свежие proofs идут с TMP/TEMP в `.local/route17-tmp` внутри checkout: транспорт допускает компиляцию только внутри владеемого checkout, а два верификатора перехода (delphi-system-interfaced-object, glscene-bitmap-wincolors) компилируют во временном каталоге; меняется только место временных файлов (Q-PUB-1) |
| runner.py: каталог | шаг catalog — генератор v3 (`native-index-integration-20261203`, Q-DATA8-1), который исполняет v2 из закреплённых байтов и допускает смену метки записанной ревизией; v2 на этом переходе отказывает |
| [test_route.py](test_route.py) | тесты маршрута 16 на этом маршруте (+ правила prepare на переходе маршрута 16, тесты поглощения в `revise()` с отрицательными, виды данных на HEAD) |

Карта покрытия в маршрут не входит (как у маршрута 16): отдельный шаг после публикации.

## Команды (на окончательном HEAD, после интегратора)

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
$r = 'decomp/experiments/run-20261205-publication-17'
& $py "$r/prepare.py" --source-bytes N        # N — числитель последней описи интегратора; check_data сверит
& $py "$r/prepare.py" --check
& $py "$r/test_route.py"
& $py tools/checkpoint_prepare.py --runner "$r/runner.py" --gates-only --fix-markers
& $py decomp/experiments/combined-53-20261124/checkpoint.py audit --stage run-20261205-publication-17 --previous e74791b47cda63e9525368b58d03da4f0f3a72fd --head HEAD
# route_precheck вызывает генератор каталога v2, который на этом переходе отказывает; его шаги вручную:
& $py tools/project_manifest.py materialize
& $py tools/d7_lifter/audit_inputs.py
& $py decomp/experiments/native-index-integration-20261203/generate.py --check
& $py tools/recovery.py ledger --check
& $py "$r/build.py" --cache .local/cache310 --workers 1 --nonce ([guid]::NewGuid().ToString('N'))
& $py tools/recovery.py claim --actor INTEGRATOR --task "combined checkpoint route 17" --resource main-publication-window
& $py "$r/runner.py" validate --claim UUID --cache .local/cache310
& $py tools/recovery.py publish --claim UUID
```

Без параллельных задач в основном дереве: check_data подменяет `decomp/recovered/project.json`.

## Прогоны

Пробные прогоны 5–6 декабря (PUB; не сертификат — сертификат даёт только `runner.py validate`):

- клон `C:/Temp/w13-PUB` (LF, `core.autocrlf=input`) на b7c4789cb: 90 свежих верификаторов через транспорт — 87
  прошли; glscene-bitmap-wincolors и delphi-system-interfaced-object отказали из-за временного каталога вне checkout
  (→ `owned_temp()`), synedit xpvm — из-за транспорта v2 (→ v3). Опись v7 = 5 615 231 = batch; проверки данных v8:
  127/127 rc 0, снятие слоёв совпало, project.json восстановлен побайтово (2 484 с).
- С v3 и `owned_temp()` два верификатора (delphi-system-interfaced-object, synedit xpvm) прошли транспорт, но
  отказали «Different frozen … inputs»: их замороженные pins содержат CRLF-байты трёх карт
  `fast-script-98ad/98af/98ag/native-idr-evidence.map` из рабочего дерева Windows, а Git и свежий checkout валидатора —
  LF. Решение координатора Q-PUB-2 (по образцу `zlib-104/verify_checkpoint.py`): `verify_checkpoint.py` в каждом из
  двух экспериментов запускает неизменённый `verify.py` на CRLF-форме, проверив LF-байты и пин; оба rc 0.
  Переназначение верификатора меняет SHA `recovery/accepted.json`, поэтому оверлей каталога перегенерирован.
- Отсоединённый worktree `.local/wave13/PUB/wt` (раскладка валидатора) на 3356aaa67 + маршрут: прямая сборка через
  cache310 — `whole_file_byte_exact: true`, SHA-256 1a88936e…, 5 768 048 байт, 464 с; новый верификатор OSWSound,
  опись v7 (5 615 497) и четыре новые партии данных — rc 0; prepare --check, test_route (56), ворота,
  аудит combined-53, audit_inputs (491 слой), каталог v3 и ledger --check — проходят.

Правки исходников и поведение в игре этим маршрутом не проверяются; точный EXE их не заменяет.
