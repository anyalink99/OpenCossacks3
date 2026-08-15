# C3AI training

Здесь развивается среда сбора данных, обучения и воспроизводимой оценки. Пока
реализован M0: измерение того, насколько быстро реальная игра исполняет игровое
время при разных requested multiplier.

## Benchmark живой симуляции

1. Соберите `c3ai/c3agent`.
2. Запустите Cossacks 3. Войдите в одиночный матч вручную либо вызовите
   `start_skirmish` через MCP и дождитесь созданных стартовых юнитов.
3. Выполните из корня `cossacks-deep`:

```bat
python c3ai\training\c3env_benchmark.py
```

По умолчанию проверяются 1, 2, 5, 10 и 20x, по 30 игровых секунд на фазу.
Полезные параметры:

```text
--factors 1,5,10,20
--phase-game-seconds 60
--poll-seconds 0.25
--wait-seconds 300
--no-background
--output D:\benchmarks\c3ai.json
```

Отчёт содержит requested/observed multiplier, эффективность, длительность,
CPU-core equivalents и working set для `cossacks.exe` и `c3agent.exe`.
Локальные отчёты по умолчанию пишутся в `artifacts/` и не коммитятся.

Benchmark не выдаёт игровых команд и не меняет решения AI. В `finally` он
отключает simulation control; контроллер также восстанавливает исходную
скорость при disconnect. Тем не менее тестировать следует на отдельном матче.

Главное меню Cossacks 3 держит фоновый project mode, поэтому одного признака
`project_mode=2` недостаточно. Benchmark считает карту готовой только при
`game_mode=1` и ненулевом числе собственных юнитов.

Это ещё не Gymnasium environment. Следующий этап — определить версионированные
observation/action schemas и recorder до выбора PPO-библиотеки: плохой контракт
данных дороже смены алгоритма.

Будущий dataset обязан представлять ключевую decision chain: `goal`, `blocker`,
допустимые способы устранения, выбранный fastest-profitable способ, действие и
наблюдаемое условие успешной проверки. Без этих полей behavior cloning будет
копировать отдельные команды вместо планирования достижения целей.
