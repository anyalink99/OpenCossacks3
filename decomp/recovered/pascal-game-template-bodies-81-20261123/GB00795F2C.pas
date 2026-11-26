unit GB00795F2C;
//SYM TX.Create
//BINDS {"GB00795F2C.TP.Create": 7939012}
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TP = class(TObject) constructor Create; end;
TX = class(TP)
  Pad0: array[0..$24-5] of Byte;
  F24: TVec3;
  F30: TVec3;
  F3C: Single;
  Pad1: array[0..$60-$40-1] of Byte;
  F60: Integer;
  constructor Create;
end;
var
  dep_008FC308: PVec3;
implementation
constructor TP.Create; begin end;
constructor TX.Create;
begin
  inherited Create;
  F24 := dep_008FC308^;
  F30 := dep_008FC308^;
  F60 := 0;
  F3C := 8;
end;
end.
