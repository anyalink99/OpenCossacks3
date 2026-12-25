library Carrier;

uses
  XTrigger;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTrigger;
    1: Result := TXTriggerEvents;
    2: Result := TXTriggerEvent;
    3: Result := TXTriggerManager;
    4: Result := @TXTrigger.SetTriggerEvents;
    5: Result := @TXTrigger.SetStateMachine;
    6: Result := @TXTriggerManager.Remove;
    7: Result := @TXTriggerManager.IndexOf;
    8: Result := TypeInfo(TXTrigger);
  end;
end;

exports
  Keep;

begin
end.
