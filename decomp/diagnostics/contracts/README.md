# Контракт диагностики G0

Версия interchange и DLL ABI: **1**. Приоритет — позиции исходных скриптов;
второй этап — строки восстановленного Pascal. Контракт не означает наличия
подключённой к игре диагностики. Все native/runtime стадии остаются pending.

Владельцы: A создаёт source_map, B — generation, C — fault_event, D разрешает
адреса. Общий валидатор — [wire.py](wire.py); примеры и проверки —
[verify.py](verify.py). Новые поля допускаются только в `extensions`; изменение
смысла основного поля требует новой версии и согласования с интегратором.

## Передача данных

Долговременный формат — UTF-8 JSON с `schema_version: 1` и `kind`.
Байты записываются base64, хеши — lowercase SHA-256. Адреса — unsigned 32-bit
integers, не float; счётчик событий — unsigned 64-bit integer. Читатели JS
обязаны использовать lossless integer parser. ID — непустые строки, уникальные
в своём scope; production session/generation IDs должны исключать повторное
использование между запусками. Путь — метаданные, не команда открыть произвольный
файл на машине получателя. Не использовать его для извлечения без безопасного
разрешения пути; расшифровка берёт сохранённые bytes и проверяет хеш.

`canonical` сортирует ключи и добавляет LF, но SHA исходника и кода всегда
вычисляется по исходным байтам, не по текстовому представлению JSON. Перед
проверкой ограничивать размер входного файла по политике продукта; валидатор
не является защитой от неограниченного потребления памяти недоверенным файлом.

## source_map и координаты A

Обязательные поля: `map_id`, `files`, `merged`, `segments`, `locations`.
`files` содержит `file_id/path/origin/encoding/sha256/content_b64`; origin
различает vanilla, мод и динамически созданный источник. `merged` содержит
`encoding/sha256/content_b64` именно поданного компилятору буфера, без
добавленного нулевого терминатора. Ничего не нормализовать после хеширования.

Все offsets — **нулевые byte offsets**, полуоткрытые интервалы `[start,end)`.
Поддержаны utf-8, ascii, cp1251, cp1252 и latin-1. Декодирование строгое.
Если реальная кодировка не установлена, A должен сообщить блокировку/предложить
расширение; подбирать codepage ради красивого текста нельзя.

`segments` полностью покрывают merged bytes без дыр и пересечений:
`merged_start/end`, `file_id`, `source_start/end`, `precision`, `reason`.
Для `exact` последовательности байтов равны, отображение внутри сегмента
линейное. `anchor` означает лишь связь с исходным диапазоном после преобразования,
не даёт точного посимвольного отображения. Для вставок загрузчика используются
`synthetic`, null file/offsets и непустая причина. Повторный include — отдельный
сегмент; нельзя восстанавливать происхождение лишь по последнему имени файла.

`locations` содержит `location_id/file_id/source_start/source_end/precision/reason`.
Локация — исходный диапазон оператора или выражения; `exact` или `anchor`.
Пустой диапазон допустим для точки. B ссылается на location_id, но не создаёт
ложные позиции для кода без соответствия. Происхождение координат parser/tokenizer
и преобразование их base должны быть доказаны A/B; G0 их не угадывает.

Стык A/B: A предоставляет host API `resolve_merged_span(source_map, start, end)`
для byte-диапазона в merged input. Результат — location record либо явная причина
невозможности точной привязки; диапазон через несколько файлов нельзя приписать
первому файлу. До окончания компиляции source_map является локальным draft.
B собирает использованные locations через A API, затем A/B запечатывают полный
source_map с уникальным map_id и регистрируют его до generation. После регистрации
менять документ под прежним ID нельзя. Пока A не готов, B использует переданный
тестом location provider; синтетический provider не считается игровым loader.

Для отображения `byte_position` вычисляет **строку от 1, колонку в байтах от 0**.
CRLF — один перевод строки, LF и одиночный CR тоже перевод. Offsets в середине
CRLF не назначаются исходным операторам. Для UI можно отдельно вычислить колонку
в Unicode codepoints; число байтов не выдавать за визуальную колонку.

## generation и адреса B

Обязательные поля: `session_id`, `build_sha256`, `generation_id`, `program_name`,
`source_map_id`, `base_address`, `allocation_size`, `code_size`, `code_sha256`,
`code_b64`, `registered_seq`, `retired_seq`, `spans`.

`code_size` — реально закодированные байты; `allocation_size` может быть больше.
Spans относятся только к `[0,code_size)`, отсортированы и не пересекаются.
Каждый span: `start/end/function_name/location_id/precision/reason`.
`exact`/`anchor` требуют location; `unknown` требует null location и причины.
Дыры допустимы, но разрешаются только как unknown, не по ближайшей строке.
Inline/generated helpers и прологи без доказанной связи не присоединяются к
соседнему оператору. Несколько spans могут ссылаться на одну исходную позицию.

Адрес = base_address + final offset. Позиция до окончательного encoding/relocation
не является final offset. Перед принятием проверяются не только размеры/hash,
но и связи с конкретным source_map через `validate_generation(g, source_map)`.
Структурная проверка generation без source_map эти связи не подтверждает.

Все поколения и события используют один session sequence. Поколение живо при
`registered_seq <= fault.sequence < retired_seq`; null retirement означает,
что на момент снимка оно ещё не закрыто. Замена кода создаёт новый ID, даже при
том же адресе. Пересекающиеся живые поколения запрещены. Регистрация и retirement
публикуются как неизменяемые снимки; история сохраняется для прежних ошибок.

