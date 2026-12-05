# SynEdit LoadNewStyle на Delphi 7.1 с детерминированной памятью компилятора

Пакет устанавливает `TSynHighlighterAttributes.LoadFromBorlandRegistry.LoadNewStyle` (0x8A1C88..0x8A20A2,
1 050 байт по полному графу исключений: три фрагмента фиксированного индекса 924 + 22 + 53 = 999 байт, два
промежутка 7 и 27 байт между ними и 17 байт после индекса — переходник внешнего `finally` 0x8A2091 и эпилог)
из неизменённого `SynEditHighlighter.pas` SynEdit 2.0.3. Источник кредита — только это тело.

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
делает свежую компиляцию стенда, разбирает MAP, проверяет владельца строк исходника, полный граф исключений,
привязки адресов замороженными свидетельствами `delphi-early-finally-unwind-20261121` (ядро свидетельств плюс
ABI `@TryFinallyExit`), таблицу `Pal16` (`pal16.py`) и точный replay в фиксированный слот. Независимый
владелец — установленный прямой вызов из `LoadFromBorlandRegistry` (0x8A21A4).

Профиль графа — новый версионный `d7-except-pop-leave-v1`
([d7_except_pop_leave.py](../../toolchain/c3/d7_except_pop_leave.py), тесты `test_d7_except_pop_leave`).
Все семь `Exit` в `LoadNewStyle` дважды вызывают `@TryFinallyExit` и снимают кадр `try..except`; шесть делают
это формой `xor eax,eax; pop edx; pop ecx; pop ecx; mov fs:[eax],edx`, а `Exit` № 7 (0x8A1F22) — формой
`pop dword ptr fs:[0]; add esp,8`. Ранние переходы `finally` знает только принятый
`d7-except-compiler-tail-v4`, вторую форму не принимал ни один профиль (`unrecognized_segment_access`).
Новый профиль — закреплённые по SHA тексты v4 (обход и связывание) и ровно одна дополнительная форма снятия
кадра: точные 10 байт и прямой `jmp` вперёд, как у формы `xor`; всё остальное — неизменённый код v4.
Replay профиля зарегистрирован в голове установщика (`d7_case_record_copy_install._RULES_WAVE`) и в
`tools/d7_lifter/installed_profiles.py`. Решение о правиле — QUESTIONS (Q-SYNPROF-1).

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
изменения исходника и поведения не выполнялись (pending). Выравнивание и строковые литералы после тела (0x8A20A2..0x8A21A4)
и сам `LoadFromBorlandRegistry` в этот пакет не входят.

## Проверка на чистом checkout (маршрут публикации 17)

Замороженный `inputs-sha256.json` записан в рабочем дереве Windows, где три карты
`fast-script-98ad/98af/98ag/native-idr-evidence.map` имеют CRLF; в Git они хранятся с LF и без записи в
`.gitattributes`, поэтому `verify.py` на свежем checkout (detached worktree валидатора) отказывает только из-за
концов строк. Свежий верификатор в ledger — `verify_checkpoint.py` (по образцу `zlib-104/verify_checkpoint.py`):
он требует, чтобы каждая карта была ровно закоммиченными LF-байтами (SHA-256 закреплён) или их CRLF-формой и чтобы
замороженный пин был SHA-256 этой CRLF-формы, запускает неизменённый `verify.py` в том же процессе на CRLF-форме и
затем побайтово возвращает исходные байты. Ни одна проверка `verify.py` не изменена.
