unit GB008401AC;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad: array[0..$18-5] of Byte;
  F18: TVec3;
  constructor Create;
end;
var dep_008FC834: PVec3;
implementation
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F18 := dep_008FC834^;
end;
end.
