# Исходники Niotid от 28 ноября 2026

Партия Niotid от 28 ноября 2026 добавила 7 функций Pascal (3 696 байт) и 44 164 байт данных. Установлено 5 285 149 / 5 621 248 байт (94,020918486%).

| Проверенный исходник | Новые функции | Установленные байты |
| --- | ---: | ---: |
| [game-template-bodies-FastCodeDispatch-20261128](../game-template-bodies-FastCodeDispatch-20261128/README.md) | 1 | 2 113 |
| [game-template-bodies-FastCodeSystemResolvers-20261128](../game-template-bodies-FastCodeSystemResolvers-20261128/README.md) | 1 | 88 |
| [game-template-bodies-FreshDonorArithmetic-20261128](../game-template-bodies-FreshDonorArithmetic-20261128/README.md) | 2 | 60 |
| [game-template-bodies-FreshDonorNetSessions-20261128](../game-template-bodies-FreshDonorNetSessions-20261128/README.md) | 2 | 332 |
| [game-template-bodies-LwoSurface-20261128](../game-template-bodies-LwoSurface-20261128/README.md) | 1 | 1 103 |

| Описание данных | Установленные байты |
| --- | ---: |
| [declared-import-names-20261128](../declared-import-names-20261128/README.md) | 1 634 |
| [property-accessor-relocations-20261128](../property-accessor-relocations-20261128/README.md) | 3 182 |
| [detached-class-type-headers-20261128](../detached-class-type-headers-20261128/README.md) | 5 398 |
| [editor-typed-ansistrings-20261128](../editor-typed-ansistrings-20261128/README.md) | 23 998 |
| [linked-resource-descriptors-20261128](../linked-resource-descriptors-20261128/README.md) | 8 358 |
| [editor-typeinfo-signatures-20261128](../editor-typeinfo-signatures-20261128/README.md) | 1 594 |

Для общей проверки запустите из настроенного окружения recovery следующий маршрут с локальным аутентифицированным кэшем и действующим окном публикации.

```powershell
python decomp/experiments/niotid-coverage-20261128/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

Маршрут сверяет исторические входы и владение интервалами, воспроизводит новые исходники и данные, затем собирает весь EXE и сравнивает его с эталоном. Основная метрика считается по всем 5 621 248 байтам официального DRM-free EXE. Карта показывает тот же DRM-free EXE. Для исторической метрики используется весь Steam-файл размером 5 768 048 байт. Сценарии редактирования и проверки в игре указаны в документации отдельных модулей.
