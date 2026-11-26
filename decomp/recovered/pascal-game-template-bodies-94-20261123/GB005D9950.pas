unit GB005D9950;
interface
type
TS = set of 0..7;
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TD = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TDC = class of TD;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS;
  Pad1: array[0..$A0-$3D-1] of Byte;
  FA0: Single;
  FA4: TVec3;
  FB0: Boolean;
  FB4: Integer;
  FB8: Integer;
  FBC: Pointer;
  FC0: TD;
  constructor Create(AOwner: TObject);
end;
var
  dep_008FC834: PVec3;
  dep_0089D1DC: TDC;
implementation
constructor TD.dep_0089DD0C; begin end;
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F3C := [0, 2, 3];
  FA0 := 1;
  FA4 := dep_008FC834^;
  FB0 := False;
  FB4 := $40;
  FB8 := 0;
  FBC := nil;
  FC0 := dep_0089D1DC.dep_0089DD0C;
  FC0.F18 := False;
end;
end.
