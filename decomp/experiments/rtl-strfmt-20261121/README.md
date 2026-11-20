# Форматирование в ANSI-буфер Delphi 7

Установлена перегрузка `StrFmt(Buffer, Format; Args)` на 73 байта.
[Доказательство](proof.json) сопоставляет полные CFG, MAP и привязки
`SysUtils.FormatBuf`, длины C-строки и возвращаемого указателя.

[RTLFormatProbe.dpr](../../recovered/pascal-rtl-ansi-format-20261121/RTLFormatProbe.dpr)
сохраняет исходный алгоритм SysUtils с типизированным локальным указателем.
Функция записывает нулевой байт после результата и возвращает
переданный буфер. Владение буфером и обеспечение его ёмкости остаются
у вызывающего кода. При nil в любом из двух указателей возвращается nil.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-strfmt-20261121/verify.py
```

После пробной правки соберите [полный EXE](../../recovered/README.md)
и в изолированной среде проверьте форматирование, положение завершающего
нуля и обе ветки nil. Пробная правка и выполнение в игре ожидаются.
