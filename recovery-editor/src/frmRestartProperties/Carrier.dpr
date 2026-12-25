library Carrier;

uses
  frmRestartProperties;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormRestartProperties;
    1: Result := @frmRestartProperties.FormRestartProperties;
  end;
end;

exports
  Keep;

begin
end.
