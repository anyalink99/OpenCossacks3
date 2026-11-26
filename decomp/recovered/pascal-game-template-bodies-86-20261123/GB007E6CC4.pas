unit GB007E6CC4;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TP = class(TObject)
  F4: TVec4; F14: TVec4; F24: Single; F28: Single; F2C: Single; F30: Single; F34: Single;
  F38: Boolean; F3C: TVec4; F4C: TVec4; F5C: TVec4; F6C: Byte;
end;
TX = class(TObject)
  procedure sub_007E6CC4(P: TP);
end;
var dep_008FC9DC: PVec4; dep_008FCE14: PVec4;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
implementation
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
procedure TX.sub_007E6CC4(P: TP);
begin
  P.F4 := dep_004A21E8(0, 0, 0, 0);
  P.F14 := dep_004A21E8(0, 0, -1, 0);
  P.F24 := 0;
  P.F28 := 180;
  P.F2C := 1;
  P.F30 := 0;
  P.F34 := 0;
  P.F38 := True;
  P.F3C := dep_008FC9DC^;
  P.F4C := dep_008FCE14^;
  P.F5C := dep_008FC9DC^;
  P.F6C := 2;
end;
end.
