unit GB00791DE8;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TF14 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  Pad0: array[0..7] of Byte;
  F1C: Byte;
  Pad1: array[0..18] of Byte;
  F30: Integer;
  Pad2: array[0..43] of Byte;
  F60: Boolean;
end;
TV00791DE8 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: TF14;
  Pad0: array[0..203] of Byte;
  FE4: Integer;
  FE8: TVec3;
  FF4: Integer;
  FF8: TVec3;
  function dep_007B1F4C: Integer;
  procedure M;
end;
var
  dep_008FC308: PVec3;
  dep_008FC358: PVec3;
function dep_004A6D10(A, B: Integer): Integer;
implementation
function TV00791DE8.dep_007B1F4C: Integer; begin Result := 0; end;
function dep_004A6D10(A, B: Integer): Integer; begin Result := 0; end;
procedure TV00791DE8.M;
var P: TF14;
begin
  P := F14;
  if P.F60 then
    FE4 := P.F10
  else if P.F1C = 1 then
    FE4 := P.F10
  else if P.F1C = 3 then
    FE4 := dep_004A6D10(P.F30, dep_007B1F4C * 2)
  else
    FE4 := dep_004A6D10(P.F30, dep_007B1F4C);
  if FE4 <= 0 then
    FE4 := 1;
  FE8 := dep_008FC308^;
  FF4 := 0;
  FF8 := dep_008FC358^;
end;
end.