Перед установкой исполнения метаданные и bytes должны быть подготовлены,
а порядок их видимости согласован с snapshot события. Для failure диагностики
обычная компиляция не становится искусственно успешной/неуспешной: запись
помечается недоступной, native поведение сохраняется по явному контракту C/B.
Не читать live Delphi объекты из fault handler. Lifetime и конкурентный доступ
к native буферу требуют исследования B0, а не следуют из этих новых записей.

## fault_event и захват C

Обязательные поля перечислены в `validate_fault`. Сохраняются исходные
exception `code/flags/address/parameters`, десять x86 `registers`, полный сырой
CONTEXT в `context_b64`, стек (`stack_address`, `stack_b64`), loaded `modules`
и `generation_ids` согласованного снимка. Пустой raw context допустим только
как неполный capture с объяснением в notes; проверка полноты — ответственность C.

`frames`: `pc/pc_kind/method/generation_id/module_id`. pc_kind — fault, return
или доказанный callsite; method — context, ebp, scan, instrumented. Capture
может сохранить только исходный frame и сырые stack bytes; D достраивает стек
с явно указанным методом. Доверять результату stack scan как точному нельзя.
Return PC не уменьшать на 1 без установления вызывающей инструкции.

`last_observed`: thread_id, generation_id, location_id, sequence. Это отдельные
наблюдения, не часть точного стека и не замена месту падения. `capture_status`
равен complete/partial, `notes` объясняет ограничения. fault.sequence фиксируется
вместе со снимком и не назначается задним числом по времени записи файла.

Режим exception capture — наблюдение и продолжение штатного поиска обработчика.
First-chance запись не равна fatal report. Сопоставление с обработкой Delphi/VCL,
дедупликация и ограничения частоты остаются задачей C. Для AV исходный parameter[0]
0/1/8 означает read/write/execute; любое другое значение — unknown, не write.

## DLL ABI и владение

Предпочтительная архитектура: явные точки подключения в диагностическом
EXE и отдельная x86 DLL. Установка hook в baseline по недоказанной сигнатуре
не входит в G0. [DiagnosticsABI.pas](DiagnosticsABI.pas) задаёт новые типы,
не подменяет VMT и не разрешает owning-операции над borrowed native views.

Экспорты с указанными именами, все `stdcall`, возвращают LongWord status:

- `C3DiagInitializeV1(ConfigData, ConfigBytes)`: UTF-8 JSON с version=1,
  session_id, build_sha256, spool_directory, ring_slots, max_context_bytes,
  max_stack_bytes; точные лимиты/валидация и I/O принадлежат C. Выполняется один
  раз вне DllMain до регистрации скриптов. Одновременные initialize запрещены.
- `C3DiagSubmitV1(Kind, Data, Bytes)`: source_map=1, generation=2. JSON из этого
  контракта. Только нормальный путь; DLL копирует данные до возврата. Отдельный
  update retirement для существующего generation допускает только null → seq,
  остальные поля и bytes должны совпадать. Повтор идентичной записи идемпотентен.
- `C3DiagCaptureV1(Data)`: packed 116-byte x86 descriptor. ContextData/StackData
  borrowed только до возврата. Capture копирует в заранее подготовленные
  bounded slots; при нехватке места возвращает Full без исключения.
- `C3DiagCloseV1()`: вне handler/DllMain; после остановки producers. Данные,
  необходимые для уже записанных событий, должны быть сохранены до освобождения.

Нельзя передавать AnsiString, interfaces, dynamic arrays или ownership памяти
Delphi между модулями. Нельзя освобождать чужие buffers. Ни один export не
пропускает исключения через ABI. Unknown Size/Version отвергается.
Константы status: OK=0, Unsupported=1, Invalid=2, NotReady=3, Full=4, IOError=5.
При отключённой диагностике native execution/exception semantics не меняются.

Descriptor offsets: Size=0, Version=4, ThreadId=8, ExceptionCode=12,
ExceptionFlags=16, ExceptionAddress=20, ParameterCount=24, Parameters=28,
ContextData=88, ContextSize=92, StackAddress=96, StackData=100, StackSize=104,
SequenceLo=108, SequenceHi=112. Это новый ABI; его реальная D7 компиляция и
соответствие DLL должны проверяться C до подключения. G0 не объявляет их native proof.

## Границы D и E

D принимает только совпадающие session/build/map identities. Выход:
`schema_version`, `event_id`, `frames`, `last_observed`, `warnings`, `resolver_version`.
Каждый resolved frame сохраняет исходный PC/kind/method и outcome:
exact, callsite, last-observed, symbol-only или unknown; отдельно указываются
причина, функция, generation/module, файл/хеш, строка/byte-column и source excerpt.
Эвристический кадр не получает статус exact только потому, что адрес попал в карту.

Native map E должен связывать SHA установленного EXE/модуля и RVA с исходником
и его хешем. До согласованного пакета E D выводит native module/RVA без обещания
строки Pascal. Поздняя символизация старого события допустима только по карте
именно его машинного кода. Переписанный исходник другого build не подходит.

## Проверка и сдача

`python decomp/diagnostics/contracts/verify.py` проверяет synthetic packets,
идентичности, границы, координаты, несовместимые/повреждённые входы и ABI offsets
независимым x86 descriptor. Игра, DLL и native probes не исполняются.
Настоящие источники компилятора, точные script hooks, I/O crash safety, перенос
линий Pascal и runtime-поведение не доказываются синтетическими пакетами.
