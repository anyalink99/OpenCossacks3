# Файловые перегрузки и ошибка списка Delphi 7

Три тела из [SysUtils.pas](../../recovered/pascal-fast-rtl-123/SysUtils.pas)
и [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas) подключены в
основной манифест через существующий носитель `RTLProbe123`. Свежий [proof](proof.json)
содержит 122 точных байта, строки MAP, границы обеих CFG и полный replay.

| Вход | Байты | Контракт |
| --- | ---: | --- |
| `SysUtils.FileCreate(const FileName: string; Rights: Integer)` | 6 | На Windows передаёт строку установленной одноаргументной перегрузке и возвращает файловый дескриптор. |
| `TList.Error(const Msg: string; Data: Integer)` | 50 | Формирует `EListError` и передаёт адрес вызова. Вложенный `ReturnAddr`, VMT исключения и Delphi runtime остаются нативными границами. |
| `TFileStream.Create(const FileName: string; Mode: Word)` | 66 | Передаёт имя, режим и нулевые права трёхаргументному конструктору с соблюдением флага выделения Delphi. Владение дескриптором остаётся у `TFileStream`. |

Трёхаргументный конструктор остаётся нативным. Фиксированный индекс обрывается
перед его обработчиком и эпилогом. Для установки нужны доказательство их границ,
claim на продолжение и привязки обоих ресурсов ошибок. `TCollection.Assign`
требует проверки полного CFG с несколькими путями очистки. У
`FindMatchingFile` компилятор из снимка Delphi распределяет регистр результата
иначе. У `ExcludeTrailingPathDelimiter` эталонное тело содержит преобразование
строки и другой вызов. Для вложенного `ExtractFilePathNoDrive` нужно
сделать достижимым `ExtractRelativePath` в пробном носителе.

В настроенном checkout выполните fresh verifier под VA claim. Параметр
`--work NEW_DIRECTORY` сохраняет DLL и MAP.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-file-and-list-overloads-20261120/verify.py
```

После пробной правки используйте [штатную сборку полного EXE](../../recovered/README.md).
В изолированной копии можно проверить открытие существующего файла, создание
нового файла и исключения при ошибке открытия или недопустимом индексе списка.
Общий чекпоинт, пробные правки и выполнение в игре ожидаются.
