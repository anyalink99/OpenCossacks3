# Конструктор диалога, каретка SynEdit и IsNan для Single

Установлены Dialogs.TMessageForm.CreateNew, SynEdit.TCustomSynEdit.SetCaretXYEx,
SynEdit.TCustomSynEdit.InvalidateRect и Math.IsNan(const AValue: Single).
Это четыре полных Pascal-тела на 768 байт из трёх стендов Delphi 7.

Для создания диалога сверены расширенный локальный стек, флаг выделения и
восстановление обработчика Delphi. Методы SynEdit привязаны по VMT.
Перемещение каретки сохраняет оба finally, штатное освобождение блокировки
отрисовки и ABI координат. Предикат Single принимает четыре байта и
проверяет маску мантиссы как числовой литерал без релокации.

```powershell
python decomp/experiments/delphi-construction-caret-and-float-20261121/verify.py
```

Используются исходники в decomp/recovered/pascal-vcl-142,
decomp/recovered/pascal-synedit79/upstream и
decomp/recovered/pascal-delphi-wide-and-math. Порядок редактирования,
сборки и оконной проверки описан в [CONTRIBUTING](../../../CONTRIBUTING.md).
Правка с полной сборкой и поведение в игре ещё не проверялись.
