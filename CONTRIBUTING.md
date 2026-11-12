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

Перед новой пачкой применяйте [учёт кандидатов и времени](RECOVERY_WORKFLOW.md#candidate-session-workflow):
одна связная группа, факты ABI до генерации и журнал кандидатов из указанного руководства,
не более трёх вариантов или 20 минут на VA/ABI, затем обоснованное откладывание.
Записывайте анализ, редактирование и паузы; непокрытые журналом интервалы явно
оставляйте неизвестными. Прежние строгие доказательства, pilot и итоговая
валидация обязательны; общую проверку выполняйте на завершённую связную пачку,
а не на каждый метод. Новый чат должен читать этот порядок вместе с repo skill.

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
Точные команды общей сборки:

```powershell
& ".\.local\recovery-venv\Scripts\python.exe" decomp/decomp.py mixed build --project recovered
& ".\.local\recovery-venv\Scripts\python.exe" tools/recovery.py ledger --check
```

## Синхронизация и одна работа на диапазон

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
не используйте) и не создавайте для них PR. Проверенный результат интегрируйте
в `main`, затем публикуйте `main` через guarded publish.
Каждый участник работает в собственном клоне/рабочем каталоге; не редактируйте один
checkout одновременно. От дублирования работ защищают shared claims и remote
accepted ledger. Временные detached worktrees для проверки точного коммита
разрешены: они не создают рабочих веток. В новом клоне выполните setup отдельно.
Для исторических RPC evidence-скриптов `C3_RECOVERY_CONFIG` может явно указать
другую собственную конфигурацию; bootstrap CLI настраивается отдельно в checkout.

```powershell
python tools/recovery.py claim --actor YOUR_NAME --task "camera task" --va NATIVE_HEX_VA
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/YOUR_TASK/build.py --round pass01
python tools/recovery.py renew --claim CLAIM_UUID
```

Для индексированного входа инструмент сам берёт все принадлежащие ему chunks.
Для независимо доказанного внеиндексного диапазона используйте
`--range START_HEX:END_HEX --ownership "evidence path and basis"`.
Это не добавляет диапазон в знаменатель. Для обслуживания инструментов/документов
используйте точечный `--resource contributor-workflow` вместо вымышленного VA.

Ledger `recovery/accepted.json` содержит binary hash, версию index и уникальные
VA/интервалы полных Pascal-доказательств. Имена/алиасы не дают второй зачёт.
Если upstream уже принял тело или пересекающийся диапазон, `claim` и `run`
возвращают `accepted_skip`. `run` также отказывает с `stale_base`, если remote main
не является предком текущего HEAD: сначала интегрируйте свежие tools/source.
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
python tools/recovery.py release --claim CLAIM_UUID --reason "scope completed or abandoned"
```

Не удаляйте «старую» чужую запись по времени. При потерянном owner checkout
нужен явный аудируемый административный commit в coordination branch с причиной,
освобождением статуса и отзывом старого capability hash. История сохраняется;
force-push и молчаливый takeover не являются штатным путём.

## Доказать, интегрировать и опубликовать

Для каждого нового тела нужны native ownership и независимые MAP/CFG-границы,
закреплённые входы, правильный ABI и явные bindings. Все неадресные байты должны
совпасть. Псевдокод, inline ASM, opaque, compiler-only stubs, runtime identities
и готовые DCU не получают source credit. Исторические архивы не переписываются.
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
Обновите обе оси README и ledger. Для принятого отдельного эксперимента можно
передать `ledger --experiment RELATIVE_REPORT_JSON
--experiment-verifier RELATIVE_REPORT_JSON=RELATIVE_VERIFY_PY`.
Каждый такой эксперимент обязан объявить собственный fresh verifier в ledger;
`validate` автоматически запускает все объявленные scripts. Без привязки отказ.
Это проверка полноты workflow, а не защита от намеренно ложного verifier.

```powershell
python tools/recovery.py ledger
git add EXPLICIT_SOURCE_PROOFS_DOCS_AND_LEDGER_PATHS
git commit -m "Describe the final recovered behavior and evidence"
python decomp/experiments/validation-baseline-95/runner.py validate --claim CLAIM_UUID --storage SHORT_OWNED_STORAGE --cache SHORT_OWNED_CACHE --maintenance
python tools/recovery.py publish --claim CLAIM_UUID
```

Текущий [маршрут baseline95](decomp/experiments/validation-baseline-95/README.md)
использует прежние guard/checkpoint87 и правила
[policy80](decomp/experiments/validation-policy-80/README.md). Он
отделяет изменяемую документацию от защищённых исходников и proofs. Пример выше —
узкий режим обслуживания: `--maintenance` отказывает при изменении прежних
исходников/checkers, установленного project.json, принятых функций и счётчиков.
Он проверяет сохранность ранее принятой истории, но не переисполняет старые
поведенческие тесты и не создаёт сертификат их исполнения. Полный текущий EXE,
ledger и **все новые verifiers** выполняются заново; новые результаты нельзя
приписать старому verifier. Этот режим подходит для документации и нового
проверенного frontend без изменения установленного кода, как source-data EPSILON2.

Для нового покрытия/изменения установленных слоёв уберите `--maintenance`.
Полная историческая проверка использует существующий локальный сертификат;
если его нет, `--certify` явно запускает дорогой полный исторический прогон.
Не запускайте его автоматически для обслуживания. Новый verifier всегда
регистрируется в ledger и выполняется заново. Старый CLI сохранён.

Baseline95 собирает полный текущий EXE через уже проверенный аутентифицированный
кэш в защищённом canonical workspace и проверяет размер/SHA256 исходного образа.
Новый временный worktree не заставляет менять абсолютные пути компиляции.
Неизменённые допустимые входы переиспользуются; изменённые/неподдержанные входы
не получают старый результат. Ledger, все текущие verifiers и правила
исторического checkpoint не пропускаются. `tools/recovery_validate.py` сохранён
как прежний путь с некэшируемой baseline-сборкой; для новой работы используйте
команду baseline95 выше. Старые frozen runners не редактируйте.
Если локальные source-коммиты ещё не приняты в `origin/main`, `--maintenance`
для них неприменим даже при правке только frontend: используйте полный режим.

`validate` создаёт отдельный detached worktree точного committed HEAD, запускает
setup ссылки на pinned EXE, обязательную полную baseline-сборку, проверку ledger
и дополнительные verifier scripts. Логи/receipt сохраняются локально.
Грязный checkout, отсутствующий ledger диапазонов, провал проверки и устаревшая
база дают отказ без перезаписи работы. `publish` проверяет тот же HEAD/remote base,
переводит claim в publishing, делает обычный push и подтверждает результат remote.
Успешная публикация завершает claim. Для уже вручную опубликованных доказательств
`finish --claim UUID --reason ...` проверяет покрытие всех заявленных интервалов
в upstream ledger. Для неопределённого/прерванного push — `recover --claim UUID`.

Если другой участник продвинул main, публикация откажется. В **локальном main
своего клона** намеренно интегрируйте актуальный `origin/main`, решите конфликты исходников,
manifest/README/ledger и повторите validation. Инструмент не делает это за вас
в чужом или грязном checkout. Разные VA не исключают конфликт общего manifest;
полная сборка и повторная проверка после интеграции обязательны.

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
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/toolchain/c3/camera_contract.py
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
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-runtime-20261023/native_runtime.py --edited-project decomp/.local/my-camera --assets .local/owned-assets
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
