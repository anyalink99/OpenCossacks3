unit GB0086A4A4;
interface
type
TV0086A4A4 = class;
TW0086A4A4_1 = class;
TV0086A4A4 = class(TObject)
  Pad0: array[0..363] of Byte;
  F170: Integer;
  procedure dep_00868D54(P0: TObject);
  procedure sub_0086A4A4(A: TW0086A4A4_1);
end;
TW0086A4A4_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
implementation
procedure TV0086A4A4.dep_00868D54(P0: TObject);
begin end;
procedure TW0086A4A4_1.V0;
begin end;
procedure TW0086A4A4_1.V1;
begin end;
procedure TW0086A4A4_1.V2;
begin end;
procedure TW0086A4A4_1.V3;
begin end;
procedure TW0086A4A4_1.V4(var P0; P1: Integer);
begin end;
procedure TV0086A4A4.sub_0086A4A4(A: TW0086A4A4_1);
begin
  if Pointer(A) = nil then Exit;
  dep_00868D54(A);
  A.V4(F170, 1);
end;
end.
