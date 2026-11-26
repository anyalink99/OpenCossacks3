unit GB00618480;
interface
type
TQ = class(TObject)
  function dep_00617930(const S: AnsiString): Integer;
end;
TXConditionMachineBehaviour = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  F14: Integer;
  Pad1: array[0..$20-$18-1] of Byte;
  F20: TQ;
  function dep_0061804C: Integer;
  function sub_00618480(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TQ.dep_00617930(const S: AnsiString): Integer; begin Result := 0; end;
function TXConditionMachineBehaviour.dep_0061804C: Integer; begin Result := 0; end;
function TXConditionMachineBehaviour.sub_00618480(const S: AnsiString): Integer;
begin
  if dep_0040BE30(S, 'CustomMachine') or dep_0040BE30(S, 'StateMachine') then Result := dep_0061804C
  else if dep_0040BE30(S, 'StateIndex') then Result := F10
  else if dep_0040BE30(S, 'Interval') then Result := F14
  else Result := F20.dep_00617930(S);
end;
end.