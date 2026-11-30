# Исходники Delphi 7.1 Update

50 исходных `.pas` Delphi 7 Enterprise, которые меняет официальное обновление 7.1, а также
`readme_upd1.txt` из обновления. Пути совпадают с [снимком Delphi 7](../delphi7/README.md).
Файлы, которых здесь нет, обновление не меняет: берите их из снимка Delphi 7.

- `Source/Rtl/Sys/System.pas`, `SysInit.pas`, `SysUtils.pas`, `Variants.pas` — runtime.
- `Source/Rtl/Common/ComServ.pas`, `IniFiles.pas`, `Registry.pas`.
- `Source/Vcl/` — Forms, Graphics, Menus, StdCtrls, ComCtrls, AxCtrls, Printers, ValEdit и модули баз данных.
- `Source/Clx/` — модули CLX.

Снимок получен [tools/delphi71_update.py](../../../tools/delphi71_update.py) применением дельт
официального установщика к снимку Delphi 7. Хеши всех файлов закреплены в [manifest.json](manifest.json);
происхождение и измерения описаны в [tools/Delphi71](../../recovered/tools/Delphi71/README.md).
Снимок не редактируйте: для эксперимента копируйте файлы в отдельный каталог. Он не подключён
к `recovered/project.json` и сам по себе не даёт прироста покрытия.

Для воспроизведения кода RTL 7.1 одних исходников мало: их нужно собирать компилятором 7.1.
Тот же System.pas, собранный компилятором 7.0, даёт код 7.0.
