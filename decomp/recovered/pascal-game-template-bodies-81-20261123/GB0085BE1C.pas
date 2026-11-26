unit GB0085BE1C;
interface
type
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TD0089DD0C = class(TA) constructor dep_0089DD0C; end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  F4: Single;
  F8: Single;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  Pad0: array[0..$2C-$20-1] of Byte;
  F2C: TA;
  F30: TA;
  constructor Create;
end;
var
  dep_0085BA6C: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TX.Create;
begin
  F2C := dep_0085BA6C.dep_0089DD0C;
  F2C.F18 := False;
  F30 := dep_0085BA6C.dep_0089DD0C;
  F30.F18 := False;
  F4 := 0;
  F8 := 0;
  F10 := 0;
  F14 := 0;
  F18 := 0;
  F1C := 0;
  FC := 0;
end;
end.
