# Delphi 7.1 Update (компилятор 7.0.8.1)

Полная установка Delphi 7 Enterprise с официальным обновлением 7.1: `bin` и `lib` из
[tools/Delphi7](../Delphi7), к которым применены дельты обновления. Каталог Delphi 7.0 не меняется;
слой выбирает компилятор своими полями `compiler`, `compiler_sha256`, `compiler_support`,
`libraries` и `library_directory`.

## Происхождение и воспроизведение

Официальный установщик `d7_ent_upd1_1.exe` (11 447 151 байт, SHA-256
`e346b45ecbb967a798fa4542a617f359b227dca2fcc11dafe9170a5d1f0c91f4`) со
[страницы загрузок Embarcadero](https://altd.embarcadero.com/devsupport/delphi/d7/update1r2/Delphi_71_Ent_Update_Inline/d7_ent_upd1_1.exe).
Установщик не запускался. [tools/delphi71_update.py](../../../../tools/delphi71_update.py) делает следующее:

1. декодирует поток InstallShield и извлекает `Delphi 7 Update 1 Enterprise.msp`;
2. извлекает 7-Zip кабинет `PCW_CAB_Family1`;
3. применяет дельты PA19 системным `mspatcha.dll` к файлам Delphi 7.0 репозитория.

Обновление меняет 9 файлов `bin` (среди них `DCC32.EXE` и `DCC70.DLL` 7.0.8.1) и 30 DCU в `lib`,
в том числе System, SysUtils, Variants, Forms, Graphics, Menus, StdCtrls, ComCtrls, IniFiles и Registry.
Список изменённых файлов — в поле `patched` [manifest.json](manifest.json). Остальные 764 файла
скопированы без изменений, это DCU, собранные компилятором 7.0.

```powershell
python tools/delphi71_update.py verify
python tools/delphi71_update.py build --installer d7_ent_upd1_1.exe --out C:\tmp\d71
```

`verify` пересчитывает хеши всех 806 файлов и 51 файла исходников по манифестам.
Изменённые исходники лежат в [decomp/reference/delphi7-update1](../../../reference/delphi7-update1/README.md).

## Измерения 30 ноября 2026

| Сборка тестовой DLL (509 процедур System/SysUtils из карты IDR) | Совпадает с оригиналом |
| --- | ---: |
| DCU Delphi 7.0 | 431 |
| исходники 7.1, компилятор 7.0 | 428 |
| исходники 7.1, компилятор 7.0, `-$O-` | 277 |
| исходники 7.1, компилятор 7.1 | 483 |
| DCU Delphi 7.1 | 486 |

Расхождения RTL объясняет кодогенерация компилятора 7.1, а не правки исходников. Например,
`TObject.ClassType` в 7.1 проводит `Result` через стековую ячейку (`push ecx … pop edx`).
FmtStr, WideFmtStr, `TMultiReadExclusiveWriteSynchronizer.BeginRead/BeginWrite`, LastDelimiter,
SysGetMem/SysFreeMem и @ValInt64 совпадают только с 7.1. Ухудшений относительно 7.0 нет.

На 150 случайных принятых слоях игры (2 789 засчитанных тел) компилятор 7.1 даёт другой код
для 88 тел, библиотека на это не влияет. Например, `ExtCtrls.TImage.GetPalette` из DCU, которое
обновление не меняло, и ряд реконструированных тел игры с другим размером кадра. Поэтому компилятор
выбирается по происхождению модуля: обновлённые 7.1 модули — 7.1, остальные — 7.0.
Для кода игры выбор подтверждает доказательство каждого слоя.

## Зависимости и ограничения

- С 30 ноября в `lib` обоих наборов лежат официальные ресурсы VCL `CONTROLS.RES`, `BUTTONS.RES`, `EXTDLGS.RES`
  (все 26 ресурсов байт в байт есть в `.rsrc` игры); они раньше выпадали из-за `*.res` в `decomp/.gitignore`. Теперь
  юниты с Controls/Forms/Buttons/ExtDlgs линкуются в раунде, а `tools/d7_lifter/vcl_res.py` закрепляет эти файлы в
  `libraries` каждого нового слоя.

- Компилятор 7.1 собирает и DCU 7.0 из этого `lib` (формат DCU общий).
- Простой тест финализации записи-`out` даёт в 7.1 тот же порядок, что и в 7.0. Отличающиеся места
  оригинала (`mov edx,[TypeInfo]; lea eax,SR`) этим обновлением не объясняются.
- 23 процедуры System/SysUtils не совпали ни с одной сборкой (часть — перегрузки с общим именем).
- Наличие компилятора не даёт source credit. Тела засчитываются только полным Pascal/MAP/CFG/ABI/replay proof.
