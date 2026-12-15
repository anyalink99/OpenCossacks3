> [!NOTE]
> **Исторический архив Акта 1**
>
> **Акт 1 завершён (`100,000%` DRM-free `cossacks.exe`, `5 621 248 / 5 621 248` байт).** Описанные ниже приоритеты массового восстановления, протокол `recovery-coordination`, резервирования `claims.json` и окна публикации **отправлены в архив** и сохранены только как историческая запись.
>
> Актуальные материалы по **Акту 2** (самостоятельная сборка `src/`, порт `x86_64-win64`, улучшения движка) и быстрой верификации Акта 1:
> - [`README.md`](README.md) — обзор проекта и быстрый старт
> - [`PROGRESS.md`](PROGRESS.md) — текущие этапы и метрики Акта 2
> - [`docs/BUILDING.md`](docs/BUILDING.md) — сборка Win32 (`DCC32.EXE`) / Win64 (`FPC 3.2.2 + LCL`) и тесты
> - [`docs/ACT1_ARCHIVE.md`](docs/ACT1_ARCHIVE.md) — замороженный архив доказательств Акта 1 и `< 1 с` верификаторы
> - [`AGENTS.md`](AGENTS.md) — актуальные правила работы в репозитории

# Направление разработки

Актуальные счётчики и стадии модулей — в [PROGRESS.md](PROGRESS.md), записи
этапов — в [журнале восстановления](docs/RECOVERY_HISTORY.md).
README остаётся краткой входной страницей и не дублирует журнал.

## Текущий приоритет: полнота инвентаризации — 16 ноября 2026

Новое поручение после аудита: расширить рабочий индекс и подключить его к отбору,
чтобы полезный код не отбрасывался из-за отсутствия в старом снимке.
Продолжение поручения — довести семантический индекс до полноты: исследовать
неизвестные области и закрывать границы, не объявляя набор адресных меток полным
списком функций. [Текущие свидетельства и оставшиеся пробелы](decomp/experiments/native-index-completion-20261116/README.md)
подключены к каталогу; статус полноты остаётся открытым.
`python tools/recovery.py catalog` использует версионированный
`decomp/reference/native_index_v2.json`: доказанные владельцы и кандидаты доступны
в одном поиске, но имеют разные статусы и разные поля границ. Исторический индекс
остается неизменным входом старых proofs. Расширение каталога не восстанавливает
исходники само по себе и не увеличивает 18,6714% всего EXE.

По новому поручению пользователя массовый прогон к 50% свёрнут после общей
партии Terra: 155 тел /15 977 индексированных байт и 82 байта вне индекса.

[Аудит](decomp/experiments/native-index-audit-20261116/README.md) учитывает все
5 768 048 байт EXE. Основная метрика заменена: **18,6714% всего файла** порождаются
установленными принятыми исходниками кода/данных. Старый процент больше не
является текущей метрикой; старый индекс сохранён только как технический вход
доказательств и исторических записей.

Внеиндексные функции не отбрасываются ради процента. В реестре уже есть 18 240
таких доказанных байт; аудит выявил ещё 4 943 адреса-кандидата и подготовил
отдельное предложение расширения. Имена IDR и прямые вызовы сами по себе не
доказывают границы функции. Новые entry/extent требуют самостоятельного
установления владения, CFG и пересечений, включая условные возвраты вызовов.

Следующий объём: разрешить пропуски и неоднозначности индекса, проверить путь
установки 80 уже доказанных экспериментальных тел, затем выбирать связанные
семейства кода вместе с данными, метаданными и инициализацией. Полный учёт байтов
не означает, что назначение всех областей известно. Неизменные исторические
proofs и checkers не переисполняются без причины.

## Параллельный точный Pascal до 50% — 15 ноября 2026

**16 ноября:** текущий прогон свёрнут на контрольной точке 34,102603113%.
Готовые пачки интегрированы; дальнейшая работа требует нового поручения.
Незавершённые черновики сохранены отдельно и не засчитаны.

Исходное поручение пользователя — двигаться от 28,779804742% к 50% с несколькими
агентами и минимальными затратами на повторные тесты и валидацию. От исходных
862 605 до порога 1 498 629 indexed bytes нужно восстановить ещё 636 024 байта.
Это цель нового прогона, а не обещание срока или уже доказанный результат.

- Параллельные исполнители работают в отдельных клонах, actor `Niotid`, со
  shared claims и непересекающимися диапазонами. Интеграция выполняется отдельно.
- Обязательны точные доказательства новых тел: настоящий Pascal, pinned compiler,
  MAP, полный CFG, ABI и адресное связывание. Старые checkers не изменяются.
- Дорогой исторический validation и повторные полные pilot/build/edit циклы для
  каждого небольшого объёма по текущему поручению не запускаются. Проверяются
  изменённые тела; полная сборка объединяется на завершённую общую пачку.
