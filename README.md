# cossacks-deep

Восстановление Cossacks 3 в редактируемый и собираемый Pascal-проект.
Цель — понятные модули и проверяемые изменения поведения; конечная сборка
должна работать без фрагментов оригинального EXE. Эти зависимости убираем
по ходу восстановления — [критерий готовности](PROGRESS.md).

Сейчас собирается полный **смешанный EXE**: восстановленные Pascal-функции,
ASM и бинарные остатки. `decomp/recovered/` — основной проект;
`decompiled/` — справочный псевдокод Ghidra.

## Прогресс

На **9 ноября 2026**: **22,35% индексированного кода**, **6 165 доказанных
Pascal-функций**, из них **6 085 в основной сборке**.
Это покрытие фиксированного неполного индекса, а не процент готовности всей игры.

[Точные счётчики и готовность модулей → PROGRESS.md](PROGRESS.md)

## Начать работу

Нужны Windows x64, Python ≥3.10 и Git. Доступ к закрытому репозиторию,
инструменты анализа и игровые assets описаны в [CONTRIBUTING.md](CONTRIBUTING.md).

```powershell
python tools/recovery.py setup
python tools/recovery.py doctor
& .\.local\recovery-venv\Scripts\python.exe decomp/decomp.py mixed build --project recovered
```

Результат: `decomp/recovered/build/cossacks.exe`.
Для новой работы используйте `sync → claim → run → validate → publish`
по [инструкции участника](CONTRIBUTING.md); текущие назначения —
`python tools/recovery.py status`.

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
| Сборка и редактирование восстановленных модулей | [Руководство decomp](decomp/README.md), [камера](decomp/recovered/CAMERA.md) |
| Игровые AI-агенты — отдельное направление | [c3ai](c3ai/README.md) |
| Правила для агентов | [AGENTS.md](AGENTS.md), [recovery skill](.agents/skills/cossacks-recovery/SKILL.md) |

Репозиторий закрытый. Код и бинарные артефакты не предназначены для публичного
распространения; доступ к ним не заменяет лицензии игры и инструментов.
