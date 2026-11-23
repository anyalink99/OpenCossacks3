unit GB0086A28C;
interface
type
TV0086A28C = class;
TW0086A28C_1 = class;
TV0086A28C = class(TObject)
  Pad0: array[0..363] of Byte;
  F170: Integer;
  procedure dep_008688B8(P0: TObject);
  procedure sub_0086A28C(A: TW0086A28C_1);
end;
TW0086A28C_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
end;
implementation
procedure TV0086A28C.dep_008688B8(P0: TObject);
begin end;
procedure TW0086A28C_1.V0;
begin end;
procedure TW0086A28C_1.V1;
begin end;
procedure TW0086A28C_1.V2;
begin end;
procedure TW0086A28C_1.V3(var P0; P1: Integer);
begin end;
procedure TV0086A28C.sub_0086A28C(A: TW0086A28C_1);
begin
  if Pointer(A) = nil then Exit;
  dep_008688B8(A);
  A.V3(F170, 1);
end;
end.
