# B0 Адреса сгенерированного кода и время жизни буферов

Статическое исследование закреплённого EXE. Task B0, claim
`a7068ff2-c1a4-4360-97b6-2a90f537d54f`. Новых исходных native-тел и source credit нет.
Игра, DLL и native runtime-пробы не запускались. Наблюдения отделены от гипотез
и будущих требований к instrumentation.

## Проверенные результаты

[evidence.json](evidence.json) содержит 19 ограниченных окон, 17 проверяемых
машинных свидетелей и 24 прямых вызова source dispatch в двух parser-функциях.
Окна не объявляются новыми границами владения. Например, окно stream destructor
захватывает и соседний helper: вывод о destructor ограничен возвратом `0052D9FA`.
Для parser используются отдельные chunks frozen index, исключающие таблицы
переходов; линейный decode через таблицы был отвергнут на первом проходе.
Побайтово сверены и переиспользованы старые `mechanism.json` свидетельства.

| Наблюдение | Native свидетельство | Следствие для B |
| --- | --- | --- |
| Parser передаёт координаты токена | `00535774` и `00535B90`: 24 calls к `00534988`; например `005357DF` читает token +15, `005357E3` token +19 | Строка/колонка известны во время компиляции, но byte-offset convention ещё нужно связать с A |
| Debug emission зависит от режима и Skip | Принятый `EmitLocation`, VA `00534988`, проверенная связь с `0052AD2C` | Отсутствие runtime debug hooks не означает отсутствие исходных координат на compiler boundary |
| Команда копируется как 57 байт | `00529268`: 14 DWORD и 1 byte, индекс *39h | Нельзя считать адрес временного record постоянным command ID |
| Flatten добавляет prologue и заменяет kind-1 | `0052EA54`: append calls до цикла; `0052EBDB` проверяет command +38 == 1, ветка создаёт новые команды; обычный путь `0052ECF2` копирует команду | Нужен явный перенос origin sidecar через flatten, включая synthetic/unknown helpers |
| Resolve меняет аргументы до encoding | `0052E454`, вызывается `Finish` до цикла `EncodeNative` | Размер/смещение до этого этапа не считать окончательным |
| Finish кодирует весь поток и затем relocates | `0052E322` → `0052DA48`, затем `0052E331` → `0052DE34` | Интервалы собирать на реальном final-pass Position; bytes фиксировать после relocation |
| Возвращается ёмкость, а Position сбрасывается | `0052E34E` читает +14; `0052E369` очищает +18 | code_size нужно захватить отдельно до reset, не брать output Size за точную длину |
| Relocation не сокращает буфер до Position | Старое свидетельство `0052DE41–46`; Grow `0052DFEE` сравнивает requested с Position и выходит при <= | Нельзя включать неиспользованный хвост allocation в последнюю исходную строку |
| Installer сначала освобождает прежний буфер | `0051F8B3–BD` читает старый +4C/+5C и вызывает `0051F1A0` | Retire прежнего поколения до освобождения памяти; новый ID при повторном использовании адреса |
| Освобождение включает cache flush и FreeMem boundary | `0051F1A0`: GetCurrentProcess, FlushInstructionCache, затем `00402EAC` | Нельзя хранить borrowed pointer как долговременный snapshot |
| Reset и destructor приходят в installer с nil/0 | `0051F904` и `0051F7C8` вызывают virtual +54; TDSProgram destructor из VMT идёт через `0051F7C8` | Registry должен видеть unload/reset, не только успешную компиляцию |
| Незавершённый stream сохраняет владение буфером | Stream destructor `0052D9B4` освобождает +10 через realloc boundary; успешный Finish обнуляет +10 | Ошибка resolve/encode/relocate не публикует успешное поколение; provisional state очищается |

Семантическое имя `FreeMem` для `00402EAC` переиспользуется из существующих
RTL-идентификаций. Новые ownership/ABI proofs этих тел здесь не заявлены.

## Контракт адаптера для B

1. В compiler source-location boundary получать program/stream identity и сырые
   line/column. Конвертация в merged byte span требует подтверждения от A и
   tokenizer; неизвестную колонку нельзя интерпретировать как byte offset.
2. Каждой логической команде присваивать стабильный ID вне 57-byte native record.
   Переносить происхождение при копировании и flatten; generated prologue,
   epilogue и помощники получают отдельный reason или доказанный origin.
3. После Resolve, перед каждым финальным Encode, сохранить текущую Position.
   После Encode получить end; нулевой размер не создаёт машинного интервала.
   Сбой любого этапа отменяет draft. Данные до relocation не выдаются за final bytes.
4. До обнуления Position в Finish зафиксировать code_size; после relocation
   скопировать именно code_size байт и сохранить map. Перед installer сохранить
   allocation_size отдельно и связать новый указатель с generation ID.
5. До installer освобождения прежнего указателя завершить его поколение в том же
   порядке событий. Null installation и destructor также закрывают поколение.
   Исполнение освобождаемого кода другим потоком и race-free snapshot требуют
   самостоятельного контракта; single-thread lifetime не доказан этим анализом.

Предпочтителен явный source adapter в диагностической сборке. Пока producer
не подключён, host builder/registry может проверяться только на synthetic traces;
это не готовая карта реальной игры. Подмена текущего body адресным detour без
доказанного ABI, полного stolen-instruction relocation и ownership не допускается.

## Что остаётся неизвестным

- Полнота вызовов EmitLocation для всех синтаксических конструкций и точность
  выражений внутри одной строки. Найденные 24 вызова не доказывают полное покрытие.
- Точная связь сырых координат tokenizer с исходными byte spans, включая
  вложенные включения и преобразования загрузчика — стык с A0/A.
- Sidecar через все создаваемые/копируемые команды, дополнительные buffers,
  concurrency и исключения при создании/замене программ.
- Полный source-edit build route, включающий producer, registry и DLL boundary.
  Ни снятие trace с игры, ни поведение изменённого EXE пока не подтверждены.

Эти пункты — конкретные обязательства B и последующей интеграции, а не повод
выдать ближайшую debug-точку за exact. B0 завершает исследование текущих точек
вмешательства и рисков; он не завершает саму диагностику.

## Воспроизведение

```powershell
python tools/diagnostics_workflow.py run B0 -- python decomp/experiments/diagnostics-code/research.py
python tools/diagnostics_workflow.py run B0 -- python decomp/experiments/diagnostics-code/verify_flatten.py
```

Первый proof-producing проход выполнялся с `--freeze`: проверил native SHA,
17 instruction witnesses, 24 callsites, VMT destructor pointers и старые
свидетельства, затем записал неизменяемый evidence. Обычный режим перечитывает
байты и сравнивает результат с ним. `verify_flatten.py` проверяет ещё 12 точных
инструкций на пути переноса команд. Все проверки статические.
