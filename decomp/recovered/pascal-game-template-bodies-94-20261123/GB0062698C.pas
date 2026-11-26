unit GB0062698C;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: TVec3;
  F18: TVec3;
  F24: Single;
  F28: Single;
  constructor Create;
end;
function dep_004A2144(X, Y, Z: Single): TVec3;
var
  dep_008FC308: PVec3;
implementation
constructor TP.Create; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
constructor TX.Create;
begin
  inherited Create;
  FC := dep_008FC308^;
  F18 := dep_004A2144(0, -1, 0);
  F24 := 0;
  F28 := 10;
end;
end.
