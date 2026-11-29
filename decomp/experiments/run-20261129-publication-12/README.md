# Двенадцатая публикация FG от 29 ноября 2026

Шаблонные раунды 203–246 и 12 партий данных 29 ноября поверх 41f53920. Установлено **5 446 285 / 5 621 248 байт
(96,887470540%)** основного DRM-free бинарника; из установленного кода процедур BASM — 32 097 байт в 312 процедурах
(`tools/d7_lifter/basm_split.py`, правило BASM — [PROGRESS.md](../../../PROGRESS.md)).

Раунды несут профили расширения итерации сборщика 149 и новый профиль `d7-except-dead-tail-v1`
([d7_except_dead_tail_link](../../toolchain/c3/d7_except_dead_tail_link.py)): недостижимое завершение `@DoneExcept`
после `Exit` и мёртвый `jmp` после таблицы переходов в кадрах исключений. Поэтому маршрут собирает весь EXE через
голову этой итерации, вход [checkpoint-speed-3](../checkpoint-speed-3-20261127/README.md).

С 29 ноября новые исходники только естественные (без конструкций, управляющих распределителем регистров); BASM
допускается там, где исходная процедура была на ассемблере. Раунд 244 заменяет 24 слота готовых DCU слоя
`0003-pascal-stock-rtl` исходниками RTL Delphi 7 (проверка `tools/recovery_dcu_retirement_v2.py`, как в раунде 202).

| Описание данных (в порядке установки) | Установленные байты |
| --- | ---: |
| [pascal-literal-constants-3-20261129](../pascal-literal-constants-3-20261129/README.md) | 6 625 |
| [linker-alignment-fill-16-20261129](../linker-alignment-fill-16-20261129/README.md) | 280 |
| [pascal-operand-relocations-15-20261129](../pascal-operand-relocations-15-20261129/README.md) | 282 |
| [installed-ansi-literals-13-20261129](../installed-ansi-literals-13-20261129/README.md) | 216 |
| [pascal-literal-constants-4-20261129](../pascal-literal-constants-4-20261129/README.md) | 3 112 |
| [pascal-literal-constants-5-20261129](../pascal-literal-constants-5-20261129/README.md) | 582 |
| [linker-alignment-fill-17-20261129](../linker-alignment-fill-17-20261129/README.md) | 497 |
| [pascal-operand-relocations-16-20261129](../pascal-operand-relocations-16-20261129/README.md) | 1 002 |
| [vmt-method-slots-9-20261129](../vmt-method-slots-9-20261129/README.md) | 176 |
| [linker-alignment-fill-18-20261129](../linker-alignment-fill-18-20261129/README.md) | 148 |
| [pascal-operand-relocations-17-20261129](../pascal-operand-relocations-17-20261129/README.md) | 54 |
| [vmt-method-slots-10-20261129](../vmt-method-slots-10-20261129/README.md) | 1 092 |

```powershell
python decomp/experiments/run-20261129-publication-12/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

Маршрут сверяет исторические входы и переходы манифеста ([reviewed-inputs.json](reviewed-inputs.json) — изменённые
и новые инструменты), повторяет доказательство каждого нового раунда, проверяет каждый слой данных на его собственном
виде манифеста ([check_data.py](check_data.py)), каталог, собирает весь EXE через канонический кэш, сравнивает его с
эталоном и проверяет ledger. Карта покрытия строится только с `--with-map`. Правки исходников и поведение в игре ожидаются.
