# Преобразование BOOL для прокрутки и анимации VCL

Установлены `Forms.SetAnimation` и вложенная процедура
`TControlScrollBar.Update.UpdateScrollProperties` на 302 уникальных байта.
Обе компилируются из существующего [Forms.pas](../../recovered/pascal-vcl-142/Forms.pas)
в носителе `VCLProbe142`.

`SetAnimation` передаёт `TAnimationInfo` в существующий импорт
`SystemParametersInfoA`. Вложенная процедура выбирает набор свойств по типу
полосы прокрутки и передаёт их в `FlatSB_SetScrollProp`. Типы и содержимое
обеих таблиц сверены с исходным `CommCtrl.pas` и полным уникальным блоком в
`DATA`. MAP и индексы задают независимые пределы. Проверены полные CFG,
прямые вызовы, отсутствие сегментных обращений и точная машинная форма
преобразования Delphi Boolean в Win32 BOOL. Таблицы, импорты, родительская
процедура прокрутки и Win32-хранилище состояния остаются у прежних владельцев.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/vcl-scroll-animation-20261120/verify.py
```

`--work NEW_DIRECTORY` сохраняет DLL, MAP и лог. Путь правки и сборки
описан в [руководстве основного проекта](../../recovered/README.md).
Контроль пробной правки, полный checkpoint и выполнение в игре ожидаются.
