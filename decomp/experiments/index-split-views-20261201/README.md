# Вид ledger по index-split-v1 для защищённой описи (1 декабря 2026)

Правило index-split-v1 (RULES4, решение владельца от 30 ноября; модуль
[d7_index_split.py](../../toolchain/c3/d7_index_split.py), pack `INDEX_SPLIT=1`) разрешает строке раунда владеть
chunks записи фиксированного индекса, лежащими целиком внутри неё (запись указана в `splits` строки), а остальными
chunks владеет процедура-партнёр. Раунды 331–336 (RULES4 r2–r7, 1 685 байт) прошли preflight и ledger, но опись v2
([source-revision-views-20261130/inventory.py](../source-revision-views-20261130/inventory.py)) остановилась в виде
ledger index-merge-v1 ([index_merge.py](../source-revision-views-20261130/index_merge.py)):
`00405B18 overlaps index entries outside index-merge-v1: 00405B84`. Вид v1 допускает чужую запись индекса внутри
строки только через `merges`. Раунды откачены в 4509b4335.

Ни один замороженный модуль не изменён: v2-версии лежат здесь и запускают закреплённые по SHA-256 v1 без изменений.

## Состав

| Файл | Назначение |
| --- | --- |
| [index_split.py](index_split.py) | вид ledger v2: index-merge-v1 в точности как v1 (закреплён, исполняется из проверенных байтов) плюс index-split-v1 (правило `check_row`/`coverage` из закреплённого d7_index_split.py) |
| [inventory.py](inventory.py) | опись v3: опись v2 (закреплена, исполняется без изменений; её Views, frozen_inventory, served) с видом ledger из index_split.py; отчёт `index-split-views.json` |
| [check_data.py](check_data.py) | проверки данных v3: check_data.py v2 (закреплён) с одним переназначенным именем `HERE` — опись v3 вместо v2 |
| [test_index_split_views.py](test_index_split_views.py) | синтетические пары, совпадение с v1 без split-строк, отказы, реальный ledger рабочего дерева и ddf7f3286 |

## Правило вида v2

Строка рассматривается, если её доказанные ranges задевают чужую запись индекса (как в v1) или если часть её
собственной записи лежит вне её (это допустимо только для index-split-v1). Остальные строки не меняются. Строки раунда
берутся из selection.json рядом с каждым proof.json строки (`merges` или `splits`), indexed_bytes и size — из строки
proof.json с тем же VA.

- Строка без `splits` — строка index-merge-v1: проверки и вид v1 без изменений; собственная запись целиком внутри.
- Строка со `splits`: ranges в ledger — один интервал [VA, VA + size из proof); `check_row` правила на этом интервале
  принимает ровно перечисленные `splits` и `merges` (каждый задетый chunk целиком внутри, chunk не делится, split —
  ровно частично принадлежащие записи, merge — ровно целиком принадлежащие чужие); задетые чужие записи = merges ∪
  (splits без собственного ключа); собственная запись указана как split тогда и только тогда, когда её часть вне строки;
  indexed_ranges в ledger — ровно chunks собственной записи внутри строки (правило генератора ledger). Для merges —
  проверки v1. Из чужой split-записи в indexed_ranges добавляются только chunks целиком внутри строки. Итоговый
  размер равен indexed_bytes из proof.json.
- По всем split-строкам `coverage` правила: у каждого chunk не более одного владельца, ни один владелец не делит
  chunk; chunks ещё не принятого партнёра отмечаются как pending и не засчитываются.
- Меняются только indexed_ranges этих строк и производные итоги; VA, ranges, proof_sources и full_proved_bytes те же;
  добавленные байты не должны быть уже засчитаны (`Merged index bytes are already counted elsewhere`).

Всё прочее отклоняется: строка задевает запись, не указанную в `merges`/`splits`; split-chunk не целиком внутри
строки; запись целиком внутри указана как split; собственная запись частично вне строки без `splits`; indexed_bytes
proof не совпадает; строка split не один интервал своего размера; ledger уже содержит чужой chunk; merge принят
отдельно; два владельца одного chunk; изменён закреплённый модуль.

На ledger без split-строк вид v2 и факты (rows, bytes, changed) побайтно совпадают с v1 (4509b4335 и bd4868096:
17 строк, 2 176 байт, вид `9c67d35a…`, как у описи интегратора).

## Результат на ddf7f3286 (раунды 331–336)

Проверка во временном отсоединённом worktree на ddf7f3286 (коммит с шестью раундами до их отката в 4509b4335):

- вид: v1 отказывает; v2 — 21 строка, +3 075 байт индекса (2 176 — merges v1, 899 — split-строки 00405B18 +7,
  00409854 +151, 0040C6F8 +96 (28 split + 68 merge), 0040DF78 +645 (532 split + 113 merge)); 00405B84 и 00409D48
  (часть собственной записи у партнёра) проверены без изменения. Все три split-записи 00405B84, 0040E0B8, 00409D48
  покрыты полностью, pending 0. indexed_bytes ledger-вида 2 977 202 (+1 601 к 4509b4335), outside 822 833 (+84);
- опись v3: `passed`, числитель **5 577 690** = 5 576 005 (опись интегратора на 4509b4335) + 1 685;
  installed_pascal 3 800 035 (= `full_proved_bytes`), source_owned_data 1 777 655 без изменений; 139 адаптеров на
  виде до ревизий; 3 мин 17 с;
- на 4509b4335 (без split-строк) вид v2 побайтно равен v1 (`9c67d35a…`, 17 строк / 2 176 байт).

## Применение

Маршрут 14 вызывает опись v3 везде, где раньше была опись v2: `check_data.py` маршрута — через
[check_data.py](check_data.py) этого каталога, `prepare.py --run-inventory` и проверка свежести числителя, `map.py`
(вид ledger для `git show HEAD:recovery/accepted.json` — тот же index_split.py). Каталог закреплён в
inputs-sha256.json маршрута (PIN_DIRECTORIES), правило d7_index_split.py — в FIXED_PINS.

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
& $py decomp/experiments/index-split-views-20261201/test_index_split_views.py
& $py decomp/experiments/index-split-views-20261201/inventory.py --output .local/index-split-views/physical
```
