# SynEdit 2.0.3 и редактор скриптов

Этот слой переносит восемь методов из сохранённого Delphi carrier. Заимствованные
представления `TCustomSynEdit`, `TSynEditMark`, `TSynEditMarkList` и
`TSynWordWrapPlugin` используют родные объекты и таблицы игры. Слой включает
только тела из manifest. Создание, копирование и уничтожение объектов по размеру
carrier, подстановка VMT и перенос таблиц редактора не поддерживаются.

Методы охватывают `DoOnPaintTransient`, `GetWordAtCursor`, `IsBreakChar`,
`GetIsBookmark`, `Notify`, `SetInternalImage`, `SetVisible` и `WrapLines`.
Внешние вызовы, заимствованные поля и нативные данные остаются закреплены
доказанными адресами. [Доказательство и исходные копии](../../experiments/synedit79-restored-20261120/README.md)

Чтобы проверить обычную компиляцию неизменённых исходников, запустите из корня
репозитория `python decomp/experiments/synedit79-restored-20261120/verify.py`.
Смешанная сборка использует фиксированные интервалы и MAP-привязки. Для правки
сохраняйте ABI, границы и ссылки, обновляйте затронутый proof и собирайте полный
EXE по `CONTRIBUTING.md`. Проверка правки исходника и поведения редактора ожидается.

## Стенд LoadNewStyle (Delphi 7.1, профиль `delphi71-xpvm`)

`SynLoadNewStyleProbe.dpr` — второй стенд тех же исходников только для
`TSynHighlighterAttributes.LoadFromBorlandRegistry.LoadNewStyle` (0x8A1C88). Он собирается компилятором
[Delphi71-xpvm](../tools/Delphi71-xpvm/README.md) (официальный DCC32 7.1 с детерминированной раскладкой
памяти) и библиотекой `tools/Delphi71/lib`; экспорты те же, что у `SynLocaleProbe.dpr`, порядок `uses` другой.
От порядка компиляции модулей до `SynEditHighlighter` зависит форма выходов из `try..except` в `LoadNewStyle`,
поэтому стенд и порядок закреплены доказательством
[synedit-load-new-style-xpvm-20261204](../../experiments/synedit-load-new-style-xpvm-20261204/README.md)
(граф исключений — профиль `d7-except-pop-leave-v1`: `Exit` № 7 снимает кадр формой `pop fs:[0]`).
Слои на `SynLocaleProbe.dpr` (Delphi 7.0) этот стенд не затрагивает.

Правка `LoadNewStyle` или модулей, компилируемых до `SynEditHighlighter`, требует нового парного proof этого
пакета; правка остальных модулей стенда должна сохранить его proof. Проверки правки исходника и поведения
(чтение подсветки из реестра Delphi 4/5) не выполнялись.
