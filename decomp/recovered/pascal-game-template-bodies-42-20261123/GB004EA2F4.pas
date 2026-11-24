unit GB004EA2F4;
interface
type
TV004EA2F4 = class;
TW004EA2F4_1 = class;
TV004EA2F4 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW004EA2F4_1;
  function sub_004EA2F4(A: Integer): Integer;
end;
TW004EA2F4_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  function V14(P0: Integer): Integer; virtual;
end;
implementation
procedure TW004EA2F4_1.V0;
begin end;
procedure TW004EA2F4_1.V1;
begin end;
procedure TW004EA2F4_1.V2;
begin end;
procedure TW004EA2F4_1.V3;
begin end;
procedure TW004EA2F4_1.V4;
begin end;
procedure TW004EA2F4_1.V5;
begin end;
procedure TW004EA2F4_1.V6;
begin end;
procedure TW004EA2F4_1.V7;
begin end;
procedure TW004EA2F4_1.V8;
begin end;
procedure TW004EA2F4_1.V9;
begin end;
procedure TW004EA2F4_1.V10;
begin end;
procedure TW004EA2F4_1.V11;
begin end;
procedure TW004EA2F4_1.V12;
begin end;
procedure TW004EA2F4_1.V13;
begin end;
function TW004EA2F4_1.V14(P0: Integer): Integer;
begin Result := 0; end;
function TV004EA2F4.sub_004EA2F4(A: Integer): Integer;
begin
  if F28 <> nil then begin
Result := F28.V14(A);
Exit;
end;
  Result := 0;
end;
end.
