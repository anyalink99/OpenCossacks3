unit GB004EA1C0;
interface
type
TV004EA1C0 = class;
TW004EA1C0_1 = class;
TV004EA1C0 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW004EA1C0_1;
  function sub_004EA1C0: Integer;
end;
TW004EA1C0_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function V6: Integer; virtual;
end;
implementation
procedure TW004EA1C0_1.V0;
begin end;
procedure TW004EA1C0_1.V1;
begin end;
procedure TW004EA1C0_1.V2;
begin end;
procedure TW004EA1C0_1.V3;
begin end;
procedure TW004EA1C0_1.V4;
begin end;
procedure TW004EA1C0_1.V5;
begin end;
function TW004EA1C0_1.V6: Integer;
begin Result := 0; end;
function TV004EA1C0.sub_004EA1C0: Integer;
begin
  if F28 <> nil then begin
Result := F28.V6;
Exit;
end;
  Result := 0;
end;
end.
