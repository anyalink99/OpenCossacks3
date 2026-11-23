unit GB00739C3C;
interface
type
TW00739C3C_0 = class;
TV00739C3C = class;
TW00739C3C_0 = class(TObject)
  procedure V0(P0: Integer); virtual;
end;
TV00739C3C = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TW00739C3C_0;
  procedure sub_00739C3C(A: Integer);
end;
implementation
procedure TW00739C3C_0.V0(P0: Integer);
begin end;
procedure TV00739C3C.sub_00739C3C(A: Integer);
begin
  F40.V0(A);
end;
end.
