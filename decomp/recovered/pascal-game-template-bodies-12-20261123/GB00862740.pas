unit GB00862740;
interface
type
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TD008652A4 = class(TObject) constructor dep_008652A4; end;
TD008652A4C = class of TD008652A4;
TP00862740 = class(TObject) constructor Create; end;
TV00862740 = class(TP00862740) F4: Integer; F8: Integer; FC: Integer; F10: Integer; F14: TD0089DD0C; F18: TD008652A4; F1C: Integer; Pad0: array[0..3] of Byte; F24: Integer;  constructor Create; end;
var dep_0089D1DC: TD0089DD0CC;
var dep_00862314: TD008652A4C;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TD008652A4.dep_008652A4;
begin end;
constructor TP00862740.Create;
begin end;
constructor TV00862740.Create;
begin inherited Create; F4 := 0; F8 := 0; FC := -1; F10 := 0; F14 := dep_0089D1DC.dep_0089DD0C; F18 := dep_00862314.dep_008652A4; F1C := 0; F24 := -1; end;
end.
