library Carrier;

uses
  frmReplaceUnits;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TReplaceUnitsDlg;
    1: Result := @FormReplaceUnitsDlg;
    2: Result := @ReleaseReplaceUnitsDlg;
  end;
end;

exports
  Keep;

begin
end.
