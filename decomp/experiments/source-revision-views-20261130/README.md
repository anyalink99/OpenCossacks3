# Опись и проверки данных после ревизий исходников (30 ноября 2026)

Решение владельца от 30 ноября разрешило **ревизию исходника** принятого тела на том же интервале
([tools/recovery_source_revision.py](../../../tools/recovery_source_revision.py)). Раунды 248, 249, 250, 258 и 260
сняли 270 строк (73 775 байт) из прежних слоёв `recovered_pascal` и установили их в новых слоях с
`source_revision`: тот же VA/размер/смещение/хеш/native proof, но новые `map_symbol` и `link_proof.compiled_sha256`.
После этого защищённая опись [native-index-audit-20261116/physical/inventory.py](../native-index-audit-20261116/physical/inventory.py)
останавливалась на HEAD: 19 замороженных адаптеров данных закрепляют снятые строки
(`body_pin` в [operands.py](../pascal-operand-relocations-20261124/operands.py), членство тела в слое, MAP-символ
как ключ). Раунды 261 и 262 (index-merge-v1) добавили вторую, независимую остановку в прежнем классификаторе
[exe-inventory-20261116](../exe-inventory-20261116/inventory.py): `Indexed Pascal mismatch`.

Ни один проверочный файл не изменён и ни одна проверка не ослаблена: замороженный код получает исторически
точные входы.

## Состав

| Файл | Назначение |
| --- | --- |
| [decomp/recovered/source-revisions.json](../../recovered/source-revisions.json) | Каждая снятая строка точно в том виде, в каком она была установлена в родительском коммите раунда ревизии, её позиция в прежнем слое и SHA-256 исходного proof.json |
| [tools/recovery_source_revision_history.py](../../../tools/recovery_source_revision_history.py) | `pre_revision_manifest` / `pre_revision_files`: вид манифеста до ревизий (аргументом и как файлы `project.json`, индекс и изменённые слои); `check_record`; CLI `build`, `check`, `history` |
| [tools/test_recovery_source_revision_history.py](../../../tools/test_recovery_source_revision_history.py) | Обратимость по шагам и отказы |
| [views.json](views.json) | 123 адаптера цепочки описи, зарегистрированные до первой ревизии (`inventory.py` не менялся с 1b3332cdd, родителя раунда 248; chunks манифеста тоже) |
| [inventory.py](inventory.py) | Опись v2: замороженный `inventory.py` без изменений, адаптеры из views.json получают вид до ревизий |
| [index_merge.py](index_merge.py) | Вид ledger по правилу index-merge-v1 для прежнего классификатора |
| [check_data.py](check_data.py) | v2 [run-20261129-publication-12/check_data.py](../run-20261129-publication-12/check_data.py): та же последовательность, опись v2 и вид до ревизий в `project.json` каждого слоя данных |

## Вид до ревизий

`pre_revision_manifest(manifest, record, first)` отменяет `revisions[first:]` от новой к старой: каждая
записанная строка возвращается в свой прежний слой на записанную позицию, копия в слое ревизии удаляется,
опустевший слой ревизии удаляется (до ревизии его не было). Отказ, если слой ревизии отсутствует, его
`source_revision` отличается от записи, в манифесте есть незаписанная ревизия, строка уже на месте или
нативная идентичность записанной строки отличается от установленной (те же поля, что сравнивает
`recovery_source_revision`: VA, size, indexed_bytes, file_offset, baseline_sha256, link_proof native_va/size/native_sha256).

`check_record` дополнительно связывает каждую записанную строку с замороженным proof.json её исходного раунда
(закреплён SHA-256): map_symbol и symbol, name, size, compiled_va, compiled_sha256, нативный хеш; и проверяет, что
ledger для VA называет и исходный proof, и метку слоя ревизии, а его ranges совпадают с размером.

`build` берёт строки из истории Git (родитель каждого раунда ревизии, проверка `retirements` самого v1) и
дополнительно требует, чтобы каждая строка совпала со строкой слоя в момент появления файла слоя в first-parent
истории, а файл слоя менялся с тех пор только в записанных раундах ревизий. `history` сверяет каждый частичный вид
`pre_revision_manifest(HEAD, record, k)` с манифестом родителя раунда k: для всех пяти раундов `pascal` и все слои
родителя совпадают побайтно как префикс, далее идут только слои, добавленные позже.

Адаптеры, которые читают манифест сами (через переданный reader, например `installed()` у
installed-inherited-slots или `slots.py`), получают тот же вид как файлы: `project.json`, индекс
`project-manifest.json` (с пересчитанным `expanded_sha256`) и изменённые слои, закодированные функцией
`tools/project_manifest.py`. Остальные пути reader отдаёт без изменений.

