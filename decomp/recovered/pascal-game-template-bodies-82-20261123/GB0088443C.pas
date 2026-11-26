unit GB0088443C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  F4: TVec4;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  constructor Create;
end;
var
  dep_008FAF60: TVec4;
implementation
constructor TX.Create;
begin
  F14 := 1;
  F4 := dep_008FAF60;
  F1C := 0.5;
  F20 := 0;
  F24 := 0;
  F18 := 1;
end;
end.
