# C3AI changelog

## 0.9.0 — 2026-08-15

- AI-подсистема вынесена из `native_mods/agent` в верхнеуровневый `c3ai/`;
- добавлены единая карта проекта, architecture, protocol и training docs;
- protocol v9 добавляет явный single-player simulation control 0.1–20x,
  background progress и фактически достигнутую скорость;
- исходная скорость и cadencer восстанавливаются при disable, конце матча,
  network guard, disconnect и shutdown;
- добавлен воспроизводимый `c3env_benchmark.py` с JSON-результатами и метриками
  wall/game time, CPU и working set;
- общий `native_mods/build_all.bat` собирает исходники из `c3ai/c3agent` и
  продолжает выпускать один `native_mods/dist/c3agent.exe`.

## 0.8.0 — 2026-08-12

- strategy-free deterministic executor перенесён из DLL во внешний EXE;
- добавлены exact dependency plans (`build`, `research`, `produce`, `set_rally`),
  ссылки на созданные здания и параллельные корневые шаги;
- режим работников разделён на явные `economic` и `free`;
- добавлены уведомления, мирная граница, шахты, очереди и безопасная работа с
  большими группами;
- фактические проверки партий зафиксированы в `c3agent/playtests/`.

Более ранняя история восстанавливается по git и отчётам партий. С этого файла
начинается отдельное версионирование C3AI как продукта, а не плагина патчера.
