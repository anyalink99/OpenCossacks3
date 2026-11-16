# Запуск без Steam: 17 ноября 2026

Пользователь разрешил запуск EXE/DLL на тестовом стенде из ванильной игры
`C:\cos-united\rengame`, затем потребовал исключить Steam. Это заменяет прежнее
ограничение static-only для этих испытаний. Установленная игра не изменялась.

Текущий стенд: `.local/diagnostics-runtime-20261117/vanilla/cossacks.exe` и
соседняя `c3diagnostics.dll`. Это полная отдельная копия 18 229 файлов, без
ссылок на установленные assets, с отдельным профилем сохранений. Harness проверяет
инвентарь перед запуском, не присоединяется к чужому процессу и останавливает
только созданный PID. Никакие Steam-процессы пользователя не завершаются.

## Что отключено

Обычная точка входа закреплённого EXE — RVA `0056C310` в `.bind`. При отсутствии
Steam DLL и baseline, и первый диагностический кандидат завершались с кодом 53.
Теперь bootstrap диагностики передаёт управление непосредственно Delphi entry
RVA `004F1A08` (VA `008F1A08`). Адрес дополнительно подтверждён предоставленным
`cossacks_mod.exe`; его изменения проверки второго экземпляра не заимствованы.
Старые секции оригинального EXE, включая CODE, остаются побайтово неизменными.

Из owned snapshot исключены `local/steamwrap.dll` и `local/steam_api.dll`;
они сохранены вне дерева игры в `excluded-steam-libraries`. Это часть конфигурации
стенда: сборка EXE сама не удаляет библиотеки из произвольного каталога. Экспортируемые
скриптам Steam API не переписаны; отсутствие Steam гарантируется здесь сочетанием
прямого старта движка и отсутствия этих DLL. Устанавливать Steam DLL обратно в этот
стенд не следует.

`build.py` по умолчанию собирает именно этот вариант в
`.local/diagnostics-native/no-steam/`. `--with-steam-startup` оставлен только для
явного исторического сравнения. EXE требует соседнюю диагностическую DLL.

## Наблюдения и границы проверки

Три ограниченных запуска с прямым entry прошли без прежнего exit 53. Во всех
загружена `c3diagnostics.dll`, созданы окна движка и началась настоящая компиляция;
Steam-модулей в снимках процесса нет. Второй запуск длился 50 секунд и был
остановлен harness, а не аварией игры. Его exit 1 после принудительной остановки
не является результатом самостоятельного завершения.

Избыточный `FILE_FLAG_WRITE_THROUGH` снят с журнала наблюдений; отдельный flush-поток
сохранён. Журнал второго запуска: 229 817 978 байт, 1 241 937 полных записей с проверенными
CRC, 0 partial observations, 0 зарегистрированных hardware faults. Незавершённый
хвост записи соответствует остановке работающего процесса. Потерю хвоста декодер
обрабатывает консервативно, не выдавая достоверную строку для неполного архива.

Пользователь предположил, что ноутбуку нужно больше времени. **Третий запуск
продлён до 300 секунд: видимое TMainForm появилось на 142,05 секунде** и оставалось
открытым до плановой остановки. Сохранены 42 входа и 42 выхода компилятора,
42 relocation snapshots. Полный журнал — 645 253 587 байт / 4 732 971 запись;
CRC проверены, partial/dropped/journal_failed/hardware faults — 0,
незавершённого хвоста нет. Лимит 1 GiB не достигнут.

Короткое ожидание действительно было недостаточным. Доля задержки от самого
ноутбука и от диагностики пока не измерена сравнительным тестом. **Содержимое
меню визуально не подтверждено**: снимок не получен (Pillow отсутствует,
последующая Win32-проверка владения окном не прошла, захват отменён).
Игровой сценарий, контролируемая ошибка скрипта и правильная строка реального
исключения остаются pending. Следующий шаг — разбор полного журнала и управляемый
script fault, затем сокращение стоимости hooks и размера отчёта без потери
provenance. Бесконечных повторов модальных ошибок не было.

Краткие наблюдения: `runtime-evidence/no-steam-initial.json` и
`runtime-evidence/no-steam-buffered.json`, `runtime-evidence/no-steam-300s.json`.
Полные журналы и сведения об окнах остаются
в `.local/diagnostics-runtime-20261117/`; их хеши и хеши EXE/DLL сохранены в evidence.
Это свидетельство локального испытания, а не переносимый native proof.
13 host/static-тестов `verify.py` прошли; аудит скомпилированного callback также
прошёл. Исторические frozen static-отчёты рядом не переписаны.

## Воспроизведение

После получения claim C и настройки toolchain, из корня репозитория:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/build.py
& .local/recovery-venv/Scripts/python.exe decomp/diagnostics/native/audit.py
& .local/recovery-venv/Scripts/python.exe decomp/diagnostics/native/verify.py
```

Для нового стенда (prepare/profile/no-steam однократно, существующий стенд не стирать):

```powershell
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/runtime_test.py prepare
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/runtime_test.py profile
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/runtime_test.py no-steam
& .local/recovery-venv/Scripts/python.exe tools/diagnostics_workflow.py run C -- python decomp/diagnostics/native/runtime_test.py startup --seconds 300
```

После пересборки на существующем стенде выбрать `runtime_test.py diagnostic-no-steam`
перед startup. `profile` копирует только hardware.info в новый профиль; существующий
профиль игры не меняется. Имена/пути выходного стенда закреплены в этом эксперименте.
На другом ПК источник можно указать через `prepare --source PATH`; SHA-256
исходного EXE проверяется.
Pascal map предыдущего static checkpoint не включена автоматически в новый build
report; для её использования нужен явный связанный хеш карты в этом отчёте.
