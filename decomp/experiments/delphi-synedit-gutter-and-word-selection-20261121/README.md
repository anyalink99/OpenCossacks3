# Поле редактора и выделение слов SynEdit

Восстановлены шесть процедур из [SynEdit.pas](../../recovered/pascal-synedit79/upstream/SynEdit.pas) и [SynEditMiscProcs.pas](../../recovered/pascal-synedit79/upstream/SynEditMiscProcs.pas). Они рисуют боковое поле, отметки и градиент, обновляют параметры подсветки и выделяют слова с учётом многобайтовых символов. Парный слот VMT и прямые вызовы из принятых методов закрепляют владельцев, включая вложенные процедуры. Проверены типы классов, ABI извлечения RGB и перегрузка рисования из `TCustomImageList`.

`python decomp/experiments/delphi-synedit-gutter-and-word-selection-20261121/verify.py` заново компилирует стенд и воспроизводит 3 821 байт. Изменение через полный EXE и поведение в игре остаются открытыми стадиями.
