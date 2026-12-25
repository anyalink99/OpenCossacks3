library Carrier;

uses
  frmAngleTileZone;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TAngleTileZoneForm;
    1: Result := @AngleTileZoneForm;
  end;
end;

procedure Use(Form: TAngleTileZoneForm); stdcall;
begin
  Form.AngleTileZoneItem := nil;
  Form.Project := nil;
end;

exports
  Keep, Use;

begin
end.
