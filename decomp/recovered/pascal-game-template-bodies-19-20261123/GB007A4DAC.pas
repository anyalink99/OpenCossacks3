unit GB007A4DAC;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type TD00862740 = class(TObject) constructor dep_00862740; end; TD00862740C = class of TD00862740;
type
TV007A4DAC = class;
TV007A4DAC = class(TObject)
  F4: TD0089DD0C;
  F8: Integer;
  FC: TD00862740;
  F10: Integer;
  constructor Create(A: Integer);
end;
var dep_0089D1DC: TD0089DD0CC;
var dep_0086245C: TD00862740C;
implementation
constructor TD00862740.dep_00862740;
begin end;
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV007A4DAC.Create(A: Integer);
begin
  F4 := dep_0089D1DC.dep_0089DD0C;
  F8 := A;
  FC := dep_0086245C.dep_00862740;
  F10 := -1;
end;
end.
