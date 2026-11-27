unit GB00865458;
interface
type
TFl = set of 0..7;
TXStateMachineStackItem = record Key: AnsiString; Val: AnsiString; Flags: TFl; end;
TItem = TXStateMachineStackItem;
TX = class(TObject)
  F4: array of TItem;
  function dep_00865338(const Key: AnsiString): Integer;
  procedure sub_00865458(const Key, Value: AnsiString);
end;
implementation
function TX.dep_00865338(const Key: AnsiString): Integer; begin Result := 0; end;
procedure TX.sub_00865458(const Key, Value: AnsiString);
var I: Integer;
begin
  I := dep_00865338(Key);
  if I >= 0 then
  begin
    F4[I].Val := Value;
    F4[I].Flags := [0, 1];
  end
  else
  begin
    SetLength(F4, High(F4) + 2);
    F4[High(F4)].Key := Key;
    F4[High(F4)].Val := Value;
    F4[High(F4)].Flags := [0, 1];
  end;
end;
end.
