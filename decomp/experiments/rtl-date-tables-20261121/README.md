# Календарные преобразования Delphi 7

В локальной сборке подключены `SysUtils.TryEncodeDate` и
`SysUtils.DecodeDateFully` на 541 байт. [Доказательство](proof.json)
содержит полный MAP, CFG и точный replay обеих функций.

[RTLDateTablesProbe.dpr](../../recovered/pascal-rtl-ansi-dates-20261121/RTLDateTablesProbe.dpr)
сохраняет календарные алгоритмы SysUtils, типы Delphi и указатель на
строку таблицы дней. В образе функции обращаются к существующей таблице
`MonthDays`, сверенной как 24 значения Word. `Math.DivMod` подтверждён
побайтовым совпадением с одноимённым приватным помощником SysUtils.
Таблица и тело помощника сохраняют существующее нативное владение.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-date-tables-20261121/verify.py
```

`--work NEW_DIRECTORY` сохраняет DLL и MAP. После правки соберите
[полный EXE](../../recovered/README.md) и проверьте недопустимые даты,
февраль високосного и обычного года, нулевые даты и переходы года.
Пробные правки и выполнение в игре ожидаются.
