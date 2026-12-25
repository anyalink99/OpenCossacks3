library Carrier;

uses
  frmScenarios;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormScenarios;
    1: Result := @frmScenarios.FormScenarios;
    2: Result := @ReleaseFormScenarios;
  end;
end;

exports
  Keep;

begin
end.
