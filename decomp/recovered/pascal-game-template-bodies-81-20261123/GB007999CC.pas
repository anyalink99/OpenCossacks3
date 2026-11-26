unit GB007999CC;
interface
type
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TB = class(TObject)
end;
TD00795F2C = class(TB) constructor dep_00795F2C; end;
TD00795F2CC = class of TD00795F2C;
TD0089DD0C = class(TA) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad0: array[0..$38-5] of Byte;
  F38: TB;
  F3C: Integer;
  F40: Integer;
  F44: TA;
  constructor Create;
end;
var
  dep_0079162C: TD00795F2CC;
  dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD00795F2C.dep_00795F2C; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F38 := dep_0079162C.dep_00795F2C;
  F3C := 0;
  F44 := dep_0089D1DC.dep_0089DD0C;
  F44.F18 := False;
end;
end.
