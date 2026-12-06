# cossacks-deep

Восстановление Cossacks 3 в редактируемый и собираемый Pascal-проект.
Цель — понятные модули и проверяемые изменения поведения; конечная сборка
должна работать без фрагментов оригинального EXE. Эти зависимости убираем
по ходу восстановления — [критерий готовности](PROGRESS.md).

Сейчас собирается полный **смешанный EXE**: восстановленные Pascal-функции,
ASM и бинарные остатки. `decomp/recovered/` — основной проект;
`decompiled/` — справочный псевдокод Ghidra.

## Прогресс

Исходники кода и описания данных покрывают **5 615 655 из 5 621 248 байт (99,900503%)** основного DRM-free EXE. До полного покрытия остаётся **5 593 байта**. [Опись и проверка прибавки за 6 декабря 2026 года](decomp/experiments/owned-field-relocations-19-20261206/inventory-delta.json) · [Выбор эталона](decomp/experiments/drm-free-reference-20261127/README.md).

[Открыть карту покрытия EXE](decomp/experiments/semantic-coverage-map/index.html).

[![Карта покрытия EXE по категориям. Затемнение показывает восстановленные байты.](decomp/experiments/semantic-coverage-map/preview.svg?v=b2891dabdf40)](decomp/experiments/semantic-coverage-map/README.md)

[![Ежедневный прогресс восстановления исходников](docs/recovery-progress-history/progress.svg?v=e1ef84e26e95)](docs/recovery-progress-history/README.md)

### Этапы к цели

| № | Этап | Критерий завершения | Состояние |
| --- | --- | --- | --- |
| 1 | Точный эталон | Смешанная сборка побайтово воспроизводит оригинальный EXE | Готово, проверяется на каждом checkpoint |
| 2 | Полная карта | У каждого байта известны владелец и роль: функция, данные, метаданные, ресурс, выравнивание | Назначение уточняется для 3,09% EXE. Исходники уже покрывают 98,86% байтов этой области |
| 3 | Библиотеки из исходников | Стандартный код (RTL/VCL, SynEdit, Indy, JPEG, zlib) собирается из эталонных или восстановленных исходников | В работе |
| 4 | Игровой код на Pascal | Каждая игровая функция — доказанный побайтово Pascal или BASM-юнит, без машинного NASM-перевода и сохранённых байтов | В работе |
| 5 | Данные из исходников | Строки, таблицы, RTTI, VMT, ресурсы и инициализация порождаются описаниями; `opaque.bin` исчезает | Начато |
| 6 | Редактируемые модули | Понятные типы, API и владение данными; правка исходника даёт рабочий полный EXE | Показано для нескольких модулей |
| 7 | Проверенное поведение | Модули проходят CPU-фикстуры и реальные игровые сценарии, а не только сравнение байтов | Начато |
| 8 | Независимая сборка | Воспроизводимая сборка без фрагментов оригинала и обращений к нему; внешними остаются только ОС, сторонние библиотеки и assets | Цель, не достигнута |

Этапы 3–5 идут параллельно, и процент выше отражает их вместе; этапы 6–8 отслеживаются по модулям в [PROGRESS.md](PROGRESS.md).

Этап ds/TDS и TX64 добавил **55 уникальных тел /4166 байт** в основной сборке.
Результат общего checkpoint сохраняется в локальном guarded receipt.
Source-edit и engine runtime нового этапа pending; ограниченный CPU fixture пройден.
[Механизмы и оставшиеся зависимости](decomp/recovered/pascal-ds-class-program-construction/COMPILER_MAP.md).

Локально добавлена [пара dispatch-методов TBasicAction](decomp/recovered/pascal-action-dispatch/README.md):
2 тела /52 байта; затем [clients/routing/lifetime](decomp/recovered/pascal-action-family/README.md)
добавили ещё15 тел /718 байт. Source-edit/runtime pending.

Это покрытие исходниками, а не процент готовности игры.
[Сохранённая roadmap диагностики](decomp/experiments/script-error-roadmap-20261117/README.md).

Кандидаты для восстановления, включая пропуски старого индекса:
`python tools/recovery.py catalog` — [рабочий индекс](decomp/experiments/native-index-expansion-20261116/README.md).

[Стадии готовности модулей → PROGRESS.md](PROGRESS.md)

## Начать работу

Нужны Windows x64, Python ≥3.10 и Git. Доступ к закрытому репозиторию,
инструменты анализа и игровые assets описаны в [CONTRIBUTING.md](CONTRIBUTING.md).

```powershell
python tools/recovery.py setup
python tools/recovery.py doctor
& .\.local\recovery-venv\Scripts\python.exe tools/build_cossacks.py
```

Команда печатает путь к полному DRM-free EXE. [Таблицы Delphi и проверка сборки](decomp/experiments/stock-tables-20261206/README.md) · [Другие данные из Pascal и поддерживаемые правки](decomp/recovered/SOURCE_DATA.md).
Для новой работы используйте `sync → claim → run → validate → publish`
по [инструкции участника](CONTRIBUTING.md); текущие назначения —
`python tools/recovery.py status`.
Локальные рабочие ветки разрешены. На GitHub — только `main` и
`recovery-coordination`; рабочие ветки не пушим.

## Документация

| Нужно | Документ |
| --- | --- |
| Цель проекта и критерии готовности | [Направление разработки](DEVELOPMENT_DIRECTION.md) |
| Текущий результат и незакрытые задачи | [Прогресс](PROGRESS.md) |
| История этапов и ссылки на доказательства | [Журнал восстановления](docs/RECOVERY_HISTORY.md) |
| Окружение, совместная работа и публикация | [Участникам](CONTRIBUTING.md) |
| Ограничения разведки и выполнение задач | [Рабочий процесс](RECOVERY_WORKFLOW.md) |
| Уровни проверок и ускорение validation | [Проверки](docs/VALIDATION.md) |
| Каталоги, сборка и исследовательские инструменты | [Карта проекта](PROJECT_LAYOUT.md), [справочник](docs/RESEARCH_GUIDE.md) |
| Сборка и редактирование восстановленных модулей | [Руководство decomp](decomp/README.md), [камера](decomp/recovered/CAMERA.md), [XGroup](decomp/recovered/pascal-xgroup-20261116/XGROUP.md) |
| Скриптовые адреса, исходники и диагностика | [Механизм и оставшиеся границы](decomp/recovered/pascal-script-diagnostics/README.md) |
| Игровые AI-агенты — отдельное направление | [c3ai](c3ai/README.md) |
| Правила для агентов | [AGENTS.md](AGENTS.md), [recovery skill](.agents/skills/cossacks-recovery/SKILL.md) |

Репозиторий закрытый. Код и бинарные артефакты не предназначены для публичного
распространения; доступ к ним не заменяет лицензии игры и инструментов.
