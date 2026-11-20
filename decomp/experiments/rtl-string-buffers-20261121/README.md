# Строки и указатели SysUtils

Подключены `Trim(WideString)`, `StrBufSize`, `StrScan` и `UpperCase`.
[Доказательство](proof.json) хранит 208 байтов исходного кода с точным
replay, полными CFG и строками Delphi MAP.

`Trim` использует исходную перегрузку [SysUtils.pas](../../recovered/pascal-fast-rtl-123/SysUtils.pas).
Две операции сравнения читают 16-битные символы. Три функции из
[RTLAnsiBuffersProbe.dpr](../../recovered/pascal-rtl-ansi-buffers-20261121/RTLAnsiBuffersProbe.dpr)
используют алгоритмы Delphi 7 с типизированными локальными записями,
воспроизводящими расположение указателей в стеке. `StrBufSize` читает
заголовок существующего буфера Delphi. `StrScan` возвращает заимствованный
указатель или nil. `UpperCase` работает с AnsiString и преобразует ASCII
в выделенном Delphi результате. Владение буферами сохраняется у вызвавшего кода.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-string-buffers-20261121/verify.py
```

`--work NEW_DIRECTORY` сохраняет DLL и MAP. После пробной правки соберите
[полный EXE](../../recovered/README.md) и в изолированной среде проверьте
пустую WideString, пробелы на её краях, поиск нулевого и отсутствующего
байтов и буфер, выделенный через `StrAlloc`. Пробная правка и выполнение
в игре ожидаются.