- Дополнительные тесты добавляются только для конкретной неясности. Непроверенные
  runtime/ownership/edit сценарии указываются прямо и не выдаются за пройденные.
- Счётчики растут только по уникальным доказанным Pascal- и BASM-интервалам
  (BASM — с 28 ноября 2026, отдельной строкой). Черновики, машинный NASM-перевод,
  DCU, заглушки, перенос исходных байтов и повторный зачёт исключены.

## Закреплённый быстрый порядок — 15 ноября 2026

Пользователь отдельно подтвердил закрепление быстрого подхода в AGENTS и skill.
Для точного роста исходников не требуется полный исторический прогон после
каждого шага. Новые тела сохраняют все строгие proofs, принятые старые входы
защищаются, общий EXE сравнивается один раз на публикацию. Проверки намеренных
изменений поведения остаются отдельной стадией и запускаются по её задаче.

Сначала сокращаем число проходов: связанные семейства вместо singleton layers,
один фактический proof вместо одинаковых freeze/default компиляций, только новые
обязательства относительно текущего принятого main и существующий canonical
cache для полного EXE. Инструментальный прогресс не даёт source credit. Старые
checkers и замороженные результаты не переписываются ради скорости.
Точный маршрут — в CONTRIBUTING и docs/VALIDATION; исторические планы ниже
сохранены как контекст и не возвращают отменённые per-step pilot требования.

## Быстрый точный Pascal — 13 ноября 2026

По текущему поручению выбираем быстро восстанавливаемые связанные функции,
сохраняя точное совпадение с оригиналом. Функционально похожий Pascal с другим
машинным кодом не принимается в доказанное покрытие.

- Переиспользовать существующие типы, library sources, compiler carriers и
  строгие checkers. Сначала исключать remote accepted и занятые интервалы.
- На новом кандидате делать исходный пробный перенос и не более одной
  адресной корректировки по диагностике. Не совпал — сохранить черновик и
  причину локально, освободить claim и перейти дальше. Повторять только при
  новом исходнике/доказательстве/изменении существенных входов.
- Не разрабатывать новые анализаторы, не перебирать регистры и CSE часами,
  не ремонтировать постороннее окружение в проходе восстановления. Если
  зависимость мешает, выбрать другое продуктивное семейство.
- После малого успешного pilot собирать совместимые тела в общую пачку.
  Проверять новые тела существующим полным Pascal/MAP/CFG proof и сохранять
  обязательные отрицательные/ABI проверки; полный EXE и поддерживаемую правку
  проверять на завершённую пачку, не на каждый добавленный getter.
- Старые доказательства переиспользовать через существующий проверяемый кэш.
  Не запускать холодный `--certify`, игру, rendering или широкую регрессию
  автоматически. Отсутствие сертификата явно отделять от готовности нового
  локального исходника; публикацию не выдавать за завершённую без её validation.
- Коротко фиксировать API, native-границы и проверенный уровень поведения.
  Текущий проход не расширять на устранение всех данных/VMT/lifetime-зависимостей.

Этот приоритет ускоряет выбор кандидатов и исключает повторы; он не ослабляет
критерий приёмки и не меняет конечную цель ниже. Успешный малый pilot сам по себе
не доказывает высокую скорость больших пачек.

## Цель проекта

Наша цель — поддерживаемый, редактируемый и собираемый проект Cossacks 3,
сохраняющий исходное поведение игры и позволяющий проверяемо менять его из
Pascal. Побайтное восстановление — средство проверки, а не замена удобным
модулям и работающей игре. Выгрузка псевдокода сама по себе не приближает модуль
к готовности для разработчика.

Конечный критерий — **сборка и работа без фрагментов оригинального EXE**.
Поддерживаемые исходники и описания должны порождать собственный код, данные,
таблицы, метаданные и инициализацию; оставшиеся реализации не извлекаются из
оригинального образа и не вызываются по его фиксированным адресам.
Внешние библиотеки и игровые assets явно описываются отдельно. Оригинальный
EXE допустим как отдельный эталон сравнения, а не как часть готовой сборки.
Точный критерий приёмки и текущие ограничения — в [PROGRESS.md](PROGRESS.md).

Зависимости от исходного образа желательно устранять в каждом связанном объёме
восстановления, сохраняя строгие доказательства и проверяя изменения поведения.
В руководстве модуля фиксируем устранённые зависимости, оставшиеся границы,
причины отсрочки и следующий шаг. Работа остаётся в рамках текущего поручения;
100% покрытия индекса не является ни условием начала этой работы, ни
автоматическим доказательством её завершения.

## Два независимых показателя

