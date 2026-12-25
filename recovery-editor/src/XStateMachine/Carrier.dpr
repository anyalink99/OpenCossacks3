library Carrier;

uses
  XStateMachine;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXStateMachineStack;
    1: Result := @TXStateMachineStack.Swap;
  end;
end;

exports
  Keep;

begin
end.
