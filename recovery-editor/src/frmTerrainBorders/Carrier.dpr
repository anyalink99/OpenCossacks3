library Carrier;

uses
  frmTerrainBorders;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormTerrainBorders;
    1: Result := @FormTerrainBorders;
    2: Result := @ReleaseFormTerrainBorders;
  end;
end;

procedure Use(Form: TFormTerrainBorders); stdcall;
begin
  Form.TerrainBorders := nil;
end;

exports
  Keep, Use;

begin
end.