1. **Покрытие исходниками.** Уникальные доказанные Pascal-байты внутри
   закреплённого индекса: 2 997 258 байт / 22 368 входов. Учитываем каждый
   VA и принадлежащий ему диапазон один раз. ASM, opaque, библиотечные DCU,
   идентичности runtime, заглушки, повторные доказательства и байты вне индекса
   не дают прироста. Перенос уже восстановленного тела в основную сборку
   меняет место использования, но не общий числитель.

   Это зафиксированный **неполный индекс**, а не доказательство обнаружения
   всего кода EXE. Полный обход его входов и точная пересборка образа не доказывают
   полноту обнаружения функций. Известен пропуск `007A6430`; историческая причина
   пропуска не установлена. Отдельная будущая задача — аудит индекса по VMT, IDR,
   прямым вызовам и CFG, с версионированием знаменателя и пересчётом истории.
   Текущий порог 1,5% сохраняет исходный индекс для сопоставимости.
2. **Готовность модулей.** Фиксируем достигнутые стадии и конкретные
   доказательства. Общий «процент удобства» не вычисляем.

| Стадия | Критерий |
| --- | --- |
| Идентифицирован | Известны обязанности, входы, поля и связи; предположения помечены |
| Восстановлен | Поддерживаемый Pascal компилируется; полные тела доказаны без маскировки различий |
| Интегрирован | Основной `recovered/project.json` использует исходник; заглушки не попадают в EXE |
| Редактируем | Описан интерфейс и ABI; команда пересобирает полезные изменения, включая изменение размера тела |
| Проверен в движке | Изменение исходника → полная сборка EXE → воспроизводимое подтверждение поведения |

Стадия относится к обозначенному объёму модуля, а не автоматически ко всей
подсистеме. Проверка состояния при явном вызове обновления не доказывает
естественную кадровую анимацию или корректность рендеринга.

Рабочая единица — связанный, пригодный для изменения объём подсистемы.
Для него нужны понятные API/типы и владение данными, исходник в основной сборке,
поддерживаемые сценарии правки и полный цикл «правка → EXE → проверка поведения».
Оставшиеся native-границы и непроверенные сценарии перечисляются явно.
Следующий объём выбираем по тому, что позволяет разработчику сделать полезное
изменение, а не по удобству увеличения числителя. Принятые улучшения регулярно
интегрируются в main; эксперимент — место доказательства, не конечный продукт.

## Повторы, сохранения и карты

Поручение 27 октября переключило следующий объём на повторы, сохранения и карты.
Первая пачка из 66 кандидатов добавила 60 полных тел / 4 543 indexed bytes и
172 отдельно доказанных байта обработчиков. Итог с ранее завершённой data-пачкой
GLScene — 66 279 / 2 997 258 = 2,211321148%, 1 262 уникальных тел.
Пакетный API и часть файлового слоя интегрированы; остальные 6 кандидатов,
сериализаторы состояния карты и полный формат сохраняют native-границы.
Для пяти Save-входов добавлен строгий версионированный SEH-профиль; прежние
checkers и frozen отчёты сохранены. 27 436 CPU/callback checks не означают
прохождения реального сохранения/загрузки матча.
[Контракт модуля и дальнейшие границы](decomp/recovered/pascal-save-replay/README.md).

Продолжение этого поручения восстановило ещё 11 полных тел / 4 557 indexed bytes
и 130 внеиндексных байт. Пять прежних корней и шесть прямых зависимостей включены
в основной manifest; оба map writers и string/section IO доступны как исходники.
Всего 70 836 / 2 997 258 = 2,363360111%, 1 273 уникальных Pascal-тела.
Полный EXE совпадает побайтно. Owned-правка record-kind 2→1 меняет один байт
полного EXE и подтверждается golden checks. 48 258 проверок памяти/callbacks/
offscreen VCL previews не являются natural engine или game-save проверкой.
Из первоначальных 66 кандидатов приняты 65. Единственный оставшийся корень
`00714940` содержит 5 317 native-байт и четыре finally, а не только 3 984 байта,
перечисленные неполным индексом. Его native CFG ограничен, но Pascal и владение
графом объектов/scene/cache/GUI ещё не доказаны; эти 5 317 байт не засчитаны.
[Текущий API, формат, владение и native-границы](decomp/recovered/pascal-map-io/README.md).

## Камера: восстановленный объём и дальнейшая редактируемость

