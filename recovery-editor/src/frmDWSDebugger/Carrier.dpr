library Carrier;

uses
  frmDWSDebugger, XStateMachine, dsBase;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormDWSDebugger;
    1: Result := @TFormDWSDebugger.RefreshScript;
    2: Result := @TFormDWSDebugger.IsBreakPoint;
    3: Result := @TFormDWSDebugger.SetBreakPoint;
    4: Result := @TFormDWSDebugger.IsDisabled;
    5: Result := @TFormDWSDebugger.EnableUI;
    6: Result := TXDWSState;
    7: Result := TDSVariable;
    8: Result := TDSTypeBase;
  end;
end;

exports
  Keep;

begin
end.
