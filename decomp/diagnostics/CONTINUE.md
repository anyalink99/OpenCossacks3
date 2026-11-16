# Продолжение на другом компьютере

## Передача после runtime-тестов без Steam

17 ноября пользователь решил продолжить на более быстром ПК. Следующий этап —
разработка и runtime-проверка диагностической утилиты. **Ghidra/RPC, повторная
декомпиляция и полный recovery checkpoint для ближайшего шага не нужны.**
Исследования адресов и код адаптеров уже в Git. Точечный реверс потребуется,
только если наблюдения выявят пробел в provenance/ABI.

Вариант без Steam собирается по умолчанию. В 300-секундном тесте окно появилось
через 142,05 секунды; 42 компиляции завершились, Steam DLL не загрузились,
hardware faults не зарегистрированы. Итоговый журнал 645 МБ / 4,73 млн записей
без потери хвоста. Меню визуально не подтверждено; строка настоящего исключения
ещё не проверена. Evidence и команды — [native/RUNTIME.md](native/RUNTIME.md).

На новом ПК нужны Windows, x86 MSVC Build Tools с Windows SDK, Python/окружение
репозитория и полная ванильная игра с закреплённым хешем EXE. Ghidra не обязательна.
Delphi 7 из репозитория нужен для повторной проверки Pascal-карты, а не для
сборки самой C++ DLL. Не копировать `.local`, токены, 9-ГБ стенд и большие журналы:
стенд и новый журнал воспроизводятся локально. Архивы старых запусков остаются
на исходном ноутбуке, краткое evidence опубликовано в ветке.

Порядок ближайшей работы после `adopt` и `take`:

1. Собрать вариант без Steam и создать полный owned snapshot. У `prepare`
   можно передать `--source C:\путь\к\ванильной\игре`; исходный EXE проверяется
   по SHA-256. Установленную игру не менять.
2. Сравнить время загрузки и нагрузку диагностической сборки с контрольным
   запуском без compiler observers на том же ПК/тех же assets. Не объяснять
   всю задержку слабым ноутбуком без такого сравнения. Для первого запуска
   диагностики дать до 300 секунд, а не прежние 40–50.
3. Получить полный журнал, проверить Replay на настоящих данных. Текущий
   `read_records` материализует все записи в Python: на миллионах событий
   потребление RAM может быть большим; при необходимости сделать потоковый
   разбор с сохранением контроля CRC, последовательности и целостности.
4. Внести контролируемую ошибку в отдельный raw script include только в owned
   snapshot; проверить fault → native PC → generation → файл/строка/текст.
   Statement anchor не повышать до exact expression без доказательства.
5. Сократить стоимость наблюдения и размер отчёта. Полный исследовательский
   журнал каждого переноса команды не является конечным форматом для игроков.
   Встраивание в `d3d9.dll` — последующий этап, не обязательное условие этих тестов.

Передача открывается через `handoff --tasks A B C E`; в новом клоне сначала
`status`, затем `adopt --actor FG-coordinator`, после чего взять нужные
пакеты. Не переносить owner tokens и не обходить занятые claims.

## Предыдущий checkpoint и получение ветки

Обновление 17 ноября: координатор продолжил работу здесь. Теперь есть
[статический кандидат EXE/DLL](native/README.md) с настоящими точками подключения,
декодером журнала и картой строк 26 восстановленных Pascal-функций.
Пользователь затем разрешил runtime-тесты и потребовал запуск без Steam.
Первые запуски выполнены: см. [native/RUNTIME.md](native/RUNTIME.md).
Далее: завершить загрузку, проверить управляемую ошибку и привязку к строке.
Не повторять исследование A0/B0 и не выдавать compile-only за проверку игры.
Открытого handoff может не быть: сначала проверить доску; `adopt` допустим
только после явной передачи текущим координатором.

Ветка: `work/FG/script-error-diagnostics-roadmap` в `origin`.
16 ноября 2026 пользователь явно поручил опубликовать эту ветку для переноса
работы. Это исключение для данной ветки из прежнего правила о локальных ветках;
публикация `main` этим не разрешена. Отдельное последующее разрешение пользователя
допускает runtime в owned snapshot из `C:\cos-united\rengame`, без Steam DLL.

Все нужные исходники, проверки, исследовательские свидетельства и инструкции
находятся в Git. `.local`, venv, owner tokens, Git bundles, сгенерированные DLL,
локальные MAP/logs и установленную игру копировать не нужно. Повторная сборка
native-буфера описана в [capture/README.md](capture/README.md). Полученную DLL
из старого capture-прототипа не путать с текущей `c3diagnostics.dll` из `native/`.

## Получить код

В существующем чистом клоне:

```powershell
git fetch origin
git switch work/FG/script-error-diagnostics-roadmap
git merge --ff-only origin/work/FG/script-error-diagnostics-roadmap
```

Если локальной ветки ещё нет, вместо `git switch` выше:

```powershell
git switch --track origin/work/FG/script-error-diagnostics-roadmap
```

Для нового клона:

```powershell
git clone --branch work/FG/script-error-diagnostics-roadmap https://github.com/anyalink99/cossacks-deep.git
cd cossacks-deep
```

