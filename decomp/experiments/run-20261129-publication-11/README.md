# Одиннадцатая публикация FG от 29 ноября 2026

Шаблонные раунды 169–202 и 12 партий данных 28 ноября поверх 95769859. Установлено **5 357 443 / 5 621 248 байт
(95,306932853%)** основного DRM-free бинарника; из установленного кода процедур BASM — 4 124 байта в 105 процедурах
(`tools/d7_lifter/basm_split.py`, правило BASM — [PROGRESS.md](../../../PROGRESS.md)).

Раунды несут профили расширения итерации сборщика 149
([recovery-iteration-149-20261127](../recovery-iteration-149-20261127/README.md)): двухуровневые таблицы case
(v1 и v2), таблицы case внутри кадра finally, вызовы через процедурную переменную внутри кадров исключений — вместе с
прежними (case с копированием записей, case с `cmc`, ближний `finally`, переходник импорта). Поэтому маршрут собирает
весь EXE через голову этой итерации, вход [checkpoint-speed-3](../checkpoint-speed-3-20261127/README.md).

Раунды 199–202 — первые процедуры RTL Delphi 7, собранные дословно из исходников `decomp/reference/delphi7`
(Pascal и BASM). Раунд 202 заменяет ими 38 слотов готовых DCU в слое `0003-pascal-stock-rtl`: строки убраны целиком,
замена проверяется `tools/recovery_dcu_retirement_v2.py` поверх закреплённого v1 (тот же адрес, размер, смещение, хеш и процедура; `System.@Name` — это `_Name`), в том числе в аудите переходов манифеста.

| Описание данных (в порядке установки) | Установленные байты |
| --- | ---: |
| [installed-ansi-literals-10-20261128](../installed-ansi-literals-10-20261128/README.md) | 967 |
| [pascal-operand-relocations-12-20261128](../pascal-operand-relocations-12-20261128/README.md) | 1 302 |
| [vmt-method-slots-6-20261128](../vmt-method-slots-6-20261128/README.md) | 3 672 |
| [linker-alignment-fill-13-20261128](../linker-alignment-fill-13-20261128/README.md) | 628 |
| [installed-ansi-literals-11-20261128](../installed-ansi-literals-11-20261128/README.md) | 464 |
| [pascal-operand-relocations-13-20261128](../pascal-operand-relocations-13-20261128/README.md) | 760 |
| [vmt-method-slots-7-20261128](../vmt-method-slots-7-20261128/README.md) | 268 |
| [linker-alignment-fill-14-20261128](../linker-alignment-fill-14-20261128/README.md) | 298 |
| [installed-ansi-literals-12-20261128](../installed-ansi-literals-12-20261128/README.md) | 580 |
| [pascal-operand-relocations-14-20261128](../pascal-operand-relocations-14-20261128/README.md) | 26 |
| [vmt-method-slots-8-20261128](../vmt-method-slots-8-20261128/README.md) | 12 |
| [linker-alignment-fill-15-20261128](../linker-alignment-fill-15-20261128/README.md) | 54 |

```powershell
python decomp/experiments/run-20261129-publication-11/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

Маршрут сверяет исторические входы и переходы манифеста ([reviewed-inputs.json](reviewed-inputs.json) — изменённые
и новые инструменты), повторяет доказательство каждого нового раунда, проверяет каждый слой данных на его собственном
виде манифеста ([check_data.py](check_data.py)), каталог, собирает весь EXE через канонический кэш, сравнивает его с
эталоном и проверяет ledger. Карта покрытия строится только с `--with-map`. Правки исходников и поведение в игре ожидаются.
