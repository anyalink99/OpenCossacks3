library Carrier;

uses
  frmInitMachine;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormInitMachine;
    1: Result := @frmInitMachine.FormInitMachine;
    2: Result := @ReleaseInitMachine;
    3: Result := @TFormInitMachine.SetProject;
  end;
end;

exports
  Keep;

begin
end.
