library Carrier;

uses
  frmScenario;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormScenario;
    1: Result := @frmScenario.FormScenario;
  end;
end;

exports
  Keep;

begin
end.
