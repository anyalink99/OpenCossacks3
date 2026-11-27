# Восьмая публикация FG от 27 ноября 2026

Переход на основной бинарник — официальный DRM-free релиз `decomp/game-g/cossacks.exe` (Steam-образ без обёртки
SteamStub `.bind`) — и документация секции `.bind`. Кода и данных проекта не добавлено: числитель тот же,
4 535 908 байт; основная метрика 4 535 908 / 5 621 248 = 80,692187927%, историческая 4 535 908 / 5 768 048.

Проверенные входы: `tools/recovery_setup.py` (`setup` выводит DRM-free образ из закреплённого эталона, `doctor`
проверяет `primary_exe`) и `decomp/project.toml` (таблица `[primary]`). Проверка данных
[drm-free-reference-20261127/verify.py](../drm-free-reference-20261127/verify.py) доказывает, что полная сборка
воспроизводит DRM-free образ.

```powershell
python decomp/experiments/run-20261127-publication-8/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```