Отдельное поручение 25 октября разрешило приоритет нового покрытия с лимитом
остатка weekly ≥85%. Три GPT‑6.1 Sol добавили 70 тел / 4 135 байт в общую
сборку: итог того этапа 49 117 / 2 997 258 = 1,638731134%. Это завершённый
ограниченный прогон, а не изменение конечной цели. Геометрия, контейнеры,
UTF‑16 и объекты сцены получили доказанные исходники и Delphi-фикстуры;
полнота подсистем и поведение правок в движке не заявляются.
[Результаты этапа покрытия](decomp/experiments/coverage-push-20261025/README.md).
Следующее отдельное поручение на проверку исторических GLScene и интеграцию
математических кандидатов добавило три тела / 1 706 байт: итог того шага
50 823 / 2 997 258 = 1,695649824%. Baseline доказывается без запуска игры;
CPU-фикстуры и явные native-границы описаны в
[отчёте математического этапа](decomp/experiments/math-transform-recovery-20261025/README.md).
Продолжение GLScene-пакета добавило ещё 40 полных Pascal-тел / 2 923 байта;
итог того шага — 53 746 / 2 997 258 = 1,793172293%. Установлен только явный
список доказанных функций из source-pinned исторических math carriers;
остальные upstream routines и inline ASM не дают source credit.
[Отчёт и границы пакета](decomp/experiments/glscene-math-batch-20261025/README.md).
Следующий согласованный этап проверил 127 GLScene-кандидатов: принято 93 тела /
3 939 новых байт, итог 57 685 / 2 997 258 = 1,924592411%.
Объём интегрирован с явными API/borrowed/native-границами; CPU fixtures дают
44 820 checks. 34 кандидата не засчитаны, рендер/engine lifetime не проверялись.
[Доказательства и аудит](decomp/experiments/glscene-scene-batch-20261025/README.md).
Lifecycle-продолжение приняло все 22 следующих метода: 2 083 indexed bytes и
43 independently owned finally-tail bytes. Итог 59 768 / 2 997 258 = 1,994089264%.
Общие checkers и знаменатель сохранены; 6 728 CPU checks и 64 constructor
unwinds отделены от engine/rendering.
[Доказательства lifecycle](decomp/experiments/glscene-lifecycle-20261025/README.md).
Первая ограниченная data-пачка 27 октября: проверено 50 адресов, принято
38 полных тел / 1 968 indexed bytes. Итог 61 736 / 2 997 258 = 2,059749278%.
Новая VMT-адаптация PersistentClasses изолирована от прежних frozen carriers;
Matrix/Pointer views сохраняют native lifetime. Полные proofs, owned CPU fixtures
и путь source edit → full EXE → fixture behavior воспроизводятся без запуска игры.
12 отказов остаются явными; следующая пачка требует подтверждения пользователя.
[Контракт data-модуля](decomp/recovered/pascal-glscene-data-01/README.md).
Исторические этапы камеры ниже сохраняют свои исходные числители и пороги.

На начало этапа 16 октября 2026: пресеты и движение имеют 39 доказанных тел
в экспериментах; общий Pascal — 916 уникальных тел / 30 000 байт (1,000914836%).
Это исходная точка этапа; актуальный результат ниже и в README.

Результат этапа восстановления: 59 доказанных тел включены в общую сборку, выросший алгоритм
движения проверен в движке. Покрытие 44 982 байта / 1,500771705% достигло порога;
новые тела автоматически не выбираются. Этот результат завершает этап покрытия,
но не всю подсистему камеры. Воспроизводимый рабочий процесс участников описан в
[CONTRIBUTING.md](CONTRIBUTING.md), repo-owned skill/doctor и remote claims.
Активные назначения читаются через `tools/recovery.py status`, не выводятся из
постоянного заголовка README. Задание 23 октября продолжает камеру как удобный
редактируемый модуль: короткий CLI для собственной копии/осмотра/сборки,
понятный контракт API и изолированная проверка поведения. Подробный контракт и
доказательства — в [CAMERA.md](decomp/recovered/CAMERA.md). Естественные кадры
на карте, managed edits и аудит неполного индекса имеют самостоятельные критерии;
их нельзя объявлять готовыми по одному достижению порога.

25 октября контракт типов стал исполняемой проверкой: fresh Delphi probe
импортирует реальные исходники трёх слоёв и проверяет 105 размеров/смещений/
ширин, включая разные preset views размером 117/120 байт. Машиночитаемый
перечень 18 скриптовых API и всех native bindings различает установленные Pascal
тела, внешние адреса и CODE-resident metadata. Это повышает пригодность модуля
для правок, сохраняя отдельные критерии полного EXE и поведения.
[Артефакты проверки контракта](decomp/experiments/camera-completion-20261025/contract-report.json).
Дополнительно принят ограниченный managed-рецепт `PresetApply`: меняется только
multiplier сглаженной целевой фокусной длины, весь остальной `CameraPresets`
сохраняется canonical. Полный EXE и по 702 Delphi fixture checks baseline/0.5
проверяют размещение и строковый lifetime. Native-исполнение этой managed-правки
и произвольные managed edits остаются отдельными критериями.
В новом owned A/B baseline/cubic подтвердили естественную интерполяцию на карте
и применение к настоящему transform: переход 8 единиц / 600 мс, высота включена,
исходный `Bounded=0`, `Flag26C` временно выключен и восстановлен. Это закрывает
критерий естественного таймера для обозначенного сценария; активные границы,
обычный idle/input, rendering и остальные режимы требуют своих доказательств.

Критерии этапа восстановления 16 октября:

