# Табуляция, отступ и повтор команд SynEdit

Восстановлены пять тел из [SynEdit.pas](../../recovered/pascal-synedit79/upstream/SynEdit.pas), в том числе `DoTabKey`, `DoBlockIndent` и `Redo`. Их владение подтверждает парное прохождение веток виртуального `ExecuteCommand` для числовых значений из `SynEditKeyCmds.pas`. Для `InsertBlock` и вложенного `RemoveGroupBreak` подтверждены прямые вызовы и их области в Pascal. `ExecuteCommand`, `RedoItem` и `AddChange` остаются зависимостями, их байты здесь не учитываются.

`python decomp/experiments/delphi-synedit-tab-indent-redo-20261121/verify.py` заново компилирует стенд, проверяет полные CFG и воспроизводит 2 976 байт. Проверка изменений через полный EXE и выполнение в игре остаются открытыми стадиями.
