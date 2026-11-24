unit GB004EA254I0;
interface
type
TV004EA254 = class;
TW004EA254_1 = class;
TV004EA254 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW004EA254_1;
  procedure sub_004EA254(A: Integer);
end;
TW004EA254_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: Integer); virtual;
end;
implementation
procedure TW004EA254_1.V0;
begin end;
procedure TW004EA254_1.V1;
begin end;
procedure TW004EA254_1.V2;
begin end;
procedure TW004EA254_1.V3;
begin end;
procedure TW004EA254_1.V4;
begin end;
procedure TW004EA254_1.V5;
begin end;
procedure TW004EA254_1.V6;
begin end;
procedure TW004EA254_1.V7;
begin end;
procedure TW004EA254_1.V8(P0: Integer);
begin end;
procedure TV004EA254.sub_004EA254(A: Integer);
begin
  if (F28) = nil then Exit;
  (F28).V8(A);
end;
end.