- Включить пресеты и движение в основную сборку, сохранив точный baseline.
- Дать понятный API, типы, перечень нативных границ и руководство по правке.
- Поддержать полезное изменение алгоритма движения из Pascal с размещением
  выросшего тела и его констант; подтвердить результат на собственном процессе.
- Довести уникальное индексированное покрытие до **≥1,500%**, то есть минимум
  **44 959 байт**, восстанавливая камеру и её действительные зависимости.
- После пересечения порога не выбирать новые тела; закончить интеграцию,
  обязательные проверки, документацию и сохранение результата.

Связанный кадровый обработчик найден по IDR и VMT: `007A6430`, 664 байта.
Он вызывает шаг `007A66D0`, а затем применяет оба сглаженных вектора к
transform через `00890D00`. Сам обработчик отсутствует в закреплённом индексе:
он восстановлен и интегрирован, но не повышает индексированный процент.
Владение отдельно доказано VMT, IDR и полным CFG.

Приоритет дальнейшей камеры: воспроизводимый цикл редактирования в общей
сборке → проверка изменения с owned assets → естественное движение на загруженной
карте и расширение подтверждённого объёма. Свободная/упругая камера и слежение
уже содержат доказанные тела, но полнота их пользовательских сценариев и треки
остаются отдельными объёмами, пока не пройдут те же критерии.

Текущий статус, счётчики и доказательства поддерживаются в
[корневом README](README.md) и отчётах соответствующего этапа.

## Где работать

- **Активная общая сборка:** `decomp/recovered/`. Состав задаёт `project.json`.
- **Инструменты:** `decomp/toolchain/c3/`, точка входа `decomp/decomp.py`.
- **Исследования:** `decomp/experiments/`, доказательства сохраняются рядом.
- **Справочный псевдокод:** `decompiled/`; сборщик его не читает.
- **Закреплённые входы:** `decomp/game/`, `decomp/reference/`, toolchain/DCU
  снимка. Не меняем их ради прохождения проверки.
- **Локальные попытки и сборки:** `decomp/.local/`; не переносим их целиком
  в репозиторий и не удаляем рекурсивно через игровые junction.

Сборка исходного поведения из корня:

```powershell
python decomp/decomp.py mixed build --project recovered
```

## Как двигать проект дальше

Перед новым восстановлением прочитать этот документ, README активного модуля
и текущие доказательства. Выбирать следующий связанный рабочий объём, который
уменьшает реальные нативные границы и улучшает редактируемость.

Для принятия тела нужны независимые границы native и compiled (индекс/MAP/CFG),
закреплённые байты и toolchain, явные адресные/ABI-связи и строгое совпадение
всех остальных байтов. Не выдавать декомпиляцию, совпадение калли или замену
готовым DCU за восстановленный исходник. Локальные дополнения владения вне
индекса учитывать отдельно. Старые замороженные отчёты не переписывать под
новые хеши проверяющего алгоритма.

Изменения размещения/линковки должны иметь отрицательные проверки и регрессии
принятых результатов. Поведенческие тесты описывают реальные границы проверки:
фикстуры, явные native-шаги, естественные кадры, загруженная карта. Запускать
только собственные изолированные процессы; не заменять установленную игру.

При завершении этапа обновлять обе оси в README: уникальный числитель и
достигнутую стадию модуля с ссылками на проверки, ограничения и следующий
конкретный шаг. При разрешённом замере квоты хранить обезличенные снимки одного
окна и показывать видимую разницу процентных пунктов; это не точный расход
токенов модели и не прогноз стоимости всей игры.


## Typed script-state increment (1 November 2026)

Batch16 adds 32 complete bodies (6,638 indexed +270 outside-index =6,908 full
native bytes) within the current 30,000-byte cap. The useful boundary is typed
value persistence: binary size/write/read, changed class/array schemas, callback
registration and selected OSW-node export/import. The complete reader and registry
are installed in the main recovered project. Source -> complete EXE -> owned
fixture behavior includes a consistent three-method nested callback policy edit.
The versioned case backend preserves all legacy build paths and frozen checker
hashes; complete code and table data are proved rather than masked.

14,839 owned CPU checks and 148 negative checks do not establish natural engine
save/load or replay behavior. Native parser, interpreter, allocation/VMT and
storage boundaries remain. Four unmatched kernels are listed in evidence; their
drafts stay ignored. The next useful step is the retained schema/copy/lifecycle
path and execution of real script callbacks on an owned snapshot, with the scope
and ownership contracts in [the module guide](decomp/recovered/pascal-typed-state/README.md).
The current source axis is 181,421 /2,997,258 =6.052899016%; the denominator and
historical frozen reports are unchanged.

## Typed value lifetime and descriptor storage (batch17)

