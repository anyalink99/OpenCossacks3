# Тринадцатый маршрут публикации FG от 30 ноября 2026 (общий checkpoint)

Шаблонные раунды 247–326, ревизия исходников XDScriptSteamAPP и 24 описания данных/метаданных 30 ноября поверх
938a58bf (публикация 12). Установлено **5 566 775 / 5 621 248 байт (99,030944730%)** основного DRM-free бинарника
(+120 490 к публикации 12: 61 305 байт новых тел Pascal, ledger 27 375 → 27 747 тел, и 59 185 байт данных); из
установленного кода процедур BASM — 53 990 байт в 560 процедурах (`tools/d7_lifter/basm_split.py`, правило BASM —
[PROGRESS.md](../../../PROGRESS.md)). По указанию владельца маршрут выполняет один полный checkpoint и
**останавливается перед публикацией**.

## Что входит

- 81 новый слой Pascal ([batch.json](batch.json) `rounds`), каждый со своим свежим verifier в ledger.
- Ревизии исходников без нового зачёта (решение владельца 30 ноября,
  [tools/recovery_source_revision.py](../../../tools/recovery_source_revision.py)): раунды 248, 249, 250, 258, 260, 290 и
  XDScriptSteamAPP; запись [source-revisions.json](../../recovered/source-revisions.json) и виды для замороженных адаптеров —
  [source-revision-views-20261130](../source-revision-views-20261130/README.md).
- Обмен слотов готовых DCU слоя `0003-pascal-stock-rtl` на исходники RTL (раунды 301, 302, 304, 306) —
  `recovery_dcu_retirement_v2` на закреплённом v1, как в маршрутах 11 и 12.
- index-merge-v1 (раунды 261, 262 и далее): тело владеет записями индекса внутри своего интервала.
- Профили правил волн 1–3 (INT1 bd9bf58ae, RULES2 bd372b9c4, RULES3 12e9fc76b) зарегистрированы в
  `installed_profiles.EXTENSIONS`; весь EXE собирается через голову итерации 149, вход
  [checkpoint-speed-3](../checkpoint-speed-3-20261127/README.md).
- Компилятор Delphi 7.1 Update (`tools/delphi71_update.py`, `decomp/recovered/tools/Delphi71`) и официальные VCL `.res`.

| Описание данных (в порядке установки) | Установленные байты |
| --- | ---: |
| [pe-linker-structures-20261130](../pe-linker-structures-20261130/README.md) | 2 547 |
| [property-accessor-pointers-20261130](../property-accessor-pointers-20261130/README.md) | 6 364 |
| [dynamic-method-pointers-20261130](../dynamic-method-pointers-20261130/README.md) | 396 |
| [class-metadata-witness-20261130](../class-metadata-witness-20261130/README.md) | 3 319 |
| [initialized-globals-20261130](../initialized-globals-20261130/README.md) | 6 561 |
| [pascal-operand-relocations-18-20261130](../pascal-operand-relocations-18-20261130/README.md) | 516 |
| [vmt-method-slots-11-20261130](../vmt-method-slots-11-20261130/README.md) | 16 |
| [installed-ansi-literals-14-20261130](../installed-ansi-literals-14-20261130/README.md) | 263 |
| [linker-alignment-fill-19-20261130](../linker-alignment-fill-19-20261130/README.md) | 277 |
| [linker-alignment-fill-20-20261130](../linker-alignment-fill-20-20261130/README.md) | 808 |
| [data-alignment-zero-fill-2-20261130](../data-alignment-zero-fill-2-20261130/README.md) | 3 408 |
| [class-metadata-witness-2-20261130](../class-metadata-witness-2-20261130/README.md) | 798 |
| [literal-pool-zero-fill-20261130](../literal-pool-zero-fill-20261130/README.md) | 3 846 |
| [linker-alignment-fill-typed-20261130](../linker-alignment-fill-typed-20261130/README.md) | 1 059 |
| [class-typeinfo-counts-20261130](../class-typeinfo-counts-20261130/README.md) | 1 426 |
| [method-typeinfo-tails-20261130](../method-typeinfo-tails-20261130/README.md) | 203 |
| [anonymous-dynarray-typeinfo-20261130](../anonymous-dynarray-typeinfo-20261130/README.md) | 6 850 |
| [compiled-typeinfo-tails-20261130](../compiled-typeinfo-tails-20261130/README.md) | 6 065 |
| [compiled-data-values-20261130](../compiled-data-values-20261130/README.md) | 1 378 |
| [compiled-literal-operands-20261130](../compiled-literal-operands-20261130/README.md) | 947 |
| [initialized-globals-2-20261130](../initialized-globals-2-20261130/README.md) | 1 244 |
| [compiled-string-literals-20261130](../compiled-string-literals-20261130/README.md) | 2 012 |
| [owned-field-relocations-2-20261130](../owned-field-relocations-2-20261130/README.md) | 5 462 |
| [relocation-block-layout-20261130](../relocation-block-layout-20261130/README.md) | 3 420 |

