# Проверки восстановления

[Главная](../README.md) · [Прогресс](../PROGRESS.md) · [Workflow](../RECOVERY_WORKFLOW.md)

Различаем четыре результата: доказательство полного тела Pascal, точную
пересборку всего EXE, проверку выбранных функций на собственных данных и
естественное поведение в запущенной игре. Один результат не заменяет другие.

Для участия и публикации следуйте [CONTRIBUTING.md](../CONTRIBUTING.md).
Ограничения разведки, фазовый журнал и изолированный запуск проверок описаны в
[RECOVERY_WORKFLOW.md](../RECOVERY_WORKFLOW.md).

## Обычный быстрый режим точного восстановления — 15 ноября 2026

По текущему поручению используется [fast119](../decomp/experiments/validation-fast-119/README.md).
Он отделяет рост побайтно точных исходников от изменения поведения игры.
Основной маршрут и команды — в CONTRIBUTING; разделы ниже описывают сохранённые
исторические маршруты, а не требование повторять всю историю на каждой пачке.

| Когда | Необходимый объём |
| --- | --- |
| Разведка кандидата | Один исходный probe, при новых диагностических фактах одна корректировка; неудачу отложить |
| Приёмка новой связной пачки | Свежие Pascal/MAP, полный CFG, ABI/relocation/replay, source-only audit и независимые native intervals; неизменные прежние checkers |
| Общая отправка в main | Сохранность принятых входов и assignments, новые proof obligations, один cached полный EXE, точное сравнение всего образа и ledger |
| Только документация | Проверка изменения документов и согласованности; не запускать историческую полную сертификацию |
| Изменение поведения, данных, ABI или владения | Соответствующие контракты и конкретные edit/runtime проверки; более широкий набор при изменении общего checker/toolchain |

Отсутствие повторного запуска старой проверки допустимо при сохранённых
предпосылках и явно указанном повторном использовании принятого результата.
Отсутствие доказательства новой функции — недопустимо. Структурное сходство,
ASM, заглушка, identity или просто старый отчёт не заменяют source proof.
Изменение хеша/ABI/компилятора, конфликт интервалов или несовпадение EXE
останавливает приёмку соответствующего объёма; кэш не принимается по mtime.

Fast119 не выдаёт принятые исторические proofs за новое исполнение старых suites.
Обычные логи прежних агентских запусков не импортируются как execution cache.
Текущий режим проверяет новые обязательства относительно зафиксированного
remote main, а не все обязательства после постоянно устаревающей исторической
точки. После успешного checkpoint его неизменные принятые входы становятся базой
следующей пачки. Если upstream изменился — интегрировать, пересчитать затронутый
объём и обновить checkpoint; не обнулять все старые результаты автоматически.

Измеренные источники лишней работы на этой точке: manifest около 82,6 MB,
196 Pascal layers до последних двух пакетов, повторные parse/copy/compiler
запуски на отдельные маленькие слои. Это диагностика затрат, не измеренный
коэффициент ускорения нового маршрута. Новые семейства следует объединять в
общий carrier и proof, передавать один неизменный разобранный snapshot внутри
прохода и избегать двойной компиляции freeze/default. Существующие frozen слои
сохраняются; отдельный portable compiler/proof cache пока не объявлен готовым.

Для новых proof-producing скриптов сначала стабилизируйте сериализацию отчёта
и переводы строк metadata, затем закрепляйте хеши. Проверяйте совпадение рабочих
байтов и Git blobs до финального прогона; для текстовых IDR excerpts задавайте
явный LF, оригинальные upstream sources сохраняйте byte-for-byte. JSON evidence
одного dependency-файла читайте один раз за проход, а не заново для каждого
символа. Такие изменения относятся к новым скриптам; старые frozen verifiers
ради этого не переписываются.

## Повторное использование прежних проверок

Исторический путь — [baseline95](../decomp/experiments/validation-baseline-95/README.md),
CLI `decomp/experiments/validation-baseline-95/runner.py`. Он сохраняет
[validation-policy-80](../decomp/experiments/validation-policy-80/README.md),
guard и checkpoint87. Он допускает изменение конкретных документов,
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

The historical checkpoint CLI uses [checkpoint87](../decomp/experiments/validation-checkpoint-87/README.md).
The former source78 cutoff caused all 13 later verifiers to repeat on each task;
these were accumulated obligations, not dependencies of each new function.
An explicit one-time original source86 execution certifies all of them together
with its authenticated parent, whole EXE and ledger. Later tasks preserve every
old input, layer, interval and assignment and reuse this authenticated evidence.
Current whole EXE, ledger, checkpoint verifier and all later obligations remain
fresh. Corrupt or missing certificates fail closed. No historical analyzer or
frozen proof is changed. Old behavior evidence is reported as reuse, not as
fresh behavior coverage of newly added code. Do not routinely pass --certify.

## Текущая baseline-сборка через кэш (95)

Прежний CLI вызывал legacy-сборщик, который снова обходил/компилировал Pascal-слои.
Кэширование исторического checkpoint этого вызова не ускоряло. Новый маршрут
заменяет только одну точную команду текущего baseline: тот же полный EXE собирается
существующим authenticated cache54 backend в его защищённом canonical workspace.
Входы текущего snapshot и копии сверяются до/после, а полный выход — по размеру и
SHA256. Результат записывается в build-каталог текущей проверки. Nonce отличает
подтверждение текущего вызова от старого файла результата.

Все ledger/history/fresh-verifier команды прежние. Список обязательств не
сокращается; обновления исторической контрольной точки нет. Неподдержанные входы
сохраняют свежую fallback-компиляцию. Кэш не принимается по mtime или по обычному
JSON-логу. Старые frontend, checkers и frozen inputs остаются неизменны.

Реальный эксперимент повторной сборки и аннулирования одного carrier вынесен в
`benchmark.py --cache CACHE`; он не запускается снова из каждого verifier.
Постоянная свежая проверка нового маршрута состоит из быстрых регрессий и
проверки сохранности прежнего исходного объёма. Текущий полный EXE и verifiers
изменённых/новых модулей по-прежнему обязательны.
