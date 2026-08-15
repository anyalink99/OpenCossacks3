# Архитектура C3AI

## Главный принцип

Стратегия не должна жить внутри `cossacks.exe`. Инжектируемый код выполняет
только короткое, проверяемое чтение состояния или одну атомарную игровую
команду. Любой компонент, принимающий решения, работает отдельным процессом и
общается с игрой через версионированный протокол.

```text
LLM / scripted teacher ── MCP ──┐
                                ├─ c3agent action/observation contract
policy model / self-play ───────┘                │
                                                 ▼
                                   external deterministic executor
                                                 │ named pipe
                                                 ▼
                                   injected atomic controller DLL
                                                 │ native game paths
                                                 ▼
                                             Cossacks 3
```

## Слои и ответственность

### 1. Контроллер внутри игры

`c3agent/controller` знает адреса исследованного билда, валидирует состояние,
снимает bounded-снимки и вызывает штатные пути команд. Здесь допустимы только:

- проверка версии, владельца, тумана войны и сетевого режима;
- атомарные move/build/produce/research/trade и наблюдения;
- безопасная настройка скорости одиночной симуляции;
- доставка команды на поток игры и восстановление состояния при disconnect.

Здесь не должно быть build order, выбора улучшений, экономики, таймеров атаки,
reward function или модели.

### 2. `c3agent.exe`

Сервер преобразует MCP JSON в фиксированный бинарный протокол, упаковывает DLL
в один распространяемый EXE и содержит deterministic executor. Executor не
изобретает стратегию: он хранит только явно переданный граф шагов и механически
поддерживает выбранный режим работников.

Это удобный интерфейс для LLM-агента, ручного теста и scripted teacher. Для
массового обучения тот же контракт впоследствии получит более компактный
локальный transport, чтобы JSON и текст не были bottleneck.

### 3. `C3Env`

Будущая среда обучения обязана иметь стабильные пространства:

- observation: ресурсы, население, worker allocation, здания и очереди,
  исследования, видимые враги, карта месторождений, alerts и мирное время;
- actions: семантические команды (построить тип рядом с базой, заполнить шахту,
  выставить производство, атаковать кластер), а не эфемерные native handle;
- action mask: доступность по ресурсам, prerequisites, размещению, fog и миру;
- reward: экономика, простаивание, tech progress, военная ценность, контроль
  карты и итог победы с защитой от reward hacking;
- episode boundary/reset: воспроизводимое начало, seed/сценарий, terminal state.

### 4. Policy и обучение

Реалистичная последовательность для локального железа:

1. scripted teacher исполняет playbook через deterministic executor;
2. recorder сохраняет `(observation, mask, action, outcome)`;
3. behavior cloning учит первое рабочее macro-policy;
4. PPO/аналог доучивает policy на ускоренных эпизодах;
5. self-play league смешивает текущую, прошлые и scripted policies;
6. фиксированный evaluation-набор карт/наций/seeds не участвует в обучении.

Модель должна выбирать редкие macro-actions, а не управлять каждым юнитом на
каждом кадре. Детальное распределение строителей и исполнение очереди остаётся
детерминированным — это значительно уменьшает action space и стоимость данных.

## Скорость симуляции

Протокол v9 вводит явный `set_simulation_control` с диапазоном 0.1–20x и
`simulation_status`. Ускорение:

- разрешено только в живом одиночном матче;
- не скрывает реальную производительность: возвращается achieved multiplier;
- может продолжать cadencer без фокуса окна;
- автоматически снимается при завершении матча, disconnect или остановке
  сервера, восстанавливая исходный engine factor.

Текущий режим всё ещё рендерит игру и ограничен одним экземпляром. Поэтому
benchmark — gate перед следующими инвестициями. Если 10–20x даёт слабый прирост,
сначала нужны render suppression/headless reset, а не более сложный алгоритм.

## Инварианты безопасности

- Никакого управления сетевым матчем.
- Никакой информации за туманом войны.
- Никакого произвольного DWS из внешнего клиента.
- Все входы bounded; SID, handle, ownership и native availability проверяются.
- Стратегические автоматизмы всегда явны и отключаемы.
- Каждое изменение протокола повышает версию и покрывается smoke-тестом.
- Неудача или disconnect должны оставлять игру управляемой человеком.

## Roadmap

### M0 — измеримый simulator control (текущий)

- top-level `c3ai` и документация;
- протокол v9, скорость/background progress/telemetry;
- benchmark 1/2/5/10/20x и JSON-отчёт.

### M1 — dataset contract

- нормализованное компактное observation schema;
- стабильный semantic action schema и action masks;
- trajectory recorder с protocol/build/map/seed metadata;
- scripted opening из playbook как первая демонстрация.

### M2 — воспроизводимая среда

- controlled reset без ручного UI между эпизодами;
- отключаемый render/audio путь для throughput;
- terminal detection и автоматический episode report;
- параллельные экземпляры только после изоляции профиля, pipe и temp state.

### M3 — обучаемый baseline

- behavior cloning baseline;
- фиксированные sanity scenarios и regression eval;
- recurrent/attention macro-policy с action masking;
- локальный inference без Python в критическом игровом цикле.

### M4 — self-play

- PPO league, snapshots противников и sampling по рейтингу;
- curriculum от экономики к полной партии;
- Elo/TrueSkill-подобная оценка плюс отдельные economy/combat метрики;
- экспорт сильной policy как ещё одного клиента C3Env.