## Проверки

Те же шаги, что в маршруте 12, ни один не убран: audit перехода манифеста/ledger/входов, свежее доказательство каждого
нового раунда, каждый слой данных на его собственном виде манифеста, каталог, весь EXE через канонический кэш и
сравнение с эталоном (5 768 048 байт, SHA-256 1a88936e…), `ledger --check`. Дополнения маршрута — версионированные
файлы этого каталога; замороженные модули не менялись:

| Файл | Зачем |
| --- | --- |
| [runner.py](runner.py) | `revise()`: объявленные ревизии разрешаются тем же правилом, что в `tools/recovery_preflight.py` (`retirements`, `revised_entry`), и пересмотренная запись ledger сравняется исторической цепочкой в принятом виде; проверка ключей манифеста кроме `chunks`/`pascal_layers` |
| [compiler_paths_v2.py](compiler_paths_v2.py) | Транспорт DCC v1 аутентифицирует только компилятор Delphi 7.0 и отказывает каждому раунду Delphi 7.1 (`Unauthenticated DCC path transport`); v2 допускает ещё ровно один компилятор — строку `bin/DCC32.EXE` манифеста Delphi71, закреплённого в [inputs-sha256.json](inputs-sha256.json) |
| [build.py](build.py) | Сборка всего EXE: неизменная цепочка checkpoint-speed-3 → итерация 149 → validation-manifest-121 → canonical-cache95, где `TRANSPORT` итерации 149 указывает на транспорт v2 вместо v1 (см. поправку ниже) |
| [check_data.py](check_data.py) | [check_data v2](../source-revision-views-20261130/check_data.py) с `batch.json` маршрута: опись v2 должна дать `source_bytes`, затем все 24 слоя данных на своих видах |
| `ledger_at_freeze` в [batch.json](batch.json) | initialized-globals-20261130 замораживает число принятых тел, читающих его ячейки (`pointer_cells.readers_in_ledger` = 5 415); поздние раунды добавили читателей (5 440), и verifier отказывал (`Frozen proof differs`). Его проверка читает ledger коммита, заморозившего proof.json (0766d2c4; proof.json побайтно тот же), через штатный `C3_LEDGER`; текущий ledger проверяют опись, `ledger --check` и разметка строк манифеста |
| [mixed_runner.py](mixed_runner.py) | `C3_MIXED_RUNNER` для verifier'ов initialized-globals(-2): их частные смешанные сборки идут через `decomp.py`, чей старт обновляет общий `project.json` и отказывает виду манифеста (`project.json contains local edits`); раннер — тот же `main()` без `ensure()` только для общего `decomp/recovered` |
| [map.py](map.py), [history_inventory.py](history_inventory.py) | Карта покрытия на описи v2 (отдельный шаг с замером времени, см. ниже) |
| [test_route.py](test_route.py) | Тесты `revise()`, идентичностей транспорта v2, видов истории, ledger на момент заморозки и раннера смешанной сборки |
| [reviewed-inputs.json](reviewed-inputs.json) | Изменённые и новые инструменты и новые файлы в исторических каталогах: дерево Delphi71 (809), исходники `decomp/reference/delphi7-update1` (54), VCL `.res` (3), модули и фикстуры `decomp/toolchain/c3` (75), `.asm` слоя initialized-globals в `decomp/recovered/asm` (404), `source-initialized-data`, запись ревизий — точные идентичности before/after, не исключения путей |
| [inputs-sha256.json](inputs-sha256.json) | Все файлы 24 описаний данных, каталог видов, запись ревизий, манифест Delphi71, транспорт v1 и файлы цепочки сборки EXE, которые оборачивает `build.py` |

