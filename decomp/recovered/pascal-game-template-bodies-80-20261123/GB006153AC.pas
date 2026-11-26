unit GB006153AC;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TC007C3160 = class(TObject) end;
TP = class(TObject)
  constructor Create;
end;
TV = class(TP)
  Pad0: array[0..$C-4-1] of Byte;
  FC, FD: Boolean;
  Pad1: array[0..1] of Byte;
  F10, F14, F18: Integer; F1C: Single;
  F20, F24: Integer;
  F28, F29: Boolean;
  Pad2: array[0..1] of Byte;
  F2C: TVec3;
  F38: Boolean;
  function dep_004CC5C8: TObject;
  constructor Create;
end;
var dep_008FC834: PVec3;
implementation
constructor TP.Create; begin end;
function TV.dep_004CC5C8: TObject; begin Result := nil; end;
constructor TV.Create;
begin
  inherited Create;
  FC := False;
  F10 := 250;
  F14 := -1;
  F18 := -1;
  F1C := 0;
  F20 := 0;
  F24 := F20;
  FD := True;
  F28 := True;
  F29 := False;
  F2C := dep_008FC834^;
  F38 := dep_004CC5C8 is TC007C3160;
end;
end.
