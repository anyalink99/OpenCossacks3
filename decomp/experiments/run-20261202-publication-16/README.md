# Шестнадцатый маршрут публикации FG от 2 декабря 2026 (общий checkpoint)

Раунды 339+, семейства данных волн 9 и 10 и инструментальные коммиты волны 10 (TOOLS 93ef81fe6:
`d7-case-table-gap-v1`, `d7-rtl-except-handler-v1`, кэш probe v27; TOOLS2 7fc472a6d: `d7-except-compiler-tail-dead-done-v1`,
кэш probe v28) поверх 60005bf87 (публикация 15, origin/main). Как и
маршруты 13–15, маршрут выполняет один полный checkpoint и **останавливается перед публикацией**.

Локальный main растёт до конца подготовки, поэтому [batch.json](batch.json), [reviewed-inputs.json](reviewed-inputs.json)
и [inputs-sha256.json](inputs-sha256.json) не пишутся вручную: их порождает [prepare.py](prepare.py) из объектов Git на
HEAD и на BASE и печатает каждый выведенный список для просмотра. Числа этого README относятся к пробному прогону и
заменяются выводом `prepare.py` на окончательном HEAD.

## Что выводит prepare.py

Правила маршрута 14 (их таблица — в [README маршрута 14](../run-20261201-publication-14/README.md)) без ослаблений, с
двумя уточнениями:

| Поле / файл | Отличие от маршрута 15 |
| --- | --- |
| `data_overlays` | регистрация адаптера в `storage_adapters()` допускает присваивание без пробела после `=` (`NAME ='experiment'`): так его записали перезапуски генераторов волны 9 (linker-alignment-fill-22/23, compiled-literal-pools-2, compiled-body-trailers-2). Форма прежняя (литерал → `load_storage_adapter(NAME, read)`); литерал эксперимента вне неё по-прежнему отклоняется |
| `cache_replays` (вывод) и inputs-sha256.json | replay-модули, которые [cache_inputs.py](cache_inputs.py) добавляет в контекст кэша, не перечислены вручную, а выводятся из HEAD: модули `decomp/toolchain/c3`, которые импортирует голова установщика `d7_case_record_copy_install.py`, но не перечисляет `recovery-iteration-149-20261127/baseline.py`. prepare.py печатает их для просмотра и закрепляет; сборка добавляет ровно импорты головы вне кортежа и отказывает модулю без такого pin |
| inputs-sha256.json | build.py и cache_inputs.py маршрута 14 больше не закрепляются (маршрут 16 их не запускает; pins маршрута 15 их уже заморозили). `UNPINNED` дополнен головой установщика, `tools/d7_lifter/pack.py` и `installed_profiles.py`: их правит каждая волна правил |

## Входы волны 10 в контексте кэша сборки

Маршрут 14 добавлял два replay-модуля RULES4 в `added_inputs` итерации 149 через свой cache_inputs.py (точка `TRANSPORT`
итерации 149), не трогая закреплённый маршрутом 13 `baseline.py`. Его cache_inputs.py и build.py закреплены маршрутом 15
и заморожены, а список `REPLAYS` в нём — только RULES4. Поэтому у маршрута 16 свой [cache_inputs.py](cache_inputs.py)
(v2 по образцу маршрута 14) и свой [build.py](build.py) (build.py маршрута 14 с файлами этого маршрута: build.py
маршрута 13 без изменений, `HERE` → pins этого маршрута, `TRANSPORT` → cache_inputs.py этого маршрута).

cache_inputs.py маршрута 16:

- читает исходник загруженной головы установщика (её импортирует `main()` итерации 149 до запуска `TRANSPORT`;
  cache_inputs.py проверяет, что модуль взят из `decomp/toolchain/c3` этого дерева), разбирает импорты (`ast`) и берёт
  модули c3, которых ещё нет в `added_inputs` (кортеж итерации 149). На 4db42f7f6 это `d7_basm_dead_end_ret.py`,
  `d7_basm_indirect_dead_end_ret.py` (RULES4, как в маршруте 14), `d7_rtl_except_handler.py` (TOOLS) и
  `d7_except_tail_dead_done.py` (TOOLS2) — `KNOWN`, сверяется тестами;
