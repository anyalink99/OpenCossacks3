unit GB004CC5D8;
interface
type
TW004CC5D8_0 = class;
TV004CC5D8 = class;
TW004CC5D8_0 = class(TObject)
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
  function V15: Integer; virtual;
end;
TV004CC5D8 = class(TObject)
  function dep_004CC5C8: TW004CC5D8_0;
  function sub_004CC5D8: Integer;
end;
implementation
procedure TW004CC5D8_0.V0;
begin end;
procedure TW004CC5D8_0.V1;
begin end;
procedure TW004CC5D8_0.V2;
begin end;
procedure TW004CC5D8_0.V3;
begin end;
procedure TW004CC5D8_0.V4;
begin end;
procedure TW004CC5D8_0.V5;
begin end;
procedure TW004CC5D8_0.V6;
begin end;
procedure TW004CC5D8_0.V7;
begin end;
procedure TW004CC5D8_0.V8;
begin end;
procedure TW004CC5D8_0.V9;
begin end;
procedure TW004CC5D8_0.V10;
begin end;
procedure TW004CC5D8_0.V11;
begin end;
procedure TW004CC5D8_0.V12;
begin end;
procedure TW004CC5D8_0.V13;
begin end;
procedure TW004CC5D8_0.V14;
begin end;
function TW004CC5D8_0.V15: Integer;
begin Result := 0; end;
function TV004CC5D8.dep_004CC5C8: TW004CC5D8_0;
begin Result := nil; end;
function TV004CC5D8.sub_004CC5D8: Integer;
begin
  if Pointer(dep_004CC5C8) <> nil then begin
Result := dep_004CC5C8.V15;
Exit;
end;
  Result := 0;
end;
end.