The next integrated increment adds 62 complete bodies /3,385 full native bytes
(3,357 indexed +28 finally-continuation bytes). Typed payload allocation,
initialization/finalization, descriptor storage/name/parent lookup, child schema
completion and callback adapters now have editable source in the main project.
The already accepted argument-count getter is reused without duplicate credit.
The complete EXE retains its original hash; an owned callback-arity edit changes
one full-EXE byte and passes revised CPU fixtures. 5,120 checks and 180 negatives
do not claim natural game save/replay execution. CopyValue, two loaders and the
argument getter remain native; unmatched drafts and generated binaries are ignored.
Coverage is 184,778 /2,997,258 =6.164901387%. The denominator and earlier frozen
reports are unchanged. See [API, ownership and native boundaries](decomp/recovered/pascal-typed-lifecycle/README.md).

## Array schema creation and queued post callbacks (batch18)

The integrated source increment adds 15 complete bodies /1,775 full native bytes
(1,727 indexed +48 outside-index). Recursive array lookup/factory use, naming and
normalization, argument access and post queue lifetime are now editable in the
main project. Original class-reference slots and managed fields are checked;
fixture classes/models are not installed. 2,420 owned checks and 47 negatives
separate modeled services from native execution. A post-arity policy edit changes
one full-EXE byte and passes revised CPU fixtures. Natural save/replay/script
callback scenarios remain unverified. LoadClass, LoadArray, CopyValue, LoadNodes
and LoadKnown remain native with zero source credit; this increment does not
complete the persistence subsystem. The next work is complete-body matching of
these kernels, then owned integration scenarios across the serialization graph.
Coverage is 186,505 /2,997,258 =6.222520717%; the fixed denominator and frozen
reports remain unchanged. See [the API and ownership guide](decomp/recovered/pascal-schema-state/README.md).

## Known-state kernels and restoration dependencies (batch19)

The main project integrates 59 exact bodies /10,742 full bytes (10,633 indexed,
45 outside-index code, 64 outside-index guarded table bytes). Three kernels now
have editable source: CopyValue, LoadArray and LoadKnown. Full descriptor widths,
managed fields and native factory slots are checked. CPU fixtures cover transfer,
known-state callbacks, descriptor/list lifetime and topology on obstacle grids.
The controlled edit demonstrates array callback policy through a complete EXE and
revised CPU fixtures. Natural game persistence/rendering remains unverified.
LoadNodes and LoadClass still require byte matching; omitted topology phases and
native services remain engine boundaries. Coverage is 197,138 /2,997,258
=6.577278299%; this does not mark persistence complete. See the
[API and ownership guide](decomp/recovered/pascal-serialization-kernels/README.md).


## Topology zone storage and graph links (batch20)

The integrated increment adds 23 complete bodies /5,265 indexed bytes, zero new
outside-index bytes, below the 10,000-byte full-body ceiling. Zone serialization,
nested point arrays, portal selection, connected-zone hop tables and topology
accessors are editable in the main project. Native geometry/pathfinding, memory
manager dispatch and topology construction/destruction remain explicit boundaries.
Full layout and managed-array metadata checks distinguish owning zone storage
from the older borrowed view. 793 CPU checks and 77 negatives exercise independent
wire bytes, version handling, graph links and allocator ABI. An owned marker edit
passes through a complete EXE and revised CPU fixtures; natural game persistence
remains unverified. LoadNodes and LoadClass still require matching, as do retained
topology phases. This increment does not complete the persistence subsystem.
Coverage is 202,403 /2,997,258 =6.752938853%; the denominator and historical
proofs remain unchanged. See the [API and ownership guide](decomp/recovered/pascal-topology-storage/README.md).


## World grid updates and coordinates (batch21)

The main project integrates 11 full bodies /1,806 indexed bytes, zero outside
index, within the 10,000-byte ceiling. Editable coordinate transforms, dirty tile
and rectangle resets, temporary height/object callbacks and blocked-count pyramids
extend the map/topology path. Native profile creation, inheritance and object
lifetime remain explicit boundaries; borrowed views grant no allocation/copy or
finalization authority. The unchanged batch20 verifier and its entire frozen
proof remain a mandatory prerequisite. The new 570-check CPU fixture, 32 replay
mutations and four layout negatives cover this increment. An owned dirty-reset
policy edit passes through the complete EXE and revised fixture; natural game
persistence remains unverified. This does not complete pathfinding or serialization.
Coverage is 204,209 /2,997,258 =6.813193926%; the denominator and historical
proofs remain unchanged. See the [API and ownership guide](decomp/recovered/pascal-topology-grid/README.md).


## Zone-gradient paths and track simplification (batch22)

