# Проверки восстановления

[Главная](../README.md) · [Прогресс](../PROGRESS.md) · [Workflow](../RECOVERY_WORKFLOW.md)

Различаем четыре результата: доказательство полного тела Pascal, точную
пересборку всего EXE, проверку выбранных функций на собственных данных и
естественное поведение в запущенной игре. Один результат не заменяет другие.

Для участия и публикации следуйте [CONTRIBUTING.md](../CONTRIBUTING.md).
Ограничения разведки, фазовый журнал и изолированный запуск проверок описаны в
[RECOVERY_WORKFLOW.md](../RECOVERY_WORKFLOW.md).

## Повторное использование прежних проверок

Текущий путь публикации — [validation-policy-80](../decomp/experiments/validation-policy-80/README.md),
CLI `tools/recovery_validate.py`. Он допускает изменение конкретных документов,
сохраняет код/proofs относительно source78 в полном режиме и актуального
принятого `origin/main` в режиме обслуживания (SHA фиксируется на время проверки). В режиме
`--maintenance` установленный проект, прежние исходники и учёт принятых функций
должны быть неизменны. Старые результаты сохраняются как ранее принятые:
**старые поведенческие тесты не переисполняются**, сертификат исполнения не создаётся.
Текущие полный EXE, ledger и все новые verifiers обязательны и выполняются заново.
Изменение установленного кода/слоёв или рост покрытия этим режимом не принимается.

Полный режим без `--maintenance` исполняет старые обязательства в неизменённом
снимке source78 либо использует аутентифицированный сертификат такого исполнения.
Первый полный прогон запускается явно с `--certify`; частичный или неуспешный
результат сертификатом не становится. Это дорогой аудит, а не обязательный
повтор всей истории для правки документации. Все прежние runners сохранены.

Предыдущая контрольная точка — source76; её opt-in runner,
сертификация, команды и границы сохранения описаны в
[validation-cutoff-77](../decomp/experiments/validation-cutoff-77/README.md).
Новые и изменённые обязательства после контрольной точки проверяются заново.
В этом историческом runner повторное использование прежней проверки требует аутентифицированного
сертификата и неизменности защищённых входов; это не свежий прогон старых тестов.

В измерении на одном HEAD этап выполнения сертификации занял **2 976,714 с**,
повторное использование — **349,682 с**, ускорение **8,513 раза**.
Оба запуска использовали прогретый кеш компилятора/артефактов и точную проверку
полного baseline EXE. Время внешнего setup, guarded check и создания worktree
не включено. Эти числа не измеряют скорость восстановления нового кода или
производительность с пустым кешем.

Исторические runners и frozen proofs сохраняются. Не меняйте их ради ускорения
новой задачи; локальные сертификаты, окружение и кеши остаются вне Git.


## Historical runtime cache (85)

The history85 producer keys the actual immutable checkout runtime rather than
current-only frontend modules. Complete legacy certificates are promoted only
through the original authenticated Store; plain logs are never imported.
Missing certificates require explicit certification, not automatic cold replay.
See [history85](../decomp/experiments/validation-history-85/README.md).

## Source86 checkpoint (87)

The default CLI now uses [checkpoint87](../decomp/experiments/validation-checkpoint-87/README.md).
The former source78 cutoff caused all 13 later verifiers to repeat on each task;
these were accumulated obligations, not dependencies of each new function.
An explicit one-time original source86 execution certifies all of them together
with its authenticated parent, whole EXE and ledger. Later tasks preserve every
old input, layer, interval and assignment and reuse this authenticated evidence.
Current whole EXE, ledger, checkpoint verifier and all later obligations remain
fresh. Corrupt or missing certificates fail closed. No historical analyzer or
frozen proof is changed. Old behavior evidence is reported as reuse, not as
fresh behavior coverage of newly added code. Do not routinely pass --certify.
