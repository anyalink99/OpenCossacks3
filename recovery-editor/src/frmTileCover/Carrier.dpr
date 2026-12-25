library Carrier;

uses
  frmTileCover;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TTileCoverForm;
    1: Result := @TileCoverForm;
  end;
end;

procedure Use(Form: TTileCoverForm); stdcall;
begin
  Form.TileCoverItem := nil;
  Form.Project := nil;
end;

exports
  Keep, Use;

begin
end.
