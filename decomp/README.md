# Cossacks 3: проверяемое восстановление Delphi

Отдельный рабочий проект matching decompilation внутри `cossacks-deep`.
Цель — исходники, которые компилируются в эталонный `cossacks.exe`.
**Сейчас это инструментарий и частичная реконструкция, не восстановленная игра.**

## Навигация: сборка и исследование

Это основной каталог восстановления. Общая [карта проекта](../PROJECT_LAYOUT.md)
разделяет сборочные входы, исследования и отдельные продукты.

- [recovered/](recovered/README.md) — текущий переносимый смешанный проект
  всей игры: Pascal + ASM + закреплённые бинарные остатки.
- [source/](source/README.md) — частичные Pascal-модули matching-workbench;
  это не полный игровой проект.
- `toolchain/` и `decomp.py` — инструменты сборки и проверки восстановления.
- `reference/`, `game/`, `probes/` — эталонные факты и исследовательские входы.
- `experiments/` — воспроизводимые модификации и их доказательства.
- [Пресеты камеры](experiments/camera-presets-20261016/README.md) — 30 точных
  Pascal-тел, 309 сценарных проверок и A/B-проверка изменения из исходника
  в настоящем движке; отдельный эксперимент, ещё не слой `recovered/`.
- [mixed/](mixed/README.md) — предыдущая замороженная контрольная точка,
  не текущий снимок.
- `.local/` — локальные зависимости, рабочие копии и результаты; не весь
  каталог является одноразовым кэшем.
- [../decompiled/](../decompiled/README.md) — справочный псевдокод Ghidra;
  **не исходники для сборки**, сборщик `recovered` его не читает.

Обычная пересборка из корня репозитория:

```powershell
python -m pip install -r decomp/requirements.txt
python decomp/decomp.py mixed build --project recovered
```

Результат — `recovered/build/cossacks.exe`. Python-зависимости перечислены
в `requirements.txt`, Delphi/DCU/NASM включены в закрытый снимок. Для этой
сборки не нужны Ghidra, Rust/MSVC или установленная игра. Для запуска EXE
нужны игровые данные. Дополнительные зависимости ниже относятся к дальнейшему
исследованию и matching-workbench, а не к обычной пересборке снимка.

**`decomp.py build` собирает частичный workbench, не готовую игру.**
Совпадающий смешанный EXE также не означает, что весь код восстановлен в Delphi.

## Смешанный собираемый EXE

Добавлен массовый низкоуровневый путь: `python decomp.py mixed export`,
`mixed pascal`, `mixed build`. Контрольный EXE целиком совпал с эталоном
по SHA-256 и размеру 5 768 048 байт. В текущем снимке 809 833 инструкции пересобираются NASM;
4 925 проверенных тел компилируются из Pascal в текущем снимке `recovered/`;
отдельно 94 тела линкуются из штатных DCU. Остаточные бинарные блоки
учитываются явно; **это не полное восстановление Delphi-исходников**.
Нативно проверены загрузка карты и короткое продвижение симуляции; длительный
устойчивый прогон ещё не подтверждён. В этой нативной проверке реплеи не проверялись.
Команды массового конвейера, CPU-тесты, перенос выросших функций и ограничения:
[docs/batch-automation.md](docs/batch-automation.md).
Исходная контрольная точка: [docs/mixed-build.md](docs/mixed-build.md).

## Что проверено

