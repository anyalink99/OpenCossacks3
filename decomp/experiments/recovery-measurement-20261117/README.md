# Измерение скорости восстановления

Этот необязательный инструмент нужен для выбора улучшений процесса. Он не меняет
recovery guard, proof checkers, исходники игры, ledger и критерии приёмки. Журнал,
snapshot исходного ledger и отчёты держите в игнорируемом `.local/` своего checkout.
Он не требует исторических pilot-build/behavior фаз для побайтно точной партии.

## Что измеряется

Единица сравнения — **одна связная партия** от начала отбора до общего checkpoint.
Время включает неудачные пробы, интеграцию и ожидание. Запускайте отдельный журнал
для каждой партии, а не обнуляйте таймер после первого совпадения.

| Уровень | Данные | Источник |
| --- | --- | --- |
| Кандидат | VA, семейство, источник Pascal, статус границ/ABI, исходы и причины отказов | `candidate`, `attempt` |
| Этап | Отбор, владение, ABI, исходник, пробы, proof, интеграция, checkpoint, разбор | `mark`; промежутки свыше пяти минут без команды/отметки показаны отдельно |
| Команда | Вид, время, exit code, cache hit/miss/none | `run` через существующий `recovery.py run --claim` |
| Партия | Календарное время, новые уникальные полные и индексированные байты, тела | Snapshot и текущий `recovery/accepted.json` |
| Самостоятельность | Закрытые/открытые native-зависимости, source-edit и уровни runtime | `dependency`, `readiness` с хешем evidence |
| Ресурсы | Токены, CPU, пиковая память и API-стоимость, если измерены | `usage` с файлом исходного отчёта; отсутствие значения означает «не измерено» |

`match` — только результат пробы. Новый VA учитывается в числителе лишь при появлении
в accepted ledger. Инструмент также показывает, сколько новых тел подключено к
`recovered/project.json`; экспериментальный proof и установленное тело различаются.
`finish --checkpoint` записывает **хеш переданного отчёта**, но не удостоверяет
его успешность: читать сам guarded receipt всё равно обязательно.

## Запуск

После штатных `sync` и shared claim, до отбора кандидатов:

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl start --name batch01 --variant baseline --family camera --machine workstation-A --compiler-profile delphi7-pinned
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl mark --stage ownership
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl candidate --va 007A6430 --family camera --source inspected-pascal --boundary proved --abi inspected
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl mark --stage probe
```

Для дорогой команды используйте `run`; он передаёт её штатному claim guard.
Названия `--kind` описывают измерение и не заменяют проверку результата.

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl run --kind compile --claim CLAIM_UUID -- python PATH/build.py
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl attempt --va 007A6430 --outcome refused --reason "Observed ABI mismatch; caller evidence needed"
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl mark --stage proof
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl report > .local/measure-batch01-report.json
```

При работе дольше пяти минут без команды повторите `mark` для текущего этапа.
`mark --stage ownership --va VA` дополнительно относит следующий интервал времени
к одному кандидату; без VA время остаётся общим для семьи. Не распределяйте
групповое время между VA задним числом.
Паузы отмечайте `mark --stage pause`. Прерывание команды остаётся в отчёте как
`interrupted_runs`; не выдавайте сохранившийся файл вывода за завершённый запуск.
`--cache hit|miss` задаётся только по фактическому результату canonical cache,
иначе оставьте `none`. Эти метки объявлены оператором, не аутентифицированы кэшем.

Для устранённой зависимости и достигнутой стадии укажите существующий файл
доказательства:

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl dependency --name camera-EPSILON2 --status closed --evidence decomp/recovered/SOURCE_DATA.md
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl readiness --stage source-edit --status passed --evidence PATH/edit-report.json
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl readiness --stage engine-runtime --status pending
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl usage --metric input-tokens --value 12000 --evidence .local/actual-agent-usage.json
```

После фактической guarded validation итогового HEAD и проверки её receipt:

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl finish --checkpoint PATH/guarded-receipt.json
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py --journal .local/measure-batch01.jsonl report > .local/measure-batch01-report.json
```

Путь `PATH/guarded-receipt.json` здесь пример: возьмите действительный файл из
текущего validation-маршрута. `finish` откажет при незавершённой команде, изменении
старых ledger-интервалов или смене native image/index. Записи не редактируются;
для исправления неверной человеческой метки добавьте новую запись того же вида.
Число `12000` выше — только образец синтаксиса; используйте фактический счётчик
из указанного evidence, не оценивайте токены по длине текста. Пиковую память
отчёт берёт как максимум наблюдений, остальные ресурсы суммирует.

## Сравнение и решение

```powershell
python decomp/experiments/recovery-measurement-20261117/recovery_measure.py compare --report .local/measure-batch01-report.json --report .local/measure-batch02-report.json
```

Сравнивайте партии одной категории: семейство, размер кандидатов, доступность
исходника, зрелость ABI, машина, compiler/profile и правила proof. Запишите версию
процесса в `--variant`; меняйте одно улучшение за раз. Для кэша допустим прямой
тест на одинаковых закреплённых входах в отдельном owned snapshot. Для стратегии
отбора кандидаты различаются, поэтому сравнение партий остаётся описательным.

Основной показатель — новые уникальные полные байты ledger на час полного времени.
Вместе с ним смотрите долю отобранных VA, дошедших до ledger, попытки и отсрочки,
время по этапам и операциям, неучтённое время, установленные тела, закрытые
зависимости и реально пройденные edit/runtime стадии. Нулевой прирост байтов при
закрытии важной зависимости может быть полезным; рост байтов без готовности модуля
не доказывает практическое улучшение. Одна партия не доказывает ускорение.

Решение о внедрении принимайте после нескольких сопоставимых партий и проверки,
что обязательные Pascal/MAP/CFG/ABI/relocation/replay, ownership, ledger и полный
EXE прошли без изменения строгости. Отчёт измерения сам ничего не принимает и
не заменяет [CONTRIBUTING.md](../../../CONTRIBUTING.md) или [VALIDATION.md](../../../docs/VALIDATION.md).

Фокусные тесты без native compiler и сети:

```powershell
python -m unittest decomp/experiments/recovery-measurement-20261117/test_recovery_measure.py -v
```
