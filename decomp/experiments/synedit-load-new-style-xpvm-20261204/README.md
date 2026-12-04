# SynEdit LoadNewStyle на Delphi 7.1 с детерминированной памятью компилятора

Пакет устанавливает `TSynHighlighterAttributes.LoadFromBorlandRegistry.LoadNewStyle` (0x8A1C88, 1 033 байта:
тело 924 байта, обработчики `finally` 22 и 53 байта и два промежутка 7 и 27 байт между ними) из неизменённого
`SynEditHighlighter.pas` SynEdit 2.0.3. Источник кредита — только это тело.

## Почему отдельный стенд и профиль

DCC32 выбирает форму выхода из `try..except` при `Exit` по неинициализированному байту узла вызова строковой
функции (`.local/wave11/SYNVAR/rules.md`). В исходном стенде `SynLocaleProbe.dpr` этот байт случаен: на
современной Windows адреса арены компилятора зависят от случайного размещения памяти. Решение владельца
Q-SYNORD4-1 = A (4 декабря 2026):

- профиль `delphi71-xpvm` ([компилятор](../../recovered/tools/Delphi71-xpvm/README.md)): официальный DCC32 7.1
  (версия RTL игры) с шимом, который размещает память DCC32 детерминированно; логика компилятора не меняется;
- отдельный стенд [SynLoadNewStyleProbe.dpr](../../recovered/pascal-synedit79/SynLoadNewStyleProbe.dpr): те же
  экспорты, что у `SynLocaleProbe.dpr`, в `uses` сначала четыре модуля того же замыкания (`SynEditStrConst`,
  `SyncObjs`, `ToolWin`, `SynTextDrawer`) и `SynEditHighlighter` перед `SysUtils`. Новый код не линкуется.

Существующий слой SynEdit на Delphi 7.0 и его стенд не меняются. Порядок `uses` найден поиском волны 13
(SYNORD4) и объяснён измерением: родная форма получается, когда младший байт вершины второго временного блока
равен 0x88/0xC4/0xC8/0xFC; порядок модулей задаёт этот байт через пулы модулей, скомпилированных до
`SynEditHighlighter`.

## Доказательство

`verify.py` пересобирает компилятор (`tools/delphi71_xpvm.py`) и сверяет его с закреплённым деревом, затем
делает свежую компиляцию стенда, разбирает MAP, проверяет владельца строк исходника, полный граф исключений
`d7-except-multiframe-stack-v2` (тот же установленный профиль, что у соседней `LoadOldStyle`), привязки
адресов замороженным ядром свидетельств, таблицу `Pal16` (`pal16.py`) и точный replay в фиксированный слот.
Независимый владелец — установленный прямой вызов из `LoadFromBorlandRegistry` (0x8A21A4).

`check_installation.py decomp/game/cossacks.exe` прогоняет голову канонического установщика
(`d7_case_record_copy_install`) только на этом слое: слот заполняется `int3`, установщик компилирует слой
компилятором `delphi71-xpvm` в изолированном каталоге и восстанавливает исходные байты.

```powershell
python decomp/experiments/synedit-load-new-style-xpvm-20261204/verify.py
python decomp/experiments/synedit-load-new-style-xpvm-20261204/check_installation.py decomp/game/cossacks.exe
```

## Правка и ограничения

Правка `LoadNewStyle` возможна в `upstream/SynEditHighlighter.pas`; после неё нужен новый парный proof, а форма
выходов может измениться при любой правке модулей до `SynEditHighlighter` в порядке компиляции. Проверки
изменения исходника и поведения не выполнялись (pending). Строковые литералы после тела (0x8A2091…) и сам
`LoadFromBorlandRegistry` в этот пакет не входят.
