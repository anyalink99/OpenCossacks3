unit GB0055B634;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type TD004FAC98 = class(TObject) constructor dep_004FAC98(P0: Integer); end; TD004FAC98C = class of TD004FAC98;
type
TV0055B634 = class;
TP0055B634 = class(TObject) constructor Create; end;
TV0055B634 = class(TP0055B634)
  F4: TD0089DD0C;
  F8: TD004FAC98;
  FC: AnsiString;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  constructor Create(A: Integer; S0: Integer; const S1: AnsiString);
end;
var dep_0089D1DC: TD0089DD0CC;
var dep_004F608C: TD004FAC98C;
implementation
constructor TD004FAC98.dep_004FAC98(P0: Integer);
begin end;
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0055B634.Create;
begin end;
constructor TV0055B634.Create(A: Integer; S0: Integer; const S1: AnsiString);
begin
  inherited Create;
  F14 := 0;
  F10 := S0;
  F4 := dep_0089D1DC.dep_0089DD0C;
  F8 := dep_004F608C.dep_004FAC98(A);
  FC := S1;
  F18 := 0;
  F1C := 0;
  F20 := 0;
  F24 := 0;
  F28 := 0;
end;
end.