`decomp/.gitignore` закреплён (по пути `decomp/` + `.gitignore`) в замороженных `inputs-sha256.json` glscene-data-01 и
object-graph-01/02, поэтому audit отказывает его изменению (`Modified frozen proof input`). Его дополнения 30 ноября
(разрешения `!…` для Delphi71, `.RES` и фикстур) не меняют содержимого дерева: эти файлы уже отслеживаются. Перед
checkpoint файл возвращается к содержимому 938a58bf; новые файлы по этим путям добавляются `git add -f`.

## Команды

```powershell
git checkout 938a58bfd5d4586a80ce9d219dbb7696216e007c -- decomp/.gitignore
git add decomp/.gitignore decomp/experiments/run-20261130-publication-13
git commit -m "Publication route 13: full checkpoint of rounds 247-326, source revisions and the 2026-11-30 data families"
python decomp/experiments/run-20261130-publication-13/test_route.py
python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261130-publication-13/runner.py --gates-only --fix-markers
python tools/d7_lifter/route_precheck.py decomp/experiments/run-20261130-publication-13
python tools/recovery.py claim --actor FG --task "combined checkpoint route 13" --resource main-publication-window
python decomp/experiments/run-20261130-publication-13/runner.py validate --claim UUID --cache .local/cache310
```

Публикация (`python tools/recovery.py publish --claim UUID`) в этот маршрут не входит.

Карта покрытия — отдельным шагом после `validate`, со своим замером: `map.py` строит опись v2 в
`.local/coverage30p13/physical` (с `--reuse-inventory` берёт готовую, которую оставил `route_precheck`/`check_data.py`
в основном дереве; build.py отказывает при любом изменении её входов),
затем карту map-speed-2 и пишет `.local/coverage30p13/map-receipt.json` (секунды шагов, расхождения с HEAD); `--copy`
копирует четыре артефакта в `decomp/experiments/semantic-coverage-map/index.html`, `…/preview.svg`,
`docs/recovery-progress-history/daily.csv` и `…/progress.svg` для коммита.

```powershell
Measure-Command { python decomp/experiments/run-20261130-publication-13/map.py --copy }
```

Подготовка на 05ee1b7d2 (1 декабря 2026, 00:31): `route_precheck` прошёл за 17 мин 51 с (аудит входов ≈5 мин, опись v2 и
24 слоя данных ≈11,5 мин, каталог и ledger ≈1 мин), числитель 5 566 783; `map.py --reuse-inventory` — 200 с с тёплым
кэшем снимков (холодный снимок HEAD ≈5 мин), census: revision = HEAD, source 5 566 783, ledger c45c266d… / вид
b9b93ca0…; строки истории 28, 29 (5 446 285) и 30 ноября (5 566 783 = 99,031087047%). Раунд Delphi 7.1 через
транспорт v2 — 14 с (247) и 27 с (260, 82 тела); v1 на том же раунде: `Unauthenticated DCC path transport`.

