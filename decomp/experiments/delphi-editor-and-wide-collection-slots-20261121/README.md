# Виртуальные методы SynEdit и TNT WideStrings

Delphi 7 компилирует `TSynEditMark.SetLine(const Value: Integer)` из [SynEdit.pas](../../recovered/pascal-synedit79/upstream/SynEdit.pas) и `TWideStrings.AddStrings(Strings: TStrings)` из [TntWideStrings.pas](../../recovered/pascal-fast-tnt-112/TntWideStrings.pas). Слоты 12 и 64 связывают соответствующие тела с установленными типами Delphi. Проверяются полный размер и цепочка наследования получателя, строки MAP, границы CFG, все перемещения и точное воспроизведение 266 байт. Перегрузку с `TWideStrings` слот исключает.

`python decomp/experiments/delphi-editor-and-wide-collection-slots-20261121/verify.py` заново компилирует стенды и сверяет зафиксированное доказательство. Установленные слои входят в основной манифест. Проверка правки через полный EXE и проверка поведения в игре остаются отдельными открытыми стадиями.
