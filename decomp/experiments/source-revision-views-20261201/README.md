# Запись ревизий и виды v2 (1 декабря 2026)

Маршрут публикации 13 закрепил в своём inputs-sha256.json запись ревизий исходников
`decomp/recovered/source-revisions.json` (v1, 7 ревизий) и виды
[source-revision-views-20261130/views.json](../source-revision-views-20261130/views.json) (v1, 3 группы), а аудит
`combined-53-20261124/checkpoint.py audit` держит каждый исторический pin замороженным. Дописывание ревизий
XTerrainDataLite, OSWZipFile и RealUnits в эти файлы останавливало аудит маршрута 14 (`Modified frozen proof input:
decomp/experiments/run-20261130-publication-13/inputs-sha256.json`). Ослаблять аудит нельзя, поэтому — версионирование,
как у профилей v2 на закреплённом v1: оба файла v1 восстановлены побайтно (bd75a9cf9), продолжение лежит в новых файлах.

| Файл | Что |
| --- | --- |
| `decomp/recovered/source-revisions-2.json` | запись v2: ревизии 8–10 в формате строк v1; `continues` называет запись v1, её SHA-256 и число ревизий (7) |
| [tools/recovery_source_revision_history_v2.py](../../../tools/recovery_source_revision_history_v2.py) | `load_record`: обе записи через reader вызывающего, v1 сверяется с закреплённым SHA-256, объединённый список проверяется `load_record` v1; остальные функции — код v1 без изменений; CLI `build`, `check`, `history` |
| [tools/test_recovery_source_revision_history_v2.py](../../../tools/test_recovery_source_revision_history_v2.py) | объединение и отказы (изменённая v1, чужое продолжение, пустая v2, ревизия в обоих файлах) |
| [views.json](views.json) | виды v2: группа 4 (21 адаптер после ревизии SteamAPP); `continues` закрепляет виды v1; `recorded_revisions` считает объединённую запись (10) |
| [inventory.py](inventory.py) | опись v4: опись v3 ([index-split-views-20261201](../index-split-views-20261201/inventory.py), SHA-закреплена, без изменений) с двумя заменами — `history` = модуль v2, `Views` = Views v3 на объединённых видах; load() — load() v2 с чтением обоих файлов видов и обеих записей через reader описи (все четыре попадают в input_sha256) |
| [check_data.py](check_data.py) | проверки данных v4: check_data v3 (SHA-закреплён) с `HERE` = этот каталог и `history` = модуль v2 |
| [history_inventory.py](history_inventory.py) | опись снимка для collect.py под map.py маршрута 14: снимок с записью v2 — виды и запись v4; без неё — history_inventory.py маршрута 13 (SHA-закреплён) без изменений |

Объединение записей равно записи HEAD 7c678b3d6 (10 ревизий) как объекту, объединение видов — её видам (группы и
`recorded_revisions`), поэтому числитель описи не меняется (5 582 041 на 7c678b3d6). Следующая ревизия дописывается в
`source-revisions-2.json` (`python tools/recovery_source_revision_history_v2.py build`, затем `check`) и, если нужна
группа, в `views.json` этого каталога; файлы v1 не трогаются. Маршрут 14 эти файлы не закрепляет (`UNPINNED` в
prepare.py), чтобы следующая ревизия не повторила блокер; файлы v1 закреплены маршрутом 13 и SHA-256 в читателях v2.

```powershell
$py = 'C:/cossacks-deep/.local/recovery310/Scripts/python.exe'
& $py tools/recovery_source_revision_history_v2.py check
& $py -m unittest tools/test_recovery_source_revision_history_v2.py
& $py decomp/experiments/source-revision-views-20261201/inventory.py --output .local/source-revision-views-2/physical
```
