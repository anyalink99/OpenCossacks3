# Девятая публикация FG от 27 ноября 2026

Шаблонные раунды 113–148 (882 процедуры игрового кода и библиотек, 471 164 байта Pascal) и восемь партий данных
27 ноября (52 358 байт) поверх f2ca044c. Установлено **5 059 430 / 5 621 248 байт (90,005457863%)** основного
DRM-free бинарника; метрика всего Steam-файла — 5 059 430 / 5 768 048 (87,714769364%).

| Описание данных | Установленные байты |
| --- | ---: |
| [linker-alignment-fill-7-20261127](../linker-alignment-fill-7-20261127/README.md) | 1 413 |
| [installed-ansi-literals-5-20261127](../installed-ansi-literals-5-20261127/README.md) | 23 959 |
| [pascal-operand-relocations-7-20261127](../pascal-operand-relocations-7-20261127/README.md) | 5 960 |
| [linker-alignment-fill-8-20261127](../linker-alignment-fill-8-20261127/README.md) | 1 734 |
| [inherited-method-pointers-2-20261127](../inherited-method-pointers-2-20261127/README.md) | 5 068 |
| [declared-method-pointers-20261127](../declared-method-pointers-20261127/README.md) | 8 744 |
| [pascal-literal-constants-2-20261127](../pascal-literal-constants-2-20261127/README.md) | 164 |
| [vmt-method-slots-20261127](../vmt-method-slots-20261127/README.md) | 5 316 |

```powershell
python decomp/experiments/run-20261127-publication-9/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

Маршрут сверяет исторические входы и переходы манифеста, повторяет доказательство каждого нового раунда, проверяет
каждый слой данных на его собственном виде манифеста ([check_data.py](check_data.py): опись, затем по слоям от
последнего к первому — проверки слоя и снятие его строк), каталог, собирает весь EXE через канонический кэш и сравнивает
его с эталоном, проверяет ledger и карту покрытия. Правки исходников и поведение в игре ожидаются.
