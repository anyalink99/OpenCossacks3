# Поиск границ строки и копирование буферов Delphi 7

Установлены `AnsiLastChar`, `LastDelimiter` и `StrNew` на 186 байт.
[Доказательство](proof.json) связывает имена SysUtils с исходными объявлениями
в [RTLAnsiCopiesProbe.dpr](../../recovered/pascal-rtl-ansi-copies-20261121/RTLAnsiCopiesProbe.dpr).
Алгоритмы взяты из SysUtils, типизированные локальные записи удерживают
указатели в тех же местах стека.

`AnsiLastChar` возвращает заимствованный указатель в существующую
AnsiString или nil. `LastDelimiter` возвращает индекс символа с учётом
многобайтовых последовательностей. `StrNew` возвращает отдельный
буфер Delphi с нулём в конце. Для его освобождения вызывающий код использует
`StrDispose`. Операции выделения, копирования и освобождения используют
ранее установленные имена и нативные границы.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-ansi-copy-delimiters-20261121/verify.py
```

`--work NEW_DIRECTORY` сохраняет DLL и MAP. После правки соберите
[полный EXE](../../recovered/README.md) и в изолированной среде проверьте
пустые строки, разделитель в многобайтовой последовательности и цикл
выделения и освобождения копии. Проверки правки и поведения ожидаются.
