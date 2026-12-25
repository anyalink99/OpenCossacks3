library Carrier;

uses
  frmStateMachines;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormStateMachines;
    1: Result := @FormStateMachines;
    2: Result := @ReleaseFormStateMachines;
    3: Result := @GetFrmSMDefModal;
    4: Result := @SetFrmSMDefModal;
    5: Result := @GetFrmSMDefSepar;
    6: Result := @SetFrmSMDefSepar;
    7: Result := @TFormStateMachines.SetStateMachineLibrary;
  end;
end;

exports
  Keep;

begin
end.
