library Carrier;

uses
  frmLocalParamsItem;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TLocalParamsItemForm;
    1: Result := @LocalParamsItemForm;
  end;
end;

procedure Use(Form: TLocalParamsItemForm); stdcall;
begin
  Form.TerrainLocalParams := nil;
  Form.Project := nil;
end;

exports
  Keep, Use;

begin
end.
