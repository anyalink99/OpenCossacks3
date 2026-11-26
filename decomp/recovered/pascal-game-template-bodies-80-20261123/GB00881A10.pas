unit GB00881A10;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-4-1] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TD0088443C = class(TObject) constructor dep_0088443C; end;
TD0088443CC = class of TD0088443C;
TP = class(TObject)
  constructor Create;
end;
TV = class(TP)
  F4: Integer;
  Pad0: array[0..3] of Byte;
  FC: Integer;
  F10: Single;
  F14: TD0089DD0C;
  F18: TVec3;
  Pad1: array[0..7] of Byte;
  F2C: Integer;
  Pad2: array[0..$44-$30-1] of Byte;
  F44: TD0088443C;
  constructor Create(A: Integer);
end;
var
  dep_0089D1DC: TD0089DD0CC;
  dep_00881648: TD0088443CC;
  dep_008FC308: PVec3;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD0088443C.dep_0088443C; begin end;
constructor TP.Create; begin end;
constructor TV.Create(A: Integer);
begin
  F4 := A;
  F14 := dep_0089D1DC.dep_0089DD0C;
  F14.F18 := False;
  F44 := dep_00881648.dep_0088443C;
  FC := 20;
  F10 := 1;
  F18 := dep_008FC308^;
  F2C := 0;
  inherited Create;
end;
end.