- Эталон Steam 2.0.0.1199: 5 768 048 байт; SHA-256 закреплён в `project.toml`.
  Последняя секция `.bind` (146 800 байт, точка входа PE `0x96C310`) — обёртка SteamStub (DRM Valve),
  наложенная инструментом Steamworks после сборки Delphi; подробности в [docs/mixed-build.md](docs/mixed-build.md#секция-bind-steamstub).
- Из существующей Ghidra-базы экспортировано 21 059 функций. Экспорт read-only,
  без повторного анализа; SHA базы должен совпасть с SHA бинаря.
- По конкретным указателям методов RTTI добавлено 1295 маленьких входов функций,
  включая ограниченные линейные тела с вызовами. С учётом отдельно проверенных
  диапазонов в индексе теперь 22 368 входов. Это не восстановленные исходники.
  У 844 тел дополнен пропущенный Ghidra хвост `finally`/эпилог (10 341 байт):
  только по строгому шаблону регистрации обработчика, relocations и переходов.
- `undelphi` извлёк 1308 классов, 14 форм, 471 имя модуля PACKAGEINFO
  и 28 205 фактов о точках входа. Последнее число НЕ означает столько функций:
  разные классы могут ссылаться на одну реализацию.
- Семейство компилятора — Delphi 7: размеры VCL и 211-байтная сигнатура
  инициализации System совпадают с D7. Точная версия RTL/DCU ещё проверяется.
- Rust-инструментарий собирается на Windows; 59 обычных тестов прошли.
  Ещё восемь Python-тестов проверяют ограничения принятия бинарных доказательств,
  одиннадцать — выбор условных деклараций, границы тел/relocations и ограничения
  буквального и структурного поиска библиотечного probe.
  Компиляторный тест отдельно тоже прошёл: инкрементальная сборка,
  диагностическая ошибка, исправление, немедленный откат и повторное использование.
- Первая функция `0x004CC5C8` восстановлена и пересобрана: 14/14 байт
  совпали буквально. Это прогресс одной функции, НЕ 100% восстановления EXE.
- Текущий промежуточный результат: 163 из 164 восстановленных тел
  совпадают после проверки адресных ссылок: 14 289 байт.
  Включены конструкторы, копирование, удаление и поиск элементов, регистрация
  классов и полная сериализация с вложенными `finally`. У `MoveTo` ещё отличаются
  порядок операндов сравнения и условный переход. Это не весь игровой проект.
  Инициализация и финализация OSWCollection проверены вместе со всеми телами.
  Генератор сохраняет порядок объявления динамических методов независимо
  от порядка реализаций и удерживает VMT классов в промежуточной сборке.
  Полное подтверждение таблиц обоих классов пока не завершено.
  В OSWPersistentClasses проверены 34 точных тела (1849 байт): базовые
  конструкторы читателя/писателя, TPersistentObject, копирование через
  TStringStream, клонирование, COM-методы без счётчика ссылок и операции
  сохранения/загрузки через поток, строку и файл, чтение тегов, целых,
  Boolean и Extended, запись упакованных чисел и маркеров списков.
  LoadFromStream проверен с вложенными finally и ресурсом ошибки сигнатуры.
  Остаются неизвестными ReaderError, чтение/запись строк, WriteBoolean
  и реализация CreateFileStream из OSWApplicationFileIO; точные вызывающие
  тела не являются доказательством этих зависимостей или готового модуля.
  Штатный SysUtils.Exception импортируется как ABI, не восстановленный код.
  Генератор сохраняет public/private resourcestring; matcher проверяет
  восьмибайтный дескриптор, relocation к System.HInstance, текст и все языки
  PE-ресурса. Номер ресурса может отличаться в промежуточной сборке;
  совпадение всего файла по-прежнему требует строгой проверки SHA-256.
  Генератор теперь сохраняет реализуемые интерфейсы и явно учитывает скрытые
  указатели по проверенным смещениям, не дублируя их обычными полями.
  Отдельно подтверждены GUID, смещение и все пять переходников таблицы
  IPersistentObject. Это не подтверждение всех таблиц TPersistentObject
  или всех тел, на которые указывают остальные виртуальные методы.
  Добавлены 64 векторные/матричные реализации (6307 байт) и 24 тела блока
  геометрических объёмов (3326 байт), включая инициализацию/финализацию. Пересобраны оба
  410-байтных преобразования AABB, преобразования матриц, пересечения, углы,
  ограничение точки и работа со сферами. Ветка 3DNow в VectorTransform4
  сохранена вместе с x87-веткой, а адрес байта vSIMD проверяется как объявленное
  хранилище. Это не восстановленная инициализация определения CPU.
  Предикат BSphereContainsAABB намеренно сохраняет нативное сравнение с 7,
  а не исправляет его до 8. Теперь проверены также 694-байтное пересечение луча
  с объёмом и его 344-байтная зависимость пересечения луча с треугольником.
  В матричной группе восстановлены преобразование 4x4 в 3x3, детерминант,
  масштабирование, перенос и транспонирование, а также умножение кватернионов.
  Проверены связанные реализации детерминанта 4x4, присоединённой матрицы,
  общего и сохраняющего углы обращения матрицы, нормализации и преобразования
  кватерниона в матрицу вместе с вызываемыми векторными примитивами. Проверка
  ссылок учитывает EPSILON, единичные матрицу/кватернион и обе SIMD/FPU-ветки.
  Восстановлена связанная группа ближайших точек/расстояний для точек, прямых
  и отрезков, включая 633-байтную SegmentSegmentClosestPoint. Проекции точки
  сохраняют нативные Double-промежуточные значения; ограничение параметра
  отрезка встроено, а не подменено Single-вызовом ClampValue из другой версии.
  Также проверены RayCastPlaneIntersect, RayCastSphereIntersect и
  IntersectLinePlane с зависимостями. Проверки знака битового представления
  Single в пересечении сферы не заменены обычными сравнениями float, а
  однородные перегрузки проекции/расстояния сохраняют нативное игнорирование W.
  Имена и принадлежность новых функций к OSWGeometry /
  OSWGeometryBB — семантическая реконструкция, не доказанное исходное написание.
  Отдельно 70 тел стандартной библиотеки (2980 байт) совпали буквально после
  линковки штатных DCU. Это не пересборка RTL из исходников.
  Объединение подтверждённых нативных диапазонов — 17 269 байт без повторного
  подсчёта пересечений. Это не процент готовности всей игры.

## Запуск исследовательского matching-контура

Команды ниже выполняются из `decomp/` и настраивают дополнительные инструменты
дальнейшего восстановления. Для обычной сборки переносимого снимка использовать
команды раздела «Навигация» выше; этот этап для неё не требуется.

Нужны Python 3.10+, Rust и MSVC Build Tools, 7-Zip для полного ISO.
По разрешению владельца компилятор и игровые материалы включены в закрытые
снимки `mixed/` и `recovered/`; публичное распространение не разрешается.
Использовать лицензированную установку Delphi 7:

```powershell
python -m pip install -r requirements.txt
cargo build --locked --release --bin decomp
python decomp.py setup --compiler-dir 'C:\Borland\Delphi7' --library-dir 'C:\Borland\Delphi7\Lib'
python decomp.py metadata
python decomp.py facts
python decomp.py index
python decomp.py inventory
python decomp.py fingerprint
python decomp.py supplement
python decomp.py rtl
python decomp.py seh
python decomp.py reviewed
python decomp.py facts
python decomp.py check
python decomp.py match TOSWBaseBehaviour_OwnerBaseSceneObject --details
python decomp.py progress
python -m unittest discover -s toolchain/c3 -p test_recovery.py -v
python -m unittest discover -s toolchain/c3 -p test_geometry_catalog.py -v
```

Перед этим положить свою копию эталонного `cossacks.exe` в `game/`.
`setup --media-ranges` извлекает только файлы компилятора из архивного носителя,
без запуска установщика и изменения реестра. Записывает SHA отдельных файлов;
не выдаёт их за проверенный SHA всего ISO. `setup --download-only` скачивает
полный носитель и проверяет архивную SHA-1. Наличие носителя не заменяет лицензию.

## Артефакты и достоверность

`reference/delphi_metadata.json` — исходные RTTI/VMT/DFM/PACKAGEINFO факты.
`reference/native_ranges.json` — функции и адреса из Ghidra с отдельно
помеченными дополнениями RTTI и владения хвостами EH.
`reference/compiler_fingerprints.json` — кандидаты библиотечных совпадений IDR,
НЕ доказательство пересборки. `source/` — собственно восстанавливаемый Pascal.
`reference/metadata_links.json` связывает RTTI-факты с функциями Ghidra:
7008 уникальных адресов; актуальную связку обновляет команда `facts`. У 798 адресов несколько
кандидатов модулей из-за наследования/общих реализаций; неоднозначность сохранена.
`.local/` — инструкции, компилятор, кэш сборок, логи и результаты сравнений.

`reference/library_matches.json`: `matches` содержит только буквальные
совпадения полного тела с замкнутым CFG и без адресных ссылок. `identities`
содержит отдельно опознанные символы (80 сейчас): они помогают разрешать вызовы,
но НЕ засчитываются как совпавшие тела. `types` подтверждает только размеры,
родителя и количество виртуальных слотов, не полноту восстановления класса.

`progress` заново собирает и сравнивает все восстановленные тела; проверяет
штатные библиотечные байты и свежесть компиляторного probe, затем создаёт
`.local/progress.json`. `progress --json` выдаёт тот же отчёт для автоматизации.
Метаданные, исходники, библиотечные совпадения и равенство всего файла показаны
раздельно. Старые отчёты отдельных функций не служат доказательством.
Сумма подтверждённых участков учитывает перекрытия, но НЕ означает готовый EXE.
`python toolchain/c3/geometry_catalog.py --upstream PATH` компилирует локальный
исторический GLScene probe, не выполняя его, и ищет буквальные совпадения
полных независимых тел. Размеры probe выводятся по достижимому CFG и границам
MAP, не по размеру ожидаемой нативной функции. Текущий checkout — см. `UPSTREAM.md`.
Условные декларации выбираются только для проверенного профиля D7; неизвестные
условия отклоняются. `.local/geometry_candidates.json` хранит SHA входов,
дублирующиеся кандидаты и неоднозначность. Найденные 121 кандидат (68 с одним
адресом) не добавляются автоматически ни в исходники, ни в каталог RTL:
совпадение байтов ещё не доказывает сигнатуру, исходное имя или принадлежность
целого модуля. Числа кандидатов не являются прогрессом восстановления игры.
Флаг `--structural` дополнительно ищет адресно-нормализованные кандидаты:
219 символов, 140 с одним адресом; 98 содержат ещё не подтверждённые ссылки.
Каждое замаскированное поле и его цель сохраняются в отчёте. Числовые константы,
регистры, инструкции и смещения внутренних переходов не маскируются; ссылки
на данные требуют PE relocation. Структурное сходство не подтверждает равенство
вызываемых функций или данных и никогда автоматически не становится exact.
Переводы строк исходников закреплены как LF в `.gitattributes`: Git-синхронизация
не должна менять байтовые хеши входов компилятора. Тесты поддерживают и CRLF.

`@addr` — связь декларации с адресом; `@routine`/`@end` — владение телом.
`check` проверяет синтаксис и разметку, но не доказывает совпадение машинного кода.
`match` сравнивает пересобранные функции; неизвестные ссылки не считаются exact.
`verify` должен требовать равенство всего EXE. Собирать и запускать игровой EXE
из текущего matching-каркаса нельзя: главный блок, большинство модулей и .bind пока
не восстановлены. Ghidra C-псевдокод не считается готовыми Delphi-исходниками.
Это ограничение относится к `decomp.py build`; `mixed build` отдельно сохраняет
оригинальную адресную раскладку и opaque-код, проверяя полный SHA результата.

Наследованные команды IDA (`sync`, прямой Rust `index`) пока не использовать:
наш read-only адаптер Ghidra вызывается через `python decomp.py index`.
`vmt` и `signatures` также пока используют IDA; для фактов о VMT смотреть
`reference/delphi_metadata.json`. После `index` повторить `supplement` и `seh`:
исходный экспорт намеренно не включает эти дополнения. Затем повторить `reviewed`:
он применяет независимо рассмотренные и закреплённые SHA-256 диапазоны
из `reference/reviewed_ranges.json`, в том числе вложенные EH-хвосты.
Диапазоны не выводятся из размера пересобранных функций и не доказывают
равенство исходников, вызываемых функций или всего EXE.
Таблицы `native-*.tsv` в upstream-каталоге относятся к Space Rangers;
их адреса нельзя применять к Cossacks. Происхождение и лицензии — [UPSTREAM.md](UPSTREAM.md).

Актуальные две оси прогресса и активные назначения см. в [корневом README](../README.md),
[CONTRIBUTING](../CONTRIBUTING.md) и `python tools/recovery.py status` из корня.
Общий source-only ledger: `recovery/accepted.json`; исторические отчёты ниже не
подменяют текущий dedup/state.


Batch37 adds25 complete save/replay dependency bodies:1,306 indexed +14
outside-index =1,320 full native bytes. Unique Pascal coverage is now
251,860 /2,997,258 =8.403013688%; the main build contains2,157 bodies /247,034
indexed bytes. The module-stage axis records an integrated CPU-tested increment,
not complete save/replay formats.19 game functions /5,915 indexed bytes remain in
the known tail; four stock/empty entries are excluded from source coverage.
[API, ownership and limits](recovered/pascal-save-tail/README.md),
[complete evidence](experiments/save-replay-37/proof.json).


Batch38 adds13 complete bodies /3,391 indexed +100 outside-index =3,491 full
native bytes in the main recovered project. Unique coverage is
255,251 /2,997,258 =8.516150428%; main source contains2,170 bodies /250,425
indexed /256,262 full bytes.397 owned CPU checks and an isolated water-default
edit100->101 verify the documented source-to-full-EXE path. No game is launched.

The subsystem remains incomplete:6 /2,524 indexed bytes of the explicit known
tail still do not match, and the bounded table-aware audit exposes35 retained
direct serialization boundaries /17,237 indexed bytes plus unresolved indirect
calls. These figures do not define the entire remaining format scope.
[API and limitations](recovered/pascal-save-closure/README.md),
[complete evidence](experiments/save-replay-38/proof.json),
[closure audit](experiments/save-replay-38/closure-audit.json).


Batch39 adds the complete group Load/Save pair:2 bodies /4,124 indexed +28
outside-index =4,152 full bytes. Unique Pascal coverage is259,375 /2,997,258
=8.653742854%; the main source build contains2,172 bodies /254,549 indexed
/260,414 full bytes.385 owned CPU checks,16 rejected mutations and a complete
EXE optional-formation edit with409 checks establish the documented editing
path. Native child formats and natural game files remain untested.

The fresh bounded audit decodes252 installed serialization roots and reports
six unmatched known candidates /2,524 indexed bytes,38 retained direct child
serializers /14,427 indexed bytes, and unresolved virtual dispatch. This is
not global format closure. Historical proofs and denominator stay unchanged.
[API and limits](recovered/pascal-group-streams/README.md),
[complete evidence](experiments/save-replay-39/proof.json),
[closure audit](experiments/save-replay-39/closure-audit.json).


Fresh validation DAG maintenance (4 November 2026): no new source coverage. The immutable historical archive retains all48 verification obligations through32 standalone roots; unchanged verifier36 freshly checks20..35, reducing that chain from153 to17 executions. Original checkers, Pascal and frozen reports remain unchanged. Sequential same-commit archive measurements: 4131.050 s -> 976.291 s (4.231x); new scheduler additionally passes38 rejection tests and8 real corrupted-input trials with positive controls before/after. No cross-run execution cache, game launch or new packages. [Runner, quality checks and scope](experiments/validation-dag-01/README.md).

Child streams, batch40:16 complete production bodies /3,391 indexed +42 outside-index bytes. Main source:2,188 bodies /257,940 indexed /263,847 full; unique source union:2,268 bodies /262,766 indexed /268,673 full, **8.766879595%** of the unchanged2,997,258-byte index. The standalone fresh verifier runs93 negative trials and4,414 CPU assertions; the actual Pascal flag-selector edit reaches a full edited EXE differing at exactly one mask immediate byte. All256 flag combinations observe the changed encoding. Borrowed views, RTTI, native helpers, fixture limitations and remaining format scope are explicit in the [module guide](recovered/pascal-child-streams/README.md), [proof](experiments/save-replay-40/proof.json), [source edit](experiments/save-replay-40/edit-demo.json) and [frontier](experiments/save-replay-40/frontier.json). No earlier verifier/checker or frozen artifact is changed.

State/library children, batch41:20 complete production bodies /9,110 indexed +69 outside-index =9,179 full bytes. Main source:2,208 bodies /267,050 indexed /273,026 full; unique source union:2,288 bodies /271,876 indexed /277,852 full, **9.070824067%** of the unchanged2,997,258-byte index. The standalone fresh verifier executes129 negative trials, three Python -O refusals and1,870 owned CPU assertions. Actual TReader buffer source editing reaches a complete EXE differing at exactly one PUSH immediate byte; owned real TReader/TWriter tests observe8 KiB for the changed reader and16 KiB for its unchanged pair. Borrowed managed gaps, terrain RTTI, versioned point state, typed globals and remaining boundaries are explicit in the [module guide](recovered/pascal-state-children/README.md), [proof](experiments/save-replay-41/proof.json), [source edit](experiments/save-replay-41/edit-demo.json) and [frontier](experiments/save-replay-41/frontier.json). Historical source/checkers/frozen evidence are unchanged.

Object writer/camera collections, batch42:3 complete production bodies /3,356 indexed +14 outside-index =3,370 full bytes. Main source:2,211 bodies /270,406 indexed /276,396 full; unique union:2,291 bodies /275,232 indexed /281,222 full, **9.182793073%** of the unchanged2,997,258-byte index. The standalone verifier executes25 rejection trials, three Python -O refusals,3,860 owned CPU assertions and105 additional fresh camera layout checks. A controlled writer version-tag edit changes one MOV immediate byte in the complete EXE and is independently decoded in root/nested fixture streams; new-version compatibility with native readers is not claimed. The [module guide](recovered/pascal-object-writer/README.md), [proof](experiments/save-replay-42/proof.json), [source edit](experiments/save-replay-42/edit-demo.json) and [frontier](experiments/save-replay-42/frontier.json) document borrowed/native boundaries. The earlier named direct-child list is exhausted, but six difficult original functions, unknown virtual dispatch and natural lifecycle/files remain. Previous frozen artifacts/checkers are unchanged.


Batch43 deferred the six difficult original save/replay/schema/profile functions with zero source credit: full byte/CFG mismatches remain and the shared claim was released. Research prototypes remain ignored; saves/replays/maps are still incomplete.

GLScene-derived bitmap/colors, batch44: **11 complete production bodies /1,496 indexed native bytes**. Main source:2,222 bodies /271,902 indexed /277,892 full; unique union:2,302 bodies /276,728 indexed /282,718 full, **9.232705359%** of the unchanged2,997,258-byte index. The native `TOSWBitmap32` has24bytes, while the source prefix has20; the unmodeled native tail is preserved and source VMTs/helpers are not installed. Full MAP/CFG/address proof,115 rejection trials, three Python -O refusals and33,582,040 owned CPU assertions cover the increment, including all RGB combinations for two alpha operations, independent brightness/gamma LUTs and all25 color-vector imports. An actual alpha-divisor edit changes one byte of a complete EXE and the exhaustive fixture observes it. Image-file decoders, rendering and native bitmap lifetime remain untested. [API/ownership](recovered/pascal-bitmap-cpu/README.md), [proof](experiments/glscene-bitmap-44/proof.json), [source edit](experiments/glscene-bitmap-44/edit-demo.json). No old checker/frozen report, denominator, installed game or dependency changed.


Bitmap export, batch45: **1 complete production body /231 indexed native bytes** at004C25FC. Main source:2,223 bodies /272,133 indexed /278,123 full; unique union:2,303 bodies /276,959 indexed /282,949 full, **9.240412404%** of the unchanged2,997,258-byte index. Full Pascal/MAP/CFG proof, actual borrowed20/native24 bitmap extents, real D7 TBitmap60/TGraphic40 metadata and seven complete stock spans accompany16,218 owned CPU/VCL assertions,17 corruptions, one rejected layout edit with a restored positive control, and three Python -O refusals. Tests cover new/provided bitmap ownership, BGRA/vertical/alpha semantics, source/canary preservation, actual memory BMP RGB roundtrips and scanline faults. An actual alpha-source edit changes one memory displacement byte of the full EXE and exports green as alpha. Native import004C2528 and unindexed alpha routines remain deferred with zero credit; natural game assets/rendering/native lifetime are not validated. [API/ownership](recovered/pascal-bitmap-exchange/README.md), [proof](experiments/bitmap-exchange-45/proof.json), [source edit](experiments/bitmap-exchange-45/edit-demo.json). Previous frozen reports/checkers, the denominator, installed game and dependencies remain unchanged.


Mesh geometry, batch46: **56 complete production bodies /9,822 indexed bytes** plus40 complete inline case-table bytes,9,862 full bytes. Main source:2,279 bodies /281,955 indexed /287,985 full; unique Pascal union:2,359 bodies /286,781 indexed /292,811 full, **9.568111921%** of the unchanged2,997,258-byte index. Complete MAP/CFG/constructor/case/relocation proofs retain all original checkers. The ABI contract checks11 class extents,20 installed virtual slots,10 imports and the native captured-normal-helper frame.7,951 owned CPU/model checks cover normals, five face-group modes, scatter/tangent geometry, bounds, primitive state and child faults, extra-UV quirks, morph/skin/cache dispatch and GL-call/expanded-buffer traces;240 corruptions are rejected, plus three Python -O refusals. A controlled default primary-UV edit reaches the complete EXE as exactly one immediate byte. Translate004F7544, helper004F7554 and delayed-finally list extraction004FB3F0 remain uncredited; the general renderer, child/native services, dynamic skeleton class and natural asset/save/replay/rendered behavior remain boundaries. No carrier VMT or fixture model is installed. This is a usable source/proof/edit increment, not closure of the full mesh subsystem. [API/ownership](recovered/pascal-mesh-geometry/README.md), [proof](experiments/mesh-geometry-46/proof.json), [source edit](experiments/mesh-geometry-46/edit-demo.json).

3DS support, batch47: **45 complete production bodies / 8,451 indexed bytes** plus 402 complete case-table/finally bytes, 8,853 full bytes. Main source: 2,324 bodies / 290,406 indexed / 296,838 full; unique Pascal union: 2,404 bodies / 295,232 indexed / 301,664 full, **9.850069630%** of the unchanged 2,997,258-byte index. Complete MAP/CFG/constructor/case/SEH/relocation proofs reuse all existing strict checkers. Five class layouts/parents, five installed virtual slots, recursive managed material/mesh/node descriptors and four imported defaults match native metadata. 67,294 owned CPU assertions cover all16-bit node tags, primitive/key reads, cache ownership/release, modeled parent graphs and synthetic nested/XDATA streams; 220 corruptions and three Python -O runs are rejected. An actual database material-dirty default edit changes exactly one byte of the complete EXE and passes the revised fixtures. All45 support candidates are recovered, while the payload decoder, OSW import/conversion, utilities, file-factory/destructor lifetime and natural/rendered assets remain native or untested. Source VMTs and fixture models are not installed. [API/ownership](recovered/pascal-3ds-support/README.md), [proof](experiments/3ds-support-47/proof.json), [source edit](experiments/3ds-support-47/edit-demo.json).

3DS payloads, batch48: **2 complete production bodies / 8,635 indexed bytes** plus 398 independently owned case-table/finally bytes, 9,033 full bytes. Main source: 2,326 bodies / 299,041 indexed / 305,871 full; unique Pascal union: 2,406 bodies / 303,867 indexed / 310,697 full, **10.138166284%** of the unchanged 2,997,258-byte index. Complete decoder0054C79C and raw release00547C2C now compile from Pascal. A separate strict case/copy/finally profile admits only canonical A5/F3A5 and pins frame zeroing and managed cleanup during edits; all old checkers and frozen inputs remain unchanged. 3,582 owned CPU assertions,37 corrupted-evidence refusals, five compatibility mutations and four Python -O refusals cover the stated scope. An actual box-map loop edit reaches a complete EXE as one changed byte and passes revised fixtures. All old ledger obligations run freshly in an exact batch47 archive, separately from the current full build/source/edit proof. Native VMTs, helpers, factory/destructor policy and OSW3DS conversion remain native. The original raw release does not finalize managed payload strings; this behavior is preserved and documented. Natural assets, game rendering and malformed-input robustness are untested. [API/ownership](recovered/pascal-3ds-payload/README.md), [proof](experiments/3ds-payload-48/proof.json), [source edit](experiments/3ds-payload-48/edit-demo.json).

OSW3DS import, batch49: **3 complete production bodies /1,998 indexed bytes** plus46 independently owned finally bytes,2,044 full bytes. Main source:2,329 bodies /301,039 indexed /307,915 full; unique Pascal union:2,409 bodies /305,865 indexed /312,741 full, **10.204827212%** of the unchanged2,997,258-byte index. Import0054F314, captured DuplicateVertex0054F230 and capabilities0054EFD8 compile from real Pascal. Source/native20-byte reader views,96-byte mesh and36-byte group factories, managed resource name, virtual slots0x10/0x20, exact captured frame and two ordinary finally frames are checked.133,945 owned CPU assertions,84 corruptions,39 retained native pins and three Python -O refusals accompany a one-byte full-EXE orientation edit with revised normal expectations. Existing backend, old checkers, source and frozen proofs remain unchanged. Material typed-except0054EFE4 and four ASM bit services stay native; extraction/factory/vector/material implementations in CPU fixtures are explicit uninstalled models. Natural assets, texture loading, rendering, native lifetime and hostile-input/allocation-failure behavior remain unverified. [API/ownership](recovered/pascal-3ds-import/README.md), [proof](experiments/3ds-import-49/proof.json), [source edit](experiments/3ds-import-49/edit-demo.json).

3DS materials, batch50: **45 complete production bodies /5,619 indexed bytes**
plus421 independently owned table/handler/finally bytes,6,040 full bytes.
Main source:2,374 bodies /306,658 indexed /313,955 full; unique Pascal union:
2,454 bodies /311,484 indexed /318,781 full, **10.392298561%** of the unchanged
2,997,258-byte index. Material helper0054EFE4, MAT_ENTRY00548A18, bitmap parser,
initializers and CPU texture/library state now compile from Pascal. The separate
strict typed-except profile preserves all older checkers and admits one explicit
backend dispatch; old obligations execute freshly in an exact batch49 archive.
7,374 owned CPU assertions,207 corruptions,three compatibility mutations and four
Python -O refusals accompany an actual one-byte full-EXE material-mode edit.
Native factories/VMTs, naming, decoding/extraction wrappers, image codecs,
notifications/rendering and74 provisional candidates remain boundaries. Natural
assets, native lifetime, GPU and allocation-failure behavior are unverified.
[API/ownership](recovered/pascal-3ds-material/README.md),
[proof](experiments/3ds-material-50/proof.json),
[source edit](experiments/3ds-material-50/edit-demo.json).


3DS mesh extraction batch51 (5 November 2026): **32 complete Pascal bodies /
6,410 indexed +112 outside-index =6,522 full bytes** are installed in the main
recovered project. Mesh counts/extraction, vertices/faces/UV/vertex flags,
smoothing, material groups, matrix/boxmap/mapping/procedural data and object
flags are connected to the existing reader. Chunk ordering/search/list updates,
exact error helpers and mesh/material/light/camera/motion releases are included.

Main source:2,406 bodies /313,068 indexed /320,477 full; unique Pascal union:
2,486 bodies /317,894 indexed /325,303 full, **10.606160698%** of the unchanged
2,997,258-byte index. Outside-index source totals7,409 bytes. Experimental80
bodies /4,826 indexed bytes and DCU94 /4,115 bytes remain separate.

67,936 owned CPU assertions and211 negative trials accompany complete native/
MAP/CFG proofs,17 semantic imported-slot contracts and the explicit incoming
EDX aggregate-result ABI. A supported map-scale edit changes exactly one byte
in the full EXE and passes revised CPU expectations. Existing sources/checkers/
frozen reports and historical verifier routing remain unchanged. Original raw
managed-name cleanup limitations remain explicit; no natural-asset, rendering,
hostile-input, allocation-failure or complete3DS-subsystem claim is made.

[API and ownership](recovered/pascal-3ds-mesh/README.md),
[proof](experiments/3ds-mesh-51/proof.json),
[source edit](experiments/3ds-mesh-51/edit-demo.json).


MD2 frame import and morph ownership batch52 (5 November 2026): **23 complete
Pascal bodies /1,439 indexed +860 outside-index =2,299 full bytes** are installed.
The reader owns one contiguous model allocation; the importer creates decimal-
named frame targets, reverses triangles, converts UV, rebuilds normals and
selects pose0. Morph target/list/mesh lifecycle, primitive serialization, owner
repair, translation, clearing and pose copying are included. The154-byte Lerp
entry remains native after unmatched register allocation; no source credit.

Main source:2,429 bodies /314,507 indexed /322,776 full; unique Pascal union:
2,509 bodies /319,333 indexed /327,602 full, **10.654171246%** of the unchanged
2,997,258-byte index. Outside-index source totals8,269 bytes. Experimental80
bodies /4,826 indexed bytes and DCU94 /4,115 bytes remain separate.

5,771 owned CPU assertions and130 negative trials accompany full native/MAP/CFG,
class/managed-field/virtual-slot evidence and two uncredited stock RTL ABI spans.
The source UV edit V=-T to V=Abs(T) changes exactly three bytes in a complete
EXE and passes revised CPU expectations. Source VMTs/service models are not
installed. Natural assets, actor scheduling, rendering, malformed-input safety
and native engine lifetime remain unverified.

A bounded audit accounts for all38 indexed Utils3DS entries and their complete
bodies/alignment/literal pools. Historical high-level light/camera/keyframer
getters add no indexed candidate there; raw decoding was already accepted in
batch48. This is not a completeness claim for the whole EXE. Historical sources,
checkers, evidence and verifier routing remain unchanged.

[API and ownership](recovered/pascal-md2-model/README.md),
[proof](experiments/md2-model-52/proof.json),
[source edit](experiments/md2-model-52/edit-demo.json),
[bounded3DS audit](experiments/md2-model-52/3ds-frontier.json).

## Model formats53: LWO graph/mesh import and OBJ/MTL text

108 new complete Pascal bodies /11,666 full native bytes:9,920 indexed and1,746
outside-index bytes. Installed in `recovered/project.json`; original VMTs and
retained material/math/allocation boundaries stay native. LWO graph ownership,
normals and per-corner UV import, OBJ buffered lines/errors and MTL
normalization/property/default-vector lookup are editable source increments.
23 class contracts,74 selected virtual bindings,504 negative cases and4,506
owned CPU checks pass. A real LWO path-policy edit changes one immediate byte
in the full EXE and passes revised fixtures. MTL constant-pool edits remain
rejected by the existing builder. Old checkers/reports remain unchanged.

Main source:2,537 bodies /324,427 indexed /334,442 full; unique Pascal union:
2,617 bodies /329,253 indexed /339,268 full, **10.985140418%** of the unchanged
2,997,258-byte index. Outside-index source totals10,015 bytes. Experimental80
bodies /4,826 indexed and DCU94 /4,115 remain separate and unchanged.
Natural assets, engine lifetime, GPU, texture loading, malformed-input safety and
allocation failure are not claimed. OBJ mesh loading/export and LWO material
services remain native. See [module API/ownership guide](recovered/pascal-lwo-model/README.md).

## Validation cache54

Opt-in cached compilation, a common exact baseline, an authenticated historical
epoch and isolated bounded fresh verifiers reduce repeated validation work.
Original source/checkers/frozen reports and the default CLI remain unchanged.
The complete input and obligation contract is documented in
[validation-cache-54](experiments/validation-cache-54/README.md).
This is maintenance with zero recovered-byte credit. Unique indexed Pascal
coverage remains329,253 /2,997,258 = **10.985140418%**.

Measured history: cold 8271.6s, warm 26.4s; complete baseline: cold 310.8s, warm 44.1s. The independent original12-command comparison took 9605.4s. These are stage timings, excluding additional fresh module checks; see the benchmark measurement note.

## Model assets55

55 complete OBJ/actor-state bodies add7,943 indexed /9,062 full bytes to the
main project.16 managed/class-layout contracts,10 virtual bindings,283 negative
cases and1,948 CPU checks pass. The complete EXE remains byte-exact; a real
one-byte actor edit passes revised fixtures. Unique Pascal source union:
337,196 /2,997,258 = **11.250149303%**, with11,134 outside-index bytes separate.
Scene/material/skeleton services and the large OSM/LOD/animation paths remain
native. See [proof](experiments/model-assets-55/README.md) and
[API/ownership/edit commands](recovered/pascal-model-assets/README.md).


## Typed list operations56

25 new Pascal bodies /1,011 full/indexed bytes add base-list resizing/reset,
mutation and typed affine/homogeneous/texpoint/integer/Single operations.
At checkpoint56, unique source coverage was338,207 /2,997,258 = **11.283880133%**.
Seven layout contracts,99 corruption rejections and15,379 CPU checks pass.
A separate source edit rebuilds the complete EXE with exactly one changed
ADD-to-SUB byte at004AA6E2 and revised oracle behavior. Native ownership/search
services remain explicit boundaries; no engine-lifetime claim.
[API](recovered/pascal-vector-lists/README.md),
[proof and edit verification](experiments/geometry-math-56/README.md).

## OpenGL loader/context helpers57

117 new complete Pascal bodies add30,091 full bytes:28,891 indexed +1,200
outside-index. Unique source union:2,814 bodies /367,098 indexed /379,432 full
bytes = **12.247794484%**. Main source:2,734 bodies /362,272 indexed /374,606
full bytes = **12.086780651%**. Outside-index total12,334; denominator2,997,258
is unchanged. This is a partial integrated GL API, not complete rendering recovery.

Named GL/WGL lookup and249 flags, cached driver queries, texture-coordinate
routes and selected context/handle/shader/manager helpers are editable.15 class
contracts,12 virtual bindings,426 negative cases and6,938 owned CPU checks pass.
The large loader has a separate exact named grammar; old graph/SEH checkers and
frozen proofs are unchanged. The complete baseline is byte-exact. A renderer-digit
source edit changes one CMP immediate in the full EXE and passes revised fixtures.
Original driver/import/lifetime boundaries and all engine VMTs remain explicit;
no game, natural GPU context, rendered frame or real driver validation is claimed.
[API/ownership](recovered/pascal-opengl/README.md), [proof/edit obligations](experiments/opengl-loader-57/README.md).

## Gameplay script API registration58

13 complete production Pascal bodies add **61,985 full=indexed bytes**, zero
outside-index. Unique source union: **2,827 bodies /429,083 indexed /441,417 full
bytes =14.315851355%**. Main source: **2,747 bodies /424,257 indexed /436,591 full
bytes =14.154837521%**. The fixed denominator remains2,997,258 indexed bytes;
12,334 outside-index bytes remain separate. Experimental source and stock DCU
counts are unchanged.

The shipped increment registers3,639 exact script declarations for objects,
groups, environment, map values, players, calendar, GUI, triggers, user values,
behaviours, query machinery and parsers. Named bindings retain3,637 original
native handler entries; their implementations and the compiler/VM are not
recovered or counted by this batch. Borrowed dispatch prefix and slot30 are
proven; no full owning VM object layout or callback ABI is claimed.

Complete MAP/CFG/relocation proofs and366 rejection tests supplement39,017 owned
CPU assertions against independently decoded native registration traces. The
baseline complete EXE is byte-exact. A real environment-registration return-status
edit changes exactly two opcode bytes in the complete EXE and passes the revised
CPU expectations. Game/VM execution remains outside this fixture evidence.
No older checker, frozen report or validation cache policy is changed.

[API/ownership](recovered/pascal-script-api/README.md),
[proof and edit obligations](experiments/script-api-58/README.md).

## Script gameplay API59

**2,079 actual handler bodies /75,905 indexed bytes** plus **five registration
bodies /18,363 indexed +15 outside-index bytes** are installed in the main
project. Total increment: **2,084 bodies /94,268 indexed /94,283 full bytes**.
Unique source union: **4,911 bodies /523,351 indexed /535,700 full bytes
=17.460992681%**. Main source: **4,831 bodies /518,525 indexed /530,874 full
bytes =17.299978847%**. The denominator remains2,997,258 indexed bytes;
12,349 outside-index bytes remain separate. Experimental/DCU counts are unchanged.

Typed source entry points expose object/group/GUI/world/player/calendar,
map/network/file, state/behaviour, query/parser, audio and editor access and
native-method adapters. The remaining registrars preserve873 function entries,
36 variable bindings and56 type/constant declarations. Recovered callbacks
refer to actual Pascal entries. VM/compiler, opaque native engine helpers,
variable factories and native owners remain separate boundaries, with zero
source credit for their models, linkage identities or VMTs.

All bodies pass full MAP/CFG/relocation proof; the network finally uses the old
strict checker unchanged. Independent ABI parsing checks every public interface
and25 byref arguments.16,306 owned CPU assertions cover layouts, representative
real field/string/virtual/reference APIs and all965 original registrar events;
11,036 malformed inputs are rejected. The complete baseline EXE is exact.
A real missing-object fallback edit changes exactly two opcode bytes in the
complete EXE and passes revised CPU expectations. VM/game/network/rendered
behavior is not claimed by these fixture tests.

[API/ownership and supported edits](recovered/pascal-script-gameplay/README.md),
[independent proof/edit obligations](experiments/script-gameplay-59/README.md).


## Числовые script ABI и геометрия построения группы — этап60

**94 новых полных production Pascal-тела /5 558 индексных и полных байт**:
88 числовых script API и шесть настоящих kernels геометрии группы. Уникальные
исходники: **5 005 тел /528 909 indexed /541 258 full bytes =17,646428836%**.
Основная сборка: **4 925 тел /524 083 indexed /536 432 full bytes =17,485415003%**.
Знаменатель2 997 258 и12 349 внеиндексных байт не меняются; experimental Pascal
и штатные DCU остаются отдельными. Повторы API, linkage shims и модели не засчитаны.

Четыре угла, центры первого/последнего рядов, выбор основного/резервного направления
и несимметричные масштабы построения доступны как типизированные editable kernels
за установленными API. Scalar defaults, значения object/group/GUI/map/world
и12-байтные record results включены в `recovered/project.json`. Borrowed-префиксы
группы332 байта и formation76 байт не дают owning lifetime. Два float-запроса
сохраняют стековые аргументы через промежуточный getter; отброшенные результаты
сохраняют исходный порядок вычисления.

Полные Pascal/MAP/index/CFG/relocation proofs используют старые bounds/SEH checkers.
39 189 собственных CPU assertions упражняют все94 настоящих тела;572 отрицательных
случая отвергают повреждения proofs, границ, кода, returns, ABI и serialized PE.
Настоящая source-правка выбора направления меняет ровно один conditional opcode
в полном EXE и проходит revised CPU expectations. Native service/math models
явные и не устанавливаются. VM, игровые кадры, rendering, native allocation/lifetime,
нулевые векторы и особые числовые значения не проверены.

При сверке зависимостей обнаружены три старые векторные реализации set0 с inline
asm, которые прежний ledger классифицирует как Pascal. Метрики выше следуют этому
ledger; исправление исходного baseline требует отдельного аудита/cache epoch.
Новый прирост не содержит inline asm и не учитывает эти зависимости повторно.

Завершён меньший связанный объём, чем запрошенные100–200KB. Фронтир оставшихся
1 777 script-тел /182 440 байт дал307 скомпилированных кандидатов и94 exact API
(шесть camera-event bindings исключены). Три дополнительно обследованных крупных
native-метода содержат72 276 индексных байт и сложные movement/frame/geometry
границы. Зачёт недоказанных тел или ослабление старых checkers не дали бы
пригодного модуля. Claims всех неустановленных кандидатов освобождены;
точный94-body claim сохранён для локальной передачи. Scripting и движение групп
остаются незавершёнными подсистемами.

[API, владение и правки](recovered/pascal-script-numeric/README.md),
[свежие доказательства и ограничения](experiments/script-numeric-60/README.md).

## Script values, managed strings и native views — этап61

Установлены **816 новых полных тел /50 261 indexed +86 outside-index =50 347
full bytes**:755 script API и61 связанный native value service. Уникальный
Pascal: **5 821 тело /579 170 indexed /591 605 full bytes =19,323328189%**.
Main: **5 741 тело /574 344 indexed /586 779 full bytes =19,162314355%**.
Прирост **1,676899353 п.п.**; фиксированный знаменатель2 997 258 сохранён.

Свежие реальные Pascal/MAP/CFG/SEH/relocation proofs дополняют **4 952 rejected
mutations** и **1 777 owned Win32 checks**, в том числе1 270 field-layout checks.
Исходные объявления755 API проверены независимо от byte proof. Existing
stock RTL/DCU getter425DDC исключён из прироста и main-overlap.

Guard GetLightPatternID изменяется в Pascal: `Input0<0` → `Input0<=0`. Два полных
EXE отличаются одним `JL` → `JLE`; baseline byte-exact. Из обоих образов реально
исполнены101 байт getter в owned процессах с пятью explicit callbacks:
540 baseline /492 edited checks,48 →32 item lookups. Выбранное тело не содержит
абсолютных relocations и остаётся неизменным в memory; PE entry игры не вызывается.
Native VM/compiler, owning objects, natural frames/rendering остаются native/
непроверенными. Старые frozen artifacts и checkers не изменены; source commits
остаются локальными, main не затрагивается.

[API, типы и границы](recovered/pascal-script-values/README.md),
[полное evidence и ограничения](experiments/script-values-61/README.md).


## Regex compiler/parser ? increment62

Installed37 complete Pascal bodies /8,255 unique indexed /8,340 owned bytes.
The85 additional bytes are57 cleanup/code bytes and28 dense-case table bytes.
Current total: **5,858 bodies /587,425 indexed /599,945 owned bytes =19.598746588%**;
main: **5,778 bodies /582,599 indexed =19.437732754%**. The fixed denominator
2,997,258 stays unchanged.

Fresh source/MAP/CFG/SEH/relocation proof includes complete typed bit-set/META
identities and native/source class sizes336/20.173 rejected mutations and650
owned source integration checks accompany a real Pascal edit: the complete
baseline EXE is byte-exact and the edited EXE changes only004ACC43. Each full
image's actual72-byte HexDig runs16,166 checks, including all256 byte inputs,
hidden static link, error108 callback, stack and saved registers; no image code
is patched and the PE entry is not executed. Uninstalled support methods and
native construction/matcher/lifetime remain explicit boundaries. This is a
compiler/property increment, not completion of the whole regular-expression
engine. Old frozen reports and checkers are unchanged.

[API and ownership](recovered/pascal-regex/README.md),
[proof and behavioral limits](experiments/regex-62/README.md).


## Environment colours62

Current total: **5,864 bodies /600,701 indexed /613,249 owned bytes =20.041684767%**;
main: **5,784 bodies /595,875 indexed /608,423 owned =19.880670933%**.
Six new source bodies contribute13,276 indexed and28 outside-index cleanup bytes.
Both progress axes advance: actual source integration and a demonstrated edit to
24-hour defaults, with borrowed native layouts and retained lifetime/VFS/rendering
boundaries documented. Strict fresh proof,31 refused corruptions,3,355 source
checks and14,325 mapped checks per complete baseline/edited EXE passed. One Pascal
edit changes exactly one EXE byte. Only external LStrClr is an explicit owned
callback; installed bodies and the installed game remain untouched in memory/disk.

[Usable API/ownership](recovered/pascal-environment-colours/README.md),
[evidence and limitations](experiments/environment-colours-62/README.md).


## FMOD loader62

Current total: **5,866 bodies /604,622 indexed /617,170 owned bytes =20.172504336%**;
main: **5,786 bodies /599,796 indexed /612,344 owned =20.011490502%**.
Two new actual Pascal bodies add3,921 indexed bytes. The226-entry loading API is
installed, with twelve unknown export call signatures explicitly opaque and
external DLL/real audio semantics retained.239 negative controls and466 source
checks accompany a real full-EXE source edit and286,144 mapped checks per image.
Only three retained DLL boundaries use owned callbacks. No old checker or frozen
report is modified, and no installed game, Steam files, audio library or device runs.

[API and ownership](recovered/pascal-audio-loader/README.md),
[evidence and scope](experiments/audio-loader-62/README.md).


## Render settings62

Current total: **5,872 bodies /609,256 indexed /621,844 owned bytes =20.327112314%**;
main: **5,792 bodies /604,430 indexed /617,018 owned =20.166098481%**.
Six real Pascal methods add4,634 indexed /40 outside-index cleanup bytes.
Shader paths/caches, HDR scalar/colour and river properties expose borrowed
views and explicit retained native boundaries.48 negative controls,3,605 source
checks and253,520 mapped checks per complete EXE passed.
[API](recovered/pascal-render-settings/README.md),
[evidence and limits](experiments/render-settings-62/README.md).


## Scene profiles62

Current total: **5,883 bodies /615,729 indexed /628,385 owned bytes =20.543076372%**;
main: **5,803 bodies /610,903 indexed /623,559 owned =20.382062538%**.
Eleven actual Pascal readers contribute6,473 indexed /68 outside-index cleanup
bytes.104 negative controls,297,792 source CPU checks and411,095 mapped checks
per complete baseline/edited EXE passed. The edit changes one fallback-field
offset byte. Read-only native flag data and parser/state/list/conversion services
remain explicit boundaries. No installed function or old checker is patched.
[API and limits](recovered/pascal-scene-profiles/README.md),
[evidence](experiments/scene-profiles-62/README.md).


## Scene resource parameters62

Current total: **5,894 bodies /629,576 indexed /642,360 owned bytes =21.005065296%**;
main: **5,814 bodies /624,750 indexed /637,534 owned =20.844051463%**.
Eleven actual Pascal bodies add13,847 indexed /128 outside-index cleanup bytes.
The task62 total is73 functions /50,406 new indexed /50,755 owned /349 outside.
94 negative controls and151,070 owned source checks passed. A genuine Pascal
default-field edit changes one complete-EXE byte; each mapped image passes
508,213 checks of the whole6235-byte reader.112 explicit service/RTL callbacks
and four global-cell redirections model retained dependencies; the selected
target body is unchanged. No old checker/frozen report or installed game changes.
[API and boundaries](recovered/pascal-scene-resource-parameters/README.md),
[evidence and limitations](experiments/scene-resource-parameters-62/README.md).

The earlier render/profile main-owned byte lines had an arithmetic typo of40
bytes; they are corrected above to617,018 and623,559. Evidence and coverage are
unchanged by that documentation correction.


## Validation flow63 maintenance

Zero source credit;5894 bodies /629576 unique indexed bytes =21.005065296% unchanged.
Versioned opt-in orchestration preserves old source/checkers/evidence and every
required obligation. It bounds discovery, records phases, scopes edit workspaces,
shares only authenticated artifacts and one immutable archive, and removes each
independent verifier snapshot immediately. Original53 remains unchanged; separate epoch62 certification requires a complete fresh graph.
See [workflow](../RECOVERY_WORKFLOW.md) and [audit](experiments/validation-flow-63/README.md).


Validation flow63 v2 adds append compatibility without changing v1 evidence.
The unchanged v1 verifier is freshly replayed at its immutable checkpoint; the
current prefix is audited independently. Use [v2](experiments/validation-flow-63-v2/README.md).
Coverage remains21.005065296% /629576 indexed bytes /5894 bodies, zero new credit.


## Typed profile readers64

Eight new installed source bodies /2,975 indexed +60 outside-index =3,035 owned
bytes. Current total: **5,902 bodies /632,551 indexed /645,395 owned =21.104322684%**;
main: **5,822 bodies /627,725 indexed /640,569 owned =20.943308851%**.
The eight readers have fresh complete Pascal/MAP/CFG/SEH/relocation proofs,
corruption refusals and owned source CPU tests. Actual source edit -> full EXE
-> mapped behavior is demonstrated for SeasonalTextures only. Native parser,
setter internals, object lifetimes and game behavior remain explicit boundaries.
The rejected camera-preset helper has zero credit. Smaller delivery is intentional:
measured yield did not support scaling to the requested byte checkpoint.
[API](recovered/pascal-scene-profile-readers/README.md),
[reproduction and limitations](experiments/scene-profile-readers-64/README.md).


## Script object PFX/state API65

Eleven complete callbacks add1,477 unique indexed/owned bytes, with no new
outside-index credit. Total: **5,913 bodies /634,028 indexed /646,872 owned =21.153601058%**.
Main build: **5,833 bodies /629,202 indexed /642,046 owned =20.992587225%**.
Typed stdcall PFX lookup/scaling, direction snapshots and byte-sized state tags
are integrated.83 negatives and21,594,770 source checks passed. A Pascal guard
edit changes one complete-EXE byte; each image executes24,576 PFX lookup calls
and22,880,743 mapped checks with14 explicit service models. Other callbacks have
source CPU tests and strict complete-body proofs. Native engine/PFX creation,
rendering, owning lifetimes and exceptional scaling inputs remain boundaries.
The smaller increment stops before20–50k because measured family yield did not
justify scaling; the refused visual-transition body has zero credit.
[API](recovered/pascal-script-object-api-65/README.md),
[evidence and limitations](experiments/script-object-api-65/README.md).


## Project options66

Six complete callbacks add4,359 unique indexed /4,420 owned /61 outside-index
bytes. Current total: **5,919 bodies /638,387 indexed /651,292 owned =21.299033984%**.
Main build: **5,839 bodies /633,561 indexed /646,466 owned =21.138020150%**.
The 31-key string dispatcher and four remaining conversion wrappers expose
borrowed typed views and explicit retained graphics/audio/resource boundaries.
Fresh strict Pascal/MAP/CFG/SEH/relocation and negative checks are mandatory.
A Pascal DOF fallback edit changes exactly two bytes of the complete EXE;
baseline and edited images execute both complete dispatch callbacks in owned
mapped fixtures with explicit entry models and stack/FS/nonvolatile guards.
Only DOF/SSAO/FXAA, unknown-key paths and source conversion wrappers have the
stated behavior checks. Native graphics/audio services and owning lifetimes
remain unexecuted boundaries. The smaller coherent API closes before20–50k;
accepted siblings and native boundaries receive no new source credit.
[API](recovered/pascal-project-options-66/README.md), [evidence](experiments/project-options-66/README.md).


### Archive file-loading template transfer (batch70)

Nineteen complete filename-loading methods add **1,874 indexed /2,007 owned bytes**,
including133 separately owned finally-epilogue bytes. Total: **5,938 bodies /
640,261 indexed /653,299 owned =21.361557797%**. Main build: **5,858 bodies /
635,435 indexed /648,473 owned =21.200543964%**. The fixed denominator is unchanged.
Address-qualified borrowed views expose the exact managed filename fields and
retained class-specific stream loaders; native class names and owning types remain
unresolved. Views cannot be allocated, copied or destroyed as native objects.
No facade bodies, source VMTs or identity data are installed or credited.

All nineteen complete source/MAP/CFG/SEH/HIGHLOW proofs,157 corrupt-input refusals
and29,013 source CPU checks pass. An actual Pascal open-mode edit changes one byte
in the complete EXE; each owned mapped image passes256,092 checks across all nineteen
wrappers. Native filesystem/decoder/owning lifetime and mapped exception unwinding
are outside this behavior claim; source fixtures separately check open/load exceptions.
This is the full small template family, not a20–50k mass-recovery claim.
[API and ownership](recovered/pascal-archive-loaders-70/README.md),
[proofs and limits](experiments/archive-loaders-70/README.md).


### Additional Script API declaration catalogs (batch71)

Two complete registration bodies add **5,543 unique indexed/owned Pascal bytes**
and expose325 ordered declarations. Total: **5,940 bodies /645,804 indexed /
658,842 owned =21.546493495%**. Main build: **5,860 bodies /640,978 indexed /
654,016 owned =21.385479662%**. No outside-index increment; the denominator remains fixed.
The increment recovers declaration registration only. All325 retained native
handlers, linkage cells, source registrar VMTs and fixture code remain uninstalled
and receive zero source credit. Existing registrar ABI and native callback boundaries
are explicit; script declarations do not establish native callback signatures.

Complete Pascal/MAP/CFG/HIGHLOW proofs,58 corruption refusals, an independent
native argument/CALL oracle and3,275 actual source CPU checks pass. Source fixtures
check exact declarations/handler identities/order/status and first/last registration
abort propagation. A real Pascal completion-status edit changes two full-EXE bytes;
both full images pass247271 mapped checks across all325 registrations.
The only receiver is an owned recording registrar VMT. Native callbacks, VM,
platform/Steam/camera APIs, native owning lifetime, PE entry and game are not executed.
This completes the selected bounded catalog family, not the Script API implementation.
[API and ownership](recovered/pascal-script-registry-71/README.md),
[proofs and behavior limits](experiments/script-registry-71/README.md).


### XGroup cached contact queries (batch73)

The connected table-reader and selector family adds **23 complete source bodies /
1,479 unique indexed and owned bytes**. Total **5,963 bodies /647,283 indexed /
660,321 owned =21.595838596%**; main build **5,883 bodies /642,457 indexed /
655,495 owned =21.434824763%**. The fixed denominator and outside-index total are unchanged.
One existing 47-byte friend-handle method is freshly re-proved as a zero-credit
alias and is not installed twice. TXGroup native identity and borrowed prefix
extents are checked; source VMTs and owning lifetime remain native boundaries.

All 23 full Pascal/MAP/CFG/relocation proofs pass, with89 negative checks and
303,271 owned source CPU assertions. A freshly compiled nested-if
equivalent is refused for register-byte differences: the accepted combined `and`
form reproduces native allocation without register normalization. A real Pascal
distance-fallback edit changes exactly three complete-EXE bytes; both owned images
pass698,876 mapped assertions on actual installed functions, with no entry patches
or service models. Stack/FS/four nonvolatile registers are checked around all ten
selectors. Finite stable buffer fixtures do not establish negative-index safety,
nonfinite behavior, native production/geometry, owning lifetime or game execution.
This completes the selected pure cached-contact API, not the whole XGroup subsystem.
[API and ownership](recovered/pascal-group-contacts-73/README.md),
[proof and behavior scope](experiments/group-contacts-73/README.md).


### XGroup enemy/friend contact production (batch74)

Three complete Pascal bodies add **922 unique indexed and owned bytes**: enemy
producer390, nested player visitor360 and friend producer172. Total **5,966 bodies /
648,205 indexed /661,243 owned =21.626600046%**; main build **5,886 bodies /643,379
indexed /656,417 owned =21.465586212%**. The denominator and outside-index total are
unchanged. Two existing20-byte count helpers are freshly proved zero-credit aliases.
The large24432-byte state updater is separate and contributes no credit here.

The increment integrates editable table production with typed borrowed layouts,
timestamp caching, first-minimum ordering, raw distance/quarter lanes and explicit
native player/geometry/container boundaries. The nested Pascal visitor has its own
MAP/CFG/body proof and real parent static-link context. Full strict proofs,
29 negative cases and176,449 source checks pass. Retained clock-cell identity and
HIGHLOW controls are fresh; a compiled packed-lane mutation is refused for changed
stack offsets. Historical checkers and frozen evidence are preserved.

A real Pascal enemy-threshold edit (`<=` to `<`) changes one complete-EXE byte;
both owned images pass240 table/cache/guard/ABI scenarios (419,426/419,309 assertions).
All three installed bodies execute; no installed source entry is replaced.
There are twelve explicit native service models (eleven entry callbacks and one
owned virtual Clear) and one owned clock-cell redirect. Native geometry/discovery,
collection allocation, owning lifetime, nonfinite inputs, native exception
unwinding, PE entry and game execution are not established. This closes the selected
contact production family, not the full XGroup updater or subsystem.
[API and ownership](recovered/pascal-group-producer-74/README.md),
[proof and behavior scope](experiments/group-producer-74/README.md).


### Group contact distance and real native geometry pilot (batch75)

One complete Pascal body adds **514 unique indexed and owned bytes**. Total
**5,967 bodies /648,719 indexed /661,757 owned =21.643749053%**; main build
**5,887 bodies /643,893 indexed /656,931 owned =21.482735220%**. Four existing232-byte
corners are freshly re-proved zero-credit dependencies. The denominator and13,038
outside-index bytes are unchanged. Quarter298 and plane77 remain deferred for
strict stack-frame mismatches; no unproved body or placeholder receives credit.

The distance API reuses existing typed borrowed views, with fresh size/offset,
native TXGroup432-byte ownership-boundary, full Pascal/MAP/CFG/SEH/HIGHLOW and
10 negative controls. Fresh source CPU passes970 finite scenarios /1,363,382
assertions using eight source-only bridges to real native helpers, no geometry
result models. Owned full-image execution patches no function entry or clock cell.
A real Pascal overlap-class edit changes exactly two complete EXE bytes; the
altitude-overlap result changes0→5. Both complete images pass970 scenarios.

This is a bounded real-native pilot, not whole-subsystem completion: only scalar,
finite, precomputed/zero-grid frames are established. Active grid recomputation,
owning lifetime, nonfinite/degenerate inputs, exception unwinding, natural frames,
PE entry and installed game execution are excluded. Prior producer tests retain
their explicitly documented service models.
[API/ownership/commands](recovered/pascal-contact-geometry-75/README.md),
[proof and exact behavior scope](experiments/contact-geometry-75/README.md).


### Sequential serializers and persistent-list fixups (batch76)

26 complete Pascal methods add **3,842 unique indexed and owned bytes**. Total
**5,993 bodies /652,561 indexed /665,599 owned =21.771932880%**; main build
**5,913 bodies /647,735 indexed /660,773 owned =21.610919047%**. The fixed denominator
and13,038 outside-index bytes are unchanged. Two exact empty base filer methods
are fresh zero-credit dependencies. No aliases, unproved helpers or placeholders
earn source credit.

This sequential mixed queue delivers list owner-reference fixups, face material
versions and index-mode extension, movement/state/physical serializers, an animated
sprite writer, decal-child export and particle-effect scale. Fresh full
Pascal/MAP/CFG/SEH/HIGHLOW proofs and119 negative controls pass. Source CPU passes
114 scenarios /273,408 assertions using real pinned RTL streams
and31 explicit retained object/accessor/error/factory/registry boundary models.
Additional virtual filer/capacity/index-list callbacks are explicit owned models.
The selected26 source entries are never replaced by models in mapped execution.

Actual Pascal `Count>0`→`Count>=0` changes exactly one full EXE byte at004A9591.
Both images pass114 scenarios; empty records gain one zero-byte raw read while
positive payloads and other serializers retain expected wire behavior. Baseline
matches the pinned complete EXE SHA. These are owned-buffer tests, not natural
engine/lifetime/factory semantics, full native exception unwinding, rendered game
frames or PE-entry execution.

The39-member reserved queue was reviewed;13 methods /8,857 bytes remain deferred
for native global/RTTI identity, nested owning factories/child layouts or two-frame
finally ownership. Per-VA reasons are recorded without accepting those bodies.
This bounded increment does not complete the corresponding subsystems.
[API/types/ownership/edit commands](recovered/pascal-recovery-queue-76/README.md),
[proof scope and deferred queue](experiments/sequential-recovery-76/README.md).
### Validation checkpoint76 (opt-in)

See [commands, certification and preservation scope](experiments/validation-cutoff-77/README.md).
Same-HEAD execution:2976.714s explicit certification ->349.682s authenticated reuse
(8.513x), with the existing warm artifact cache in both. The historical verifier
set becomes57; the maintenance audit and all newly appended obligations stay
fresh. Outer guarded setup/check/worktree time is additional. Coverage unchanged.


### Default editor keys and live-manager readers (batch78)

Three complete Pascal bodies add **2,666 unique indexed=owned bytes**. Total
**5,996 bodies /655,227 indexed /668,265 owned =21.860880845%**; main build
**5,916 bodies /650,401 indexed /663,439 owned =21.699867012%**. The fixed denominator
and13,038 outside-index bytes remain unchanged. Carrier stubs/VMTs, runtime
aliases, models, DCUs and other unproved library candidates earn no source credit.

This bounded source increment supplies82 default editor command/key/modifier
entries and the FireFX/FountainFX manager-rebinding readers. Complete fresh
Pascal/MAP/CFG/finally/relocation proofs and34 corrupt-input refusals pass.
Source CPU checks129 scenarios /255,641 assertions. The actual Pascal first-key
edit changes one byte at008A7EC2; both complete EXEs pass129 mapped scenarios /
255,799 assertions. Baseline equals the pinned full EXE SHA.

Borrowed Fire/Fountain prefixes are24/48 and260/296 bytes. The manager reference
is the proved pointer-to-live-variable8FBFA0 ->8F4D4C, published by native
constructor76072C. Native lookup/kind/base/setter/completion/collection behavior
remains explicit retained boundaries; fixtures use owned models for them and real
Delphi streams. No PE entry, game, Steam, real helper lifecycle, native game
exception unwinding or rendered frames are tested. This is an integrated source
increment, not completion of these subsystems or their owning data/lifecycle.
[API/types/edit scope](recovered/pascal-native-tools78/README.md),
[proof and behavior scope](experiments/native-tools-78/README.md).


### Selected SynEdit 2.0.6 source (batch78)

**169 complete Pascal entries /14,648 new unique indexed bytes /14,840 full
bytes** are installed in the main build. The192 outside-index bytes are separate;
the fixed2,997,258-byte denominator is unchanged. Combined with the three
native-tools entries, this source task adds172 bodies /17,314 indexed bytes.
Total **6,165 bodies /669,875 indexed /683,105 full =22.349594196%**; main build
**6,085 bodies /665,049 indexed /678,279 full =22.188580362%**. Total outside-index
ownership is13,230bytes. Stock DCUs, aliases, imports, VMTs and models earn no
source credit; the shared coordinate alias is counted once.

Official upstream source supplies selected coordinate/tab/text-buffer/undo,
word-wrap, highlighter/search and editor/caret/selection/scroll methods. A minimal
fresh ABI closure replaces the broad discovery survey in routine validation;
old experiment build/verify entry points are not nested. Complete strict
Pascal/MAP/CFG/SEH/case-table/HIGHLOW proof and corrupt-input controls remain
mandatory. Native static character-table ownership has an independent unit-root
and full writer proof plus compiler BSS extents.

The real Pascal tab-policy edit changes one byte at008A30B5. Both complete EXEs
pass66,101 owned scenarios each, with explicit stack/FS/EBX/ESI/EDI/EBP checks,
guarded data and an unchanged complete CODE section; no selected or dependency
entry is patched. Full baseline SHA remains pinned. Native editor objects,
framework lifetime and initialization remain native. Interactive editor windows,
gameplay and exception unwinding are untested: this does not complete SynEdit.
[Installed API, ownership and edit scope](recovered/pascal-synedit78/README.md),
[proof and behavior evidence](experiments/synedit-78/README.md).


## Script API state/property callbacks, batch80

502 complete callbacks are installed in
[`recovered/pascal-script-state-80`](recovered/pascal-script-state-80/README.md):
50,560 indexed /50,965 full bytes, including405 outside-index continuation bytes.
Objects201 /21,288 indexed bytes; groups76 /6,378; players/armies91 /11,782;
GUI79 /8,494; scalar/vector/string/stream/regex utilities55 /2,618.

Unique Pascal source union: **6,667 bodies /720,435 indexed /734,070 full =
24.036469333%**. Main build: **6,587 bodies /715,609 indexed /729,244 full =
23.875455500%**. Outside-index total13,635; fixed denominator2,997,258 unchanged.

Whole bodies use existing strict native/MAP/CFG/SEH/HIGHLOW and class/global
checkers. Two fresh qualification compiles agreed.163 actual-source layout
assertions and2,285 corruptions pass; the exact full baseline and one-byte Pascal
edit execute12 selected installed callbacks in owned fixtures,4,626 calls and
387,265 checks per image. Context/Resolve are explicit models. No natural GUI,
VM/compiler, native owning lifetime or game execution is claimed. SynEdit79 and
unmatched methods remain deferred, with zero added credit.

[Proof and editing commands](experiments/script-state-80/README.md).


## Map, track, terrain and region source increment 81

308 complete installed Pascal bodies: **50,112 indexed /50,453 full bytes**,
including341 separately owned outside-index continuation bytes.168 registered
stdcall callbacks and140 native methods/helpers cover connected graph paths,
height/tile/pattern grids, water, AI regions, profile catalogs and resource APIs.
The existing catalog was overlaid with accepted/claimed intervals; no global
rescan, checker weakening, partial-body credit or denominator change was used.

Current unique Pascal union: **6,975 bodies /770,547 indexed /784,523 full bytes
= 25.708397475%**. Main build: **6,895 bodies /765,721 indexed /779,697 full bytes
= 25.547383642%**. Outside-index total13,976 bytes, separate from the fixed
2,997,258-byte denominator. This is an editable increment, not subsystem closure.

Two fresh source qualification compiles agree. Full native/MAP/CFG/SEH/HIGHLOW
proof, 1403 corrupt-input refusals and 117 real-source layout tests
accompany the exact full baseline and one-byte Pascal edit. Both full images
execute twelve installed bodies in owned CPU fixtures (4,424 calls and
293,787 checks per image). Context/lookups/math/string/range helpers are explicit
models; natural game/VM/GUI, driver calls and native owning lifetimes remain
untested. Fresh camera_contract also passed105 actual layout checks.

[API, types, ownership and editing](recovered/pascal-script-map-81/README.md)
and [proof scope](experiments/script-map-81/README.md). Unmatched methods
and SynEdit79 remain native/deferred with zero added credit. No source push.


### Asset resources88 — 11 ноября 2026

[Редактируемый модуль](recovered/pascal-assets-88/README.md) и
[полное доказательство](experiments/asset-resources-88/README.md):190 тел,
25 539 новых indexed bytes. Уникальный итог26,760525787%; актуальные две оси
и оставшиеся native-зависимости приведены в [PROGRESS](../PROGRESS.md).
