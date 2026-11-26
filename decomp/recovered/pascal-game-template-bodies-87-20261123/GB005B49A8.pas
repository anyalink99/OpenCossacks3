unit GB005B49A8;
interface
type
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
var
  dep_0089D1DC: TD0089DD0CC;
  dep_0090435C: TD0089DD0C;
procedure sub_005B49A8;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure sub_005B49A8;
begin end;
initialization
  dep_0090435C := dep_0089D1DC.dep_0089DD0C;
  dep_0090435C.F18 := False;
end.