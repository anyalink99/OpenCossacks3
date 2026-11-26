unit GB0078A064;
interface
type
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TD0089DD0C = class(TA) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  F4: TA;
  F8: Integer;
  FC: TA;
  F10: Single;
  constructor Create;
end;
var
  dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F4 := dep_0089D1DC.dep_0089DD0C;
  F4.F18 := False;
  FC := dep_0089D1DC.dep_0089DD0C;
  FC.F18 := False;
  F10 := 1.5;
end;
end.
