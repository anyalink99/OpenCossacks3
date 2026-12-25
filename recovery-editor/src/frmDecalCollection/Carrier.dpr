library Carrier;

uses
  frmDecalCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormDecalCollection;
    1: Result := @frmDecalCollection.FormDecalCollection;
    2: Result := @ReleaseFormDecalCollection;
  end;
end;

exports
  Keep;

begin
end.