The main project adds five full bodies /2,025 indexed bytes: three public path
methods and two independently bounded nested helpers, with zero outside-index
bytes and a 10,000-byte ceiling. Cached path copying, portal-gradient construction,
reverse-pass simplification and visibility masking/compaction are editable using
the unchanged accepted array descriptor. A borrowed raw marker view describes
integer payload at point+08 without reinterpreting it through floating conversion.
Native visibility/clipping, larger route processing and native object lifetime
remain explicit boundaries. Full previous batch21/batch20 proofs and old metadata
checks remain active. 12,395 owned CPU assertions, 15 replay mutations and eight
unchanged metadata negatives exercise this increment. An owned marker edit passes
through the complete EXE with two expected changed bytes and revised fixtures;
natural game persistence and real geometry execution remain unverified.
Coverage is 206,234 /2,997,258 =6.880755677%; the fixed denominator and older
proofs remain unchanged. See the [API and ownership guide](decomp/recovered/pascal-topology-paths/README.md).


## Weighted/unit-distance searches and center routes (batch23)

The main project integrates five complete bodies /2,858 indexed bytes, zero
outside-index bytes, within the 10,000-byte ceiling. Four public search/route
methods and one bounded helper extend the editable topology graph. Weighted
incoming multipliers, rounded tied-predecessor comparisons, reverse hop routes
and forward weighted routes retain native behavior, including start-target flag
consumption and the last-zone Boolean result. The original array metadata is
unchanged; multiplier access uses a borrowed scalar prefix with no native lifetime
authority. 13,319 CPU assertions compare independent weighted/unit distances and
exercise route assembly, target state, center gradients and portal insertion.
Fifteen replay mutations and eight unchanged metadata negatives supplement the
full previous verifier chain. An owned negative-sentinel edit changes two full-EXE
bytes and passes revised fixtures. Large native planning and natural game/save/
replay execution remain unverified; this does not complete persistence or pathfinding.
Coverage is 209,092 /2,997,258 =6.976109497%; denominator and historical proofs
remain unchanged. See the [API and ownership guide](decomp/recovered/pascal-topology-search/README.md).


## Zone classification increment (batch24)

One complete928-byte Classify body is integrated into the recovered project.
The reused135-byte nested neighbor helper is proved again under the current
captured frame without additional coverage. Regular seeds, free grid seeds and
eight-neighbor propagation are editable with the existing owning zone and array
types. Borrowed prefix views do not grant native lifetime authority. The previous
batch23 verification chain and all old metadata/allocator checks remain intact.
48,035 CPU assertions compare independent distances and same-zone predecessor
chains over obstacles, subrectangles, regular reseeding and radius bounds. An
owned radius comparison edit passes through the full EXE and revised CPU checks.
Native finalization, native zone allocation and natural save/replay execution
remain unverified; this is an increment rather than subsystem completion.
Coverage is210,020 /2,997,258 =7.007071130%; fixed denominator and old proofs
remain unchanged. See the [API guide](decomp/recovered/pascal-topology-components/README.md).


## Connectivity labeling and cell-neighbor helper (batch25)

Two complete bodies /553 indexed bytes are integrated into the recovered project:
directed component labeling and the incremental update's bounded cell-neighbor
helper. Existing owning topology/zone/array types remain unchanged. Queue VMT+40,
Count+08, complete native callees and the helper's captured caller frame are pinned
independently. The borrowed queue prefix and CPU host/model bodies are never
installed or credited. Native queue allocation/lifetime and larger native parents
remain explicit boundaries. The full previous verifier chain is preserved.
42,947 CPU assertions exercise independent reachability and exhaustive neighbor
expectations, including queue retention/release models. An owned root-eligibility
edit passes through the complete EXE and revised graph fixtures. No natural save,
replay or gameplay execution is claimed; topology restoration remains incomplete.
Coverage is 210,573 /2,997,258 =7.025521326%; fixed denominator and frozen proofs
remain unchanged. See the [API guide](decomp/recovered/pascal-topology-connectivity/README.md).


## Incremental topology-region update (batch26)

One complete 2,237-byte body is integrated into the recovered project. Its
previously accepted 191-byte helper is re-proved under the new captured frame
without extra coverage. The public region-update method now exposes clipping,
zone/map invalidation, managed-neighbor filtering, hop cleanup and path-cell
chain removal as editable source. The native phase sequence, saved bounds,
temporary Count side effect and nontransactional exception behavior are retained.
The complete previous proof chain and original checkers/metadata/allocator tests
remain active. Managed record binding reuses the unchanged structural parser.
36,683 CPU assertions exercise independent invalidation and chain expectations,
appended zones, context transitions and two callback exceptions. An owned context
assignment edit passes through the complete EXE and revised CPU expectations.
Native child-phase execution, lifetime and natural game/save/replay scenarios
remain unverified; topology restoration is still a staged subsystem.
Coverage is 212,810 /2,997,258 =7.100156209%; fixed denominator and frozen reports
remain unchanged. See the [API guide](decomp/recovered/pascal-topology-update/README.md).


## Cached cell-chain routes (batch27)

