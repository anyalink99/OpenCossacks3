# Как продолжить работу

Цель — редактируемый проект Cossacks 3 с проверяемым исходным поведением.
Прочитайте [направление](DEVELOPMENT_DIRECTION.md), [текущий прогресс](PROGRESS.md) и
[руководство камеры](decomp/recovered/CAMERA.md). Активная сборка находится в
`decomp/recovered/`; `decompiled/` — справочный псевдокод.

Подписки ChatGPT самой по себе недостаточно. Нужны доступ к этому закрытому
Git-репозиторию и право записи, Windows x64, Python >=3.10, Git с настроенной
авторской идентичностью, а для анализа — uv, Ghidra 12.1 и JDK >=21.
NASM, Delphi 7/DCU и исходные артефакты уже входят в разрешённый закрытый снимок.
Не переносите их в публичный репозиторий. Для запуска игры нужны собственные
легальные игровые assets; они не заменяются подпиской или этим снимком.

Codex CLI работает с установленными локальными инструментами и поддерживает
вход через ChatGPT; доступность модели и квота зависят от аккаунта, конкретная
модель не гарантируется. См. [официальный CLI quickstart](https://learn.chatgpt.com/docs/codex/cli).
Нативный Codex Windows исполняет PowerShell; Windows и WSL не разделяют
авторизацию и настройки автоматически. См. [официальную Windows-инструкцию](https://learn.chatgpt.com/docs/windows/windows-app).
Рабочий агент читает [AGENTS.md](AGENTS.md) и repo-owned skill; личный каталог
предыдущего автора `C:/Users/.../.codex/skills` не является требованием.

## Продуктивность восстановления

Перед первой строгой пробой VCL142 используйте `tools/recovery.py prepare-bindings`
из Python-окружения, в котором создан сохранённый носитель. Передайте
`--forecast ФАЙЛ --carrier КАТАЛОГ --receipt SHA256`. Для каждой привязки
команда показывает, сколько тел и байтов она открывает сама и сколько зависит
от неё при наличии остальных свидетельств. С флагом `--verify` те же привязки
сразу поступают в строгую проверку на этом DLL/MAP. [Пример и границы проверки](decomp/experiments/first-trial-bindings-20261119/README.md).

Если для оставшихся пар есть принятые свидетели на этом профиле VCL142,
передайте `--accepted-witnesses REV`. Команда читает закреплённые Git-объекты
локально, подтверждает обе стороны и переиспользует один replay для нескольких
потребителей. Для проверенного профиля конструктора запись прогноза может
содержать `"verification_profile": "constructor"`.
[Условия и замеры](decomp/experiments/witness-preparation-20261120/README.md).

Когда у потребителей ещё открыты привязки, используйте ту же команду с
`--last-dependency`. Она проверяет готовые тела, затем ищет независимые свидетельства
на одном носителе и проверяет каждого следующего потребителя при закрытии его последней
пары адресов. В JSON поля `ready` и `blocked` отражают исходный план, `verdicts` —
итог по каждому телу, `queue.remaining` — пары, для которых ещё нужно свидетельство.
Отказ строгой проверки сохраняется отдельно в `verdicts`. Код выхода 2 означает, что
хотя бы одно тело осталось без полного доказательства. [Замер штатной очереди](decomp/experiments/queued-prebind-20261119/README.md).

Для двух уже выбранных связанных семейств из одного прогноза на одном носителе
передайте оба ранга в **одной** команде, например `--last-dependency --rank 26 --rank 39`.
CLI один раз открывает носитель, проверяет его квитанцию и строит общий план.
Один `--rank` проверяет одно семейство. Без фильтра команда берёт весь прогноз.
При разных носителях или квитанциях используйте отдельные вызовы.
[Сравнение полных последовательностей и контроль подмены MAP](decomp/experiments/shared-carrier-sequence-20261119/README.md).

Для списка отказов VCL142 используйте `python tools/recovery.py review-refusals --list names.txt`.
Команда группирует общие привязки и показывает следующую проверку для каждого тела.
Опция `--replay` запускает совместимый строгий verifier на сохранённых DLL/MAP.
Примеры возобновления и сравнение рейтингов приведены в [описании пакетной диагностики](decomp/experiments/precompile-ranking-20261118/README.md#batch-review-through-the-recovery-cli).

Один список может включать Forms, Graphics, ActionDispatch и ActionFamily.
`review-refusals --archive-index` показывает исходные запуски, артефакты и пробелы в описи.
Для повтора по нескольким семействам используйте `--previous-review SHA256` из предыдущего отчёта.
Рабочая команда с claim может связать новую пробу с этой диагностикой и записать, какой факт изменился.
[Смешанный повтор, журнал и примеры команд](decomp/experiments/shared-batch-proof-20261118/README.md#mixed-archive-reviews).

Для отбора одной или нескольких функций используйте [банк наблюдений](decomp/experiments/recovery-knowledge/README.md).
`tools/recovery_knowledge.py --candidate VA [VA ...]` дополняет обычные карточки
каталога принятыми аналогами и отложенными попытками. Там же описаны поиск
общей зависимости, проверка затронутых потребителей и сохранение черновика для другого клона.

Для проверки layout перед assertions доступен [fresh carrier observer](decomp/experiments/batch-carrier-20261118/README.md):
одна компиляция, наблюдение metadata и тот же carrier в неизменённом строгом proof.
После интеграции или изменения policy используйте выборочно [finalization preflight](decomp/experiments/batch-finalization-20261118/README.md):
layer/ledger/ownership/catalog и настоящий audit checkpoint в чистом snapshot.
Это не publication receipt; автоматический повтор перед каждым обычным checkpoint
дублирует уже имеющиеся проверки. [Результаты и ограничения](decomp/experiments/batch-finalization-20261118/RESULTS.md).

Для широкого поиска по сохранённым Delphi DLL/MAP используйте `tools/recovery.py scan`.
Два процесса проверяют отдельные сборки. Очередь показывает готовые тела и уникальные
байты, для которых осталась одна привязка. Команда `accept-batches` запускает свежие
проверки подготовленных экспериментов в отдельном клоне и объединяет упаковку,
ledger и preflight. [Команды и воспроизводимые замеры](decomp/experiments/recovery-stream-pipeline-20261121/README.md).

Носители для `scan` пересобираются командой `python tools/recovery_carriers.py --out .local/carriers --match glscene`
(профили компилятора legacy и текущий). Версионированный вход сканера
`python tools/recovery_scan_frames.py` (аргументы как у `recovery.py scan`, закреплённые модули сканера
не меняются) принимает legacy-слои и вложенные каталоги исходников, пробует границы с кадрами Delphi (`decomp/toolchain/c3/d7_frames_bounds.py`: try/finally с любым
регистром, конструкторы, вызовы через процедурные переменные) и правила привязки форка OSW
(`tools/recovery_osw_bindings.py`). Отказы с кадрами исключений пересматривает
`python tools/recovery_frame_review.py --scan SCAN.json --out REVIEW.json`: границы с кадрами либо
версионированные профили исключений v1–v4 и `d7-except-sparse-case-v6` (двухуровневые таблицы case,
рекурсия). Это только обнаружение: каждое готовое тело получает свой эксперимент со свежей компиляцией.
Слоты штатного DCU заменяются доказанным Pascal по общему правилу `tools/recovery_dcu_retirement.py`:
то же VA, размер, смещение, хеш, имя процедуры и link proof в новом слое `recovered_pascal`.

Для небольших library batches доступен [preparation preflight](decomp/experiments/batch-preparation-20261118/README.md):
до компиляции проверяет явные пути unit-файлов, loaded helper pins и совместимость
pin manifest с выбранным checkpoint. Отказ не разрешает запуск producer; `READY`
не заменяет native/ABI/ownership proofs и общий checkpoint. Начальный recipe —
проверенная пара TBasicAction; другие схемы требуют явной поддержки.

Версионированный маршрут [Process123](decomp/experiments/validation-process-123/README.md)
добавляет ранний preflight, точное возобновление проверок, однократный producer,
краткую диагностику и измеряемый пул owned workers. Для sharded manifest
`tools/recovery_fast_validate.py` запускает [приёмку и учёт времени](decomp/experiments/recovery-iteration-126/README.md)
на основе этого маршрута. Старые
source-checkers и frozen proofs не меняются; полный EXE итогового дерева обязателен.
Кэш сертификатов консервативно привязан к HEAD/base и полному набору входов.
Переиспользование явно отличается от нового исполнения. Benchmark запускается
только после коммита входов и сам создаёт чистый snapshot; см. команды в руководстве.

При наличии новых групп посмотрите `process-state/logs-<nonce>/proof-queue.json`.
В начале каждой рабочей очереди идут группы с конфликтом перегрузки, затем со
свидетельствами различий в составе исходников. Причина и имя verifier записаны
до старта первой группы. Результат каждого verifier остаётся в его обычном журнале.
[Проверка очереди на публикации 711 функций](decomp/experiments/publication-711-review/README.md).

Для побайтного восстановления исходников действует быстрый порядок из
[AGENTS.md](AGENTS.md) и repo skill: одна связная группа, факты ABI до генерации,
исходный пробный перенос и не более одной адресной корректировки. При неудаче
сохраните причину и переходите дальше; возвращайтесь с новыми фактами.
Журнал кандидатов полезен, но отдельные pilot/build/behavior и подробная фазовая
инструментация не являются обязательными воротами для каждого шага этого режима.
Неизменные старые suites не повторяются. Новые тела всегда требуют полного
строгого proof; общий EXE проверяется перед публикацией завершённой пачки.

Для новых проб используйте [сохранение попыток и компактные отчёты](decomp/experiments/attempt-workflow-20261117/README.md):
одна спецификация файлов на workload, затем `run --capture-spec SPEC` для каждой
пробы. Отказ сохраняет доступные исходники, DLL/MAP, лог и сведения о недостающих
артефактах без второй компиляции. Новые producers могут сохранить доступные
байты/CFG через failure hook до повторного выбрасывания исходной ошибки.
`catalog --evidence` теперь выводит краткий текст; для машинного JSON нужен
`--format json`. Необязательные `investigate` и `measure` разделяют время
исследования и полный ход партии; сами отчёты не устанавливают ускорение.

## Чистый checkout и инструменты

Установите Python/Git, [uv](https://docs.astral.sh/uv/getting-started/installation/),
[Ghidra](https://github.com/NationalSecurityAgency/ghidra/releases) и JDK.
Проверенное окружение и хеши описаны в `recovery/toolchain-lock.json`.
Не подменяйте версию binary/index ради прохождения проверок.

Из корня checkout:

```powershell
python tools/recovery.py setup --install-rpc --uv C:/Tools/uv.exe --ghidra-install C:/Tools/ghidra_12.1
& ".\.local\recovery-venv\Scripts\python.exe" tools/recovery.py doctor
& ".\.local\recovery-venv\Scripts\python.exe" tools/recovery.py ghidra-init
```

`setup` создаёт отдельный core venv, устанавливает точные версии зависимостей,
материализует `decomp/game/cossacks.exe` из уже включённого закреплённого EXE
и устанавливает RPC из commit/hash-проверенного архива. Можно явно передать
`--reference-exe PATH`. Изменённый существующий binary/tool не перезаписывается.
RPC upstream не содержит lockfile: repo-owned `tools/ghidra-rpc.uv.lock` фиксирует
проверенное разрешение зависимостей с публичного PyPI. Исходники RPC, lockfile
и runtime-пути проверяются отдельно. Конфигурация — только локальные пути в
`.local/recovery-config.json`, без учётных данных.
Исторический `decomp/reference/native_ranges.json` закреплён вместе с завершающим
CRLF и хранится без Git newline conversion. Исправление checkout сохраняет его
прежние байты/hash, состав, знаменатель и все frozen proofs.
Последующие `python tools/recovery.py ...` автоматически используют настроенный
core venv; guarded `run -- ... python ...` также выбирает этот интерпретатор.
Прямые вызовы других Python-скриптов выполняйте из venv, как в команде сборки выше.

`ghidra-init` создаёт и анализирует **новый** локальный проект. Это может занять
несколько минут. Существующий проект не переимпортируется и не анализируется
повторно. Для существующей собственной базы передайте `--ghidra-project PATH`
при setup. Все RPC-команды выполняются через `uv run --frozen` из настроенного
каталога RPC. Не используйте старые абсолютные пути из исторических отчётов.

`doctor` разделяет build-ready, analysis-ready и требования runtime. Он не
авторизует Git/Codex и не обещает возможность запуска игры. Запись на remote
подтверждается фактическим успешным claim/push, а не наличием настроенного URL.

### Компиляторы Borland C/C++ для C-слоёв

Без них полная смешанная сборка, а значит и checkpoint, останавливается. В снимок
они не входят. `setup` и `doctor` их не устанавливают и не проверяют. Сборка ищет
их по переменной окружения, а без неё — в `.local/tools/…` этого checkout или
любого родительского каталога. Каждый запуск сверяет закреплённые SHA-256
компиляторов и заголовков. Копия с другими байтами отвергается; не подменяйте её
другой версией.

| Компилятор | Слои | Откуда взять | Куда положить |
|---|---|---|---|
| Borland C++ 5.0 (`bcc32.exe`, `tlink32.exe`) | zlib 1.0.4 (OMF Borland 5.0) | Официальной загрузки у правообладателя нет. Проект закрепил архив GitHub [earthsiege2/borland-cpp-ide @ 68856aab](https://codeload.github.com/earthsiege2/borland-cpp-ide/zip/68856aab0269a3f2ccc314c2b54380ed3979bf12): zip 119 МБ, SHA-256 `4b11deed…7745`, в комментарии zip — коммит. | `.local/tools/bc50` (каталоги `Bin`, `Include`, `Lib`) или `COSSACKS_BC50_ROOT` |
| Borland C++ 5.6 из C++Builder 6 (`bcc32.exe` + `Include`) | ядро JPEG 6b, zlib на BCC 5.6 | Официальный образ Embarcadero [bcb_6_ent_en_disk1.iso](https://altd.embarcadero.com/download/C++Builder6/english/ent/bcb_6_ent_en_disk1.iso): 659 МБ, проверенная копия имела SHA-256 `93a7052c…0a04`. Закреплены `bcc32.exe` (`b6132ef6…`) и заголовки. | `.local/tools/bcb6/Install/program files/Borland/CBuilder6` (из образа нужны только `Bin` и `Include`) или `COSSACKS_BCB6_ROOT` |

Распакуйте Borland C++ 5.0 проверяющей функцией проекта: она сверяет хеш архива,
коммит, `bcc32.exe` и `tlink32.exe` и извлекает только `Bin`, `Include` и `Lib`.
Из образа C++Builder 6 достаточно извлечь два каталога:

```powershell
& ".\.local\recovery-venv\Scripts\python.exe" -c "import sys; sys.path.insert(0,'decomp/experiments/zlib-104'); from pathlib import Path; from compare_bc50_source import extract_tools; extract_tools(Path(r'PATH_TO_ZIP'), Path('.local/tools/bc50'))"
& "C:\Program Files\7-Zip\7z.exe" x -o".local\tools\bcb6" PATH_TO_ISO "Install\program files\Borland\CBuilder6\Bin\*" "Install\program files\Borland\CBuilder6\Include\*"
```

Держите checkout на коротком пути (например, `C:\ni24`). На длинном пути
`DCC32.EXE` падает с 0xC0000005 без вывода, когда у носителя длинные пути поиска
(носитель Dialogs).

Точные команды общей сборки:

```powershell
& ".\.local\recovery-venv\Scripts\python.exe" decomp/decomp.py mixed build --project recovered
& ".\.local\recovery-venv\Scripts\python.exe" tools/recovery.py ledger --check
```

## Синхронизация и одна работа на диапазон

### Хранение manifest основного проекта

В Git хранится `decomp/recovered/project-manifest.json` и каталог
`decomp/recovered/project-manifest/`: отдельные Pascal-слои, базовые параметры
и общие списки библиотек. Каждая часть закреплена SHA256; предел части — 10 MiB.
Полные proofs, порядок слоёв и все значения прежнего manifest сохранены.

`project.json` теперь генерируется локально для неизменённых исторических
сборщиков и исключён из Git. `setup`, `doctor`, guarded `run`, `ledger`,
`preflight` и основные команды сборки подготавливают его автоматически.
Перед прямым запуском исторического скрипта выполните:

```powershell
python tools/project_manifest.py materialize
```

Если recovery-скрипт изменил `project.json`, сохраните изменения в частях:

```powershell
python tools/project_manifest.py pack
python tools/project_manifest.py check
```

Просмотрите diff частей и индекс, добавьте их в commit. Не добавляйте
`project.json` с `git add -f`. Автоматическая подготовка откажет, если обнаружит
несохранённые изменения этого файла; она не выбрасывает ручные правки.
После обновления ветки неизменённая локальная копия обновляется из частей.
Не редактируйте SHA256 вручную: `pack` вычисляет ссылки и общий digest.

`recovery_fast_validate.py` выбирает версионированный маршрут
[iteration126](decomp/experiments/recovery-iteration-126/README.md) с проверкой хранения manifest121.
Обычный `recovery.py validate --claim WINDOW_UUID` для этого формата также
направляется туда; путь к кэшу берётся из локального `validation_cache`.
Новые proof scripts сначала регистрируйте в ledger с их pinned inputs.
Он сравнивает развёрнутые manifests обоих Git commits прежним строгим
контрактом, защищает исторические входы, проверяет storage/coordination tests,
ledger и один полный EXE через canonical cache. Старые frozen checkers не
редактируются. Разбиение не меняет source credit и не удаляет большие blobs
из уже опубликованной Git-истории.

Обычный путь восстановления обязательно проходит через `sync → claim → run`.
Сначала настройте окружение, затем выбирайте незанятый, ещё не принятый объём.

```powershell
python tools/recovery.py sync
python tools/recovery.py status
git switch main
```

Работайте в локальном `main` или локальной рабочей ветке. `sync` получает текущие remote main и
`recovery-coordination`, читает **remote** accepted ledger и сохраняет все
незакоммиченные файлы. Он не делает pull, stash, reset, merge или rebase.
По уточнению пользователя от 10 ноября **на GitHub** остаются только `main`
и служебная `recovery-coordination`. **Локальные ветки разрешены**; для Niotid
используйте `work/niotid/<task>`. Не пушьте их (`git push -u` для такой ветки
не используйте) и не создавайте для них PR. При параллельной работе исполнители
коммитят в своих клонах, но **не пушат `main` после каждого коммита** и не
запускают общий полный EXE. Готовые refs передают одному интегратору через
прямой fetch из доступного клона или Git bundle. Только интегратор объединяет
их в `main` и запускает один общий checkpoint перед guarded publish.
Каждый участник работает в собственном клоне/рабочем каталоге; не редактируйте один
checkout одновременно. От дублирования работ защищают shared claims и remote
accepted ledger. Временные detached worktrees для проверки точного коммита
разрешены: они не создают рабочих веток. В новом клоне выполните setup отдельно.
Для исторических RPC evidence-скриптов `C3_RECOVERY_CONFIG` может явно указать
другую собственную конфигурацию; bootstrap CLI настраивается отдельно в checkout.

```powershell
python tools/recovery.py claim --actor YOUR_NAME --task "camera task" --va NATIVE_HEX_VA
python tools/recovery.py run --claim CLAIM_UUID --batch decomp/experiments/YOUR_TASK/cases.json -- python decomp/experiments/YOUR_TASK/build.py --round pass01
python tools/recovery.py renew --claim CLAIM_UUID
```

Для индексированного входа инструмент сам берёт все принадлежащие ему chunks.
Перед запуском `run` читает `cases.json` рядом со скриптом пакета. Поддерживаются
список функций с `va` и `size`, список с индексированными `va` и
`carriers.*.candidates`. Для собственного производителя передайте `--batch FILE`.
Пример явного диапазона для `0x410F60` длиной 70 байт:

```json
{"targets":[{"va":4263776,"ranges":[[4263776,4263846]]}]}
```

Адреса в JSON десятичные, правая граница исключается. У функции с несколькими
фрагментами перечислите каждую пару. Координатор атомарно добавляет новые
диапазоны в активную заявку перед запуском. При пересечении хотя бы одного
байта с чужой заявкой весь пакет получает отказ. Если пользовательский
производитель обнаружил дополнительные адреса во время исполнения, сначала
вызовите `python tools/recovery.py reserve --claim CLAIM_UUID --batch NEW.json`;
передавайте их рабочему процессу только после успешного возврата команды.
`scan --claim CLAIM_UUID` делает это перед отправкой заданий воркерам и
пропускает занятые кандидаты. После ответа воркера готовые байты остаются
занятыми, временная бронь на отклонённые гипотезы и лишние байты снимается.
При обрыве задания его бронь сохраняется. `accept-batches --claim CLAIM_UUID`
проверяет все пакеты до создания промежуточного клона и установки.
Для `prepare-bindings --verify` и `--last-dependency` передайте `--claim`,
если выбранные семейства содержат ещё не опубликованные функции.

После запуска восстановления сохраняйте заявку до принятия диапазонов в
`origin/main`, затем вызывайте `finish`. Обычный `release` для готовых
локальных результатов заблокирован. Для служебной команды без восстановления
используйте ресурсный claim и `run --maintenance`.
Для независимо доказанного внеиндексного диапазона используйте
`--range START_HEX:END_HEX --ownership "evidence path and basis"`.
Это не добавляет диапазон в знаменатель. Для обслуживания инструментов/документов
используйте точечный `--resource contributor-workflow` вместо вымышленного VA.

Ledger `recovery/accepted.json` содержит binary hash, версию index и уникальные
VA/интервалы полных Pascal-доказательств. Имена/алиасы не дают второй зачёт.
Если upstream уже принял тело или пересекающийся диапазон, `claim` и `run`
возвращают `accepted_skip`. `run` также отказывает с `stale_base`, если remote main
не является предком текущего HEAD. Для новой работы можно перечислить **все**
существенные upstream исходники/checkers через повторяемый `claim --upstream-input
RELATIVE_PATH`: тогда `run` продолжает работу при непересекающемся новом main,
если эти пути и общие toolchain/validator/index входы имеют прежние Git objects.
Принятые интервалы всё равно сверяются с remote ledger при каждом запуске.
Старые claims без декларации остаются ancestry-gated; финальные validate/publish
всегда требуют интегрированный актуальный main. Изменённый dependency требует
интеграции и пересмотра затронутых доказательств.
Повторный анализ не запускается. Интеграция старого
доказательства меняет production-показатель, но не общий числитель.
Отказы повторно проверяются только при изменении ключей входов, исходника,
компилятора или checker; существующий `recovery_gate` хранит такие ключи.

Claims хранятся **на общем remote в отдельной ветке**, не в локальном lockfile.
Каждое обновление — обычный fast-forward Git push. Две гоняющиеся регистрации
одного диапазона не получают обе разрешение: проигравшая перечитывает победивший
state и отказывается. Независимые диапазоны могут работать одновременно.
Запись содержит actor/task, binary/index hash, VA/диапазоны, base SHA, статус,
время создания/продления и хеш локального owner capability. Сам capability
лежит только в игнорируемом `.local/recovery/` и не публикуется.

Claims не истекают автоматически. Для освобождения:

```powershell
python tools/recovery.py release --claim UNUSED_CLAIM_UUID --reason "scope abandoned before recovery"
```

Не удаляйте «старую» чужую запись по времени. При потерянном owner checkout
нужен явный аудируемый административный commit в coordination branch с причиной,
освобождением статуса и отзывом старого capability hash. История сохраняется;
force-push и молчаливый takeover не являются штатным путём.

## Доказать, интегрировать и опубликовать

Для каждого нового тела нужны native ownership и независимые MAP/CFG-границы,
закреплённые входы, правильный ABI и явные bindings. Все неадресные байты должны
совпасть. Псевдокод, машинный NASM-перевод, opaque, compiler-only stubs, runtime
identities и готовые DCU не получают source credit. BASM (блоки `asm` в Pascal-юнитах,
собранные dcc32 и доказанные строгим прувером) засчитывается с 28 ноября 2026
отдельной строкой метрики (PROGRESS.md). Исторические архивы не переписываются.
Внеиндексные байты показываются отдельно; индекс заведомо неполон.

Сначала работайте в изолированном эксперименте, сохраните source/DLL/MAP/log,
полные proofs и необходимые отрицательные/поведенческие проверки.
В Git добавляйте рабочие исходники и необходимые зависимости, скрипты,
закреплённые входы и полные итоговые proofs. Повторные копии исходников,
промежуточные DLL/DCU/MAP, логи и архивы попыток сохраняйте локально в
игнорируемых каталогах. Проверка из чистого checkout должна сама компилировать
пробники и подробные MAP; отсутствие сохранённой DLL не ослабляет byte/CFG/ABI proof.
Затем
интегрируйте полезный исходник в `recovered/project.json` и руководство модуля.
Сдаваемый объём должен иметь понятные API и типы, правила владения указателями
и managed-данными, перечень оставшихся native-зависимостей и команды
«изменить исходник → собрать полный EXE → подтвердить поведение». Указывайте,
какая именно правка и на каком уровне проверена. Достижение процента покрытия
не завершает подсистему; каждый следующий связанный объём улучшает её
практическое использование и проходит интеграцию в main.
Обновите краткую метрику README, обе оси PROGRESS.md и ledger. Для принятого отдельного эксперимента можно
передать `ledger --experiment RELATIVE_REPORT_JSON
--experiment-verifier RELATIVE_REPORT_JSON=RELATIVE_VERIFY_PY`.
Каждый такой эксперимент обязан объявить собственный fresh verifier в ledger.
Быстрый checkpoint запускает новые обязательства относительно принятого remote main;
старые assignments и входы сохраняются. Без привязки к verifier — отказ.
Это проверка полноты workflow, а не защита от намеренно ложного verifier.

Исполнитель фиксирует source/proofs/ledger и передаёт ветку интегратору;
его VA claim остаётся активным. Интегратор получает исключительное окно:

```powershell
python tools/recovery.py claim --actor INTEGRATOR --task "combined checkpoint" --resource main-publication-window
python tools/recovery_window.py --base origin/main --compose INCOMING_A INCOMING_B
# Перенесите выданный HEAD в локальный main, разрешив обычные конфликты.
python tools/recovery_fast_validate.py --claim WINDOW_UUID --cache SHORT_OWNED_CACHE --workers 4
python tools/recovery.py publish --claim WINDOW_UUID
```

Перед окном и полным EXE выполните дешёвые проверки и прогрев:
`python tools/checkpoint_prepare.py --runner decomp/experiments/ПАРТИЯ/runner.py --refresh-inventory --gates-only`,
закоммитьте обновлённый `reviewed-inputs.json`, затем ту же команду без `--gates-only`. Она ловит то, на чём
отказывал checkpoint (непросмотренные входы, новые файлы в `tools/`, слои со смешанными профилями доказательств,
маркеры воркеров без worktree, место на диске), заполняет canonical cache для точного HEAD и готовит физическую опись
для карты. Runner партии на основе [checkpoint-speed-20261124](decomp/experiments/checkpoint-speed-20261124/README.md)
не пропускает ни одной проверки маршрута; он лишь исключает производный overlay каталога из контекста кэша и берёт
подготовленную опись, если хеши её входов совпадают. Одна партия шаблонов на checkpoint, правки инструментов —
отдельной публикацией.

`recovery_fast_validate.py` запускает постоянный маршрут
[checkpoint-route-20261122](decomp/experiments/checkpoint-route-20261122/runner.py): это iteration 126
с [генератором каталога v2](decomp/experiments/native-index-integration-20261122/README.md) и метаданными
ledger, учитывающими повторное использование. Партия, меняющая инструменты проверки, добавляет свой
runner с собственным reviewed inventory поверх этого маршрута.
После `ledger` с новыми владельцами обновите производный каталог:
`python decomp/experiments/native-index-integration-20261122/generate.py` (проверка — `--check`).

**Правило повторного использования принятых тел (на рецензию).** Установка тела, которое ledger уже
засчитывает, не даёт нового зачёта. Принятая запись может измениться только добавлением меток
`recovered/project.json:setN` для слоёв, которые добавляет этот checkpoint, и отчёта нового эксперимента
с собственным verifier. VA, ranges и indexed ranges не меняются, прежние источники не удаляются.
Правило одинаково проверяют `tools/recovery_preflight.py`, генератор каталога v2 и адаптер метаданных в
[pilot-publication-20261122](decomp/experiments/pilot-publication-20261122/runner.py); тесты —
`tools/test_recovery_preflight_reuse.py` и `native-index-integration-20261122/test_generate.py`.
Первое применение — [80 тел пилотов](decomp/experiments/pilot-bodies-20261122/README.md).

После принятия каждого диапазона его владелец выполняет
`python tools/recovery.py finish --claim VA_UUID --reason "accepted in main"`.
Если требуется перенести точный checkpoint между окнами или закрыть несколько
полностью принятых claims одним обновлением, используйте
[перенос checkpoint и пакетное закрытие](decomp/experiments/publication-handoff-20261119/README.md).
При одном исполнителе он может быть и интегратором, но держит отдельный
ресурсный window claim; полный EXE всё равно делается на готовую партию, не
на каждый промежуточный коммит. Окно допускает только одного интегратора;
`validate`/`publish` по VA claim откажут до запуска дорогой проверки.

Это обычный маршрут для новых точных Pascal-слоёв. Он фиксирует актуальный
remote main, сохраняет принятые код/proofs/verifier assignments и проверяет
дополнение manifest/ledger. Проверяются только новые обязательства; прежние
неизменные suites не исполняются. Старые результаты учитываются как принятые,
а не как заново выполненная полная историческая валидация.

На общий checkpoint приходится один полный EXE через существующий canonical
cache baseline95, с проверкой всего размера и SHA256, затем `ledger --check`.
Новый wrapper сначала проверяет manifest prefix, прежний ledger, пересечения
новых установленных тел со старыми слоями (включая stock DCU/ASM), source origin
и compiled VA bindings. Это ранний отказ, а не замена свежего MAP/CFG proof.
Для ручной ранней проверки: `python tools/recovery.py preflight`.
Пока изменения самих coordination tools отсутствуют в принятом remote main,
wrapper выбирает версионированный [fast120](decomp/experiments/validation-fast-120/README.md):
он явно допускает только перечисленные tool/test файлы, запускает их тесты и
сохраняет все остальные исторические входы, новые proofs и полный EXE. После
принятия tool-миграции обычный fast119 выбирается автоматически.
Новые независимые verifiers можно исполнять параллельно, максимум четыре.
Обычный лог агента, старый DLL или JSON со словом passed не являются сертификатом
исполнения. Проверка отсутствующего подтверждения ограничивается новым объёмом;
холодный исторический `--certify` автоматически не запускается.

Для будущих пачек не дублируйте одинаковую компиляцию на `freeze` и default:
выбирайте один настоящий proof-producing проход. Если финальный proof выполняет
checkpoint, предварительная фиксация кандидата должна только сохранить входы и
ожидаемый результат, не выдавая это за выполненную проверку. Уже замороженные
verifiers/отчёты не меняйте ради ускорения. Прошлый успех можно переиспользовать
лишь через поддержанный механизм с проверкой точных входов/runtime; иначе новый
verifier действительно исполняется.

Режим не разрешает менять старые доказанные входы, compiler/profile/checker,
native image/index или ABI/ownership без пересмотра затронутых обязательств.
Для намеренной правки поведения, данных или инициализации нужны соответствующие
контракты и edit/runtime проверки. Побайтный baseline не закрывает стадию
редактируемой подсистемы. Уровень проверки указывайте в руководстве модуля.

Прежние baseline95/checkpoint87/policy80 и `tools/recovery_validate.py` остаются
неизменными историческими маршрутами. Их полный режим сохраняет собственные
требования к сертификатам; `--maintenance` по-прежнему означает неизменные
установленный код и учёт. Не используйте его для нового покрытия. При отдельном
аудите или изменении общих инструментов выбирайте затронутые проверки и при
необходимости полную переаттестацию явно, а не после каждого getter.

`validate` создаёт отдельный detached worktree точного committed HEAD, запускает
setup ссылки на pinned EXE, обязательную полную baseline-сборку, проверку ledger
и дополнительные verifier scripts. Логи/receipt сохраняются локально.
Грязный checkout, отсутствующий ledger диапазонов, провал проверки и устаревшая
база дают отказ без перезаписи работы. `publish` проверяет тот же HEAD/remote base,
переводит claim в publishing, делает обычный push и подтверждает результат remote.
Успешная публикация завершает claim. Для уже вручную опубликованных доказательств
`finish --claim UUID --reason ...` проверяет покрытие всех заявленных интервалов
в upstream ledger. Для неопределённого/прерванного push — `recover --claim UUID`.
Claim партии данных (fills, typeinfo tails, witnesses, relocation words и т. п.) владеет физическими
байтами, а не функциями ledger: после публикации её закрывает
`finish --claim UUID --reason ... --data-inventory DIR`. DIR создаёт
`python tools/recovery.py data-inventory --output DIR` (вне checkout): guarded inventory v10 запускается
в чистом checkout с HEAD == remote main, а `provenance.json` фиксирует этот commit, скрипт и sha256
выходов. Finish требует provenance именно текущего remote main и неизменных выходов; диапазоны обязаны
покрывать весь файл, а каждый заявленный байт — принадлежать source data/Pascal
с evidence в каталоге эксперимента, названного в задаче claim как `(<эксперимент>)`. Чужой владелец,
исходные байты, адрес без файла или inventory другого дерева дают отказ; resource-only claims
по-прежнему закрываются только guarded publish или release (`tools/recovery_data_finish.py`).

Если другой участник продвинул main, публикация откажется. В **локальном main
своего клона** намеренно интегрируйте актуальный `origin/main`, решите конфликты исходников,
manifest/README/ledger и повторите validation. Инструмент не делает это за вас
в чужом или грязном checkout. Разные VA не исключают конфликт общего manifest;
полная сборка и повторная проверка после интеграции обязательны.
Если между успешным fast119 checkpoint и публикацией upstream меняет только
разрешённые narrative Markdown-файлы, интегрируйте новый main и выполните
`python tools/recovery.py rebind --claim UUID`. Команда сверяет оба Git trees
(старый/новый remote base и проверенный/новый HEAD) по каждому исполняемому
файлу, требует тот же ledger/proofs/build inputs и исходную запись успешного
fast119 с точным полным EXE. Она переносит локальный receipt на новый HEAD/base,
не выдавая старую сборку за новое исполнение. Любая правка кода, данных,
checker, manifest или ledger требует обычного повторного validation.

Для нескольких готовых локальных веток один интегратор получает их refs из
отдельных клонов и проверяет `python tools/recovery_window.py --base origin/main
BRANCH_A BRANCH_B`. `--compose` создаёт отдельный detached worktree, последовательно
сливает ветки и выполняет тот же ранний preflight. При конфликте worktree остаётся
для обычного разрешения; результат переносится в локальный main и проходит один
общий fast119 checkpoint и guarded publish. На remote не появляются рабочие
ветки. Не передавайте параллельным агентам один checkout; VA claims остаются
активными до публикации. Guard не перехватывает прямой `git push origin main`:
для жёсткого запрета одиночных отправок нужна серверная branch protection или
ограничение права записи в `main` одним интегратором. Настройки сервера этот
инструмент не меняет.

Участник с Git write access может поручить агенту задачу до публикации, например:
«Выполни эту задачу по CONTRIBUTING.md, интегрируй и опубликуй в main».
В таком разрешённом объёме агент самостоятельно интегрирует upstream, разрешает
обычные конфликты и выполняет `validate → publish`; отдельное человеческое approve
каждого merge не требуется. При несовместимых продуктовых решениях уточняет scope.
При гонке main повторяет `sync → integrate → validate → publish`, без force-push.
Интеграция здесь — обычный fast-forward push проверенного HEAD в main, **не PR merge**.
Локальные рабочие ветки допустимы; удалённые рабочие ветки и PR не используются.
AGENTS/skill описывают workflow, но не разрешают агенту действия вне порученной
задачи. GitHub права/branch protection инструмент не меняет.

Гарантии относятся к участникам, использующим этот путь. Прямой Git push,
внешний анализ и ручная правка coordination branch могут обойти протокол.
Fetch — снимок на момент команды, а не непрерывный мониторинг; уже начатый анализ
не прерывается магически при новом commit другого человека. Никакой глобальный
lock всей камеры не требуется. Локальный build/job lock решает другую задачу.

## Native runtime — отдельный уровень

Перед правкой камеры проверьте реальные типы и зависимости:

```powershell
python tools/recovery.py run --claim RESOURCE_CLAIM_UUID --maintenance -- python decomp/toolchain/c3/camera_contract.py
```

Этот fresh verifier компилирует текущие три camera units, проверяет 105 размеров/
смещений/ширин, выдаёт 18 `stdcall` API и классифицирует bindings по установленным
Pascal VA и секциям EXE. Сохраняются DPR/EXE/MAP/log. Его можно передать в
`validate --proof-script`; он не запускает игру и не доказывает поведение.
`CameraMotion.TCameraPreset` — borrowed view на 117 байт,
`CameraPresets.TCameraPreset` — owning-record на 120 байт. Прежде чем менять
managed-данные или lifetime, сверяйтесь с [полным контрактом](decomp/recovered/CAMERA.md).

После установки нового мода наблюдался script-compile modal; причинная связь,
точный виновный мод/строка не подтверждены. Старые пакеты разделяли mods/scripts с установкой, и игра сама
перезаписывала общий mods.ini. Не восстанавливайте его поверх нового выбора
пользователя. Больше не называем такие junction-пакеты полной изоляцией.

Создайте **полную собственную копию assets** (нужно место для data/dlcs):

```powershell
python tools/recovery.py runtime-assets --installed "C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3" --destination .local/owned-assets
python tools/recovery.py run --claim RESOURCE_CLAIM_UUID --maintenance -- python decomp/experiments/camera-runtime-20261023/native_runtime.py --edited-project decomp/.local/my-camera --assets .local/owned-assets
```

Snapshot отказывается идти через reparse points и сохраняет manifest. Малые
файлы получают SHA, большие — size/mtime provenance; это не объявляется полным
криптографическим asset proof. Перед запуском проверяются точный состав каталогов,
содержимое небольших файлов и размеры больших; одного marker-файла недостаточно
для подтверждения владения. A/B разделяют только owned bulk-копию; scripts,
mods и INI копируются отдельно; собственный профиль/logs не заменяют пользовательские.
`none` выключает моды только в **owned** mods.ini. Автоматический harness не
запускает непроверенный enabled-mod profile. Нужен VS2022 x86 compiler для probe.
Тестировать только явно созданные PID и основной оконный поток; существующая
игра пользователя не инъектируется и не завершается. Ни скриншоты, ни фокус/
клавиатура не подменяют доказательство кадра. Свежий owned-запуск 23 октября
дошёл до меню, но native bridge отклонил старт карты; до camera-пробника и
естественных кадров он не дошёл. Повтор не запускался, guard не ослаблялся.
См. [точные результаты и границы](decomp/experiments/camera-editability-20261023/README.md).
Fixtures и прежние A/B-SHA сохраняют свои отдельные границы.

25 октября новый harness `decomp/experiments/camera-runtime-20261025/native_runtime.py`
устранил first-run configuration blocker копированием `--hardware-info` в
owned-профиль без изменения исходного профиля или guard. Baseline/cubic загрузили
собственные карты; явные и естественные переходы 0..600 мс подтвердили разные
кривые и настоящий transform. Natural-сценарий сохранял `Bounded=0`, высоту
включённой и временно выключал/восстанавливал `Flag26C`. Активные границы,
обычный idle/input, rendering и native-исполнение нового managed-рецепта остаются
отдельными проверками. [Отчёт и команда воспроизведения](decomp/recovered/CAMERA.md).

### Поиск кандидатов в native-каталоге

Начинайте поиск с `python tools/recovery.py catalog`: доступны `--va`, `--name`,
`--status`, `--limit` и `--all`. Отсутствие адреса в замороженном индексе не
основание отбрасывать код. Каталог предназначен для поиска, а не подтверждения
границ: предложенные или условные интервалы требуют независимого доказательства
владения и обычного shared claim (`--range` и `--ownership` для внеиндексных
диапазонов). Замороженный индекс остаётся входом существующих proofs.

### Повторный поиск по графу Delphi

В подготовленном клоне команда ниже запускает под ресурсным claim отбор по
39 исходным DLL/MAP, графу вызовов и виртуальным таблицам. Подставьте свой
каталог сборок, SQLite-граф ABI и свежий JSON от `recovery.py sync`.

```powershell
python tools/recovery.py run --claim $claim -- python tools/recovery_planned_scan.py --graph .local/native-abi/graph.sqlite --carrier-root .local/wide-fresh --coordination .local/sync.json --output .local/planned --workers 4
```

Повторный запуск с тем же каталогом переиспользует проверенные результаты и
пересчитывает затронутые отказы. Короткие анонимные методы из `scan.json`
можно проверить через `tools/recovery_confirm_vmt.py` под claim их VA.
Считайте уникальные байты после свежего Pascal/MAP/CFG/replay и проверки ledger.

## Аудит зависимости от opaque.bin

Под shared claim запустите `python tools/recovery_opaque_audit.py --challenge --workers 2 --output .local/opaque-audit`. Сканер пересобирает блоки с инверсией шаблона и записывает диапазоны оставшихся зависимостей, совпадения с исходниками и их объединение. Для зачёта совпадению нужны привязка владельца и подтверждённая замена в сборке. [Проверка установленных диапазонов](decomp/experiments/opaque-source-audit-20261122/README.md).