- добавляет их с SHA-256, каждый равный pin этого маршрута (prepare.py выводит и закрепляет тот же набор из HEAD), и
  свой файл. Модуль без pin (например, replay следующей волны правил, закоммиченный после `prepare.py`) останавливает
  сборку до первой задачи; отказ и тогда, когда это не замыкание `implementation` итерации 149, когда в нём нет головы
  установщика или когда записи уже есть. Затем запускается транспорт v2 маршрута 13 без изменений.

Набор не фиксируется списком в файлах маршрута, потому что main растёт до 05:00: следующая волна правил попадёт в
контекст кэша через тот же вывод `prepare.py` без правки маршрута (так добавился TOOLS2); её модуль появится в
`cache_replays` и в pins. PROG (`d7-program-block-v1`, `d7_program_block.py`, ещё не в main на 03:55): на голове из
его delta.patch вывод даёт 5 модулей — четыре выше и `d7_program_block.py`; отдельной правки маршрута не нужно.
`d7_program_block.py` сверяет по SHA-256 `address_link.py` и `decomp/game-g/cossacks.exe` (эталон DRM-free; его
кладёт `recovery.py setup` и в worktree валидатора). Раунд с программным носителем (`cossacks.dpr` → `cossacks.exe`)
собирается общим `compile_layer` установщика по `entry_point`/`output_image` слоя; точке сборки маршрута для него
ничего больше не нужно (полная сборка с двумя слоями PROG ещё не проводилась — её проверит прямая сборка/validate на
окончательном HEAD).

Контекст кэша и допуск задач (`LeafStore.eligible` исключает `added_inputs` из инвентаря производителей) поэтому такие
же, как если бы итерация 149 перечисляла эти модули, плюс строка самого cache_inputs.py. Сама голова
(`d7_case_record_copy_install.py`, её `_RULES_WAVE` получила `d7-rtl-except-handler-v1` и
`d7-except-compiler-tail-dead-done-v1`) уже входит в `added_inputs`
итерации 149: её правка меняет контекст сама.

**`d7_case_table_gap.py` в контекст не нужен.** `d7-case-table-gap-v1` — правило владения при сборке раунда
(`rules_wave.CASEGAP_EDITS`, применяется pack.py только к раундам профиля `d7-guarded-two-level-case-v2`). Строки такого
раунда сохраняют `cfg_profile` `d7-guarded-two-level-case-v2`, который голова переигрывает модулем
`d7_case_byte_link_v2.py` (уже в кортеже итерации 149); голова `d7_case_table_gap` не импортирует, установщик целого
образа его не читает. Правило проверяет свежий proof раунда (verifier через транспорт v2 в validate), а `check_frozen`
замораживает модуль после упаковки раунда. Тест `test_case_table_gap_rule_is_not_a_replay` фиксирует это.

`d7_rtl_except_handler.py` сам закрепляет по SHA-256 модули, которые выполняет (`d7_basm_label_entry.py`,
`d7_basm_seh_bounds.py`, `d7_tls_link.py`, `address_link.py`); первые три уже в кортеже итерации 149.
`d7_except_tail_dead_done.py` читает при импорте и сверяет по SHA-256 три базы (`d7_except_emitted_tails.py`,
`d7_except_link_v4.py`, `d7_except_dead_tail_link.py`); все три уже в кортеже итерации 149, отдельно их добавлять не
нужно (тест `test_tools2_bases_are_listed`). `address_link.py` (его импортируют `d7_basm_dead_end_ret.py` RULES4,
`d7_rtl_except_handler.py` и `d7_program_block.py`, последние два сверяют его SHA-256) — общий модуль c3, не
replay-модуль головы; маршрут 14 его тоже не добавлял, а его изменение остановило бы эти модули при импорте.

## Что маршрут не закрепляет

Опубликованный pin замораживается для всех следующих аудитов (`Modified frozen proof input`), поэтому маршрут
закрепляет только то, что должно оставаться неизменным: цепочку сборки EXE (те же байты, что у маршрута 13), модули
маршрута 13, манифест Delphi71, replay-модули контекста кэша, `d7_index_split.py`, уже замороженные файлы NEST и каталоги
видов (как маршрут 15) и все файлы новых семейств данных (как маршруты 13–14). Не закрепляются:

