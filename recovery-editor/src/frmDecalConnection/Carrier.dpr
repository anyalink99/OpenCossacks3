library Carrier;

uses
  frmDecalConnection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TDecalConnectionForm;
    1: Result := @frmDecalConnection.DecalConnectionForm;
  end;
end;

exports
  Keep;

begin
end.
