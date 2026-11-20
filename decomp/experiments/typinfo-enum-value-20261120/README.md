# TypInfo.GetEnumValue

Подключено полное 98-байтовое тело по VA `0x00420E8C`. Исходник Delphi 7
[TypInfo.pas](../../recovered/pascal-fast-rtl-123/TypInfo.pas#L794)
входит в существующий носитель `RTLProbe123`.

Ветвь `tkInteger` вызывает `StrToInt`. Для `tkEnumeration` с отрицательным
минимумом используются два `AnsiString` из `BooleanIdents`. В остальных
случаях имя разрешает `GetEnumNameValue`. В качестве независимого свидетеля
таблицы проверен полный replay уже принятого `GetEnumName`. MAP, релокации
обоих указателей и статические записи `False` и `True` сверены на обеих
сторонах. Таблица, RTTI, `GetEnumNameValue` и реализация прямых вызовов
остаются у прежних владельцев. Слой устанавливает только тело `GetEnumValue`.

Для свежей Delphi-компиляции и проверки [полного proof](proof.json) запустите
из настроенного checkout:

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/typinfo-enum-value-20261120/verify.py
```

Параметр `--work NEW_DIRECTORY` сохраняет DLL и MAP. Для изменения логики
используйте [порядок сборки полного EXE](../../recovered/README.md) и проверяйте
разрешение обычных перечислений, целочисленных RTTI и типов BOOL. Пробная
правка Pascal, общий checkpoint и выполнение в игре ещё не проверены.
