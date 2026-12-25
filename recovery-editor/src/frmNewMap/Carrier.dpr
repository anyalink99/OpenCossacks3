library Carrier;

uses
  frmNewMap;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TNewMapDlg;
    1: Result := @frmNewMap.FormNewMapDlg;
    2: Result := @ReleaseNewMapDlg;
    3: Result := @TNewMapDlg.SetSeasonSet;
    4: Result := @TNewMapDlg.SetEditAllowed;
    5: Result := @TNewMapDlg.SetMap;
  end;
end;

exports
  Keep;

begin
end.
