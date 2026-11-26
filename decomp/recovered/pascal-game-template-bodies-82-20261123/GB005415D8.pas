unit GB005415D8;
interface
type
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  F4: TD0089DD0C;
  constructor sub_005415D8;
end;
var
  dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TX.sub_005415D8;
begin
  F4 := dep_0089D1DC.dep_0089DD0C;
  F4.F18 := False;
end;
end.
