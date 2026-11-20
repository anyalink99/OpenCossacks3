# Относительные пути SysUtils

Подключён вложенный `ExtractFilePathNoDrive` из
[`SysUtils.pas`](../../recovered/pascal-fast-rtl-123/SysUtils.pas). Он
возвращает каталог без имени диска. Аргумент и возвращаемая строка
сохраняют исходный ABI Delphi 7. Владение результатом и очистка временной
строки подтверждены полным CFG, включая `finally`.

Новый носитель [RTLRelativePathProbe.dpr](../../recovered/pascal-rtl-relative-path-20261120/RTLRelativePathProbe.dpr)
удерживает `ExtractRelativePath` и его вложенный помощник в MAP.
[Доказательство](proof.json) сопоставляет сигнатуры обеих процедур, код и
релокации. Родительская процедура, операции со строками и пути к системным
API используют существующие привязки.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/rtl-relative-path-20261121/verify.py
```

`--work NEW_DIRECTORY` сохраняет DLL и MAP. После пробной правки соберите
[полный EXE](../../recovered/README.md) и в изолированной среде проверьте
пути с именем диска, относительные пути и пустое имя. Пробная правка
и выполнение в игре ожидаются.