Карта маршрутов 10–12 на этом дереве не строится, `map.py` запускает map-speed-2 без изменений с теми же видами, что
опись v2: ledger читается как вид index-merge-v1 (`index_merge.py`), привязанный к файлу ledger, — в проверке
устаревания описи и в сверке дневной истории с картой; снимок текущего дня в `collect.py` считается замороженными
адаптерами с видами views.json ([history_inventory.py](history_inventory.py)); адаптер anonymous-dynarray-typeinfo
читает через reader несуществующий в Git `project.json` — снимку отвечает материализация его же шардов. Дневная
строка 29 ноября берёт снимок 988c8f45, где pins vmt-method-slots-9/10 содержали CRLF-хеш закоммиченных LF-файлов
(замороженный адаптер отказывает и без обёртки); 938a58bf исправил ровно эти pins, и `PIN_CORRECTIONS` подаёт их
после проверки (потомок, те же ключи, новые значения — хеши закоммиченных байтов). Правки исходников и поведение в
игре ожидаются; точный EXE их не заменяет.

## Поправка 1 декабря 2026: DownMessage

Первая полная валидация дошла до сборки EXE и остановилась на `setdown_data.load_template`: «DownMessage overlaps
a generated interval». Семейство compiled-data-values-20261130 взяло 8 байт `ComCtrls.DownMessage` (008F39F0),
хотя сборка уже пишет их из слоя vcl-setdown. Семейство исправлено: оно исключает байты маршрутов сборки,
строка `008f39bc.asm` сократилась с 60 до 52 байт, всего 1 378 байт. Числитель стал 5 566 775. Числа прогона
precheck выше (5 566 783) относятся к первому варианту.

## Поправка 1 декабря 2026: сборка EXE со слоями Delphi 7.1

Это первый полный образ со слоями Delphi 7.1 (29 слоёв раундов 247–325). Шаг EXE вызывал
`checkpoint-speed-3-20261127/build_speed.py`, чья цепочка (итерация 149, `baseline.py`) жёстко запускает
canonical-cache95 через транспорт DCC v1, а он принимает только компилятор `pascal.compiler_sha256` (Delphi 7.0) и
отказывал первому слою Delphi 7.1 (`Unauthenticated DCC path transport`). Теперь шаг EXE вызывает
[build.py](build.py): те же модули из тех же файлов, каждый через свой `main()`, закреплённые в
[inputs-sha256.json](inputs-sha256.json) (build_speed, profile_baseline и baseline итерации 149, транспорт v1,
baseline validation-manifest-121 и validation-baseline-95); переназначено одно имя — `TRANSPORT` итерации 149 →
[compiler_paths_v2.py](compiler_paths_v2.py). Диспетчер `run_path` принимает только следующий файл цепочки.
Транспорт v2 допускает ровно два компилятора (Delphi 7.0 манифеста и строку `bin/DCC32.EXE` закреплённого манифеста
Delphi71) и для `validation-manifest-121/baseline.py` сохраняет особый случай v1: в контекст кэша (inventory
реализации) входят оба файла транспорта (v1 и v2), поэтому кэш аутентифицирован для точного набора входов. Ключи кэша,
допуск задач, компиляторы слоёв (каждый сверяется со своим `compiler_sha256`), установщики, replay, побайтовое
сравнение образа и квитанция canonical-cache95 — прежние, проверки раннера после шага EXE не менялись.

Прямой запуск `build.py --cache .local/cache310 --workers 1` из основного дерева на 83d9843f0 (1 декабря 2026, project.json
совпадает с материализацией шардов HEAD): 549 с, образ 5 768 048 байт побайтно равен `decomp/game/cossacks.exe`,
SHA-256 1a88936e…, квитанция canonical-cache95 с тем же nonce и `whole_file_byte_exact`; компиляции 664 промаха /
541 попадание / 7 fresh, сборки NASM 1 125 промахов. Слои Delphi 7.1 прошли транспорт v2 (`toolchain: delphi71` в
`.local/compiler-paths.jsonl`), в контексте кэша — оба файла транспорта.
