unit GB00868D54;
interface
type
TW00868D54_0 = class;
TV00868D54 = class;
TW00868D54_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV00868D54 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Byte;
  Pad1: array[0..58] of Byte;
  FA0: Integer;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Byte;
  FB5: array[0..2] of Byte;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Byte;
  FC5: Byte;
  Pad2: array[0..18] of Byte;
  FDC: Integer;
  procedure sub_00868D54(A: TW00868D54_0);
end;
implementation
procedure TW00868D54_0.V0;
begin end;
procedure TW00868D54_0.V1;
begin end;
procedure TW00868D54_0.V2;
begin end;
procedure TW00868D54_0.V3;
begin end;
procedure TW00868D54_0.V4(var P0; P1: Integer);
begin end;
procedure TV00868D54.sub_00868D54(A: TW00868D54_0);
var S0: Byte;
begin
  if A = nil then Exit;
  A.V4(FA0, 4);
  A.V4(FA4, 4);
  A.V4(FB0, 4);
  A.V4(FB8, 4);
  A.V4(FBC, 4);
  A.V4(FB5, 1);
  A.V4(FB4, 1);
  A.V4(FA8, 4);
  A.V4(FAC, 4);
  A.V4(FC4, 1);
  A.V4(FC0, 4);
  S0 := F64;
  A.V4(S0, 1);
  A.V4(FC5, 1);
  A.V4(FDC, 4);
end;
end.
