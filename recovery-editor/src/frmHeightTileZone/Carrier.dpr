library Carrier;

uses
  frmHeightTileZone;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := THeightTileZoneForm;
    1: Result := @HeightTileZoneForm;
  end;
end;

procedure Use(Form: THeightTileZoneForm); stdcall;
begin
  Form.HeightTileZoneItem := nil;
end;

exports
  Keep, Use;

begin
end.