Если есть незакоммиченные изменения или разошедшаяся история, сначала сохранить
и изучить их; не применять reset/stash/force-push ради этих команд.

## Подготовить окружение и принять роль

Нужны Git с доступом на запись к этому закрытому репозиторию и Python >=3.10.
Для native-сборки нужен Windows; закреплённые Delphi и библиотеки уже в Git.
Из корня checkout:

```powershell
python tools/recovery.py setup
& .local/recovery-venv/Scripts/python.exe tools/recovery.py doctor
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py status
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py adopt --actor FG-coordinator
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py take A --actor FG-coordinator
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py take B --actor FG-coordinator
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py take C --actor FG-coordinator
```

`setup` материализует локальный `project.json` и эталонный EXE из закреплённых
входов репозитория. Он не запускает игру. Ghidra/RPC настраиваются отдельно по
`CONTRIBUTING.md`, если нужны для следующего анализа; doctor показывает реальные
непокрытые требования. Не выдавать отсутствие этих инструментов за полный doctor.

Перед передачей прежний координатор выполняет `handoff --tasks A B C` после
публикации checkpoint. Это освобождает только перечисленные принадлежащие ему
диагностические задачи и роль координатора. A/B/C становятся `planned`, но их
код, результаты и история сохраняются. G0/A0/B0/D остаются `accepted`.
`adopt` требует опубликованный checkpoint в ancestry нового HEAD и создаёт новые
локальные capabilities. Старые секретные `.owner.json` не передаются через Git.

`adopt` выполняется **один раз**. Если роль уже принята в этом клоне, продолжать
с `status` и имеющимися claims. Если её принял другой клон, не перехватывать:
владелец сначала должен явно выполнить новый handoff. Имена actor сами по себе
не дают права владения. Одновременные adopt допускают ровно одного победителя.

Если remote main продвинулся, перед guarded run интегрировать `origin/main`
в рабочую ветку обычным merge с чистым деревом; разрешить обычные конфликты и
перепроверить только затронутый объём. Новые native-интервалы требуют отдельных
VA/range claims; task claims A/B/C не заменяют владение байтами.

## Что продолжать

Прочитать [README.md](README.md), документы A/B/C/D и
[дорожную карту](../../docs/SCRIPT_ERROR_DIAGNOSTICS_ROADMAP.md).
Сквозная модель уже проверена: A -> B -> C -> D через сохранение/чтение отчёта.
Готового пользовательского релиза нет. Native adapters уже реализованы;
ниже их обязательства, требующие завершения проверки:

1. A: фактический выбор stream, вставки `007089B8` и привязка к compiler input;
   физические origins inline-кода не угадывать.
2. B: Token +04 на 24 доказанных callsites, перенос origin через команды/flatten,
   final encoder offsets, bytes после relocation, generation lifetime и снимок C.
3. C: защищённое получение CONTEXT/stack, VEH и game-report correlation, полный
   G0 DLL API и доставка снимков helper-у. CoreCapture требует валидную память
   и не является готовым безопасным VEH-обработчиком.
4. I брать после завершения и приёмки A/B/C; строки Pascal E остаются отдельным
   расширением. Не подменять выполнение этапов успехом synthetic fixtures.

Guarded команды проверок приведены в руководствах пакетов. Результаты текущего
checkpoint: G0 10, A 10, B 7, C 10, D 18 host-проверок; native-буфер скомпилирован,
PE/layout проверены. Это исторический static checkpoint; последующие runtime
наблюдения находятся в `native/RUNTIME.md`. Повторять всё историческое восстановление
ради переноса не требуется. Проверки транспорта доски:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim COORDINATOR_CLAIM -- python -m unittest discover -s tools -p test_diagnostics_workflow.py -v
```

Исходный A0 snapshot фиксирует Capstone 5.0.7, тогда как текущий core requirements
закрепляет 5.0.9. Для побуквенного воспроизведения именно старого A0 collector
использовать отдельное окружение с `capstone==5.0.7` и `pefile==2024.8.26`, не
понижая основной toolchain и не переписывая frozen evidence. Проверка
`reviews/a0_verify.py` отдельно документирует допустимые LF/CRLF различия пяти
справочных файлов. Изменение native-свидетельств не списывать на перенос строк.

## Короткое поручение новому агенту

> Продолжай диагностику ошибок из decomp/diagnostics/CONTINUE.md в ветке
> work/FG/script-error-diagnostics-roadmap. Ты единственный координатор и
> исполнитель A/B/C/D/I. Прими открытый handoff через общую доску, если он ещё
> не принят здесь, и продолжай проверку native-подключения. Runtime разрешён
> на отдельном полном стенде, без Steam DLL; main не публикуй. Проверяй owned PID,
> assets и профиль. Следующий приоритет — полный журнал реальной компиляции и
> контролируемый script fault с проверкой файла/строки. Сравни стоимость диагностики
> с контрольным запуском. Ghidra для начала не нужна. Не проси переносить bundles
> или tokens. Сохраняй результаты в ветке диагностики.