- записи и виды ревизий (v1, v2) — их продолжает каждая ревизия; history inventory v5 — его загружает только map.py;
- голова установщика, `probe.py`, `rules_wave.py`, `pack.py`, `installed_profiles.py` — их правит каждая волна правил;
- `d7_case_table_gap.py`, тесты и фикстуры TOOLS/TOOLS2 — не входы сборки и проверок данных маршрута (их переходы — строки
  reviewed-inputs.json);
- build.py и cache_inputs.py маршрута 14.

## Файлы маршрута

| Файл | Зачем |
| --- | --- |
| [prepare.py](prepare.py) | prepare.py маршрута 15 с BASE 60005bf87, описью `.local/coverage30p16/physical`, выводом replay-модулей кэша из HEAD и уточнённой формой регистрации (выше) |
| [runner.py](runner.py) | runner маршрута 15 с BASE 60005bf87, OUTPUT `.local/coverage30p16` и build.py этого маршрута; шаги те же (audit, свежие proofs раундов через транспорт v2, check_data, каталог, EXE, сравнение образа, ledger), `revise()` и отказ слоям `source_extension` — маршрута 14 |
| [build.py](build.py) | build.py маршрута 13 без изменений с pins этого маршрута и cache_inputs.py этого маршрута как `TRANSPORT` итерации 149 |
| [cache_inputs.py](cache_inputs.py) | модули c3, которые импортирует голова установщика и не перечисляет кортеж итерации 149 (сейчас RULES4, TOOLS, TOOLS2), каждый по pin маршрута, и свой файл в `added_inputs`; затем транспорт v2 маршрута 13 |
| [check_data.py](check_data.py) | check_data маршрута 15 с описью `.local/coverage30p16/physical` и batch.json этого маршрута |
| [map.py](map.py) | map.py маршрута 15 с OUTPUT `.local/coverage30p16` и `--accepted-base` 60005bf87; history inventory v5 |
| [test_route.py](test_route.py) | правила prepare.py на переходах маршрутов 14 и 15 (reviewed-inputs, слои данных, layer_checks, раунды, ревизии; вывод replay-модулей на дереве маршрута 14 = его два pin RULES4), файлы маршрута = вывод prepare.py, древесная часть аудита, pins маршрутов 13–15 на HEAD побайтно, cache_inputs.py (модули загруженной головы покрыты, отказы: чужое замыкание, нет головы, запись уже есть, модуль без pin или с другим SHA-256), `revise()`, точки входа сборки/данных/карты, что маршрут не закрепляет |

## Команды для ведущего (на окончательном HEAD, после интегратора)

