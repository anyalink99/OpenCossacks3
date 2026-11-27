unit GB00865534;
interface
type
TS8 = set of 0..7;
TXStateMachineStackItem = record Name, Value: AnsiString; Flag: TS8; end;
TV00865534 = class(TObject)
  F4: array of TXStateMachineStackItem;
  function dep_00865338(const Name: AnsiString): Integer;
  procedure sub_00865534(const Name, Value: AnsiString);
end;
implementation
function TV00865534.dep_00865338(const Name: AnsiString): Integer; begin Result := 0; end;
procedure TV00865534.sub_00865534(const Name, Value: AnsiString);
var I: Integer;
begin
  if Name <> '' then begin
    I := dep_00865338(Name);
    if I >= 0 then begin
      F4[I].Value := Value;
      F4[I].Flag := [0, 1];
    end else begin
      SetLength(F4, High(F4) + 2);
      F4[High(F4)].Name := Name;
      F4[High(F4)].Value := Value;
      F4[High(F4)].Flag := [0, 1];
    end;
  end else begin
    SetLength(F4, High(F4) + 2);
    F4[High(F4)].Name := Name;
    F4[High(F4)].Value := Value;
    F4[High(F4)].Flag := [0, 1];
  end;
end;
end.
