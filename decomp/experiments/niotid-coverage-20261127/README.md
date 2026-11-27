# Исходники Niotid от 27 ноября 2026

Партия Niotid от 27 ноября 2026 добавила 16 функций Pascal (32 920 байт) и 62 462 байт данных. Установлено 4 530 481 / 5 768 048 байт (78,544439991%).

| Проверенный исходник | Новые функции | Установленные байты |
| --- | ---: | ---: |
| [game-template-bodies-EngineFamilies-20261127](../game-template-bodies-EngineFamilies-20261127/README.md) | 11 | 2 919 |
| [game-template-bodies-MiniMapRender-20261127](../game-template-bodies-MiniMapRender-20261127/README.md) | 2 | 3 793 |
| [game-template-bodies-SceneProjection-20261127](../game-template-bodies-SceneProjection-20261127/README.md) | 1 | 1 066 |
| [game-template-bodies-TerrainBorders-20261127](../game-template-bodies-TerrainBorders-20261127/README.md) | 1 | 23 451 |
| [game-template-bodies-TerrainScatter-20261127](../game-template-bodies-TerrainScatter-20261127/README.md) | 1 | 1 691 |

| Описание данных | Установленные байты |
| --- | ---: |
| [pascal-operand-relocations-6-20261127](../pascal-operand-relocations-6-20261127/README.md) | 6 284 |
| [installed-ansi-literals-4-20261127](../installed-ansi-literals-4-20261127/README.md) | 10 005 |
| [inherited-method-pointers-20261127](../inherited-method-pointers-20261127/README.md) | 4 520 |
| [linker-alignment-fill-6-20261127](../linker-alignment-fill-6-20261127/README.md) | 10 291 |
| [detached-class-property-schema-20261127](../detached-class-property-schema-20261127/README.md) | 31 362 |

Для общей проверки запустите из настроенного окружения recovery следующий маршрут с локальным аутентифицированным кэшем и действующим окном публикации.

```powershell
python decomp/experiments/niotid-coverage-20261127/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

Маршрут сверяет исторические входы и владение интервалами, воспроизводит новые исходники и данные, затем собирает весь EXE и сравнивает его с эталоном. Ledger и карта покрытия сохраняют общий знаменатель 5 768 048 байт. Сценарии редактирования и проверки в игре указаны в документации отдельных модулей.
