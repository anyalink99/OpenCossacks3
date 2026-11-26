unit GB00619124;
interface
type
TXProgressStateMachineBehaviour = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  function sub_00619124(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TXProgressStateMachineBehaviour.sub_00619124(const S: AnsiString): Integer;
begin
  if dep_0040BE30(S, 'StateIndex') then Result := F10
  else if dep_0040BE30(S, 'Interval') then Result := F14
  else if dep_0040BE30(S, 'StateMachine') then Result := FC
  else Result := 0;
end;
end.