Six complete bodies /4,402 indexed bytes are integrated into the recovered project:
one public route method and five nested helpers. Cached-cell lookup, chain tracing,
forward/reverse traversal and point construction are editable with the original
owning arrays. Borrowed parent/raw-marker views confer no native lifetime authority.
The shared helper include is separately byte-proved under an uninstalled CPU host;
its aliases and the prior107-byte coordinate conversion earn no duplicate coverage.
The entire previous verifier chain and original metadata/allocator checks remain
active. 227,577 CPU assertions compare exhaustive neighborhood/cache expectations,
arithmetic cycle distances and independent direction-change compression. Native
boundary/rollback quirks and endpoint-pair failure output remain visible. An owned
marker edit passes through the complete EXE and revised real-source CPU fixtures.
The geometry predicate and natural game/save/replay behavior remain native or
unverified; topology and persistence are still staged subsystems.
Coverage is 217,212 /2,997,258 =7.247023780%; fixed denominator and frozen reports
remain unchanged. See the [API guide](decomp/recovered/pascal-topology-contours/README.md).


## Topology geometry/query/state increment (batch28)

Twelve complete bodies /4,492 full bytes are integrated into the recovered project,
adding4,471 indexed bytes and21 separately owned finally bytes. Public geometry,
component/graph/route queries, cache cleanup and state stream methods are editable.
The complete previous proof chain and unchanged metadata/allocator checks remain
active. The additional zone-pointer descriptor is checked by the original parser;
reused coordinate conversions receive no duplicate installation or coverage.
The owned visibility-mode edit exercises real source -> full EXE -> revised CPU
expectations. Geometry/file/resolver behavior uses explicit models. Borrowed native
prefixes do not confer allocation or lifetime authority. Undefined corner/tie
branches, missing zone objects, open failure, malformed streams and natural files
are outside verified behavior. The large object planner and smoothing remain
unfinished; byte coverage does not close the subsystem.


## Route relocation and captured helpers (batch29)

Four complete bodies /1,083 indexed bytes are integrated into the recovered
project. Relocation and default plan policy are editable, and two nested helpers
retain the native smoothing caller frame ABI. The compiler/CPU host and explicit
native-service models are excluded from installation and source credit. Owning
point arrays retain their existing metadata/allocator contract; partial object
views do not authorize native allocations or lifetime changes.

The entire unchanged batch28 chain is reproduced. 113,629 owned CPU assertions,
full source mutation rejection, retained native span pins and a changed-frame
negative test accompany the proof. A controlled default-plan flag edit reaches
the complete EXE as exactly one changed immediate byte and passes revised CPU
expectations. Natural game/save/replay execution remains unverified. Smoothing
and the full planner remain native, so the larger task and subsystem stay open.
Coverage is222,766 /2,997,258 =7.432326480%; the fixed denominator and old frozen
reports are unchanged. See the [API guide](decomp/recovered/pascal-route-planner/README.md).


## Complete route smoothing (batch30)

One complete3,013-byte method is integrated, adding2,996 indexed and17 separately
owned finally bytes. The two captured helper aliases receive no duplicate
installation or coverage. The existing pinned Boolean-result/finally analyzer and
all original CFG/metadata/allocator checks remain unchanged; the whole batch29
chain is freshly reproduced. Native frame reservation and typed readonly XY lanes
are explicit, checked ABI constraints, not owning native types.

The source supports editing the probe step cap. An owned1.0->0.5 edit reaches the
full EXE as one changed immediate byte and passes revised real-source CPU checks.
26,975 CPU assertions exercise actual Smooth and natural nested frames, complete
record insertion/compaction, partial failure and temporary-array cleanup; geometry
uses explicit models. Known native hazards and natural game/save/replay behavior
remain unverified. The full10,044-byte planner stays native and the subsystem is
not closed by reaching a coverage number.
Coverage is225,762 /2,997,258 =7.532284508%; fixed denominator and frozen historical
reports are unchanged. See the [API guide](decomp/recovered/pascal-route-smoothing/README.md).


## Complete object route planning (batch31)

Plan007E0D8C is now a complete10,044-byte Pascal entry in the recovered EXE.
The linked six-body route-planning recovery batch is complete at the source/proof
stage. Its callers and prior topology/smoothing source remain unchanged.
The full index/MAP/CFG proof, frame and ABI contracts, ordinary-bounder negatives
and unchanged previous batch30 chain are required by the new verifier.

The development increment supports editing the portal-expansion request through
a full owned EXE and revised CPU caller-contract checks.580 bounded scenarios
exercise direct paths, snapping/jitter, category repair, grouping/sorting, visible
endpoint trimming and context/exception contracts through explicit native-service
models. Hard alternative-route/leading-clip behavior, natural game/save/replay
execution and native object lifetime remain outside verified behavior. The larger
subsystem remains open. Follow with hard endpoint fixtures and path-consumer/
persistence integration; do not equate the new byte coverage with completion.
[API and ownership guide](decomp/recovered/pascal-route-planning/README.md).
