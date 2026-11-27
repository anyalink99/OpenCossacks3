unit GB00541550;
interface
type
TD0089DD0C = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  F4: TD0089DD0C;
  F8: Pointer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  constructor Create(P: Pointer);
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TX.Create(P: Pointer);
begin
  F8 := P;
  F4 := dep_0089D1DC.dep_0089DD0C;
  F4.F18 := False;
  F10 := 0;
  F14 := F10;
end;
end.