Python — `C:/cossacks-deep/.local/recovery310/Scripts/python.exe` (абсолютный путь; `$py` ниже). Все шаги по очереди,
без параллельных задач в основном дереве (check_data подменяет `decomp/recovered/project.json`).

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
$r = 'decomp/experiments/run-20261202-publication-16'
# 1. порождение файлов маршрута (дерево чистое; опись v4 ≈3 мин); проверить вывод: rounds, data_overlays,
#    layer_checks, ledger_at_freeze, source_revisions, cache_replays (4 модуля; 5 с PROG), reviewed
& $py "$r/prepare.py" --run-inventory
git add $r
git commit -m "Publication route 16: full checkpoint route on 60005bf87 (rounds, wave 9/10 data families, wave 10 tooling)"
# 2. ворота
& $py "$r/prepare.py" --check
& $py "$r/test_route.py"
& $py tools/checkpoint_prepare.py --runner "$r/runner.py" --gates-only --fix-markers
& $py decomp/experiments/combined-53-20261124/checkpoint.py audit --stage run-20261202-publication-16 --previous 60005bf87837fa890474f530c565671d2f37607b --head HEAD
& $py tools/d7_lifter/route_precheck.py $r
# 3. прямая сборка EXE (≈9 мин)
& $py "$r/build.py" --cache .local/cache310 --workers 1 --nonce ([guid]::NewGuid().ToString('N'))
# 4. окно публикации и validate
& $py tools/recovery.py claim --actor FG --task "combined checkpoint route 16" --resource main-publication-window
& $py "$r/runner.py" validate --claim UUID --cache .local/cache310
# 5. карта покрытия отдельным шагом с замером
Measure-Command { & $py "$r/map.py" --reuse-inventory --copy }
```

Если HEAD сдвинулся после шага 1, `prepare.py --check` и `test_route.py` отказывают: повторить шаг 1 и закоммитить.
`--source-bytes N` вместо `--run-inventory` экономит опись, если числитель известен (последнее «Guarded inventory
numerator» интегратора после последней установки); неверное число остановит check_data в route_precheck. Если
route_precheck уже прогнал check_data маршрута на этом HEAD, validate повторит его в своём worktree. Публикация
(`tools/recovery.py publish --claim UUID`) в маршрут не входит.

Ворота `checkpoint_prepare` требуют ≥ 20 ГБ свободного места (на 03:40 было 15–17 ГБ); иначе они отказывают одной
строкой `only N GB free`, остальные ворота на 4db42f7f6 проходят.

### Прямая сборка до коммита маршрута (для интегратора)

`build.py` можно запускать из незакоммиченного каталога маршрута: он не проверяет git, а читает только свои файлы
(`inputs-sha256.json` — pins цепочки и replay-модулей, `cache_inputs.py`). Условие — `prepare.py` выполнен на том же
HEAD, на котором идёт сборка (`--source-bytes` на сборку не влияет): pins цепочки сверяет build.py маршрута 13, pins
replay-модулей — cache_inputs.py. Если после `prepare.py` закоммичен новый replay-модуль или изменён закреплённый,
сборка откажет до первой задачи («Replay input differs from the route pin»), а не соберёт образ без него; тогда
повторить `prepare.py`. Строка контекста кэша для cache_inputs.py — SHA-256 его файла, поэтому закоммиченный позже тот
же файл даёт тот же контекст.

Если сборка падает в установщике с `No unique or proof-bound MAP code entry for SynEdit…` (слой synedit79), это
недетерминированная раскладка свежей компиляции носителя SynEdit (FLAKE), а не маршрут: повторить ту же команду с
новым nonce (на 4db42f7f6 первая попытка упала так, повтор прошёл).

Если сборка падает через 30 с с `TimeoutError: Cache entry remains locked`, проверить
`.local/cache310/entries/workspace/canonical-edit.lock`: при отсутствии работающей сборки это след прерванного процесса
(так было после выключения машины в 02:20: замок 02:10:15 от пробной сборки этого маршрута; удалён в 03:43, когда ни
один процесс не использовал cache310). Рабочее пространство `workspaces/edit` сборка готовит заново
(`workspace.prepare()` и сверка копии с исходником), поэтому прерванный прогон его не портит.

## Пробный прогон (2 декабря 2026, 01:39–04:09, временный отсоединённый worktree)

Всё — во временном worktree `.local/wave10/ROUTE16/wt` (раскладка валидатора: обычный checkout, точный blob IDR map,
`recovery.py setup --skip-venv`); основное дерево интегратора не затрагивалось, файлы маршрута коммитились только там
временными коммитами. Машина выключалась 02:20–03:35; пробная сборка, шедшая в 02:20, прервана и повторена.

1. 61a20fd4b + delta.patch TOOLS (временный коммит; тот же контент вошёл в 93ef81fe6): `prepare.py --run-inventory` —
   опись v4 `passed`, числитель 5 583 695 (= числитель интегратора), 7 мин 28 с под нагрузкой.
2. 3618f7343 (раунды 339 `d7-guarded-two-level-case-v2` + `d7-case-table-gap-v1`, 340 `d7-rtl-except-handler-v1`;
   10 слоёв данных волн 9–10), `--source-bytes 5585532`: `prepare.py --check`, `test_route.py`, полный audit
   `combined-53` (34 с) — проход; **`check_data.py` маршрута — 9 мин 15 с, проход**: опись v4 = 5 585 532 и все 10 слоёв
   данных на своих видах (initialized-globals-4 с ledger на момент заморозки).
3. **4db42f7f6** (раунды 339–345, из них 340 RTL и 345 `d7-except-compiler-tail-dead-done-v1`; TOOLS и TOOLS2 в main),
   `--source-bytes 5588862` (оценка: 5 585 532 + раунды 341–345): 7 раундов, 7 свежих verifier'ов, 10 слоёв данных,
   25 строк reviewed-inputs, 168 pins, `cache_replays` = 4 модуля (RULES4 ×2, `d7_rtl_except_handler.py`,
   `d7_except_tail_dead_done.py`); `prepare.py --check`, `test_route.py` (39 тестов), audit (43 с) — проход;
   `checkpoint_prepare --gates-only --fix-markers` — все ворота, кроме свободного места (15,4 ГБ < 20 ГБ; с
   `--min-free-gb 10` — `gates passed`).
   **Прямая сборка `build.py` этого маршрута** (`--cache C:/cossacks-deep/.local/cache310 --workers 1`): первая попытка
   (03:44) — 6 мин 19 с, отказ установщика `No unique or proof-bound MAP code entry for
   SynEditMiscClasses.TSynMethodChain.DoHandleException` в старом слое `0839-pascal-synedit79` (носитель SynEdit всегда
   компилируется заново, `carrier_sources.compile_layer`; это известная недетерминированная раскладка DCC32 7.0 для
   synedit79, FLAKE, ≈16 %; к маршруту и новым replay-модулям не относится); повтор без изменений (03:53) —
   **10 мин 53 с, проход**: весь EXE 5 768 048 байт побайтно равен `decomp/game/cossacks.exe`, SHA-256 1a88936e…,
   квитанция canonical-cache95 с тем же nonce (compile: 676 промахов, 541 попадание, 7 fresh). Перед первой попыткой
   удалён висячий замок `canonical-edit.lock` (02:10:15) прерванной сборки этого маршрута (см. выше).
4. 4db42f7f6 + delta.patch PROG (`d7-program-block-v1`, ещё не в main) временным коммитом: без правки маршрута
   `cache_replays` = 5 модулей (+ `d7_program_block.py`), 169 pins, 31 строка reviewed-inputs; `prepare.py --check`,
   `test_route.py` (39), audit — проход.
5. **f7d46f500** (main на 04:06: + class-metadata-witness-6 и три ревизии исходников XStateMachine, XTopology,
   XStretchBrush), `--source-bytes 5589135` (оценка): 10 раундов/verifier'ов (7 + 3 слоя ревизий), `source_revisions` —
   3, 11 слоёв данных, 228 pins, `cache_replays` = 4; `prepare.py --check`, `test_route.py` (39), audit (43 с, переход
   манифеста с `revise()` трёх ревизий) — проход; ворота — снова только место (14,2 ГБ).

Первая validate на 820e756a6 (validation-3e4ef7cc) отказала в check_data: `compiled-pool-pointers-20261202/verify.py
--inventory` — «Owner differs in the inventory: 0x8fbd50». bindings.json записал шесть ячеек импорта Indy
resourcestring как ничьи, а установленный позже initialized-globals-6 владеет ими (`InitializedGlobals6.G<VA>`).
Исправление (76050a934): discover.py семейства заново на его собственном виде манифеста маршрута 16 с описью HEAD
(свободны только его 1 472 байта), `discover --check`, pins, переустановка на месте под его claim; меняются только
chunk_005b1012 и его строка манифеста: девять ячеек пула Indy 005B136E связаны как `resstring_cell`, 1 472 → 1 508 байт.
Свежая опись: 5 592 221 (+36); `prepare.py --source-bytes 5592221`. Проверка POOLS на его виде с этой описью — проход.

Не проверено здесь: опись/check_data после 3618f7343 (числители в шагах 3 и 5 — оценки; check_data в route_precheck и
validate сверит настоящий), сборка с раундами PROG, route_precheck, validate, карта.

Правки исходников и поведение в игре этим маршрутом не проверяются; точный EXE их не заменяет.

Волна 11 (2026-12-02, INTEG4): маршрут перезакреплён на 94c046638 (`prepare.py --run-inventory`, затем `--check` и
test_route.py): source_bytes 5596182.

Волна 11 (2026-12-02, INTEG4): маршрут перезакреплён на 9855706e0 (`prepare.py --run-inventory`, затем `--check` и
test_route.py): source_bytes 5596182.

Волна 11 (2026-12-02, INTEG4): маршрут перезакреплён на 47e5ef6de (`prepare.py --run-inventory`, затем `--check` и
test_route.py): source_bytes 5596182.