## index-merge-v1 и прежний классификатор

Генератор ledger ([source_coverage.py](../../toolchain/c3/source_coverage.py)) считает индексированными только
chunks записи индекса по VA самой строки. Строки раундов 261/262 поглощают и соседние записи индекса (`merges` в
selection.json); их proof.json учитывают эти байты в `indexed_bytes` (806 из 862 у раунда 262), а ledger — нет.
Прежний классификатор считает индексированным каждый доказанный байт внутри индекса, поэтому расходится с ledger
на 617 байт (12 строк). [index_merge.py](index_merge.py) строит ledger так, как его считает index-merge-v1, только
из проверенных фактов: множество чужих записей индекса внутри строки равно её `merges`, каждая запись целиком
внутри доказанных ranges, у записи нет собственного принятого VA, а размер новых indexed_ranges равен
`indexed_bytes` строки в proof.json раунда. Меняются только indexed_ranges этих строк и производные итоги
(`indexed_bytes` +617, `outside_index_bytes` −617); VA, ranges, proof_sources и `full_proved_bytes` прежние.
Без строк с merges вид совпадает с файлом (на ledger раунда 260 — тождественно). Опись v2 подаёт этот вид
замороженному коду как `recovery/accepted.json`; `--raw-ledger` воспроизводит прежний отказ. Сам ledger не
исправлен: для этого нужен v2 генератора ledger с учётом merges (решение интегратора).

## Как применять в маршруте публикации

1. Переход манифеста: как и раньше, `recovery_source_revision.normalize_previous` в preflight разрешает снятие
   строк объявленными ревизиями (это проверка перехода old → new). Запись истории — отдельная, для замороженных
   производных: `python tools/recovery_source_revision_history.py check` (на дереве маршрута, без Git).
2. Опись: везде, где маршрут вызывал `native-index-audit-20261116/physical/inventory.py` (проверка данных,
   `checkpoint_prepare.py --refresh-inventory`, карта с `--physical`), вызывать
   `decomp/experiments/source-revision-views-20261130/inventory.py --output DIR`. Отчёт тот же
   (`summary.json`, `owners.json`, `physical-ranges.csv`) плюс `source-revision-views.json` с фактами обоих видов.
3. Проверки данных: в `batch.json` маршрута указать собственный `check_data.py`, который вызывает
   `main(HERE / 'batch.json')` этого модуля (`data_overlays`, `layer_checks`, `source_bytes` текущего дерева).
4. reviewed-inputs: новые файлы в `tools/` (`recovery_source_revision_history.py`, тест) и этот каталог.
5. Новый раунд ревизии: `build`, затем `history`; запись дополняется в порядке коммитов. Если после views.json
   в цепочку описи зарегистрированы новые адаптеры и затем записана новая ревизия, опись v2 откажет:
   нужна новая группа в views.json с `first_revision` этой ревизии (версия v3 файла видов).

```powershell
& ".\.local\recovery-venv\Scripts\python.exe" tools/recovery_source_revision_history.py check
& ".\.local\recovery-venv\Scripts\python.exe" -m unittest tools/test_recovery_source_revision_history.py
& ".\.local\recovery-venv\Scripts\python.exe" decomp/experiments/source-revision-views-20261130/inventory.py --output .local/source-revision-views/physical
& ".\.local\recovery-venv\Scripts\python.exe" decomp/experiments/source-revision-views-20261130/check_data.py --batch BATCH.json
```

## Результат на ba72c8496 (раунд 262)

- Без видов замороженная цепочка отказывает в 19 адаптерах (pascal-operand-relocations-4..10 и -13,
  installed-ansi-literals-3/5/7, compiled-pascal-string-storage, inherited-method-pointers(-2),
  declared-method-pointers, vmt-method-slots-2/3/4/6); прежний классификатор — `Indexed Pascal mismatch`.
- Запись: 5 ревизий, 270 строк, 73 775 байт, 52 исходных proof; `history` — все пять видов равны манифестам
  родителей раундов (префикс слоёв и `pascal`).
- Опись v2: `passed`, все 123 адаптера на виде до ревизий, index-merge-v1 — 12 строк / 617 байт.
  Числитель **5 457 078** = 5 456 132 (перепись D2 до раундов 261/262) + 84 + 862; installed_pascal 3 744 853
  (= `full_proved_bytes` ledger), source_owned_data 1 712 225.
- check_data v2 с overlays и layer_checks публикации 12 и `source_bytes` 5 457 078: все 12 слоёв данных прошли
  (по 5 отменённых ревизий в каждом виде), `project.json` восстановлен побайтно; 9 мин 36 с.
- Полный EXE, catalog `--check` и `ledger --check` не запускались (вне этой задачи).
