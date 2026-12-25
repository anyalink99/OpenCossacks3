library Carrier;

uses
  frmDecalEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormDecalEdit;
    1: Result := @frmDecalEdit.FormDecalEdit;
    2: Result := @ReleaseFormDecalEdit;
  end;
end;

exports
  Keep;

begin
end.
