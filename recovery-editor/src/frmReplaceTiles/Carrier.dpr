library Carrier;

uses
  frmReplaceTiles;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TReplaceTilesDlg;
    1: Result := @FormReplaceTilesDlg;
    2: Result := @ReleaseReplaceTilesDlg;
  end;
end;

procedure Use(Form: TReplaceTilesDlg); stdcall;
begin
  Form.Project := nil;
end;

exports
  Keep, Use;

begin
end.
