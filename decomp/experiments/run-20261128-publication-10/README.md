# Десятая публикация FG от 28 ноября 2026

Шаблонные раунды 149–168 (1 206 процедур игрового кода и библиотек, 154 038 байт Pascal, из них 763 переходника импорта)
и 19 партий данных 27–28 ноября (23 821 байт) поверх a59a304a. Установлено **5 237 289 / 5 621 248 байт (93,169506131%)**
основного DRM-free бинарника; метрика всего Steam-файла — 5 237 289 / 5 768 048 (90,798290860%).

Раунды 149, 150, 153, 157, 159 и 166 несут профили расширения итерации сборщика 149
([recovery-iteration-149-20261127](../recovery-iteration-149-20261127/README.md)): case с копированием записей,
case с `cmc`, ближний `finally` и переходник импорта (`d7_import_thunk_link`). Поэтому маршрут собирает весь EXE через
голову этой итерации, вход [checkpoint-speed-3](../checkpoint-speed-3-20261127/README.md).

| Описание данных (в порядке установки) | Установленные байты |
| --- | ---: |
| [installed-ansi-literals-6-20261127](../installed-ansi-literals-6-20261127/README.md) | 927 |
| [pascal-operand-relocations-8-20261127](../pascal-operand-relocations-8-20261127/README.md) | 1 230 |
| [vmt-method-slots-2-20261127](../vmt-method-slots-2-20261127/README.md) | 228 |
| [linker-alignment-fill-9-20261127](../linker-alignment-fill-9-20261127/README.md) | 462 |
| [data-alignment-zero-fill-20261127](../data-alignment-zero-fill-20261127/README.md) | 7 878 |
| [vmt-header-pointers-20261128](../vmt-header-pointers-20261128/README.md) | 3 660 |
| [owned-field-relocations-20261128](../owned-field-relocations-20261128/README.md) | 2 132 |
| [installed-ansi-literals-7-20261128](../installed-ansi-literals-7-20261128/README.md) | 1 410 |
| [pascal-operand-relocations-9-20261128](../pascal-operand-relocations-9-20261128/README.md) | 326 |
| [vmt-method-slots-3-20261128](../vmt-method-slots-3-20261128/README.md) | 48 |
| [linker-alignment-fill-10-20261128](../linker-alignment-fill-10-20261128/README.md) | 269 |
| [installed-ansi-literals-8-20261128](../installed-ansi-literals-8-20261128/README.md) | 763 |
| [pascal-operand-relocations-10-20261128](../pascal-operand-relocations-10-20261128/README.md) | 290 |
| [vmt-method-slots-4-20261128](../vmt-method-slots-4-20261128/README.md) | 232 |
| [linker-alignment-fill-11-20261128](../linker-alignment-fill-11-20261128/README.md) | 400 |
| [installed-ansi-literals-9-20261128](../installed-ansi-literals-9-20261128/README.md) | 224 |
| [pascal-operand-relocations-11-20261128](../pascal-operand-relocations-11-20261128/README.md) | 1 770 |
| [vmt-method-slots-5-20261128](../vmt-method-slots-5-20261128/README.md) | 16 |
| [linker-alignment-fill-12-20261128](../linker-alignment-fill-12-20261128/README.md) | 1 556 |

```powershell
python decomp/experiments/run-20261128-publication-10/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

Маршрут сверяет исторические входы и переходы манифеста ([reviewed-inputs.json](reviewed-inputs.json) — изменённые
инструменты), повторяет доказательство каждого нового раунда, проверяет каждый слой данных на его собственном виде
манифеста ([check_data.py](check_data.py)), каталог, собирает весь EXE через канонический кэш и сравнивает его с
эталоном и проверяет ledger. Карта покрытия строится только по запросу: с `--with-map` маршрут заново
собирает её ([map-speed-2](../map-speed-2-20261128/README.md)) и сравнивает с закоммиченными файлами; число
установленных байт проверяет `check_data.py` по физической описи и без карты. Правки исходников и поведение в игре ожидаются.
