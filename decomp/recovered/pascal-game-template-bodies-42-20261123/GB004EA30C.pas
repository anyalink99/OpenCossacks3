unit GB004EA30C;
interface
type
TV004EA30C = class;
TW004EA30C_1 = class;
TV004EA30C = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW004EA30C_1;
  function sub_004EA30C(A: Integer): Integer;
end;
TW004EA30C_1 = class(TObject)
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
  procedure V14; virtual;
  procedure V15; virtual;
  function V16(P0: Integer): Integer; virtual;
end;
function dep_004EA128: Integer;
implementation
procedure TW004EA30C_1.V0;
begin end;
procedure TW004EA30C_1.V1;
begin end;
procedure TW004EA30C_1.V2;
begin end;
procedure TW004EA30C_1.V3;
begin end;
procedure TW004EA30C_1.V4;
begin end;
procedure TW004EA30C_1.V5;
begin end;
procedure TW004EA30C_1.V6;
begin end;
procedure TW004EA30C_1.V7;
begin end;
procedure TW004EA30C_1.V8;
begin end;
procedure TW004EA30C_1.V9;
begin end;
procedure TW004EA30C_1.V10;
begin end;
procedure TW004EA30C_1.V11;
begin end;
procedure TW004EA30C_1.V12;
begin end;
procedure TW004EA30C_1.V13;
begin end;
procedure TW004EA30C_1.V14;
begin end;
procedure TW004EA30C_1.V15;
begin end;
function TW004EA30C_1.V16(P0: Integer): Integer;
begin Result := 0; end;
function dep_004EA128: Integer;
begin Result := 0; end;
function TV004EA30C.sub_004EA30C(A: Integer): Integer;
begin
  if F28 <> nil then begin
Result := F28.V16(A);
Exit;
end;
  Result := dep_004EA128;
end;
end.
