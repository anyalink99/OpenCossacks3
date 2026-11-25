# Исходники Niotid от 25 ноября 2026

Партия Niotid от 25 ноября 2026 добавила 222 функций Pascal (47 854 байт) и 32 247 байт данных. Установлено 3 397 625 / 5 768 048 байт (58,904242822%).

| Проверенный исходник | Новые функции | Установленные байты |
| --- | ---: | ---: |
| [game-template-bodies-DebugGeometry-20261125](../game-template-bodies-DebugGeometry-20261125/README.md) | 3 | 1 453 |
| [game-template-bodies-Digests-20261125](../game-template-bodies-Digests-20261125/README.md) | 8 | 5 165 |
| [game-template-bodies-FlagLookup-20261125](../game-template-bodies-FlagLookup-20261125/README.md) | 9 | 3 068 |
| [game-template-bodies-MnemonicRegistry-20261125](../game-template-bodies-MnemonicRegistry-20261125/README.md) | 1 | 4 553 |
| [game-template-bodies-OSWEffects-20261125](../game-template-bodies-OSWEffects-20261125/README.md) | 12 | 1 500 |
| [game-template-bodies-OpenALDispatch-20261125](../game-template-bodies-OpenALDispatch-20261125/README.md) | 2 | 1 563 |
| [game-template-bodies-PropertyStreams-20261125](../game-template-bodies-PropertyStreams-20261125/README.md) | 12 | 3 182 |
| [game-template-bodies-ScalarProperties-20261125](../game-template-bodies-ScalarProperties-20261125/README.md) | 20 | 3 721 |
| [game-template-bodies-SkyBand-20261125](../game-template-bodies-SkyBand-20261125/README.md) | 4 | 1 626 |
| [game-template-bodies-SkyColor-20261125](../game-template-bodies-SkyColor-20261125/README.md) | 8 | 3 309 |
| [game-template-bodies-SteamEventRecords-20261124](../game-template-bodies-SteamEventRecords-20261124/README.md) | 18 | 4 267 |
| [game-template-bodies-SteamScript-20261125](../game-template-bodies-SteamScript-20261125/README.md) | 101 | 6 235 |
| [game-template-bodies-TerrainBorders-20261125](../game-template-bodies-TerrainBorders-20261125/README.md) | 19 | 5 837 |
| [game-template-bodies-VorbisDispatch-20261124](../game-template-bodies-VorbisDispatch-20261124/README.md) | 5 | 2 375 |

| Описание данных | Установленные байты |
| --- | ---: |
| [compiler-layout-residual-20261125](../compiler-layout-residual-20261125/README.md) | 8 615 |
| [published-property-bindings-20261125](../published-property-bindings-20261125/README.md) | 648 |
| [tx64-registry-storage-20261125](../tx64-registry-storage-20261125/README.md) | 22 984 |

Для общей проверки запустите из настроенного окружения recovery следующий маршрут с локальным аутентифицированным кэшем и действующим окном публикации.

```powershell
python decomp/experiments/niotid-coverage-20261125/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

Маршрут сверяет исторические входы и владение интервалами, воспроизводит новые исходники и данные, затем собирает весь EXE и сравнивает его с эталоном. Ledger и карта покрытия сохраняют общий знаменатель 5 768 048 байт. Сценарии редактирования и проверки в игре указаны в документации отдельных модулей.
