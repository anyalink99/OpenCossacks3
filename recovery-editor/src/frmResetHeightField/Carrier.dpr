library Carrier;

uses
  frmResetHeightField;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TResetHeightFieldDlg;
    1: Result := @frmResetHeightField.FormResetHeightFieldDlg;
    2: Result := @ReleaseResetHeightFieldDlg;
  end;
end;

exports
  Keep;

begin
end.
