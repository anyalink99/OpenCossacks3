# SynEdit and TNT WideStrings Virtual Methods

Delphi 7 compiles `TSynEditMark.SetLine(const Value: Integer)` from [SynEdit.pas](../../recovered/pascal-synedit79/upstream/SynEdit.pas) and `TWideStrings.AddStrings(Strings: TStrings)` from [TntWideStrings.pas](../../recovered/pascal-fast-tnt-112/TntWideStrings.pas). Slots 12 and 64 bind the respective bodies to installed Delphi types. Full receiver size and inheritance chain, MAP lines, CFG bounds, all relocations, and exact replay of 266 bytes are verified. The slot rules out the `TWideStrings` overload.

`python decomp/experiments/delphi-editor-and-wide-collection-slots-20261121/verify.py` recompiles the harnesses and checks the pinned proof. The installed layers are part of the main manifest. Edit testing via full EXE and in-game behavior testing remain open stages.
